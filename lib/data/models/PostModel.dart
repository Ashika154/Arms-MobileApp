class PostModel {
  final String postCode;
  final String circle;
  final String division;
  final String? divisionIdIms;   // division id in IMS system
  final String? subdivision;
  final String? subdivIdIms;     // subdivision id in IMS system
  final String? range;
  final String? rangeIdIms;      // range id in IMS system
  final String? cader;           // officer cader
  final String? postDescription;
  final String? postType;
  final String? postCategory;
  final String? postMappedDistrict;
  final String? postMappedTaluk;

  PostModel({
    required this.postCode,
    required this.circle,
    required this.division,
    this.divisionIdIms,
    this.subdivision,
    this.subdivIdIms,
    this.range,
    this.rangeIdIms,
    this.cader,
    this.postDescription,
    this.postType,
    this.postCategory,
    this.postMappedDistrict,
    this.postMappedTaluk,
  });
}