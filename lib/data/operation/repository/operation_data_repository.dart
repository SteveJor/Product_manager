import '../service/local/operation_db_service.dart';
import '../service/remote/operation_api_service.dart';
import 'operation_repository.dart';

class OperationDataRepository implements OperationRepository {
  final OperationDbService _dbService;
  final OperationApiService _apiService;

  OperationDataRepository(this._dbService, this._apiService);
}
