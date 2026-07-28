@EndUserText.label: 'Projection View for PO Header'
@AccessControl.authorizationCheck: #NOT_REQUIRED
@Search.searchable: true
@Metadata.allowExtensions: true
define root view entity ZC_JP_INVOICEE 
  provider contract transactional_query
  as projection on ZI_JP_INVOICE
{
  key InvoiceUuid,
  
  @Search.defaultSearchElement: true
  PoNumber,
  
  @Consumption.valueHelpDefinition: [{ entity: { name: 'ZI_JP_SUPPLIER', element: 'SupplierId' } }]
  SupplierId,
  
  OrderDate,
  DeliveryDate,
  Status,
  TotalAmount,
  CurrencyCode,
  
  CreatedBy,
  CreatedAt,
  LastChangedBy,
  LastChangedAt,
  LocalLastChangedAt,
  
  _Items : redirected to composition child ZC_JP_INV_ITEMS,
  _Supplier
}
