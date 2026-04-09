@AccessControl.authorizationCheck: #NOT_REQUIRED
@EndUserText.label: 'Child View for Booking Items'
define view entity ZI_ROOM_BOOK_I_157 as select from zroom_book_i_157
association to parent ZI_ROOM_BOOK_H_157 as _BookingHeader
  on $projection.BookingId = _BookingHeader.BookingId
{
  key booking_id as BookingId,
  key item_number as ItemNumber,
  equipment_type as EquipmentType,
  quantity as Quantity,
  @Semantics.systemDateTime.localInstanceLastChangedAt: true
  local_last_changed_at as LocalLastChangedAt,
  _BookingHeader
}
