import 'package:logging_flutter/logging_flutter.dart';

import '../../../util/dependancies.dart';
import '../../shared/service/remote/api_url_current.dart';
import '../service/api_url_service.dart';
import 'apiurl_repository.dart';

class ApiUrlDataRepository implements ApiUrlRepository {
  final ApiUrlService _apiUrlService;
  final _apiCurrent = getIt<ApiUrlCurrentKey>();

  ApiUrlDataRepository(this._apiUrlService);

  @override
  Future<String> device({required String country}) async {
    Flogger.i("Check current api url");
    //final apiUrlCurrent = await _apiUrlService.device(country: country);
    await _apiCurrent.setApiUrl(apiUrl: 'https://api.zaki.cm');
    return 'https://api.zaki.cm';
  }
}
