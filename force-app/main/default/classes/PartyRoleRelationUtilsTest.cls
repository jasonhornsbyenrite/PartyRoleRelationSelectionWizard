/**
 * This class contains unit tests for validating the behavior of Apex classes
 * and triggers.
 *
 * Unit tests are class methods that verify whether a particular piece
 * of code is working properly. Unit test methods take no arguments,
 * commit no data to the database, and are flagged with the testMethod
 * keyword in the method definition.
 *
 * All test methods in an org are executed whenever Apex code is deployed
 * to a production org to confirm correctness, ensure code
 * coverage, and prevent regressions. All Apex classes are
 * required to have at least 75% code coverage in order to be deployed
 * to a production org. In addition, all triggers must have some code coverage.
 * 
 * The @isTest class annotation indicates this class only contains test
 * methods. Classes defined with the @isTest annotation do not count against
 * the org size limit for all Apex scripts.
 *
 * See the Apex Language Reference for more information about Testing and Code Coverage.
 */
@isTest
private class PartyRoleRelationUtilsTest {

    @isTest
    static void testRemoveDuplicates() {
        // Setup: Create a list of PartyRoleRelation records with duplicates
        List<PartyRoleRelation> relations = new List<PartyRoleRelation>();
        relations.add(new PartyRoleRelation(RoleName = 'Spouse'));
        relations.add(new PartyRoleRelation(RoleName = 'Dependent'));
        relations.add(new PartyRoleRelation(RoleName = 'Spouse')); // Duplicate
        relations.add(new PartyRoleRelation(RoleName = 'Child'));
        relations.add(new PartyRoleRelation(RoleName = 'Dependent')); // Duplicate

        List<List<PartyRoleRelation>> request = new List<List<PartyRoleRelation>>();
        request.add(relations);
        
        // Execute
        Test.startTest();
        List<List<PartyRoleRelation>> result = PartyRoleRelationUtils.removeDuplicates(request);
        Test.stopTest();

        // Verify
        System.assertEquals(1, result.size(), 'Should return one list of results.');
        System.assertEquals(3, result[0].size(), 'The list should contain 3 unique records.');

        Set<String> uniqueNames = new Set<String>();
        for(PartyRoleRelation prr : result[0]) {
            uniqueNames.add(prr.RoleName);
        }
        System.assertEquals(true, uniqueNames.contains('Spouse'), 'Result should contain Spouse');
        System.assertEquals(true, uniqueNames.contains('Dependent'), 'Result should contain Dependent');
        System.assertEquals(true, uniqueNames.contains('Child'), 'Result should contain Child');
    }

    @isTest
    static void testRemoveDuplicates_WithNulls() {
        // Setup: Create a list with null RoleName
        List<PartyRoleRelation> relations = new List<PartyRoleRelation>();
        relations.add(new PartyRoleRelation(RoleName = 'Spouse'));
        relations.add(new PartyRoleRelation(RoleName = null));
        relations.add(new PartyRoleRelation(RoleName = 'Spouse'));
        relations.add(new PartyRoleRelation(RoleName = null));

        List<List<PartyRoleRelation>> request = new List<List<PartyRoleRelation>>();
        request.add(relations);
        
        // Execute
        Test.startTest();
        List<List<PartyRoleRelation>> result = PartyRoleRelationUtils.removeDuplicates(request);
        Test.stopTest();

        // Verify
        System.assertEquals(1, result.size(), 'Should return one list of results.');
        System.assertEquals(1, result[0].size(), 'The list should contain 1 unique, non-null record.');
        System.assertEquals('Spouse', result[0][0].RoleName, 'The remaining record should be Spouse.');
    }

    @isTest
    static void testRemoveDuplicates_EmptyList() {
        // Setup: Create an empty list
        List<PartyRoleRelation> relations = new List<PartyRoleRelation>();
        List<List<PartyRoleRelation>> request = new List<List<PartyRoleRelation>>();
        request.add(relations);
        
        // Execute
        Test.startTest();
        List<List<PartyRoleRelation>> result = PartyRoleRelationUtils.removeDuplicates(request);
        Test.stopTest();

        // Verify
        System.assertEquals(1, result.size(), 'Should return one list of results.');
        System.assertEquals(0, result[0].size(), 'The resulting list should be empty.');
    }

    @isTest
    static void testRemoveDuplicates_NoDuplicates() {
        // Setup: Create a list with no duplicates
        List<PartyRoleRelation> relations = new List<PartyRoleRelation>();
        relations.add(new PartyRoleRelation(RoleName = 'Spouse'));
        relations.add(new PartyRoleRelation(RoleName = 'Dependent'));
        relations.add(new PartyRoleRelation(RoleName = 'Child'));

        List<List<PartyRoleRelation>> request = new List<List<PartyRoleRelation>>();
        request.add(relations);
        
        // Execute
        Test.startTest();
        List<List<PartyRoleRelation>> result = PartyRoleRelationUtils.removeDuplicates(request);
        Test.stopTest();

        // Verify
        System.assertEquals(1, result.size(), 'Should return one list of results.');
        System.assertEquals(3, result[0].size(), 'The list should contain the same 3 records.');
    }
}