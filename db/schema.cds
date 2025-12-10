namespace demo;
entity equipment{
    key EquipID : Integer;
    description : String;
    Plant :  String;
    Status : String;
}

entity MaintenanceOrder{
    key MOID : Integer;
    EquipID : Integer;
    Priority : String;
    StartDate : Date;
    EndDate : Date;
    Status : String;
    cost : Integer;

    eq : Association to equipment on eq.EquipID = EquipID;
}