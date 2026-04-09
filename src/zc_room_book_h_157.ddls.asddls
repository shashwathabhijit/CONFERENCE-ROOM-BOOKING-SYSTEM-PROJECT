@AccessControl.authorizationCheck: #NOT_REQUIRED
@EndUserText.label: 'Consumption View Booking Header'
@Metadata.allowExtensions: true
define root view entity ZC_ROOM_BOOK_H_157
  provider contract transactional_query
  as projection on ZI_ROOM_BOOK_H_157
{ 
  @EndUserText.label: 'BookingId'
  key BookingId,
  @EndUserText.label: 'ROOM ID'
  RoomId,
  @EndUserText.label: 'PURPOSE'
  Purpose,
  @EndUserText.label: 'BOOKING DATE'
  BookingDate,
  @EndUserText.label: 'START TIME'
  StartTime,
  @EndUserText.label: 'EndTime'
  EndTime,
  LocalLastChangedAt,
  _BookingItem : redirected to composition child ZC_ROOM_BOOK_I_157
}
