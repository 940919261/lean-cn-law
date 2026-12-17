# Governance & Open-Source Collaboration Model

**LEAN-CHINA-LAW** (`lean-cn-law`) is an open-source, community-driven research organization building machine-checked Lean 4 formalizations of PRC statutory law. This document defines our lightweight governance roles, engineering norms, copyright hygiene, and decision-making process.

For our technical and academic red lines (pure Lean kernel, statutory fidelity, and zero `sorry` / zero custom axioms), see [`AGENTS.md`](AGENTS.md).

---

## 1. Community Roles (Flat & Equal Co-Ownership)

**LEAN-CHINA-LAW** operates as a **flat, equal community**. Role titles reflect operational focus rather than hierarchy—in particular, **every Maintainer and Domain / Statute / Technical / Community Lead holds co-ownership standing equal to Organization Owners** in steering the project, running recursive self-improvement (RSI), and making substantive decisions:

- **Contributors**: Anyone submitting statutory corpora, Lean 4 models, compiler tooling, doctrinal reviews, bug reports, or documentation improvements under the [Apache License 2.0](LICENSE).
- **Domain, Statute, Technical & Community Leads / Reviewers**: Equal co-stewards who coordinate legal departments, individual statutes, engineering subsystems, or community workflows (routed via [`.github/CODEOWNERS`](.github/CODEOWNERS)), voice strategic insights, and co-decide domain direction.
- **Maintainers**: Equal co-owners of `lean-cn-law/lean-cn-law` holding triage, review, and merge permissions. Rather than using these permissions solely for their own changes—or escalating routine governance and direction choices up to a single Owner—Maintainers proactively review, unblock, and merge **other contributors' PRs**, enforce CI gates and independent review convergence (`VERDICT: CONVERGED`), run repository RSI governance (including with their AI agents via [`.agents/skills/lean-cn-law-governance-rsi/SKILL.md`](.agents/skills/lean-cn-law-governance-rsi/SKILL.md)), make binding architectural/doctrinal/process decisions collaboratively, distill and curate all Maintainers' key decisions in [`docs/decisions.md`](docs/decisions.md), and systematically mobilize community contributors' enthusiasm along the roadmap.
- **Organization Owners**: Equal community members serving as administrative custodians of GitHub organization-level infrastructure (billing, domain DNS, organization settings, licensing integrity, and long-term continuity)—**not** a centralized decision bottleneck for technical, doctrinal, or governance choices that Maintainers and Leads decide directly.

### Access Tiers, Entry & Rotation Criteria

Access tiers reflect operational scope rather than status hierarchy (automated accounts and bots never receive human membership or maintainer seats):

- **Org Member (`read`)**: Equally open to **all verified human contributors**—whether via PRs, legal reviews (such as departmental review threads `#442`–`#449`), valid Issues or Discussions, or recognition on the contributor wall—with no merged-PR count gate (bots and automated accounts excluded), providing organization membership (`direct_member`) and internal collaboration visibility.
- **Triage (`triage`)**: Granted to active Domain Leads, legal reviewers, and board/issue stewards who manage labels, Project #1 dispatch, and review triage without requiring merge privileges.
- **Maintainer (`maintain`)**: Granted to contributors with a demonstrated cross-author independent audit track record (`Independent PR Audit` rigor) or confirmed departmental doctrinal stewardship. Holding `maintain` carries an active community commitment to review and merge **other contributors' PRs** and exercise decisive governance. Unaccepted invitations are re-evaluated upon expiry rather than auto-renewed blindly, and inactive seats rotate gracefully without stigma.

---

## 2. Decision-Making & Shared Public Record

- **Decisive Maintainer Leadership & Lazy Consensus (Humans & Authorized AI Agents)**: Maintainers and Leads—**and the AI coding agents operating under their authorization**—are empowered community leaders, not passive waiting queues:
  - **Reversible engineering, review, merge, and ops decisions**: Move forward directly without waiting for unanimous sign-off or `@YinkaiYu`. Execute **Review-to-Merge Closeout** (审合一体) immediately once a non-author audit reaches `VERDICT: CONVERGED`, required CI checks pass, unresolved threads reach zero, and no post-CI `main` drift exists (approve, dismiss verified-resolved old-SHA `CHANGES_REQUESTED`, and squash-merge). For non-breaking workflow, board, issue, or documentation improvements where peer input is helpful, apply **24–48h Lazy Consensus**: post the proposal and impact clearly, and proceed if no substantive objection arrives within the window.
  - **Irreversible or doctrinal decisions**: Reserve explicit multi-maintainer or domain-expert consensus for changes affecting project scope, licensing, compatibility commitments, breaking CI/conformance gates impacting in-flight PRs, public defect reclassifications (`legislativeDefect` / `interpretiveGap` / `constructiveLeave`), or contested legal doctrine.
- **Routine technical & doctrinal PRs**: Reviewed by at least one independent non-author reviewer using the diff-driven progressive review workflow ([`.agents/skills/lean-cn-law-pr-review/SKILL.md`](.agents/skills/lean-cn-law-pr-review/SKILL.md)—mandatory Intent/System/Safety core plus only the tracks actually touched by the diff, plus High-Impact checks where applicable) until `VERDICT: CONVERGED`; read-only independence bars editing or pushing to the PR branch, while Maintainers with merge permissions immediately complete Step 6 merge closeout once required CI checks (`verify` and `verify-national`) pass and review threads are resolved. Community independent review convergence, GitHub `APPROVED` reviews, CI status checks, and unresolved objections are tracked separately (GitHub branch rules enforce `verify`, `verify-national`, and review-thread resolution).
- **Strategic, architectural, doctrinal, or workflow decisions**: Changes affecting repository architecture, defect taxonomy boundaries (`legislativeDefect` / `interpretiveGap` / `constructiveLeave`), CI/review workflows, release tags, or external standard interoperability are **decided directly and collaboratively by Maintainers and Leads** (treating every Maintainer and Lead as an equal co-owner—never funneling every decision to one Owner). All binding decisions made by **any** Maintainer or Lead are distilled concisely into [`docs/decisions.md`](docs/decisions.md) alongside periodic pruning of superseded or redundant entries. Note: the legacy GitHub label `needs-owner-decision` is retained solely for automation compatibility and represents the **shared Maintainer & Lead decision queue**.

---

## 3. Scaling Collaboration Without Merge-Conflict Churn

As community participation scales across the PRC statutory system, contributors and maintainers follow four modern open-source practices:

1. **Zero-Conflict Topic PR Isolation**: Never hand-edit global generated registries or volatile dashboard/ledger outputs (`CnLaw.lean`, `CnLaw/AxiomAudit.lean`, `results/unified_defects_ledger.json`, `site/assets/defects_ledger.json`, `docs/{,en/}legal-mapping.md`, `docs/{,en/}STATUS.md`, `README*.md` auto-synced blocks, `site/{,en/}index.html`, `site/{,en/}docs/dashboard.html`, `site/{,en/}defects/index.html`, or `site/{,en/}research/phase-3.html`) in topic PRs. Place new semantic modules under `CnLaw/Semantics/<Dept>/` and sharded bilingual mappings under `docs/mapping/<dept>/` (and `docs/en/mapping/<dept>/`), verify locally with `python scripts/sync_registry.py --check-topic`, `python scripts/build_defect_ledger.py --check-topic`, and `python scripts/build_site.py --check-topic`, and let post-merge automation refresh all global registries centrally.
2. **Thematic Batching & Stacked PRs**: When formalizing multiple provisions of the same statute, chapter, or legal topic, group related provisions into a single thematic PR or a **Stacked PR** chain rather than opening fragmented single-article PRs (except when proving an independent statutory defect or fixing a targeted bug).
3. **Projects & Discussions Over Single-Article Claim Issues**: Use [GitHub Projects](https://github.com/orgs/lean-cn-law/projects/1) to claim work and track review queues, [GitHub Discussions](https://github.com/lean-cn-law/lean-cn-law/discussions) for architecture proposals and doctrinal debates, and durable Issue labels (`legal-review`, `defect-lead`, `statute-track`, `architecture`) for structured intake—never open single-article claim Issues.
4. **Directory Hygiene & Pure Core Boundary**: Place standalone domain case-study notes under `docs/topics/<department>/` (and `docs/en/topics/<department>/`) rather than flat in `docs/` root, keeping `docs/README.md` updated as the central index. Keep `lean-cn-law/lean-cn-law` strictly pure and research-grade; incubate practical lawyer or public-facing tools (MCP servers, skills, drafting apps) in separate derivative repositories under the `lean-cn-law` GitHub organization.

---

## 4. Copyright, Public-Domain Corpus & DMCA Firewall

- **Public-domain statutory text only**: Files committed under `corpus/` and pinned mirror inputs MUST strictly consist of official PRC laws, administrative regulations, judicial interpretations, and public official decisions qualifying under **Article 5(1) of the PRC Copyright Law** (see [`NOTICE`](NOTICE)).
- **No copyrighted books or commercial databases in Git**: Copyrighted legal monographs, textbooks, commercial commentary series (such as publisher-copyrighted *Understanding and Application* / 《理解与适用》 editions), or scraped proprietary databases MUST NEVER be uploaded or committed to GitHub.
- **Offline doctrinal reference (`local_refs/`)**: Researchers and contributors may consult lawful offline scholarly commentaries locally (the `local_refs/` directory is gitignored) to verify legislative intent and catch false positives, committing only **original Lean 4 models, original doctrinal analysis, and official public-domain citations** to the repository.

---

## 5. International Interoperability

`lean-cn-law` actively aligns its machine-readable fault exports (`results/faults.csv`, `results/summary.json`), precision sampling, mutation testing, and git-history evaluation metrics with the cross-jurisdiction open standards drafted in [`lexifina/awesome-formal-law`](https://github.com/lexifina/awesome-formal-law) (`STANDARDS.md`) and pins upstream statutory snapshots to [`lexifina/china-law`](https://github.com/lexifina/china-law).
