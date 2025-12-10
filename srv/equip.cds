using demo from '../db/schema';
service equip {
    entity equipment as projection on demo.equipment;

    @UI.HeaderInfo: {
        TypeName: 'MAINTENANCE ORDER',
        TypeNamePlural: 'MAINTENANCE ORDER',
        Title: {Value: MOID },
        Description: { Value: eq.description}
    }

    @UI.LineItem: [
        { Value: MOID, Label: 'Maintenance Order ID'},
        { Value: EquipID, Label: 'Equipment ID'},
        { Value: Priority, Label: 'Priority'},
        { Value: StartDate, Label: 'Start Date'},
        { Value: EndDate, Label:'End Date'},
        { Value: Status, Label: 'STATUS'},
        { Value: cost, Label: 'COST'}
    ]
    
    @UI.Identification: [
        { Value: MOID, Label: 'Maintenance Order ID'},
        { Value: EquipID, Label: 'Equipment ID'},
        { Value: Priority, Label: 'Priority'},
        { Value: StartDate, Label: 'Start Date'},
        { Value: EndDate, Label:'End Date'},
        { Value: Status, Label: 'STATUS'},
        { Value: cost, Label: 'COST'},

        { Value: EquipID, Label:'EQUIPMENT ID' },
        { Value: eq.description, Label: 'DESCRIPTION'},
        { Value: eq.Plant, Label: 'PLANT'},
        { Value: eq.Status, Label: 'STATUS'}
    ]

    @UI.Facets: [
    { $Type: 'UI.ReferenceFacet', Label: 'General', Target: '@UI.Identification' }
  ]


  @UI.SelectionFields: [ MOID, EquipID, Priority,Status, cost]
    entity MaintenanceOrder as projection on demo.MaintenanceOrder;




}

