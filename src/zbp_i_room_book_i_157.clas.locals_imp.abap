*CLASS lhc_BookingItm DEFINITION INHERITING FROM cl_abap_behavior_handler.
*  PRIVATE SECTION.
*
*    METHODS update FOR MODIFY
*      IMPORTING entities FOR UPDATE BookingItm.
*
*    METHODS delete FOR MODIFY
*      IMPORTING keys FOR DELETE BookingItm.
*
*    METHODS read FOR READ
*      IMPORTING keys FOR READ BookingItm RESULT result.
*
*    METHODS rba_Bookingheader FOR READ
*      IMPORTING keys_rba FOR READ BookingItm\_Bookingheader FULL result_requested RESULT result LINK association_links.
*
*ENDCLASS.
*
*CLASS lhc_BookingItm IMPLEMENTATION.
*
*  METHOD update.
*  ENDMETHOD.
*
*  METHOD delete.
*  ENDMETHOD.
*
*  METHOD read.
*  ENDMETHOD.
*
*  METHOD rba_Bookingheader.
*  ENDMETHOD.
*
*ENDCLASS.
*CLASS lhc_BookingItm DEFINITION INHERITING FROM cl_abap_behavior_handler.
*  PRIVATE SECTION.
*    METHODS update FOR MODIFY IMPORTING entities FOR UPDATE BookingItm.
*    METHODS delete FOR MODIFY IMPORTING keys FOR DELETE BookingItm.
*    METHODS read FOR READ IMPORTING keys FOR READ BookingItm RESULT result.
*ENDCLASS.
*
*CLASS lhc_BookingItm IMPLEMENTATION.
*  METHOD update.
*    DATA ls_itm TYPE zroom_book_i_157.
*    LOOP AT entities INTO DATA(ls_entities).
*      ls_itm = CORRESPONDING #( ls_entities ).
*      zcl_booking_utl_157=>get_instance( )->set_itm_value( EXPORTING im_itm = ls_itm IMPORTING ex_created = DATA(lv_c) ).
*      APPEND VALUE #( bookingid = ls_itm-booking_id itemnumber = ls_itm-item_number ) TO mapped-bookingitm.
*    ENDLOOP.
*  ENDMETHOD.
*
*  METHOD delete.
*    DATA ls_del TYPE zcl_booking_utl_157=>ty_book_itm.
*    LOOP AT keys INTO DATA(ls_key).
*      ls_del-booking_id = ls_key-BookingId.
*      ls_del-item_number = ls_key-ItemNumber.
*      zcl_booking_utl_157=>get_instance( )->set_itm_deletion( ls_del ).
*    ENDLOOP.
*  ENDMETHOD.
*
*  METHOD read.
*    DATA ls_result LIKE LINE OF result.
*    LOOP AT keys INTO DATA(ls_key).
*      SELECT SINGLE FROM zroom_book_i_157 FIELDS * WHERE booking_id = @ls_key-BookingId AND item_number = @ls_key-ItemNumber INTO @DATA(ls_db).
*      IF sy-subrc = 0.
*        ls_result = CORRESPONDING #( ls_db ).
*        ls_result-%tky = ls_key-%tky.
*        APPEND ls_result TO result.
*      ENDIF.
*    ENDLOOP.
*  ENDMETHOD.
*ENDCLASS.
*CLASS lhc_BookingItm DEFINITION INHERITING FROM cl_abap_behavior_handler.
*  PRIVATE SECTION.
*    METHODS update FOR MODIFY IMPORTING entities FOR UPDATE BookingItm.
*    METHODS delete FOR MODIFY IMPORTING keys FOR DELETE BookingItm.
*    METHODS read FOR READ IMPORTING keys FOR READ BookingItm RESULT result.
*ENDCLASS.
*
*CLASS lhc_BookingItm IMPLEMENTATION.
*  METHOD update.
*    DATA ls_itm TYPE zroom_book_i_157.
*    LOOP AT entities INTO DATA(ls_entities).
*      ls_itm = CORRESPONDING #( ls_entities ).
*      zcl_booking_utl_157=>get_instance( )->set_itm_value( EXPORTING im_itm = ls_itm IMPORTING ex_created = DATA(lv_c) ).
*      APPEND VALUE #( bookingid = ls_itm-booking_id itemnumber = ls_itm-item_number ) TO mapped-bookingitm.
*    ENDLOOP.
*  ENDMETHOD.
*
*  METHOD delete.
*    DATA ls_del TYPE zcl_booking_utl_157=>ty_book_itm.
*    LOOP AT keys INTO DATA(ls_key).
*      ls_del-booking_id = ls_key-BookingId.
*      ls_del-item_number = ls_key-ItemNumber.
*      zcl_booking_utl_157=>get_instance( )->set_itm_deletion( ls_del ).
*    ENDLOOP.
*  ENDMETHOD.
*
*  METHOD read.
*    DATA ls_result LIKE LINE OF result.
*    LOOP AT keys INTO DATA(ls_key).
*      SELECT SINGLE FROM zroom_book_i_157 FIELDS * WHERE booking_id = @ls_key-BookingId AND item_number = @ls_key-ItemNumber INTO @DATA(ls_db).
*      IF sy-subrc = 0.
*        ls_result = CORRESPONDING #( ls_db ).
*        ls_result-%tky = ls_key-%tky.
*        APPEND ls_result TO result.
*      ENDIF.
*    ENDLOOP.
*  ENDMETHOD.
*ENDCLASS.
CLASS lhc_BookingItm DEFINITION INHERITING FROM cl_abap_behavior_handler.
  PRIVATE SECTION.
    METHODS update FOR MODIFY IMPORTING entities FOR UPDATE BookingItm.
    METHODS delete FOR MODIFY IMPORTING keys FOR DELETE BookingItm.
    METHODS read FOR READ IMPORTING keys FOR READ BookingItm RESULT result.
ENDCLASS.

CLASS lhc_BookingItm IMPLEMENTATION.

  METHOD update.
    DATA ls_itm TYPE zroom_book_i_157.

    LOOP AT entities INTO DATA(ls_entities).
      " 1. Read existing DB record so we don't overwrite data with blanks
      SELECT SINGLE * FROM zroom_book_i_157
        WHERE booking_id = @ls_entities-BookingId
          AND item_number = @ls_entities-ItemNumber
        INTO @ls_itm.

      " 2. Explicitly map and update ONLY the fields the user changed
      IF ls_entities-%control-EquipmentType = if_abap_behv=>mk-on.
        ls_itm-equipment_type = ls_entities-EquipmentType.
      ENDIF.

      IF ls_entities-%control-Quantity = if_abap_behv=>mk-on.
        ls_itm-quantity = ls_entities-Quantity.
      ENDIF.

      " 3. Send the updated record to the Utility Buffer Class
      zcl_booking_utl_157=>get_instance( )->set_itm_value(
        EXPORTING im_itm = ls_itm
        IMPORTING ex_created = DATA(lv_c) ).

    ENDLOOP.
  ENDMETHOD.

  METHOD delete.
    DATA ls_del TYPE zcl_booking_utl_157=>ty_book_itm.
    LOOP AT keys INTO DATA(ls_key).
      " Explicitly map keys for deletion
      ls_del-booking_id = ls_key-BookingId.
      ls_del-item_number = ls_key-ItemNumber.

      zcl_booking_utl_157=>get_instance( )->set_itm_deletion( ls_del ).
    ENDLOOP.
  ENDMETHOD.

  METHOD read.
    DATA ls_result LIKE LINE OF result.
    LOOP AT keys INTO DATA(ls_key).
      SELECT SINGLE FROM zroom_book_i_157
        FIELDS * WHERE booking_id = @ls_key-BookingId
          AND item_number = @ls_key-ItemNumber
        INTO @DATA(ls_db).

      IF sy-subrc = 0.
        " --- CRITICAL FIX: Ensure Fiori can read the database fields ---
        ls_result-BookingId     = ls_db-booking_id.
        ls_result-ItemNumber    = ls_db-item_number.
        ls_result-EquipmentType = ls_db-equipment_type.
        ls_result-Quantity      = ls_db-quantity.

        ls_result-%tky = ls_key-%tky.
        APPEND ls_result TO result.
      ENDIF.
    ENDLOOP.
  ENDMETHOD.

ENDCLASS.
