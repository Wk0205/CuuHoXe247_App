import 'package:flutter/material.dart';
import '../../../core/constants/app_colors.dart';
import '../../../core/widgets/common_widgets.dart';

class CustomerHistoryScreen extends StatefulWidget {
  const CustomerHistoryScreen({super.key});

  @override
  State<CustomerHistoryScreen> createState() => _CustomerHistoryScreenState();
}

class _CustomerHistoryScreenState extends State<CustomerHistoryScreen> {
  String _selectedFilter = 'ALL';

  static const List<Map<String, String>> _filters = [
    {'code': 'ALL', 'label': 'Tất cả'},
    {'code': 'ACTIVE', 'label': 'Đang xử lý'},
    {'code': 'COMPLETED', 'label': 'Hoàn thành'},
    {'code': 'CANCELLED', 'label': 'Đã hủy'},
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Lịch sử cứu hộ SOS'),
      ),
      body: Column(
        children: [
          SizedBox(
            height: 52,
            child: ListView.separated(
              padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
              scrollDirection: Axis.horizontal,
              itemCount: _filters.length,
              separatorBuilder: (_, __) => const SizedBox(width: 8),
              itemBuilder: (context, index) {
                final item = _filters[index];
                final selected = _selectedFilter == item['code'];
                return ChoiceChip(
                  label: Text(item['label']!),
                  selected: selected,
                  selectedColor: AppColors.primarySoft,
                  labelStyle: TextStyle(
                    color: selected ? AppColors.primary : AppColors.textSecondary,
                    fontWeight: selected ? FontWeight.w700 : FontWeight.w500,
                  ),
                  onSelected: (_) =>
                      setState(() => _selectedFilter = item['code']!),
                );
              },
            ),
          ),
          const Expanded(
            child: EmptyStateWidget(
              icon: Icons.receipt_long_rounded,
              title: 'Chưa có chuyến cứu hộ nào',
              subtitle:
                  'Các yêu cầu cứu hộ SOS bạn tạo sẽ được lưu lại tại đây để dễ dàng theo dõi trạng thái, chi phí và đánh giá đội cứu hộ.',
            ),
          ),
        ],
      ),
    );
  }
}
