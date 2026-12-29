public with sharing class UniConnectRequestService {

    public static List<Support_Request__c> getStudentRequests(
        Id studentId
    ) {
        if (studentId == null) {
            throw new IllegalArgumentException(
                'Student ID cannot be null.'
            );
        }

        return [
            SELECT Id,
                   Name,
                   Subject__c,
                   Status__c,
                   Priority__c,
                   Request_Type__c,
                   Days_Open__c,
                   Escalated__c,
                   Overdue__c,
                   Date_Submitted__c
            FROM Support_Request__c
            WHERE Student__c = :studentId
            WITH USER_MODE
            ORDER BY CreatedDate DESC
        ];
    }

    public static List<Support_Request__c> getUrgentRequests() {

    return [
        SELECT Id,
               Name,
               Subject__c,
               Status__c,
               Priority__c,
               Request_Type__c,
               Days_Open__c,
               Escalated__c,
               Overdue__c,
               Student__c,
               Department__c
        FROM Support_Request__c
        WHERE Status__c != 'Resolved'
        AND Status__c != 'Closed'
        AND (
            Priority__c = 'Critical'
            OR Overdue__c = TRUE
        )
        WITH USER_MODE
        ORDER BY Days_Open__c DESC
    ];
}



public static Map<String, Integer> getStudentRequestStatistics(
    Id studentId
) {
    if (studentId == null) {
        throw new IllegalArgumentException(
            'Student ID cannot be null.'
        );
    }

    List<Support_Request__c> requests = [
        SELECT Id,
               Status__c,
               Priority__c,
               Overdue__c
        FROM Support_Request__c
        WHERE Student__c = :studentId
        WITH USER_MODE
    ];

    Integer totalRequests = requests.size();
    Integer openRequests = 0;
    Integer resolvedRequests = 0;
    Integer criticalRequests = 0;
    Integer overdueRequests = 0;

    for (Support_Request__c request : requests) {

        if (
            request.Status__c != 'Resolved' &&
            request.Status__c != 'Closed'
        ) {
            openRequests++;
        }

        if (request.Status__c == 'Resolved') {
            resolvedRequests++;
        }

        if (request.Priority__c == 'Critical') {
            criticalRequests++;
        }

        if (request.Overdue__c == true) {
            overdueRequests++;
        }
    }

    return new Map<String, Integer>{
        'totalRequests' => totalRequests,
        'openRequests' => openRequests,
        'resolvedRequests' => resolvedRequests,
        'criticalRequests' => criticalRequests,
        'overdueRequests' => overdueRequests
    };
}

/**
 * Retrieves the details of an individual support request.
 */
public static Support_Request__c getSupportRequestDetails(
    Id requestId
) {
    if (requestId == null) {
        throw new IllegalArgumentException(
            'Support Request ID cannot be null.'
        );
    }

    return [
        SELECT Id,
               Name,
               Subject__c,
               Description__c,
               Status__c,
               Priority__c,
               Request_Type__c,
               Resolution_Notes__c,
               Resolution_Date__c,
               Date_Submitted__c,
               Days_Open__c,
               Escalated__c,
               Overdue__c,
               Student__c,
               Department__c
        FROM Support_Request__c
        WHERE Id = :requestId
        WITH USER_MODE
        LIMIT 1
    ];
}

/**
 * Updates the status and resolution notes of a support request.
 */
public static void updateSupportRequest(
    Id requestId,
    String newStatus,
    String resolutionNotes
) {
    if (requestId == null) {
        throw new IllegalArgumentException(
            'Support Request ID cannot be null.'
        );
    }

    if (String.isBlank(newStatus)) {
        throw new IllegalArgumentException(
            'A new status must be provided.'
        );
    }

    // Confirm that the supplied status is a valid picklist value.
    Boolean validStatus = false;

    for (
        Schema.PicklistEntry entry :
        Support_Request__c.Status__c.getDescribe().getPicklistValues()
    ) {
        if (entry.isActive() && entry.getValue() == newStatus) {
            validStatus = true;
            break;
        }
    }

    if (!validStatus) {
        throw new IllegalArgumentException(
            'The supplied status is not valid.'
        );
    }

    Support_Request__c requestToUpdate =
        new Support_Request__c(
            Id = requestId,
            Status__c = newStatus,
            Resolution_Notes__c = resolutionNotes
        );

    // Enforce the running user's record, object and field permissions.
    Database.update(requestToUpdate, AccessLevel.USER_MODE);
}


}