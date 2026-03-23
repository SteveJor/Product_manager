import '../../../util/dependancies.dart';
import '../../shared/service/local/secure_storage.dart';
import '../service/local/requirement_db_service.dart';
import '../service/remote/requirement_api_service_master.dart';
import '../service/remote/requirement_api_service_tenant.dart';
import 'requirement_repository.dart';

class RequirementDataRepository implements RequirementRepository {
  final RequirementApiServiceMaster _apiServiceMaster;
  final RequirementApiServiceTenant _apiServiceTenant;
  final RequirementDbService _dbService;
  final secureStorage = getIt<SecureStorage>();

  RequirementDataRepository(
    this._apiServiceMaster,
    this._dbService,
    this._apiServiceTenant,
  );
}
