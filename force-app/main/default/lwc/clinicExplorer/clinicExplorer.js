
import { LightningElement } from 'lwc';
import searchClinics from '@salesforce/apex/ClinicDirectory.search';
import loadProducts from '@salesforce/apex/ClinicDirectory.products';

export default class ClinicExplorer extends LightningElement {

    keyword = '';
    selected = '';
    clinics = [];
    items = [];
    error = '';
    busy = false;

  columns = [
    { label: 'Médicament', fieldName: 'Drug_Name__c' },
    {
        label: 'Stock',
        fieldName: 'Quantity_In_Stock__c',
        type: 'number',
        cellAttributes: { alignment: 'left' }
    },
    {
        label: 'Coût',
        fieldName: 'Drug_Cost__c',
        type: 'currency',
        cellAttributes: { alignment: 'left' }
    },
    { label: 'Dosage', fieldName: 'Dosage__c' }
];

    get options() {
        return this.clinics.map(c => ({
            label: c.Clinic_Name__c,
            value: c.Id
        }));
    }

    get total() {
        return this.clinics.find(
            c => c.Id === this.selected
        )?.Product_Count__c ?? 0;
    }

    get resultCount() {
        return this.clinics.length;
    }

    connectedCallback() {
        this.search();
    }

    changeKeyword(event) {
        this.keyword = event.target.value;
    }

    async search() {
        this.busy = true;
        this.error = '';
        this.selected = '';
        this.items = [];

        try {
            this.clinics = await searchClinics({
                keyword: this.keyword.trim()
            });

            if (this.clinics.length === 0) {
                this.error = 'Aucune clinique trouvée.';
            } else if (this.clinics.length === 1) {
                this.selected = this.clinics[0].Id;

                this.items = await loadProducts({
                    clinicId: this.selected
                });
            }
        } catch (e) {
            this.error = e.body?.message || e.message;
        } finally {
            this.busy = false;
        }
    }

    async selectClinic(event) {
        this.selected = event.detail.value;
        this.busy = true;
        this.error = '';
        this.items = [];

        try {
            this.items = await loadProducts({
                clinicId: this.selected
            });
        } catch (e) {
            this.error = e.body?.message || e.message;
        } finally {
            this.busy = false;
        }
    }
}
