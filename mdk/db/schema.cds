namespace pawsitive;

entity Customers {

    key ID      : String(15);
    name        : String(100);
    phone       : String(15);
    email       : String(100);
    address     : String(200);

    pets        : Composition of many Pets
                  on pets.owner = $self;
}

entity Pets {

    key ID      : String(15);
    name        : String(50);
    breed       : String(50);
    age         : String(5);
    gender      : String(10);
    weight      : String(5);

    owner        : Association to Customers;

    appointments : Composition of many Appointments
                   on appointments.pet = $self;
}

entity Appointments {

    key ID      : String(15);
    date        : String(15);
    time        : String(15);
    reason      : String(100);
    status      : String(20);

    pet         : Association to Pets;
}