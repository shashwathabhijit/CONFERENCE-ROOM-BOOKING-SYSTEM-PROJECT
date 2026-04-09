@AccessControl.authorizationCheck: #NOT_REQUIRED
@EndUserText.label: 'Consumption View Booking Item'
@Metadata.allowExtensions: true
define view entity ZC_ROOM_BOOK_I_157
  as projection on ZI_ROOM_BOOK_I_157
{
  key BookingId,
  @EndUserText.label: 'BookingId'
  key ItemNumber,
  @EndUserText.label: 'ItemNumber'
  EquipmentType,
  @EndUserText.label: 'EquipmentType'
  Quantity,
  @EndUserText.label: 'Quantity'
  LocalLastChangedAt,
  _BookingHeader : redirected to parent ZC_ROOM_BOOK_H_157
}
