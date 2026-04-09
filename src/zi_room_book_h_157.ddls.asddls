@AccessControl.authorizationCheck: #NOT_REQUIRED
@EndUserText.label: 'Root View for Room Booking'
define root view entity ZI_ROOM_BOOK_H_157 as select from zroom_book_h_157 as BookingHeader
composition [0..*] of ZI_ROOM_BOOK_I_157 as _BookingItem
{
  key booking_id as BookingId,
  room_id as RoomId,
  purpose as Purpose,
  booking_date as BookingDate,
  start_time as StartTime,
  end_time as EndTime,
  @Semantics.user.createdBy: true
  local_created_by as LocalCreatedBy,
  @Semantics.systemDateTime.createdAt: true
  local_created_at as LocalCreatedAt,
  @Semantics.user.lastChangedBy: true
  local_last_changed_by as LocalLastChangedBy,
  @Semantics.systemDateTime.localInstanceLastChangedAt: true
  local_last_changed_at as LocalLastChangedAt,
  _BookingItem
}
