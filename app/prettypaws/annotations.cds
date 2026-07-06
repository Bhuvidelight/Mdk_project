using PawsitiveService as service from '../../srv/service';
annotate service.Customers with @(
    UI.FieldGroup #GeneratedGroup : {
        $Type : 'UI.FieldGroupType',
        Data : [
            {
                $Type : 'UI.DataField',
                Label : 'name',
                Value : name,
            },
            {
                $Type : 'UI.DataField',
                Label : 'phone',
                Value : phone,
            },
            {
                $Type : 'UI.DataField',
                Label : 'email',
                Value : email,
            },
            {
                $Type : 'UI.DataField',
                Label : 'address',
                Value : address,
            },
        ],
    },
    UI.Facets : [
        {
            $Type : 'UI.ReferenceFacet',
            ID : 'GeneratedFacet1',
            Label : 'General Information',
            Target : '@UI.FieldGroup#GeneratedGroup',
        },
        {
            $Type : 'UI.ReferenceFacet',
            Label : 'Pets',
            ID : 'Pets',
            Target : 'pets/@UI.LineItem#Pets',
        },
    ],
    UI.LineItem : [
        {
            $Type : 'UI.DataField',
            Label : 'name',
            Value : name,
        },
        {
            $Type : 'UI.DataField',
            Label : 'phone',
            Value : phone,
        },
        {
            $Type : 'UI.DataField',
            Label : 'email',
            Value : email,
        },
        {
            $Type : 'UI.DataField',
            Label : 'address',
            Value : address,
        },
    ],
);

annotate service.Pets with @(
    UI.LineItem #Pets : [
        {
            $Type : 'UI.DataField',
            Value : age,
            Label : 'age',
        },
        {
            $Type : 'UI.DataField',
            Value : breed,
            Label : 'breed',
        },
        {
            $Type : 'UI.DataField',
            Value : gender,
            Label : 'gender',
        },
        {
            $Type : 'UI.DataField',
            Value : ID,
            Label : 'ID',
        },
        {
            $Type : 'UI.DataField',
            Value : name,
            Label : 'name',
        },
        {
            $Type : 'UI.DataField',
            Value : owner_ID,
            Label : 'owner_ID',
        },
        {
            $Type : 'UI.DataField',
            Value : weight,
            Label : 'weight',
        },
    ],
    UI.Facets : [
        {
            $Type : 'UI.ReferenceFacet',
            Label : 'Appointmetns',
            ID : 'Appointmetns',
            Target : 'appointments/@UI.LineItem#Appointmetns',
        },
    ],
);

annotate service.Appointments with @(
    UI.LineItem #Appointmetns : [
        {
            $Type : 'UI.DataField',
            Value : date,
            Label : 'date',
        },
        {
            $Type : 'UI.DataField',
            Value : ID,
            Label : 'ID',
        },
        {
            $Type : 'UI.DataField',
            Value : pet_ID,
            Label : 'pet_ID',
        },
        {
            $Type : 'UI.DataField',
            Value : reason,
            Label : 'reason',
        },
        {
            $Type : 'UI.DataField',
            Value : status,
            Label : 'status',
        },
        {
            $Type : 'UI.DataField',
            Value : time,
            Label : 'time',
        },
    ]
);

