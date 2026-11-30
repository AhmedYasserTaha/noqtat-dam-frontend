import '../../../../core/constants/api_constants.dart';
import '../../../../core/network/api_client.dart';
import '../../domain/entities/donation_case.dart';
import '../models/donation_case_model.dart';

class DonationsRemoteDataSource {
  DonationsRemoteDataSource(this.api);
  final ApiClient api;

  Future<List<DonationCase>> list(String lang) async {
    final j = await api.get(
      ApiConstants.donationCases,
      query: {'lang': lang, 'limit': 100},
    );
    return [
      for (final item in j['items'] as List<dynamic>)
        DonationCaseModel.fromJson(item as Json),
    ];
  }

  Future<DonationCase> details(int id, String lang) async => DonationCaseModel
      .fromJson(await api.get(
        ApiConstants.donationCase(id),
        query: {'lang': lang},
      ));
}
