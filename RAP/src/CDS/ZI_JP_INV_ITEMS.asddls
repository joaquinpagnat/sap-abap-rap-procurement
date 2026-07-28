@AccessControl.authorizationCheck: #NOT_REQUIRED
@EndUserText.label: 'Interface View for PO Items'
define view entity ZI_JP_INV_ITEMS as select from zjp_inv_items
  association to parent ZI_JP_INVOICE as _Invoice on $projection.ParentUuid = _Invoice.InvoiceUuid
{
  key item_uuid             as ItemUuid,
      parent_uuid           as ParentUuid,
      item_position         as ItemPosition,
      material_id           as MaterialId,
      description           as Description,
      
      @Semantics.quantity.unitOfMeasure: 'UnitOfMeasure'
      quantity              as Quantity,
      unit_of_measure       as UnitOfMeasure,
      
      @Semantics.amount.currencyCode: 'CurrencyCode'
      price_per_unit        as PricePerUnit,
      
      @Semantics.amount.currencyCode: 'CurrencyCode'
      item_total_amount     as ItemTotalAmount,
      currency_code         as CurrencyCode,
      
      @Semantics.user.lastChangedBy: true
      last_changed_by       as LastChangedBy,
      @Semantics.systemDateTime.lastChangedAt: true
      last_changed_at       as LastChangedAt,
      @Semantics.systemDateTime.localInstanceLastChangedAt: true
      local_last_changed_at as LocalLastChangedAt,
      
      _Invoice
}
