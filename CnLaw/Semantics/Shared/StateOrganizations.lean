import CnLaw.Kernel.TemporalOrganization
import CnLaw.Kernel.LegalModel.Attributes

namespace CnLaw.Semantics.Shared.StateOrganizations
open CnLaw.Organization

@[legal_model] def prcOrgId : OrgId := ⟨"cn-prc"⟩

@[indexed_organization_name "中华人民共和国", legal_auxiliary "中华人民共和国的共享组织对象；法源分别记录该组织的时变属性"]
def PRC : TemporalOrganization := ⟨prcOrgId⟩

end CnLaw.Semantics.Shared.StateOrganizations
