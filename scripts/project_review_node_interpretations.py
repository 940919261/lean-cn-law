"""AI: Attach compiled interpretation evidence to its exact workbench node."""
from __future__ import annotations

import argparse
from collections import defaultdict
import json
from pathlib import Path


def _source_key(location, quote):
    law, _edition, article, paragraph = location.split(":", 3)
    return law, article, paragraph, quote


def _visible_at(model, edition):
    windows = [row["window"] for row in model["recordedWindows"]
               if row["edition"] == edition and row["window"] is not None]
    if len(windows) != 1:
        return False
    required = model.get("requiredWindow")
    if required is None:
        return True
    beginning = windows[0]["from"]
    end = required["until"]
    return required["from"] <= beginning and (end is None or beginning < end)


def _node_spans(tree):
    spans = defaultdict(list)

    def visit(node, start):
        end = start
        if "text" in node:
            end += 1
        else:
            for child in node["children"]:
                end = visit(child, end)
        spans[(start, end - start)].append(node)
        return end

    visit(tree, 0)
    return spans


def project(workbench, index):
    """AI: Do not match by word spelling, or reuse a prior commit's interpretation."""
    if index["dirty"] or index["commit"] != workbench.get("sourceRef"):
        raise ValueError("workbench and compiled terminology must share a clean commit")

    models_by_source = defaultdict(list)
    for entry in index["entries"]:
        for model in entry["models"]:
            if model.get("parallelRole") or model.get("node"):
                models_by_source[_source_key(model["source"], model["quotation"])].append(model)

    pairs = defaultdict(list)
    for edge in index["nodeCompetitionProofs"]:
        if edge["fragment"]:
            pairs[edge["node"]].append(edge)

    attached = 0
    for group in workbench["groups"]:
        for row in group.get("syntaxRows", []):
            source = row["source"]
            article_key = source.get("articleKey")
            if article_key is None and source.get("suffix", 0) == 0:
                article_key = str(source["article"])
            if article_key is None or source.get("registration") != "registered":
                continue
            key = source["law"], article_key, source["paragraph"], source["quotation"]
            available = [m for m in models_by_source[key] if _visible_at(m, source["edition"])]
            if not available:
                continue
            spans = _node_spans(row["tree"])
            by_span = defaultdict(list)
            for model in available:
                by_span[(model["firstToken"], model["tokenCount"])].append(model)
            for span, models in by_span.items():
                targets = spans.get(span, [])
                if len(targets) != 1:
                    # A parent and child may share a span. Never guess a level.
                    continue
                node = targets[0]
                parallel = {}
                competing = {}
                matches = defaultdict(set)
                for model in models:
                    name = model["model"]
                    entry = {"id": name, "title": model["proposal"]}
                    if model.get("parallelRole"):
                        parallel[name] = {**entry, "role": model["parallelRole"],
                                          "sourceNodes": model["sourceNodes"]}
                    elif model.get("node"):
                        competing[name] = entry
                        matches[model["node"]].add(name)
                edges = []
                for proof_node, candidate_ids in matches.items():
                    for edge in pairs[proof_node]:
                        if edge["left"] in candidate_ids and edge["right"] in candidate_ids:
                            edges.append({"left": edge["left"], "right": edge["right"],
                                          "proof": {"node": proof_node, "statement": edge["fragment"]}})
                if parallel or edges:
                    node["interpretationEvidence"] = {
                        "parallel": list(parallel.values()),
                        "competing": list(competing.values()),
                        "pairs": edges,
                    }
                    attached += 1
    return attached


def main():
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("workbench", type=Path)
    parser.add_argument("terminology", type=Path)
    parser.add_argument("output", type=Path)
    args = parser.parse_args()
    if args.output.resolve() == args.workbench.resolve():
        parser.error("use a separate output; preserve the original workbench export")
    workbench = json.loads(args.workbench.read_text(encoding="utf-8"))
    index = json.loads(args.terminology.read_text(encoding="utf-8"))
    count = project(workbench, index)
    args.output.write_text(json.dumps(workbench, ensure_ascii=False, separators=(",", ":")) + "\n",
                           encoding="utf-8")
    print(f"Attached interpretation evidence to {count} exact workbench nodes")


if __name__ == "__main__":
    main()
