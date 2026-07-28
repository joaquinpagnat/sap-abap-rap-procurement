@AccessControl.authorizationCheck: #NOT_REQUIRED
@EndUserText.label: 'Interface View for PO Header'
define root view entity ZI_JP_INVOICE as select from zjp_po_header
  composition [0..*] of ZI_JP_INV_ITEMS as _Items
  association [0..1] to ZI_JP_SUPPLIER  as _Supplier on $projection.SupplierId = _Supplier.SupplierId
{
  key invoice_uuid          as InvoiceUuid,
      po_number             as PoNumber,
      supplier_id           as SupplierId,
      order_date            as OrderDate,
      delivery_date         as DeliveryDate,
      status                as Status,
      
      @Semantics.amount.currencyCode: 'CurrencyCode'
      total_amount          as TotalAmount,
      currency_code         as CurrencyCode,
      
      @Semantics.user.createdBy: true
      created_by            as CreatedBy,
      @Semantics.systemDateTime.createdAt: true
      created_at            as CreatedAt,
      @Semantics.user.lastChangedBy: true
      last_changed_by       as LastChangedBy,
      @Semantics.systemDateTime.lastChangedAt: true
      last_changed_at       as LastChangedAt,
      @Semantics.systemDateTime.localInstanceLastChangedAt: true
      local_last_changed_at as LocalLastChangedAt,
      
      _Items,
      _Supplier
}
