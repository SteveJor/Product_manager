/// Endpoints of api
abstract class Endpoints {
  /// client auth
  static const String uuid = '/token/uuid';
  static const String bearer = "/token/auth";

  /// create
  static const String createContact = '/contact/add';
  static const String contactCheck = '/contact/check';
  static const String createUser = '/user/add';
  static const String userCheck = "/user/check";
  static const String userCreatePin = "/user/createdPin";
  static const String userByContact = "/user/byContact";

  /// user auth
  static const String login = '/user/login';

  /// requirement
  static const String country = "/country/all";

  static const String getAllProduct = "/product/";
  static const String productImage = "/product/upload";
  static const String city = "/city/list";
  static const String lexical = "/m/lexicon/";
  static const String health = "/health";
  static const String tenantInformation = "/tenant/search/subdomain";
  static const String sector = "/sector";
  static const String universe = "/universe";
  static const String company = "/company";
  static const String account = "/account";
  static const String accountVerify = "/account/verify/";
  static const String saveImage = "/uploads/send/";
  static const String survey = "/survey/";
}
