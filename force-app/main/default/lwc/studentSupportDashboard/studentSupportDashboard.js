
import { LightningElement, wire } from 'lwc';
import { refreshApex } from '@salesforce/apex';
import SupportRequestModal from 'c/supportRequestModal';

import getUrgentRequests
    from '@salesforce/apex/UniConnectRequestController.getUrgentRequests';

import getStudentRequestStatistics
    from '@salesforce/apex/UniConnectRequestController.getStudentRequestStatistics';

const COLUMNS = [
    { label: 'Request Number', fieldName: 'Name', type: 'text' },
    { label: 'Subject', fieldName: 'Subject__c', type: 'text' },
    { label: 'Priority', fieldName: 'Priority__c', type: 'text' },
    { label: 'Status', fieldName: 'Status__c', type: 'text' },
    { label: 'Request Type', fieldName: 'Request_Type__c', type: 'text' },
    { label: 'Days Open', fieldName: 'Days_Open__c', type: 'number' },
    { label: 'Overdue', fieldName: 'Overdue__c', type: 'boolean' },
    {
        type: 'action',
        typeAttributes: {
            rowActions: [
                { label: 'View / Update', name: 'view' }
            ]
        }
    }
];

export default class StudentSupportDashboard extends LightningElement {

    // Dashboard data
    urgentRequests = [];
    urgentError;
    refreshError;

    // Student statistics
    selectedStudentId;
    statistics;
    statisticsError;

    // Wire results for refreshing
    wiredUrgentRequestsResult;
    wiredStudentStatisticsResult;

    // Table configuration
    columns = COLUMNS;

    // Priority filter
    selectedPriority = 'All';

    priorityOptions = [
        { label: 'All Priorities', value: 'All' },
        { label: 'Critical', value: 'Critical' },
        { label: 'High', value: 'High' },
        { label: 'Medium', value: 'Medium' }
    ];

    isRefreshing = false;

    // Retrieve urgent requests
    @wire(getUrgentRequests)
    wiredUrgentRequests(result) {

        this.wiredUrgentRequestsResult = result;

        const { data, error } = result;

        if (data) {
            this.urgentRequests = data;
            this.urgentError = undefined;
        } else if (error) {
            this.urgentError = this.getErrorMessage(error);
            this.urgentRequests = [];
        }
    }

    // Retrieve selected student's statistics
    @wire(getStudentRequestStatistics, {
        studentId: '$selectedStudentId'
    })
    wiredStudentStatistics(result) {

        this.wiredStudentStatisticsResult = result;

        const { data, error } = result;

        if (data) {
            this.statistics = data;
            this.statisticsError = undefined;
        } else if (error) {
            this.statisticsError = this.getErrorMessage(error);
            this.statistics = undefined;
        }
    }

    // Handle student selection
    handleStudentChange(event) {
        this.selectedStudentId = event.detail.recordId;
        this.statistics = undefined;
        this.statisticsError = undefined;
    }

    // Handle priority filtering
    handlePriorityChange(event) {
        this.selectedPriority = event.detail.value;
    }

    // Return filtered urgent requests
    get filteredUrgentRequests() {

        if (this.selectedPriority === 'All') {
            return this.urgentRequests;
        }

        return this.urgentRequests.filter(
            request => request.Priority__c === this.selectedPriority
        );
    }

    // Refresh dashboard data
    async handleRefresh() {

        this.isRefreshing = true;
        this.refreshError = undefined;

        try {

            const refreshOperations = [
                refreshApex(this.wiredUrgentRequestsResult)
            ];

            if (this.selectedStudentId) {
                refreshOperations.push(
                    refreshApex(this.wiredStudentStatisticsResult)
                );
            }

            await Promise.all(refreshOperations);

        } catch (error) {

            this.refreshError = this.getErrorMessage(error);

        } finally {

            this.isRefreshing = false;
        }
    }

    // Dashboard display properties
    get hasSelectedStudent() {
        return Boolean(this.selectedStudentId);
    }

    get hasStatistics() {
        return this.statistics !== undefined &&
            this.statistics !== null;
    }

    get hasUrgentRequests() {
        return this.filteredUrgentRequests.length > 0;
    }

    // Error handling
    getErrorMessage(error) {
        return error?.body?.message ||
            error?.message ||
            'An unexpected error occurred.';
    }

    async handleRowAction(event) {

    const actionName = event.detail.action.name;
    const selectedRequest = event.detail.row;

    if (actionName === 'view') {

        const result = await SupportRequestModal.open({
            size: 'large',
            description: 'View and update a UniConnect support request.',
            recordId: selectedRequest.Id
        });

        if (result === 'saved') {
            await this.handleRefresh();
        }
    }
}
}
