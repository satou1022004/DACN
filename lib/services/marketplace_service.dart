import 'package:dapp_do_an_chuyen_nganh/config/env.dart';
import 'package:dapp_do_an_chuyen_nganh/models/listing.dart';
import 'package:dapp_do_an_chuyen_nganh/services/api_client.dart';


class MarketplaceService {
  final ApiClient _client = ApiClient(baseUrl: Env.marketplaceBase);

  Future<List<Listing>> getListings({
    int page = 1,
    int limit = 20,
  }) async {
    final response = await _client.get(
      '/listings',
      queryParameters: {
        'page': page,
        'limit': limit,
        'status': 'active',
      },
    );

    final data = response['data'];
    List<dynamic> items;

    if (data is Map<String, dynamic> && data['items'] is List) {
      items = data['items'] as List<dynamic>;
    } else if (data is List) {
      items = data;
    } else {
      items = [];
    }

    return items
        .whereType<Map<String, dynamic>>()
        .map(Listing.fromJson)
        .toList();
  }

  Future<Listing> getListingById(String id) async {
    final response = await _client.get('/listings/$id');
    final data = response['data'];

    if (data is Map<String, dynamic>) {
      return Listing.fromJson(data);
    } else {
      throw Exception('Invalid listing detail response');
    }
  }
}
