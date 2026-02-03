using app.fashion_shop_j from '../db/fashion_shop_j';

service Fashion_Shop_Service {
    entity Sections        as projection on fashion_shop_j.Sections;

    @cds.redirection.target: true
    entity Fashion_Types   as projection on fashion_shop_j.Fashion_Types;

    entity Fashion_Items   as projection on fashion_shop_j.Fashion_Items;

    entity Srv_FashionShop as projection on fashion_shop_j.YC_Fashion_Shop;
    entity F4_FashionType  as projection on fashion_shop_j.YC_FashionType;

// entity Srv_test as projection on fashion_shop_j.testview;
// entity Srv_fin as projection on fashion_shop_j.finalview;
}

@odata.draft.enabled

annotate fashion_shop_j.Fashion_Items with @(UI: {
    CreateHidden           : false,
    UpdateHidden           : false,
    DeleteHidden           : false,
    HeaderInfo             : {
        $Type         : 'UI.HeaderInfoType',
        TypeName      : 'Online Fashion Shop',
        TypeNamePlural: 'Online Fashion Shop',
        Title         : {Value: itemname},
        Description   : {Value: 'Online Fashion Shop'}
    },
    SelectionFields        : [
        fashion_type_id,
        itemname,
        brand,
        size,
        price
    ],
    LineItem               : [
        {Value: fashion_type.section.name},
        {Value: fashion_type.typename},
        {
            Value: itemname,
            Label: 'Fashion Type'
        },
        {Value: brand},
        {Value: size},
        {Value: price},
        {Value: currency_code},
    ],
    Facets                 : [
        {
            $Type : 'UI.CollectionFacet',
            ID    : '1',
            Label : 'Fashion Type and Section',
            Facets: [{
                $Type : 'UI.ReferenceFacet',
                Target: '@UI.FieldGroup#TypeSection'
            }]
        },
        {
            $Type : 'UI.CollectionFacet',
            ID    : '2',
            Label : 'Fashion Item',
            Facets: [{
                $Type : 'UI.ReferenceFacet',
                Target: '@UI.FieldGroup#FItem'
            }]
        },
    ],
    FieldGroup #TypeSection: {Data: [
        {Value: fashion_type_id},
        {
            Value                  : fashion_type.typename,
            ![@Common.FieldControl]: #ReadOnly
        },
        {
            Value                  : fashion_type.description,
            ![@Common.FieldControl]: #ReadOnly
        },
        {
            Value                  : fashion_type.section.id,
            ![@Common.FieldControl]: #ReadOnly
        },
        {
            Value                  : fashion_type.section.name,
            ![@Common.FieldControl]: #ReadOnly
        },
    ],
    //$Type : 'UI.FieldGroupType'
    },
    FieldGroup #FItem      : {Data: [
        {Value: id},
        {Value: itemname},
        {Value: brand},
        {Value: material},
        {Value: size},
        {Value: price},
        {Value: currency_code},
        {Value: isavailable},
    ],
    //$Type : 'UI.FieldGroupType'
    },
});

annotate Fashion_Shop_Service.Fashion_Items with {
    fashion_type @(
        title         : 'Fashion Type',
        sap.value.list: 'fixed-values',
        Common        : {
            ValueListWithFixedValues,
            ValueList: {
                //$Type : 'Common.ValueListType',
                CollectionPath: 'F4_FashionType',
                Parameters    : [
                    {
                        $Type            : 'Common.ValueListParameterInOut',
                        ValueListProperty: 'fashionTypeID',
                        LocalDataProperty: fashion_type_id
                    },
                    {
                        $Type            : 'Common.ValueListParameterDisplayOnly',
                        ValueListProperty: 'sectionName',
                    },
                    {
                        $Type            : 'Common.ValueListParameterDisplayOnly',
                        ValueListProperty: 'fashionTypeName',
                    },
                ]
            }
        }
    )
};
