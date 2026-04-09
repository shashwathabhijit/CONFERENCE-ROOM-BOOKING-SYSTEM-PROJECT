CLASS zcl_booking_utl_157 DEFINITION PUBLIC FINAL CREATE PRIVATE.
  PUBLIC SECTION.
    " FIX 1: Changed abap_numc10 to n LENGTH 10 for native ABAP compatibility
    TYPES: BEGIN OF ty_book_hdr, booking_id TYPE n LENGTH 10, END OF ty_book_hdr,
           BEGIN OF ty_book_itm, booking_id TYPE n LENGTH 10, item_number TYPE int2, END OF ty_book_itm.

    TYPES: tt_book_hdr TYPE STANDARD TABLE OF ty_book_hdr,
           tt_book_itm TYPE STANDARD TABLE OF ty_book_itm.

    " FIX 2: Updated references to match the actual class name (zcl_booking_utl_157)
    CLASS-METHODS get_instance RETURNING VALUE(ro_instance) TYPE REF TO zcl_booking_utl_157.
    METHODS:
      set_hdr_value IMPORTING im_hdr TYPE zroom_book_h_157 EXPORTING ex_created TYPE abap_boolean,
      get_hdr_value EXPORTING ex_hdr TYPE zroom_book_h_157,
      set_itm_value IMPORTING im_itm TYPE zroom_book_i_157 EXPORTING ex_created TYPE abap_boolean,
      get_itm_value EXPORTING ex_itm TYPE zroom_book_i_157,
      set_hdr_deletion IMPORTING im_hdr_doc TYPE ty_book_hdr,
      set_itm_deletion IMPORTING im_itm_doc TYPE ty_book_itm,
      get_deletions EXPORTING ex_hdr_del TYPE tt_book_hdr ex_itm_del TYPE tt_book_itm,
      cleanup_buffer.

  PRIVATE SECTION.
    " FIX 3: Updated reference to match the actual class name
    CLASS-DATA: mo_instance TYPE REF TO zcl_booking_utl_157,
                gs_hdr_buff TYPE zroom_book_h_157,
                gs_itm_buff TYPE zroom_book_i_157,
                gt_hdr_del TYPE tt_book_hdr,
                gt_itm_del TYPE tt_book_itm.
ENDCLASS.

CLASS zcl_booking_utl_157 IMPLEMENTATION.
  METHOD get_instance.
    IF mo_instance IS INITIAL. CREATE OBJECT mo_instance. ENDIF.
    ro_instance = mo_instance.
  ENDMETHOD.
  METHOD set_hdr_value. gs_hdr_buff = im_hdr. ex_created = abap_true. ENDMETHOD.
  METHOD get_hdr_value. ex_hdr = gs_hdr_buff. ENDMETHOD.
  METHOD set_itm_value. gs_itm_buff = im_itm. ex_created = abap_true. ENDMETHOD.
  METHOD get_itm_value. ex_itm = gs_itm_buff. ENDMETHOD.
  METHOD set_hdr_deletion. APPEND im_hdr_doc TO gt_hdr_del. ENDMETHOD.
  METHOD set_itm_deletion. APPEND im_itm_doc TO gt_itm_del. ENDMETHOD.
  METHOD get_deletions. ex_hdr_del = gt_hdr_del. ex_itm_del = gt_itm_del. ENDMETHOD.
  METHOD cleanup_buffer. CLEAR: gs_hdr_buff, gs_itm_buff, gt_hdr_del, gt_itm_del. ENDMETHOD.
ENDCLASS.
