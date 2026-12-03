final class ApiOcpp {
  static const String baseUrl = 'http://77.216.157.207';
  static const String token =
      '1d75361d03eb904afa68f2709f3c773e6731741dc49e324e0429647ea9d367fc';

  static const String stations = '$baseUrl/api/stations';
  static const String stationsNearby = '$stations/nearby';
  static const String transactions = '$baseUrl/api/transactions';

  static String stationById(String id) => '$stations/$id';

  static String remoteStart(String id) => '$stations/$id/remote-start';

  static String remoteStop(String id) => '$stations/$id/remote-stop';

  static String changeAvailability(String id) =>
      '$stations/$id/change-availability';

  static String unlock(String id) => '$stations/$id/unlock';

  static String transactionById(int id) => '$transactions/$id';
}
