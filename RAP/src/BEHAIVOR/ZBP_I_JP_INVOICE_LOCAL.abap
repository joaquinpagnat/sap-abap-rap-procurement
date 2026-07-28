CLASS lhc_invoice DEFINITION INHERITING FROM cl_abap_behavior_handler.

  PRIVATE SECTION.

    METHODS get_global_authorizations FOR GLOBAL AUTHORIZATION
      IMPORTING REQUEST requested_authorizations FOR Invoice RESULT result.
    METHODS validateTotalAmount FOR VALIDATE ON SAVE
      IMPORTING keys FOR Invoice~validateTotalAmount.

ENDCLASS.

CLASS lhc_invoice IMPLEMENTATION.

  METHOD get_global_authorizations.
  ENDMETHOD.

 METHOD validateTotalAmount.
  READ ENTITIES OF zi_jp_invoice IN LOCAL MODE
    ENTITY Invoice
    FIELDS ( TotalAmount PoNumber )
    WITH CORRESPONDING #( keys )
    RESULT DATA(lt_invoices).

  LOOP AT lt_invoices INTO DATA(ls_invoice).
    IF ls_invoice-TotalAmount <= 0.
      APPEND VALUE #( %tky = ls_invoice-%tky ) TO failed-invoice.
      APPEND VALUE #( %tky = ls_invoice-%tky
                      %msg = new_message_with_text( severity = if_abap_behv_message=>severity-error
                                                    text     = 'El monto total debe ser mayor a cero' )
                      %element-TotalAmount = if_abap_behv=>mk-on ) TO reported-invoice.
    ENDIF.
  ENDLOOP.
ENDMETHOD.

ENDCLASS.

