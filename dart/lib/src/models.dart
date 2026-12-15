/// Response models for the UTM Coordinate Converter API.

/// API Response wrapper.
class UtmconverterResponse {
  final String status;
  final dynamic error;
  final UtmconverterData? data;

  /// Set only when the current plan locks one or more fields; null otherwise.
  final PremiumInfo? premium;

  UtmconverterResponse({
    required this.status,
    this.error,
    this.data,
    this.premium,
  });

  factory UtmconverterResponse.fromJson(Map<String, dynamic> json) => UtmconverterResponse(
    status: json['status'] as String? ?? '',
    error: json['error'],
    data: json['data'] != null ? UtmconverterData.fromJson(json['data']) : null,
    premium: json['premium'] != null ? PremiumInfo.fromJson(json['premium']) : null,
  );

  Map<String, dynamic> toJson() => {
    'status': status,
    if (error != null) 'error': error,
    if (data != null) 'data': data,
    if (premium != null) 'premium': premium!.toJson(),
  };
}

/// Describes fields the current plan does not unlock. Locked fields arrive as null
/// in [data], and [lockedFields] names them (nested ones use dot paths).
class PremiumInfo {
  final String? message;
  final String? upgradeUrl;
  final List<String>? lockedFields;

  PremiumInfo({this.message, this.upgradeUrl, this.lockedFields});

  factory PremiumInfo.fromJson(Map<String, dynamic> json) => PremiumInfo(
    message: json['message'] as String?,
    upgradeUrl: json['upgrade_url'] as String?,
    lockedFields: (json['locked_fields'] as List?)?.map((e) => e.toString()).toList(),
  );

  Map<String, dynamic> toJson() => {
    if (message != null) 'message': message,
    if (upgradeUrl != null) 'upgrade_url': upgradeUrl,
    if (lockedFields != null) 'locked_fields': lockedFields,
  };
}

/// Response data for the UTM Coordinate Converter API.

class UtmconverterData {
  String? conversion;
  UtmconverterDataInput? input;
  UtmconverterDataOutput? output;
  String? formatted;
  String? formattedWithBand;
  String? datum;

  UtmconverterData({
    this.conversion,
    this.input,
    this.output,
    this.formatted,
    this.formattedWithBand,
    this.datum,
  });

  factory UtmconverterData.fromJson(Map<String, dynamic> json) => UtmconverterData(
      conversion: json['conversion'],
      input: json['input'] != null ? UtmconverterDataInput.fromJson(json['input']) : null,
      output: json['output'] != null ? UtmconverterDataOutput.fromJson(json['output']) : null,
      formatted: json['formatted'],
      formattedWithBand: json['formattedWithBand'],
      datum: json['datum'],
    );
}

class UtmconverterDataInput {
  num? latitude;
  num? longitude;

  UtmconverterDataInput({
    this.latitude,
    this.longitude,
  });

  factory UtmconverterDataInput.fromJson(Map<String, dynamic> json) => UtmconverterDataInput(
      latitude: json['latitude'],
      longitude: json['longitude'],
    );
}

class UtmconverterDataOutput {
  num? zone;
  String? hemisphere;
  num? easting;
  num? northing;
  String? band;

  UtmconverterDataOutput({
    this.zone,
    this.hemisphere,
    this.easting,
    this.northing,
    this.band,
  });

  factory UtmconverterDataOutput.fromJson(Map<String, dynamic> json) => UtmconverterDataOutput(
      zone: json['zone'],
      hemisphere: json['hemisphere'],
      easting: json['easting'],
      northing: json['northing'],
      band: json['band'],
    );
}

class UtmconverterRequest {
  String? direction;
  double latitude;
  double longitude;

  UtmconverterRequest({
    this.direction,
    required this.latitude,
    required this.longitude,
  });

  Map<String, dynamic> toJson() => {
      if (direction != null) 'direction': direction,
      'latitude': latitude,
      'longitude': longitude,
    };
}
