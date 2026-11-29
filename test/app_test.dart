import 'package:flutter_test/flutter_test.dart';
import 'package:http/http.dart' as http;
import 'package:http/testing.dart';
import 'package:myportofolio_mobile/services/api_client.dart';

void main() {
  test('testing api', () async {
    final apiClient = ApiClient(
      client: MockClient((_) async => http.Response('Unauthorized', 401)),
      baseUrl: 'https://example.com',
    );

    expect(
      () => apiClient.getExperiences(),
      throwsA(
        isA<ApiException>().having((e) => e.statusCode, 'statusCode', 401),
      ),
    );
  });
}
