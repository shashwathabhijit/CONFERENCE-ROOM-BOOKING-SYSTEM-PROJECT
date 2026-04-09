*CLASS lhc_BookingHdr DEFINITION INHERITING FROM cl_abap_behavior_handler.
*  PRIVATE SECTION.
*
*    METHODS get_instance_authorizations FOR INSTANCE AUTHORIZATION
*      IMPORTING keys REQUEST requested_authorizations FOR BookingHdr RESULT result.
*
*    METHODS get_global_authorizations FOR GLOBAL AUTHORIZATION
*      IMPORTING REQUEST requested_authorizations FOR BookingHdr RESULT result.
*
*    METHODS create FOR MODIFY
*      IMPORTING entities FOR CREATE BookingHdr.
*
*    METHODS update FOR MODIFY
*      IMPORTING entities FOR UPDATE BookingHdr.
*
*    METHODS delete FOR MODIFY
*      IMPORTING keys FOR DELETE BookingHdr.
*
*    METHODS read FOR READ
*      IMPORTING keys FOR READ BookingHdr RESULT result.
*
*    METHODS lock FOR LOCK
*      IMPORTING keys FOR LOCK BookingHdr.
*
*    METHODS rba_Bookingitem FOR READ
*      IMPORTING keys_rba FOR READ BookingHdr\_Bookingitem FULL result_requested RESULT result LINK association_links.
*
*    METHODS cba_Bookingitem FOR MODIFY
*      IMPORTING entities_cba FOR CREATE BookingHdr\_Bookingitem.
*
*ENDCLASS.
*
*CLASS lhc_BookingHdr IMPLEMENTATION.
*
*  METHOD get_instance_authorizations.
*  ENDMETHOD.
*
*  METHOD get_global_authorizations.
*  ENDMETHOD.
*
*  METHOD create.
*  ENDMETHOD.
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
*  METHOD lock.
*  ENDMETHOD.
*
*  METHOD rba_Bookingitem.
*  ENDMETHOD.
*
*  METHOD cba_Bookingitem.
*  ENDMETHOD.
*
*ENDCLASS.
*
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
*
*CLASS lsc_ZI_ROOM_BOOK_H_157 DEFINITION INHERITING FROM cl_abap_behavior_saver.
*  PROTECTED SECTION.
*
*    METHODS finalize REDEFINITION.
*
*    METHODS check_before_save REDEFINITION.
*
*    METHODS save REDEFINITION.
*
*    METHODS cleanup REDEFINITION.
*
*    METHODS cleanup_finalize REDEFINITION.
*
*ENDCLASS.
*
*CLASS lsc_ZI_ROOM_BOOK_H_157 IMPLEMENTATION.
*
*  METHOD finalize.
*  ENDMETHOD.
*
*  METHOD check_before_save.
*  ENDMETHOD.
*
*  METHOD save.
*  ENDMETHOD.
*
*  METHOD cleanup.
*  ENDMETHOD.
*
*  METHOD cleanup_finalize.
*  ENDMETHOD.
*
*ENDCLASS.
*CLASS lhc_BookingHdr DEFINITION INHERITING FROM cl_abap_behavior_handler.
*  PRIVATE SECTION.
*    METHODS create FOR MODIFY IMPORTING entities FOR CREATE BookingHdr.
*    METHODS update FOR MODIFY IMPORTING entities FOR UPDATE BookingHdr.
*    METHODS delete FOR MODIFY IMPORTING keys FOR DELETE BookingHdr.
*    METHODS read FOR READ IMPORTING keys FOR READ BookingHdr RESULT result.
*    METHODS cba_BookingItem FOR MODIFY IMPORTING entities_cba FOR CREATE BookingHdr\_BookingItem.
*ENDCLASS.
*
*CLASS lhc_BookingHdr IMPLEMENTATION.
*  METHOD create.
*    DATA ls_hdr TYPE zroom_book_h_157.
*    LOOP AT entities INTO DATA(ls_entities).
*      ls_hdr = CORRESPONDING #( ls_entities ).
*      zcl_booking_utl_157=>get_instance( )->set_hdr_value( EXPORTING im_hdr = ls_hdr IMPORTING ex_created = DATA(lv_c) ).
*      APPEND VALUE #( %cid = ls_entities-%cid bookingid = ls_hdr-booking_id ) TO mapped-bookinghdr.
*    ENDLOOP.
*  ENDMETHOD.
*
*  METHOD update.
*    DATA ls_hdr TYPE zroom_book_h_157.
*    LOOP AT entities INTO DATA(ls_entities).
*      ls_hdr = CORRESPONDING #( ls_entities ).
*      zcl_booking_utl_157=>get_instance( )->set_hdr_value( EXPORTING im_hdr = ls_hdr IMPORTING ex_created = DATA(lv_c) ).
*      APPEND VALUE #( bookingid = ls_hdr-booking_id ) TO mapped-bookinghdr.
*    ENDLOOP.
*  ENDMETHOD.
*
*  METHOD delete.
*    DATA ls_del TYPE zcl_booking_utl_157=>ty_book_hdr.
*    LOOP AT keys INTO DATA(ls_key).
*      ls_del-booking_id = ls_key-BookingId.
*      zcl_booking_utl_157=>get_instance( )->set_hdr_deletion( ls_del ).
*    ENDLOOP.
*  ENDMETHOD.
*
*  METHOD read.
*    DATA ls_result LIKE LINE OF result.
*    LOOP AT keys INTO DATA(ls_key).
*      SELECT SINGLE FROM zroom_book_h_157 FIELDS * WHERE booking_id = @ls_key-BookingId INTO @DATA(ls_db).
*      IF sy-subrc = 0.
*        ls_result = CORRESPONDING #( ls_db ).
*        ls_result-%tky = ls_key-%tky.
*        APPEND ls_result TO result.
*      ENDIF.
*    ENDLOOP.
*  ENDMETHOD.
*
*  METHOD cba_BookingItem.
*  ENDMETHOD.
*ENDCLASS.
*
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
CLASS lhc_BookingHdr DEFINITION INHERITING FROM cl_abap_behavior_handler.
  PRIVATE SECTION.
    METHODS get_instance_authorizations FOR INSTANCE AUTHORIZATION
      IMPORTING keys REQUEST requested_authorizations FOR BookingHdr RESULT result.
    METHODS get_global_authorizations FOR GLOBAL AUTHORIZATION
      IMPORTING REQUEST requested_authorizations FOR BookingHdr RESULT result.

    METHODS create FOR MODIFY IMPORTING entities FOR CREATE BookingHdr.
    METHODS update FOR MODIFY IMPORTING entities FOR UPDATE BookingHdr.
    METHODS delete FOR MODIFY IMPORTING keys FOR DELETE BookingHdr.
    METHODS read FOR READ IMPORTING keys FOR READ BookingHdr RESULT result.

    METHODS lock FOR LOCK IMPORTING keys FOR LOCK BookingHdr.

    METHODS cba_BookingItem FOR MODIFY IMPORTING entities_cba FOR CREATE BookingHdr\_BookingItem.
ENDCLASS.

CLASS lhc_BookingHdr IMPLEMENTATION.
  METHOD get_instance_authorizations.
  ENDMETHOD.

  METHOD get_global_authorizations.
    IF requested_authorizations-%create = if_abap_behv=>mk-on.
      result-%create = if_abap_behv=>auth-allowed.
    ENDIF.
  ENDMETHOD.

  METHOD lock.
  ENDMETHOD.

  METHOD create.
    DATA ls_hdr TYPE zroom_book_h_157.
    LOOP AT entities INTO DATA(ls_entities).
      ls_hdr = CORRESPONDING #( ls_entities ).

      " --- CRITICAL FIX: Explicitly map fields to prevent data loss ---
      ls_hdr-booking_id   = ls_entities-BookingId.
      ls_hdr-room_id      = ls_entities-RoomId.
      ls_hdr-booking_date = ls_entities-BookingDate.
      ls_hdr-start_time   = ls_entities-StartTime.
      ls_hdr-end_time     = ls_entities-EndTime.

      zcl_booking_utl_157=>get_instance( )->set_hdr_value( EXPORTING im_hdr = ls_hdr IMPORTING ex_created = DATA(lv_c) ).
      APPEND VALUE #( %cid = ls_entities-%cid bookingid = ls_hdr-booking_id ) TO mapped-bookinghdr.
    ENDLOOP.
  ENDMETHOD.

  METHOD update.
    DATA ls_hdr TYPE zroom_book_h_157.

    LOOP AT entities INTO DATA(ls_entities).
      " 1. Read the existing record from the database so we don't lose old data
      SELECT SINGLE * FROM zroom_book_h_157
        WHERE booking_id = @ls_entities-BookingId
        INTO @ls_hdr.

      " 2. Only update the exact fields that the user modified in Fiori
      IF ls_entities-%control-RoomId = if_abap_behv=>mk-on.
        ls_hdr-room_id = ls_entities-RoomId.
      ENDIF.

      IF ls_entities-%control-Purpose = if_abap_behv=>mk-on.
        ls_hdr-purpose = ls_entities-Purpose.
      ENDIF.

      IF ls_entities-%control-BookingDate = if_abap_behv=>mk-on.
        ls_hdr-booking_date = ls_entities-BookingDate.
      ENDIF.

      IF ls_entities-%control-StartTime = if_abap_behv=>mk-on.
        ls_hdr-start_time = ls_entities-StartTime.
      ENDIF.

      IF ls_entities-%control-EndTime = if_abap_behv=>mk-on.
        ls_hdr-end_time = ls_entities-EndTime.
      ENDIF.

      " 3. Send the properly merged data to the buffer class
      zcl_booking_utl_157=>get_instance( )->set_hdr_value(
        EXPORTING im_hdr = ls_hdr
        IMPORTING ex_created = DATA(lv_c) ).

      " CRITICAL FIX: We completely REMOVED the 'APPEND TO mapped' line here.
      " Never map keys during an UPDATE operation!
    ENDLOOP.
  ENDMETHOD.

  METHOD delete.
    DATA ls_del TYPE zcl_booking_utl_157=>ty_book_hdr.
    LOOP AT keys INTO DATA(ls_key).
      ls_del-booking_id = ls_key-BookingId.
      zcl_booking_utl_157=>get_instance( )->set_hdr_deletion( ls_del ).
    ENDLOOP.
  ENDMETHOD.

  METHOD read.
    DATA ls_result LIKE LINE OF result.
    LOOP AT keys INTO DATA(ls_key).
      SELECT SINGLE FROM zroom_book_h_157 FIELDS * WHERE booking_id = @ls_key-BookingId INTO @DATA(ls_db).
      IF sy-subrc = 0.
        ls_result = CORRESPONDING #( ls_db ).

        " --- CRITICAL FIX: Ensure the UI can read the fields back ---
        ls_result-BookingId   = ls_db-booking_id.
        ls_result-RoomId      = ls_db-room_id.
        ls_result-BookingDate = ls_db-booking_date.
        ls_result-StartTime   = ls_db-start_time.
        ls_result-EndTime     = ls_db-end_time.

        ls_result-%tky = ls_key-%tky.
        APPEND ls_result TO result.
      ENDIF.
    ENDLOOP.
  ENDMETHOD.

  METHOD cba_BookingItem.
    DATA ls_itm TYPE zroom_book_i_157.

    LOOP AT entities_cba INTO DATA(ls_entities_cba).
      LOOP AT ls_entities_cba-%target INTO DATA(ls_target).
        ls_itm = CORRESPONDING #( ls_target ).

        " --- CRITICAL FIX: Explicitly map Item fields ---
        ls_itm-booking_id     = ls_entities_cba-BookingId.
        ls_itm-item_number    = ls_target-ItemNumber.
        ls_itm-equipment_type = ls_target-EquipmentType.

        zcl_booking_utl_157=>get_instance( )->set_itm_value(
          EXPORTING im_itm = ls_itm
          IMPORTING ex_created = DATA(lv_c) ).

        APPEND VALUE #( %cid = ls_target-%cid
                        bookingid = ls_itm-booking_id
                        itemnumber = ls_itm-item_number ) TO mapped-bookingitm.
      ENDLOOP.
    ENDLOOP.
  ENDMETHOD.
ENDCLASS.

CLASS lsc_ZI_ROOM_BOOK_H_157 DEFINITION INHERITING FROM cl_abap_behavior_saver.
  PROTECTED SECTION.
    METHODS save REDEFINITION.
    METHODS cleanup REDEFINITION.
ENDCLASS.

CLASS lsc_ZI_ROOM_BOOK_H_157 IMPLEMENTATION.
  METHOD save.
    DATA(lo_util) = zcl_booking_utl_157=>get_instance( ).
    lo_util->get_hdr_value( IMPORTING ex_hdr = DATA(ls_hdr) ).
    lo_util->get_itm_value( IMPORTING ex_itm = DATA(ls_itm) ).
    lo_util->get_deletions( IMPORTING ex_hdr_del = DATA(lt_hdr_del) ex_itm_del = DATA(lt_itm_del) ).

    IF ls_hdr IS NOT INITIAL.
      MODIFY zroom_book_h_157 FROM @ls_hdr.
    ENDIF.

    IF ls_itm IS NOT INITIAL.
      MODIFY zroom_book_i_157 FROM @ls_itm.
    ENDIF.

    LOOP AT lt_hdr_del INTO DATA(ls_del_h).
      DELETE FROM zroom_book_h_157 WHERE booking_id = @ls_del_h-booking_id.
    ENDLOOP.

    LOOP AT lt_itm_del INTO DATA(ls_del_i).
      DELETE FROM zroom_book_i_157 WHERE booking_id = @ls_del_i-booking_id AND item_number = @ls_del_i-item_number.
    ENDLOOP.
  ENDMETHOD.

  METHOD cleanup.
    zcl_booking_utl_157=>get_instance( )->cleanup_buffer( ).
  ENDMETHOD.
ENDCLASS.
