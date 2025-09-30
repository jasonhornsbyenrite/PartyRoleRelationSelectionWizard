public with sharing class PartyRoleRelationUtils {
    public PartyRoleRelationUtils() {

    }

    @InvocableMethod(label='De-duplicate Party Roles by Name' description='Takes a list of PartyRoleRelation records and returns a de-duplicated list based on the RoleName field.')
    public static List<List<PartyRoleRelation>> removeDuplicates(List<List<PartyRoleRelation>> request) {
        
        List<List<PartyRoleRelation>> results = new List<List<PartyRoleRelation>>();

        for (List<PartyRoleRelation> partyRoleRelations : request) {
            Map<String, PartyRoleRelation> roleNameToRelationMap = new Map<String, PartyRoleRelation>();
            
            if (partyRoleRelations != null) {
                for (PartyRoleRelation prr : partyRoleRelations) {
                    // Using a map ensures we only keep the first record for each unique RoleName
                    if (prr.RoleName != null && !roleNameToRelationMap.containsKey(prr.RoleName)) {
                        roleNameToRelationMap.put(prr.RoleName, prr);
                    }
                }
            }
            results.add(roleNameToRelationMap.values());
        }
        
        return results;
    }
}