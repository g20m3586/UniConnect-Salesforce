public with sharing class UniConnectRequestController {

    /**
     * Retrieves all support requests belonging to a student.
     */
    @AuraEnabled(cacheable=true)
    public static List<Support_Request__c> getStudentRequests(
        Id studentId
    ) {
        return UniConnectRequestService.getStudentRequests(studentId);
    }

    /**
     * Retrieves urgent and overdue support requests.
     */
    @AuraEnabled(cacheable=true)
    public static List<Support_Request__c> getUrgentRequests() {
        return UniConnectRequestService.getUrgentRequests();
    }

    /**
     * Retrieves support request statistics for a student.
     */
    @AuraEnabled(cacheable=true)
    public static Map<String, Integer> getStudentRequestStatistics(
        Id studentId
    ) {
        return UniConnectRequestService.getStudentRequestStatistics(
            studentId
        );
    }
    /**
 * Retrieves the details of an individual support request.
 */
@AuraEnabled(cacheable=true)
public static Support_Request__c getSupportRequestDetails(
    Id requestId
) {
    return UniConnectRequestService.getSupportRequestDetails(
        requestId
    );
}

/**
 * Updates a support request.
 */
@AuraEnabled
public static void updateSupportRequest(
    Id requestId,
    String newStatus,
    String resolutionNotes
) {
    UniConnectRequestService.updateSupportRequest(
        requestId,
        newStatus,
        resolutionNotes
    );
}
}