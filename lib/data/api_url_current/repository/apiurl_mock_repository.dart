import '../../util/mock.dart';
import 'apiurl_repository.dart';

class ApiUrlMockRepository implements ApiUrlRepository {
  @override
  Future<String> device({required String country}) async {
    await Future.delayed(Mock.mockConfig.ioDelay);
    if (Mock.mockConfig.errorAllResponses) throw Exception("Mock Exception");
    final json = await (Mock.loadJsonFile("bearer_response.json"));
    return json['bearer'];
  }
}
