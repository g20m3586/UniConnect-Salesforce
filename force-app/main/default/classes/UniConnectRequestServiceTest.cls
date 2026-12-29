@IsTest
private class UniConnectRequestServiceTest {

    @TestSetup
    static void createTestData() {

        // Create test student
        Student__c student = new Student__c(
            FirstName__c = 'Alex',
            Last_Name__c = 'Morgan',
            Student_Number__c = 'UNI1001',
            Email__c = 'alex.morgan@example.com'
        );

        insert student;

        // Create three support requests
        List<Support_Request__c> requests =
            new List<Support_Request__c>();

        requests.add(new Support_Request__c(
            Subject__c = 'Registration Assistance',
            Student__c = student.Id,
            Priority__c = 'Critical',
            Status__c = 'New',
            Request_Type__c = 'Registration',
            Description__c = 'Urgent registration support required.'
        ));

        requests.add(new Support_Request__c(
            Subject__c = 'Financial Assistance',
            Student__c = student.Id,
            Priority__c = 'Medium',
            Status__c = 'In Progress',
            Request_Type__c = 'Financial',
            Description__c = 'Financial assistance required.'
        ));

        requests.add(new Support_Request__c(
            Subject__c = 'Technical Support',
            Student__c = student.Id,
            Priority__c = 'Low',
            Status__c = 'Resolved',
            Request_Type__c = 'Technical',
            Description__c = 'Technical issue resolved.',
            Resolution_Notes__c = 'Issue successfully resolved.'
        ));

        insert requests;
    }

    // Test 1: Retrieve requests belonging to a student
    @IsTest
    static void testGetStudentRequests() {

        Student__c student = [
            SELECT Id
            FROM Student__c
            WHERE Student_Number__c = 'UNI1001'
            LIMIT 1
        ];

        Test.startTest();

        List<Support_Request__c> results =
            UniConnectRequestService.getStudentRequests(student.Id);

        Test.stopTest();

        System.assertEquals(3, results.size());
    }

    // Test 2: Retrieve urgent requests
    @IsTest
    static void testGetUrgentRequests() {

        Test.startTest();

        List<Support_Request__c> results =
            UniConnectRequestService.getUrgentRequests();

        Test.stopTest();

        System.assertEquals(1, results.size());
        System.assertEquals('Critical', results[0].Priority__c);
    }

    // Test 3: Calculate student request statistics
    @IsTest
    static void testStudentRequestStatistics() {

        Student__c student = [
            SELECT Id
            FROM Student__c
            WHERE Student_Number__c = 'UNI1001'
            LIMIT 1
        ];

        Test.startTest();

        Map<String, Integer> stats =
            UniConnectRequestService.getStudentRequestStatistics(
                student.Id
            );

        Test.stopTest();

        System.assertEquals(3, stats.get('totalRequests'));
        System.assertEquals(2, stats.get('openRequests'));
        System.assertEquals(1, stats.get('resolvedRequests'));
        System.assertEquals(1, stats.get('criticalRequests'));
        System.assertEquals(0, stats.get('overdueRequests'));
    }

    // Test 4: Handle null student ID
    @IsTest
    static void testNullStudentId() {

        Test.startTest();

        try {
            UniConnectRequestService.getStudentRequests(null);

            System.assert(
                false,
                'Expected an IllegalArgumentException.'
            );

        } catch (IllegalArgumentException e) {

            System.assertEquals(
                'Student ID cannot be null.',
                e.getMessage()
            );
        }

        Test.stopTest();
    }
}