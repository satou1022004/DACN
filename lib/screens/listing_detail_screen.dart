import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import 'package:dapp_do_an_chuyen_nganh/models/listing.dart';
import 'package:dapp_do_an_chuyen_nganh/services/marketplace_service.dart';


class ListingDetailScreen extends StatefulWidget {
  final String listingId;

  const ListingDetailScreen({super.key, required this.listingId});

  @override
  State<ListingDetailScreen> createState() => _ListingDetailScreenState();
}

class _ListingDetailScreenState extends State<ListingDetailScreen> {
  final MarketplaceService _marketplaceService = MarketplaceService();
  late Future<Listing> _futureListing;

  @override
  void initState() {
    super.initState();
    _futureListing = _marketplaceService.getListingById(widget.listingId);
  }

  String _formatPrice(Listing listing) {
    if (listing.price == null) return 'Giá thỏa thuận';
    final formatter = NumberFormat.currency(
      locale: 'vi_VN',
      symbol: '',
      decimalDigits: 0,
    );
    final priceStr = formatter.format(listing.price);
    final currency = listing.currency ?? '';
    return '$priceStr $currency'.trim();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Chi tiết bất động sản'),
      ),
      body: FutureBuilder<Listing>(
        future: _futureListing,
        builder: (context, snapshot) {
          if (snapshot.connectionState == ConnectionState.waiting) {
            return const Center(child: CircularProgressIndicator());
          }
          if (snapshot.hasError) {
            return Center(
              child: Text(
                'Lỗi tải dữ liệu:\n${snapshot.error}',
                textAlign: TextAlign.center,
              ),
            );
          }
          final listing = snapshot.data!;
          final property = listing.property;

          return SingleChildScrollView(
            padding: const EdgeInsets.all(16),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                if (listing.thumbnailUrl != null)
                  ClipRRect(
                    borderRadius: BorderRadius.circular(16),
                    child: Image.network(
                      listing.thumbnailUrl!,
                      height: 200,
                      width: double.infinity,
                      fit: BoxFit.cover,
                    ),
                  ),
                const SizedBox(height: 16),
                Text(
                  listing.title,
                  style: const TextStyle(
                    fontSize: 20,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                const SizedBox(height: 8),
                Text(
                  _formatPrice(listing),
                  style: const TextStyle(
                    fontSize: 18,
                    fontWeight: FontWeight.bold,
                    color: Colors.green,
                  ),
                ),
                const SizedBox(height: 8),
                Chip(
                  label: Text(
                    listing.status.toUpperCase(),
                    style: const TextStyle(fontWeight: FontWeight.w600),
                  ),
                  backgroundColor: Colors.blue.shade50,
                ),
                const SizedBox(height: 16),
                const Divider(),
                const SizedBox(height: 8),
                const Text(
                  'Thông tin bất động sản',
                  style: TextStyle(
                    fontSize: 16,
                    fontWeight: FontWeight.w600,
                  ),
                ),
                const SizedBox(height: 8),
                if (property != null) ...[
                  Text('Mã thửa: ${property.code ?? "Chưa có"}'),
                  const SizedBox(height: 4),
                  Text('Địa chỉ: ${property.addressText ?? "Chưa cập nhật"}'),
                  const SizedBox(height: 4),
                  if (property.area != null)
                    Text('Diện tích: ${property.area} m²'),
                ] else
                  const Text('Không có thông tin chi tiết về bất động sản.'),
                const SizedBox(height: 16),
                const Divider(),
                const SizedBox(height: 8),
                const Text(
                  'Mô tả',
                  style: TextStyle(
                    fontSize: 16,
                    fontWeight: FontWeight.w600,
                  ),
                ),
                const SizedBox(height: 8),
                Text(
                  listing.description ?? 'Không có mô tả.',
                  textAlign: TextAlign.justify,
                ),
                const SizedBox(height: 24),
                ElevatedButton(
                  onPressed: () {
                    // TODO: sau này thêm chức năng đặt giá (Offer)
                    ScaffoldMessenger.of(context).showSnackBar(
                      const SnackBar(
                        content: Text(
                          'Chức năng đặt giá sẽ được thêm sau (Offer).',
                        ),
                      ),
                    );
                  },
                  child: const Text('Đặt giá (sắp có)'),
                ),
              ],
            ),
          );
        },
      ),
    );
  }
}
