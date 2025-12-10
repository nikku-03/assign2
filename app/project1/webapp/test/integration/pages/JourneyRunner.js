sap.ui.define([
    "sap/fe/test/JourneyRunner",
	"project1/test/integration/pages/equipmentList",
	"project1/test/integration/pages/equipmentObjectPage"
], function (JourneyRunner, equipmentList, equipmentObjectPage) {
    'use strict';

    var runner = new JourneyRunner({
        launchUrl: sap.ui.require.toUrl('project1') + '/test/flp.html#app-preview',
        pages: {
			onTheequipmentList: equipmentList,
			onTheequipmentObjectPage: equipmentObjectPage
        },
        async: true
    });

    return runner;
});

