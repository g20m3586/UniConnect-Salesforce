
import { api } from 'lwc';
import LightningModal from 'lightning/modal';
import { ShowToastEvent } from 'lightning/platformShowToastEvent';

import getSupportRequestDetails
    from '@salesforce/apex/UniConnectRequestController.getSupportRequestDetails';

import updateSupportRequest
    from '@salesforce/apex/UniConnectRequestController.updateSupportRequest';

export default class SupportRequestModal extends LightningModal {

    @api recordId;

    request;
    selectedStatus;
    resolutionNotes = '';

    isLoading = true;
    isSaving = false;
    errorMessage;

    statusOptions = [
        { label: 'New', value: 'New' },
        { label: 'In Progress', value: 'In Progress' },
        { label: 'Waiting for Student', value: 'Waiting for Student' },
        { label: 'Resolved', value: 'Resolved' },
        { label: 'Closed', value: 'Closed' }
    ];

    connectedCallback() {
        this.loadRequest();
    }

    async loadRequest() {
        this.isLoading = true;
        this.errorMessage = undefined;

        try {
            this.request = await getSupportRequestDetails({
                requestId: this.recordId
            });

            this.selectedStatus = this.request.Status__c;
            this.resolutionNotes =
                this.request.Resolution_Notes__c || '';

        } catch (error) {
            this.errorMessage = this.getErrorMessage(error);
        } finally {
            this.isLoading = false;
        }
    }

    handleStatusChange(event) {
        this.selectedStatus = event.detail.value;
    }

    handleNotesChange(event) {
        this.resolutionNotes = event.detail.value;
    }

    get requiresResolutionNotes() {
        return (
            this.selectedStatus === 'Resolved' ||
            this.selectedStatus === 'Closed'
        );
    }

    async handleSave() {
        if (!this.selectedStatus) {
            return;
        }

        const notesField =
            this.template.querySelector('lightning-textarea');

        if (this.requiresResolutionNotes &&
            (!notesField || !notesField.value.trim())) {

            notesField?.reportValidity();
            return;
        }

        this.isSaving = true;

        try {
            await updateSupportRequest({
                requestId: this.recordId,
                newStatus: this.selectedStatus,
                resolutionNotes: this.resolutionNotes
            });

            this.dispatchEvent(
                new ShowToastEvent({
                    title: 'Success',
                    message: 'Support request updated successfully.',
                    variant: 'success'
                })
            );

            this.close('saved');

        } catch (error) {
            this.dispatchEvent(
                new ShowToastEvent({
                    title: 'Update Failed',
                    message: this.getErrorMessage(error),
                    variant: 'error'
                })
            );
        } finally {
            this.isSaving = false;
        }
    }

    handleCancel() {
        this.close('cancelled');
    }

    getErrorMessage(error) {
        return error?.body?.message ||
            error?.message ||
            'An unexpected error occurred.';
    }
}
