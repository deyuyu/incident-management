namespace app.fashion_shop_j;

using { Currency } from '@sap/cds/common';

type flag : String(1);
entity Sections{
    key  id : UUID @(title : 'Section ID');
    name : String(16) @(title : 'Section Name');
    description : String(64) @(title : 'Section Description');
    //Fashion_Types : Association to many Fashion_Types on Fashion_Types.section = $self;
}
entity Fashion_Types {
    key id : UUID @(title : 'Type ID');
    section : Association to Sections @(title : 'Section ID');
    typename : String(16) @(title : 'Type Name');
    description : String(64) @(title : 'Type Description ');
    //Fashion_Items : Association to many Fashion_Items on Fashion_Items.fashion_type = $self;
}
entity Fashion_Items{
    key id : UUID @(title : 'Item ID');
    fashion_type : Association to Fashion_Types @(title : 'Type ID');
    itemname : String(16) @(title : 'Item Name');
    brand : String(16) @(title : 'Item Brand');
    size : String(8) @(title : 'Item Size');
    material : String(10) @(title : 'Item Material');
    price : String(10) @(title : 'Item Price');
    currency : Currency @(title : 'Item Price Currency');
    isavailable : flag @(title : 'Is Item Available?');
}

// View creation for fashion shop

view YC_Fashion_Shop as select from Fashion_Items as fItem
{
    fItem.fashion_type.section.id as sectionID,
    fItem.fashion_type.section.name as sectionName,
    fItem.fashion_type.section.description as sectionDescription,

    // fItem.fashion_type.id as fashionTypeID,
    // fItem.fashion_type.typename as fashionTypeName,
    // fItem.fashion_type.description as fashionTypeDescription,
    fItem.fashion_type as fashionType,

    fItem.id as fashionItemID,
    fItem.itemname as fashionItemName,
    fItem.brand as fashionItemBrand,
    fItem.size as fashionItemSize,
    fItem.material as fashionItemMaterial,
    fItem.price as fashionItemPrice,
    fItem.currency as fashionItemCurrency,
    concat( fItem.brand, concat(' ', fItem.itemname) ) as itemDetails : String(32),
    case 
        when fItem.price >= 500 then 'Premium'
        when fItem.price >= 100 and fItem.price > 500 then 'Mid-Range'
        else 'Low-Range'
        end as priceRange : String(10)
} where fItem.isavailable = 'X';

view YC_FashionType as select from Fashion_Types as fType{
    fType.id as fashionTypeID,
    fType.typename as fashionTypeName,
    fType.section.name as sectionName
};