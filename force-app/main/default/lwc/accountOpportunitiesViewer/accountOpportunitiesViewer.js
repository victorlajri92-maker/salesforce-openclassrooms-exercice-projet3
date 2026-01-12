import { LightningElement, api, wire, track } from 'lwc';
import { refreshApex } from '@salesforce/apex';
import getOpportunities from '@salesforce/apex/AccountOpportunitiesController.getOpportunities';

export default class AccountOpportunitiesViewer extends LightningElement {
    @api recordId;
    @track opportunities;
    error;
    wiredOpportunitiesResult;

    columns = [
        { label: 'Nom Opportunité', fieldName: 'Name', type: 'text' },
        { label: 'Montant', fieldName: 'Amount', type: 'currency' },
        { label: 'Date de Clôture', fieldName: 'CloseDate', type: 'date' },
        { label: 'Phase', fieldName: 'StageName', type: 'text' }
    ];

    @wire(getOpportunities, { accountId: '$recordId' })
    wiredOpportunities(result) {
        this.wiredOpportunitiesResult = result;
        const { data, error } = result;

        if (data) {
            this.opportunities = [...data]; // clone pour forcer le refresh
            this.error = undefined;
        } else if (error) {
            this.error = error;
            this.opportunities = undefined;
        }
    }

    get noOpportunities() {
        return this.opportunities && this.opportunities.length === 0;
    }

    async handleRafraichir() {
        try {
            await refreshApex(this.wiredOpportunitiesResult);
        } catch (err) {
            console.error('Erreur lors du rafraîchissement', err);
        }
    }
}
