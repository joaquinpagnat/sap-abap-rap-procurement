@EndUserText.label: 'Projection View for PO Items'
@AccessControl.authorizationCheck: #NOT_REQUIRED
@Search.searchable: true
@Metadata.allowExtensions: true
define view entity ZC_JP_INV_ITEMS 
  as projection on ZI_JP_INV_ITEMS
{
  key ItemUuid,
  ParentUuid,
  ItemPosition,
  
  @Search.defaultSearchElement: true
  MaterialId,
  
  Description,
  Quantity,
  UnitOfMeasure,
  PricePerUnit,
  ItemTotalAmount,
  CurrencyCode,
  
  LastChangedBy,
  LastChangedAt,
  LocalLastChangedAt,

  _Invoice : redirected to parent ZC_JP_INVOICEE
}
