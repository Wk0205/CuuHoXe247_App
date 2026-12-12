import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../../../core/constants/app_colors.dart';
import '../../../core/constants/app_styles.dart';
import '../../../core/widgets/common_widgets.dart';
import '../../../data/models/catalog_model.dart';
import '../../../data/services/catalog_service.dart';
import '../../auth/providers/auth_provider.dart';

class CustomerHomeScreen extends StatefulWidget {
  const CustomerHomeScreen({super.key});

  @override
  State<CustomerHomeScreen> createState() => _CustomerHomeScreenState();
}

class _CustomerHomeScreenState extends State<CustomerHomeScreen> {
  final CatalogService _catalogService = CatalogService();

  List<IncidentCategoryModel> _categories = _defaultCategories;
  bool _loading = false;

  static final List<IncidentCategoryModel> _defaultCategories = [
    IncidentCategoryModel(id: 1, code: 'FLAT_TIRE', name: 'Vá vỏ / Thay lốp'),
    IncidentCategoryModel(id: 2, code: 'BATTERY', name: 'Kích bình ắc quy'),
    IncidentCategoryModel(id: 3, code: 'OUT_OF_FUEL', name: 'Tiếp xăng khẩn cấp'),
    IncidentCategoryModel(id: 4, code: 'ENGINE_STOP', name: 'Chết máy giữa đường'),
    IncidentCategoryModel(id: 5, code: 'TOWING', name: 'Xe cẩu / Kéo xe'),
    IncidentCategoryModel(id: 6, code: 'KEY_LOCK', name: 'Mở khóa / Mất chìa'),
  ];

  static const List<Map<String, String>> _sampleGarages = [
    {
      'name': 'Gara Hoàng Gia 24/7',
      'address': 'Quận 1, TP.HCM • Cách 1.4 km',
      'rating': '4.9',
      'types': 'Xe máy & Ô tô',
    },
    {
      'name': 'Đội Cứu Hộ Minh Phát',
      'address': 'Quận Bình Thạnh, TP.HCM • Cách 2.8 km',
      'rating': '4.8',
      'types': 'Xe máy • Vá vỏ lưu động',
    },
    {
      'name': 'Cứu Hộ Ô Tô Sài Gòn Express',
      'address': 'Quận 7, TP.HCM • Cách 4.1 km',
      'rating': '4.7',
      'types': 'Ô tô 4–7 chỗ • Xe cẩu',
    },
  ];

  @override
  void initState() {
    super.initState();
    _loadCategories();
  }

  Future<void> _loadCategories() async {
    setState(() => _loading = true);
    try {
      final fetched = await _catalogService.getIncidentCategories();
      if (mounted && fetched.isNotEmpty) {
        setState(() => _categories = fetched);
      }
    } catch (_) {
      // Giữ danh mục mặc định khi chưa chạy Backend
    } finally {
      if (mounted) setState(() => _loading = false);
    }
  }

  IconData _iconForCategory(String code) {
    final c = code.toUpperCase();
    if (c.contains('TIRE') || c.contains('LOP')) return Icons.tire_repair_rounded;
    if (c.contains('BAT') || c.contains('BINH')) return Icons.battery_charging_full_rounded;
    if (c.contains('FUEL') || c.contains('XANG')) return Icons.local_gas_station_rounded;
    if (c.contains('TOW') || c.contains('CAU')) return Icons.local_shipping_rounded;
    if (c.contains('KEY') || c.contains('KHOA')) return Icons.vpn_key_rounded;
    return Icons.build_circle_rounded;
  }

  void _onTapSos({String? categoryName}) {
    final msg = categoryName != null
        ? 'Đã chọn sự cố "$categoryName". Luồng gửi yêu cầu SOS chi tiết sẽ hoàn thiện ở tuần tiếp theo.'
        : 'Tính năng gọi cứu hộ SOS trực tiếp kèm GPS sẽ được tích hợp ở tuần tiếp theo.';
    showAppSnackBar(context, msg);
  }

  @override
  Widget build(BuildContext context) {
    final user = context.watch<AuthProvider>().user;
    final greetingName = (user?.fullName.trim().isNotEmpty ?? false)
        ? user!.fullName.trim()
        : 'Bạn';

    return Scaffold(
      appBar: AppBar(
        title: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              'Xin chào, $greetingName',
              style: const TextStyle(fontSize: 17, fontWeight: FontWeight.w800),
            ),
            const Text(
              'Cứu hộ xe máy & ô tô 24/7',
              style: TextStyle(
                fontSize: 12,
                color: AppColors.textSecondary,
                fontWeight: FontWeight.w500,
              ),
            ),
          ],
        ),
        actions: [
          IconButton(
            tooltip: 'Làm mới',
            onPressed: _loading ? null : _loadCategories,
            icon: const Icon(Icons.refresh_rounded),
          ),
        ],
      ),
      body: RefreshIndicator(
        onRefresh: _loadCategories,
        child: ListView(
          padding: const EdgeInsets.fromLTRB(16, 12, 16, 28),
          children: [
            // 1. SOS Emergency Hero Banner
            Container(
              padding: const EdgeInsets.all(20),
              decoration: AppStyles.sosGradientDecoration(radius: 24),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    children: [
                      Container(
                        padding: const EdgeInsets.symmetric(
                          horizontal: 10,
                          vertical: 5,
                        ),
                        decoration: BoxDecoration(
                          color: Colors.white.withValues(alpha: 0.2),
                          borderRadius: BorderRadius.circular(20),
                        ),
                        child: const Row(
                          mainAxisSize: MainAxisSize.min,
                          children: [
                            Icon(Icons.shield_rounded, color: Colors.white, size: 14),
                            SizedBox(width: 5),
                            Text(
                              'HỖ TRỢ KHẨN CẤP 24/7',
                              style: TextStyle(
                                color: Colors.white,
                                fontSize: 11,
                                fontWeight: FontWeight.w800,
                                letterSpacing: 0.4,
                              ),
                            ),
                          ],
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 14),
                  const Text(
                    'Xe gặp sự cố giữa đường?',
                    style: TextStyle(
                      color: Colors.white,
                      fontSize: 21,
                      fontWeight: FontWeight.w800,
                    ),
                  ),
                  const SizedBox(height: 6),
                  Text(
                    'Gửi tín hiệu SOS để kết nối ngay với đội cứu hộ gần vị trí của bạn nhất.',
                    style: TextStyle(
                      color: Colors.white.withValues(alpha: 0.92),
                      fontSize: 13,
                      height: 1.4,
                    ),
                  ),
                  const SizedBox(height: 16),
                  SizedBox(
                    width: double.infinity,
                    height: 48,
                    child: ElevatedButton.icon(
                      style: ElevatedButton.styleFrom(
                        backgroundColor: Colors.white,
                        foregroundColor: AppColors.primary,
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(14),
                        ),
                      ),
                      onPressed: () => _onTapSos(),
                      icon: const Icon(Icons.sos_rounded, size: 22),
                      label: const Text(
                        'GỌI CỨU HỘ NGAY',
                        style: TextStyle(fontWeight: FontWeight.w800),
                      ),
                    ),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 20),

            // 2. Incident Categories Grid
            const Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text(
                  'Chọn nhanh loại sự cố',
                  style: TextStyle(
                    fontSize: 16,
                    fontWeight: FontWeight.w800,
                    color: AppColors.navy,
                  ),
                ),
                Text(
                  'Hỗ trợ 24/7',
                  style: TextStyle(
                    fontSize: 12,
                    fontWeight: FontWeight.w600,
                    color: AppColors.primary,
                  ),
                ),
              ],
            ),
            const SizedBox(height: 12),
            GridView.builder(
              shrinkWrap: true,
              physics: const NeverScrollableScrollPhysics(),
              itemCount: _categories.length,
              gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                crossAxisCount: 3,
                mainAxisSpacing: 10,
                crossAxisSpacing: 10,
                childAspectRatio: 0.98,
              ),
              itemBuilder: (context, index) {
                final cat = _categories[index];
                return InkWell(
                  borderRadius: BorderRadius.circular(18),
                  onTap: () => _onTapSos(categoryName: cat.name),
                  child: Container(
                    padding: const EdgeInsets.all(10),
                    decoration: AppStyles.cardDecoration(radius: 18),
                    child: Column(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Container(
                          width: 42,
                          height: 42,
                          decoration: BoxDecoration(
                            color: AppColors.primarySoft,
                            borderRadius: BorderRadius.circular(14),
                          ),
                          child: Icon(
                            _iconForCategory(cat.code),
                            color: AppColors.primary,
                            size: 22,
                          ),
                        ),
                        const SizedBox(height: 8),
                        Text(
                          cat.name,
                          textAlign: TextAlign.center,
                          maxLines: 2,
                          overflow: TextOverflow.ellipsis,
                          style: const TextStyle(
                            fontSize: 11.5,
                            fontWeight: FontWeight.w700,
                            color: AppColors.textPrimary,
                            height: 1.25,
                          ),
                        ),
                      ],
                    ),
                  ),
                );
              },
            ),
            const SizedBox(height: 22),

            // 3. Nearby Garages Section
            const Text(
              'Đội cứu hộ & Gara nổi bật',
              style: TextStyle(
                fontSize: 16,
                fontWeight: FontWeight.w800,
                color: AppColors.navy,
              ),
            ),
            const SizedBox(height: 12),
            ..._sampleGarages.map(
              (g) => Container(
                margin: const EdgeInsets.only(bottom: 10),
                padding: const EdgeInsets.all(14),
                decoration: AppStyles.cardDecoration(radius: 18),
                child: Row(
                  children: [
                    Container(
                      width: 48,
                      height: 48,
                      decoration: BoxDecoration(
                        color: AppColors.acceptedBg,
                        borderRadius: BorderRadius.circular(14),
                      ),
                      child: const Icon(
                        Icons.storefront_rounded,
                        color: AppColors.accepted,
                        size: 24,
                      ),
                    ),
                    const SizedBox(width: 12),
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            g['name']!,
                            style: const TextStyle(
                              fontSize: 14.5,
                              fontWeight: FontWeight.w800,
                            ),
                          ),
                          const SizedBox(height: 2),
                          Text(
                            g['address']!,
                            style: const TextStyle(
                              fontSize: 12,
                              color: AppColors.textSecondary,
                            ),
                          ),
                          const SizedBox(height: 3),
                          Text(
                            g['types']!,
                            style: const TextStyle(
                              fontSize: 11.5,
                              color: AppColors.accepted,
                              fontWeight: FontWeight.w600,
                            ),
                          ),
                        ],
                      ),
                    ),
                    Container(
                      padding: const EdgeInsets.symmetric(
                        horizontal: 8,
                        vertical: 4,
                      ),
                      decoration: BoxDecoration(
                        color: AppColors.pendingBg,
                        borderRadius: BorderRadius.circular(10),
                      ),
                      child: Row(
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          const Icon(Icons.star_rounded, color: AppColors.star, size: 15),
                          const SizedBox(width: 3),
                          Text(
                            g['rating']!,
                            style: const TextStyle(
                              fontSize: 12,
                              fontWeight: FontWeight.w800,
                              color: AppColors.navy,
                            ),
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
