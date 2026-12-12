import 'package:flutter/material.dart';
import '../../../core/constants/app_colors.dart';
import '../../../core/constants/app_styles.dart';
import '../../../core/widgets/common_widgets.dart';
import '../../../data/models/catalog_model.dart';
import '../../../data/models/vehicle_model.dart';
import '../../../data/services/catalog_service.dart';
import '../../../data/services/vehicle_service.dart';

class MyVehiclesScreen extends StatefulWidget {
  const MyVehiclesScreen({super.key});

  @override
  State<MyVehiclesScreen> createState() => _MyVehiclesScreenState();
}

class _MyVehiclesScreenState extends State<MyVehiclesScreen> {
  final VehicleService _vehicleService = VehicleService();
  final CatalogService _catalogService = CatalogService();

  List<VehicleModel> _vehicles = [];
  List<VehicleTypeModel> _vehicleTypes = [];
  bool _loading = true;

  @override
  void initState() {
    super.initState();
    _loadData();
  }

  Future<void> _loadData() async {
    setState(() => _loading = true);
    try {
      final types = await _catalogService.getVehicleTypes();
      if (mounted) setState(() => _vehicleTypes = types);

      final vehicles = await _vehicleService.getMyVehicles();
      if (mounted) setState(() => _vehicles = vehicles);
    } catch (e) {
      if (mounted) showAppSnackBar(context, e.toString(), isError: true);
    } finally {
      if (mounted) setState(() => _loading = false);
    }
  }

  Future<void> _setDefault(VehicleModel v) async {
    try {
      await _vehicleService.updateVehicle(v.id, {'is_default': true});
      await _loadData();
      if (mounted) showAppSnackBar(context, 'Đã đặt ${v.licensePlate} làm xe mặc định.');
    } catch (e) {
      if (mounted) showAppSnackBar(context, e.toString(), isError: true);
    }
  }

  Future<void> _deleteVehicle(VehicleModel v) async {
    final confirm = await showDialog<bool>(
      context: context,
      builder: (ctx) => AlertDialog(
        title: const Text('Xóa phương tiện?'),
        content: Text('Bạn có chắc muốn xóa xe ${v.brand} ${v.model} (${v.licensePlate})?'),
        actions: [
          TextButton(onPressed: () => Navigator.pop(ctx, false), child: const Text('Hủy')),
          ElevatedButton(
            style: ElevatedButton.styleFrom(backgroundColor: AppColors.cancelled),
            onPressed: () => Navigator.pop(ctx, true),
            child: const Text('Xóa'),
          ),
        ],
      ),
    );
    if (confirm != true) return;

    try {
      await _vehicleService.deleteVehicle(v.id);
      await _loadData();
      if (mounted) showAppSnackBar(context, 'Đã xóa phương tiện.');
    } catch (e) {
      if (mounted) showAppSnackBar(context, e.toString(), isError: true);
    }
  }

  Future<void> _openVehicleSheet({VehicleModel? editing}) async {
    if (_vehicleTypes.isEmpty) {
      showAppSnackBar(context, 'Chưa tải được danh mục loại xe.', isError: true);
      return;
    }

    int selectedTypeId = editing?.vehicleTypeId ?? _vehicleTypes.first.id;
    final plateCtrl = TextEditingController(text: editing?.licensePlate ?? '');
    final brandCtrl = TextEditingController(text: editing?.brand ?? '');
    final modelCtrl = TextEditingController(text: editing?.model ?? '');
    final colorCtrl = TextEditingController(text: editing?.color ?? '');
    bool isDefault = editing?.isDefault ?? _vehicles.isEmpty;
    bool saving = false;

    await showModalBottomSheet<void>(
      context: context,
      isScrollControlled: true,
      backgroundColor: Colors.white,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(24)),
      ),
      builder: (ctx) => StatefulBuilder(
        builder: (ctx, setModalState) => Padding(
          padding: EdgeInsets.fromLTRB(
            20,
            20,
            20,
            MediaQuery.of(ctx).viewInsets.bottom + 20,
          ),
          child: SingleChildScrollView(
            child: Column(
              mainAxisSize: MainAxisSize.min,
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                Text(
                  editing == null ? 'Thêm phương tiện mới' : 'Cập nhật phương tiện',
                  style: const TextStyle(fontSize: 18, fontWeight: FontWeight.w800),
                ),
                const SizedBox(height: 16),
                DropdownButtonFormField<int>(
                  value: selectedTypeId,
                  isExpanded: true,
                  decoration: const InputDecoration(labelText: 'Loại phương tiện'),
                  items: _vehicleTypes
                      .map(
                        (t) => DropdownMenuItem(
                          value: t.id,
                          child: Text(
                            t.name,
                            maxLines: 1,
                            overflow: TextOverflow.ellipsis,
                          ),
                        ),
                      )
                      .toList(),
                  onChanged: (v) {
                    if (v != null) setModalState(() => selectedTypeId = v);
                  },
                ),
                const SizedBox(height: 12),
                TextField(
                  controller: plateCtrl,
                  textCapitalization: TextCapitalization.characters,
                  decoration: const InputDecoration(
                    labelText: 'Biển số xe *',
                    hintText: 'VD: 59P2-456.78 hoặc 51K-123.45',
                  ),
                ),
                const SizedBox(height: 12),
                Row(
                  children: [
                    Expanded(
                      child: TextField(
                        controller: brandCtrl,
                        decoration: const InputDecoration(
                          labelText: 'Hãng xe *',
                          hintText: 'Honda, Toyota...',
                        ),
                      ),
                    ),
                    const SizedBox(width: 10),
                    Expanded(
                      child: TextField(
                        controller: modelCtrl,
                        decoration: const InputDecoration(
                          labelText: 'Dòng xe *',
                          hintText: 'Air Blade, Vios...',
                        ),
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 12),
                TextField(
                  controller: colorCtrl,
                  decoration: const InputDecoration(
                    labelText: 'Màu sắc (tùy chọn)',
                    hintText: 'Đen nhám, Trắng...',
                  ),
                ),
                const SizedBox(height: 8),
                SwitchListTile(
                  contentPadding: EdgeInsets.zero,
                  title: const Text('Đặt làm xe mặc định khi gọi SOS'),
                  value: isDefault,
                  activeColor: AppColors.primary,
                  onChanged: (v) => setModalState(() => isDefault = v),
                ),
                const SizedBox(height: 14),
                SizedBox(
                  height: 50,
                  child: ElevatedButton(
                    onPressed: saving
                        ? null
                        : () async {
                            if (plateCtrl.text.trim().length < 4 ||
                                brandCtrl.text.trim().isEmpty ||
                                modelCtrl.text.trim().isEmpty) {
                              showAppSnackBar(
                                context,
                                'Vui lòng nhập đầy đủ biển số, hãng và dòng xe.',
                                isError: true,
                              );
                              return;
                            }
                            setModalState(() => saving = true);
                            try {
                              final payload = {
                                'vehicle_type_id': selectedTypeId,
                                'license_plate': plateCtrl.text.trim().toUpperCase(),
                                'brand': brandCtrl.text.trim(),
                                'model': modelCtrl.text.trim(),
                                'color': colorCtrl.text.trim(),
                                'is_default': isDefault,
                              };
                              if (editing == null) {
                                await _vehicleService.createVehicle(payload);
                              } else {
                                await _vehicleService.updateVehicle(editing.id, payload);
                              }
                              if (ctx.mounted) Navigator.pop(ctx);
                              await _loadData();
                              if (mounted) {
                                showAppSnackBar(
                                  context,
                                  editing == null
                                      ? 'Đã thêm phương tiện thành công!'
                                      : 'Đã cập nhật phương tiện!',
                                );
                              }
                            } catch (e) {
                              setModalState(() => saving = false);
                              if (mounted) showAppSnackBar(context, e.toString(), isError: true);
                            }
                          },
                    child: saving
                        ? const SizedBox(
                            width: 20,
                            height: 20,
                            child: CircularProgressIndicator(color: Colors.white, strokeWidth: 2),
                          )
                        : Text(editing == null ? 'Lưu phương tiện' : 'Cập nhật'),
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Phương tiện của tôi'),
      ),
      floatingActionButton: FloatingActionButton.extended(
        backgroundColor: AppColors.primary,
        foregroundColor: Colors.white,
        onPressed: () => _openVehicleSheet(),
        icon: const Icon(Icons.add_rounded),
        label: const Text('Thêm xe'),
      ),
      body: _loading
          ? const ShimmerCardList(count: 3, height: 108)
          : _vehicles.isEmpty
              ? EmptyStateWidget(
                  icon: Icons.directions_car_filled_outlined,
                  title: 'Chưa có phương tiện nào',
                  subtitle:
                      'Lưu sẵn biển số và dòng xe để gọi cứu hộ khẩn cấp nhanh chỉ với 1 chạm.',
                  actionLabel: 'Thêm xe đầu tiên',
                  onAction: () => _openVehicleSheet(),
                )
              : RefreshIndicator(
                  onRefresh: _loadData,
                  child: ListView.separated(
                    padding: const EdgeInsets.fromLTRB(16, 12, 16, 90),
                    itemCount: _vehicles.length,
                    separatorBuilder: (_, __) => const SizedBox(height: 12),
                    itemBuilder: (context, index) {
                      final v = _vehicles[index];
                      final isMoto = (v.vehicleType?.code ?? '').contains('MOTO') ||
                          (v.vehicleType?.code ?? '').contains('BIKE');
                      return Container(
                        padding: const EdgeInsets.all(16),
                        decoration: AppStyles.cardDecoration(radius: 18),
                        child: Row(
                          children: [
                            Container(
                              width: 54,
                              height: 54,
                              decoration: BoxDecoration(
                                color: v.isDefault ? AppColors.primarySoft : AppColors.divider,
                                borderRadius: BorderRadius.circular(16),
                              ),
                              child: Icon(
                                isMoto ? Icons.two_wheeler_rounded : Icons.directions_car_rounded,
                                color: v.isDefault ? AppColors.primary : AppColors.navy,
                                size: 28,
                              ),
                            ),
                            const SizedBox(width: 14),
                            Expanded(
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Row(
                                    children: [
                                      Text(
                                        v.licensePlate,
                                        style: const TextStyle(
                                          fontSize: 16,
                                          fontWeight: FontWeight.w800,
                                        ),
                                      ),
                                      if (v.isDefault) ...[
                                        const SizedBox(width: 8),
                                        Container(
                                          padding: const EdgeInsets.symmetric(
                                              horizontal: 8, vertical: 3),
                                          decoration: BoxDecoration(
                                            color: AppColors.primarySoft,
                                            borderRadius: BorderRadius.circular(10),
                                          ),
                                          child: const Text(
                                            'Mặc định',
                                            style: TextStyle(
                                              fontSize: 11,
                                              fontWeight: FontWeight.w700,
                                              color: AppColors.primary,
                                            ),
                                          ),
                                        ),
                                      ],
                                    ],
                                  ),
                                  const SizedBox(height: 4),
                                  Text(
                                    '${v.brand} ${v.model}${v.color != null && v.color!.isNotEmpty ? ' • ${v.color}' : ''}',
                                    style: const TextStyle(
                                      fontSize: 13.5,
                                      color: AppColors.textSecondary,
                                    ),
                                  ),
                                  const SizedBox(height: 2),
                                  Text(
                                    v.vehicleType?.name ?? 'Phương tiện',
                                    style: const TextStyle(
                                      fontSize: 12,
                                      color: AppColors.textMuted,
                                    ),
                                  ),
                                ],
                              ),
                            ),
                            PopupMenuButton<String>(
                              onSelected: (value) {
                                if (value == 'default') _setDefault(v);
                                if (value == 'edit') _openVehicleSheet(editing: v);
                                if (value == 'delete') _deleteVehicle(v);
                              },
                              itemBuilder: (_) => [
                                if (!v.isDefault)
                                  const PopupMenuItem(
                                    value: 'default',
                                    child: Text('Đặt làm mặc định'),
                                  ),
                                const PopupMenuItem(value: 'edit', child: Text('Chỉnh sửa')),
                                const PopupMenuItem(
                                  value: 'delete',
                                  child: Text('Xóa xe', style: TextStyle(color: AppColors.cancelled)),
                                ),
                              ],
                            ),
                          ],
                        ),
                      );
                    },
                  ),
                ),
    );
  }
}
