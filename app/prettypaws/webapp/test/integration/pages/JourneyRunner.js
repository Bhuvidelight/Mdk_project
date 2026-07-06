sap.ui.define([
    "sap/fe/test/JourneyRunner",
	"prettypaws/test/integration/pages/CustomersList",
	"prettypaws/test/integration/pages/CustomersObjectPage",
	"prettypaws/test/integration/pages/PetsObjectPage"
], function (JourneyRunner, CustomersList, CustomersObjectPage, PetsObjectPage) {
    'use strict';

    var runner = new JourneyRunner({
        launchUrl: sap.ui.require.toUrl('prettypaws') + '/test/flp.html#app-preview',
        pages: {
			onTheCustomersList: CustomersList,
			onTheCustomersObjectPage: CustomersObjectPage,
			onThePetsObjectPage: PetsObjectPage
        },
        async: true
    });

    return runner;
});

