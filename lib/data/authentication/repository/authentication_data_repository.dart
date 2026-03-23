import '../service/local/authentication_db_service.dart';
import '../service/remote/authentication_api_service.dart';
import 'authentication_repository.dart';

class AuthenticationDataRepository implements AuthenticationRepository {
  final AuthenticationApiService _apiService;
  final AuthenticationDbService _dbService;

  AuthenticationDataRepository(this._apiService, this._dbService);
}
