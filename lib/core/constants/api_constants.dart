enum ChartType { hba1c, weight, all }

extension ChartTypeExtension on ChartType {
  String get label {
    switch (this) {
      case ChartType.hba1c:
        return "Blood sugar (HbA1c)";
      case ChartType.weight:
        return "Weight (kg)";
      case ChartType.all:
        return "All Predictions";
    }
  }

  bool get isAll => this == ChartType.all;
  bool get isHba1c => this == ChartType.hba1c;
  bool get isWeight => this == ChartType.weight;
}

class ApiConstants {
  static const String baseUrl = 'https://api.wellthy.app';

  static const Map<String, String> headers = {
    'Origin': 'http://localhost:3000',
    'Content-Type': 'application/json',
  };
  static const String predictionEndpoints =
      "https://global-apim-prd-weu-ekju3uno.azure-api.net/apollo/v1/prediction";
  static const String sendOtpEndpoint = '/otp/login/send';
  static const String sendV2OtpEndpoint = '/otp/login/send_v2';
  static const String verifyOtpEndpoint = '/otp/login/verify/v2';
  // static const String developeraccesstoken = '0c46f47c-6378-4371-81ec-e6c16fe0137a';
  // static const String baseImageUrl ='https://s3.ap-south-1.amazonaws.com/gene-media-manager';
  static const String baseImageUrl =
      'https://s3.ap-south-1.amazonaws.com/gene-media-manager-new-prod';
  static const String countryCode = '+91';
  static const String refreshTokenEndpoint = '$baseUrl/auth/token/refresh';
  static const String subscriptionKey = "87ead8d211e5470981fcc26f16f77e03";
  // static const String developerAccessToken = '0c46f47c-6378-4371-81ec-e6c16fe0137a';
}
