import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:provider/provider.dart';
import '../../../core/constants/app_colors.dart';
import '../../../core/widgets/common_widgets.dart';
import '../providers/auth_provider.dart';

class RegisterScreen extends StatefulWidget {
  const RegisterScreen({super.key});

  @override
  State<RegisterScreen> createState() => _RegisterScreenState();
}

class _RegisterScreenState extends State<RegisterScreen> {
  final _formKey = GlobalKey<FormState>();
  final _nameCtrl = TextEditingController();
  final _phoneCtrl = TextEditingController();
  final _emailCtrl = TextEditingController();
  final _passwordCtrl = TextEditingController();
  final _confirmPasswordCtrl = TextEditingController();
  final _garageNameCtrl = TextEditingController();
  final _addressCtrl = TextEditingController();
  final _cccdCtrl = TextEditingController();
  final _businessLicenseCtrl = TextEditingController();
  final _driverLicenseCtrl = TextEditingController();

  String _role = 'CUSTOMER';
  bool _supportMoto = true;
  bool _supportCar = true;
  bool _obscurePassword = true;
  bool _obscureConfirm = true;

  @override
  void dispose() {
    _nameCtrl.dispose();
    _phoneCtrl.dispose();
    _emailCtrl.dispose();
    _passwordCtrl.dispose();
    _confirmPasswordCtrl.dispose();
    _garageNameCtrl.dispose();
    _addressCtrl.dispose();
    _cccdCtrl.dispose();
    _businessLicenseCtrl.dispose();
    _driverLicenseCtrl.dispose();
    super.dispose();
  }

  Future<void> _submit() async {
    if (!_formKey.currentState!.validate()) return;
    FocusScope.of(context).unfocus();

    final supported = <String>[];
    if (_supportMoto) supported.add('MOTORCYCLE');
    if (_supportCar) supported.add('CAR_4_7');

    final payload = <String, dynamic>{
      'full_name': _nameCtrl.text.trim(),
      'phone': _phoneCtrl.text.trim(),
      if (_emailCtrl.text.trim().isNotEmpty) 'email': _emailCtrl.text.trim(),
      'password': _passwordCtrl.text,
      'role': _role,
      if (_role == 'RESCUER') ...{
        'garage_name': _garageNameCtrl.text.trim(),
        'address': _addressCtrl.text.trim(),
        'identity_card_number': _cccdCtrl.text.trim(),
        if (_businessLicenseCtrl.text.trim().isNotEmpty)
          'business_license_number': _businessLicenseCtrl.text.trim(),
        if (_driverLicenseCtrl.text.trim().isNotEmpty)
          'driver_license_number': _driverLicenseCtrl.text.trim(),
        'supported_vehicle_types':
            supported.isEmpty ? 'MOTORCYCLE,CAR_4_7' : supported.join(','),
      },
    };

    try {
      await context.read<AuthProvider>().register(payload);
      if (mounted) {
        Navigator.of(context).popUntil((route) => route.isFirst);
        showAppSnackBar(
          context,
          _role == 'RESCUER'
              ? 'Đăng ký đối tác thành công! Hồ sơ đang chờ Quản trị viên duyệt.'
              : 'Chào mừng bạn đến với Cứu Hộ 24/7!',
        );
      }
    } catch (e) {
      if (mounted) {
        showAppSnackBar(context, e.toString(), isError: true);
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    final isLoading = context.watch<AuthProvider>().isLoading;
    final topPadding = MediaQuery.of(context).padding.top;

    return AnnotatedRegion<SystemUiOverlayStyle>(
      value: SystemUiOverlayStyle.light,
      child: Scaffold(
        backgroundColor: const Color(0xFFFFF8F6),
        body: SingleChildScrollView(
          child: Column(
            children: [
              // 1. Clean Vibrant Orange Header
              Container(
                width: double.infinity,
                padding: EdgeInsets.fromLTRB(16, topPadding + 14, 20, 46),
                decoration: const BoxDecoration(
                  gradient: LinearGradient(
                    colors: [
                      Color(0xFFFF7A2F),
                      Color(0xFFFF5722),
                      AppColors.primary,
                    ],
                    begin: Alignment.topLeft,
                    end: Alignment.bottomRight,
                  ),
                  borderRadius: BorderRadius.only(
                    bottomLeft: Radius.circular(32),
                    bottomRight: Radius.circular(32),
                  ),
                ),
                child: Row(
                  children: [
                    IconButton(
                      style: IconButton.styleFrom(
                        backgroundColor: Colors.white.withValues(alpha: 0.2),
                        foregroundColor: Colors.white,
                      ),
                      onPressed: () => Navigator.of(context).pop(),
                      icon: const Icon(Icons.arrow_back_ios_new_rounded, size: 18),
                    ),
                    const SizedBox(width: 12),
                    const Expanded(
                      child: Text(
                        'Đăng ký tài khoản',
                        style: TextStyle(
                          color: Colors.white,
                          fontSize: 20,
                          fontWeight: FontWeight.w800,
                        ),
                      ),
                    ),
                  ],
                ),
              ),

              // 2. Overlapping Form Body
              Transform.translate(
                offset: const Offset(0, -26),
                child: Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 18),
                  child: Form(
                    key: _formKey,
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.stretch,
                      children: [
                        // Visual Role Cards
                        Row(
                          children: [
                            Expanded(
                              child: _RoleOptionCard(
                                title: 'Khách hàng',
                                subtitle: 'Gọi cứu hộ khẩn cấp',
                                icon: Icons.directions_car_filled_rounded,
                                selected: _role == 'CUSTOMER',
                                onTap: () => setState(() => _role = 'CUSTOMER'),
                              ),
                            ),
                            const SizedBox(width: 12),
                            Expanded(
                              child: _RoleOptionCard(
                                title: 'Thợ / Gara',
                                subtitle: 'Đối tác nhận đơn SOS',
                                icon: Icons.handyman_rounded,
                                selected: _role == 'RESCUER',
                                onTap: () => setState(() => _role = 'RESCUER'),
                              ),
                            ),
                          ],
                        ),
                        const SizedBox(height: 16),

                        // Section 1: Personal Info Card
                        Container(
                          padding: const EdgeInsets.all(20),
                          decoration: BoxDecoration(
                            color: Colors.white,
                            borderRadius: BorderRadius.circular(24),
                            boxShadow: [
                              BoxShadow(
                                color: const Color(0xFF0F172A).withValues(alpha: 0.06),
                                blurRadius: 24,
                                offset: const Offset(0, 10),
                              ),
                            ],
                          ),
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              const _SectionHeader(
                                icon: Icons.person_rounded,
                                title: 'Thông tin tài khoản',
                                badgeColor: AppColors.primary,
                              ),
                              const SizedBox(height: 16),
                              TextFormField(
                                controller: _nameCtrl,
                                textInputAction: TextInputAction.next,
                                decoration: const InputDecoration(
                                  labelText: 'Họ và tên *',
                                  hintText: 'VD: Nguyễn Văn An',
                                  filled: true,
                                  fillColor: Color(0xFFF8FAFC),
                                  prefixIcon: Icon(Icons.badge_outlined),
                                ),
                                validator: (v) => (v == null || v.trim().length < 2)
                                    ? 'Vui lòng nhập họ và tên'
                                    : null,
                              ),
                              const SizedBox(height: 12),
                              TextFormField(
                                controller: _phoneCtrl,
                                keyboardType: TextInputType.phone,
                                textInputAction: TextInputAction.next,
                                decoration: const InputDecoration(
                                  labelText: 'Số điện thoại *',
                                  hintText: 'VD: 0912345678',
                                  filled: true,
                                  fillColor: Color(0xFFF8FAFC),
                                  prefixIcon: Icon(Icons.phone_iphone_rounded),
                                ),
                                validator: (v) {
                                  if (v == null || v.trim().isEmpty) {
                                    return 'Vui lòng nhập số điện thoại';
                                  }
                                  if (!RegExp(r'^(0|\+84)[0-9]{9,10}$')
                                      .hasMatch(v.trim())) {
                                    return 'Số điện thoại Việt Nam không hợp lệ';
                                  }
                                  return null;
                                },
                              ),
                              const SizedBox(height: 12),
                              TextFormField(
                                controller: _emailCtrl,
                                keyboardType: TextInputType.emailAddress,
                                textInputAction: TextInputAction.next,
                                decoration: const InputDecoration(
                                  labelText: 'Địa chỉ Email (khuyên dùng)',
                                  hintText: 'example@gmail.com',
                                  filled: true,
                                  fillColor: Color(0xFFF8FAFC),
                                  prefixIcon: Icon(Icons.alternate_email_rounded),
                                ),
                              ),
                              const SizedBox(height: 12),
                              TextFormField(
                                controller: _passwordCtrl,
                                obscureText: _obscurePassword,
                                textInputAction: TextInputAction.next,
                                decoration: InputDecoration(
                                  labelText: 'Mật khẩu *',
                                  hintText: 'Tối thiểu 6 ký tự',
                                  filled: true,
                                  fillColor: const Color(0xFFF8FAFC),
                                  prefixIcon: const Icon(Icons.lock_outline_rounded),
                                  suffixIcon: IconButton(
                                    onPressed: () => setState(
                                      () => _obscurePassword = !_obscurePassword,
                                    ),
                                    icon: Icon(
                                      _obscurePassword
                                          ? Icons.visibility_outlined
                                          : Icons.visibility_off_outlined,
                                      size: 20,
                                    ),
                                  ),
                                ),
                                validator: (v) => (v == null || v.length < 6)
                                    ? 'Mật khẩu phải từ 6 ký tự'
                                    : null,
                              ),
                              const SizedBox(height: 12),
                              TextFormField(
                                controller: _confirmPasswordCtrl,
                                obscureText: _obscureConfirm,
                                decoration: InputDecoration(
                                  labelText: 'Xác nhận mật khẩu *',
                                  hintText: 'Nhập lại mật khẩu',
                                  filled: true,
                                  fillColor: const Color(0xFFF8FAFC),
                                  prefixIcon: const Icon(Icons.verified_user_outlined),
                                  suffixIcon: IconButton(
                                    onPressed: () => setState(
                                      () => _obscureConfirm = !_obscureConfirm,
                                    ),
                                    icon: Icon(
                                      _obscureConfirm
                                          ? Icons.visibility_outlined
                                          : Icons.visibility_off_outlined,
                                      size: 20,
                                    ),
                                  ),
                                ),
                                validator: (v) => v != _passwordCtrl.text
                                    ? 'Mật khẩu xác nhận không khớp'
                                    : null,
                              ),
                            ],
                          ),
                        ),

                        // Section 2: Rescuer KYC Card (Animated)
                        AnimatedSize(
                          duration: const Duration(milliseconds: 260),
                          curve: Curves.easeInOut,
                          child: _role != 'RESCUER'
                              ? const SizedBox.shrink()
                              : Padding(
                                  padding: const EdgeInsets.only(top: 16),
                                  child: Container(
                                    padding: const EdgeInsets.all(20),
                                    decoration: BoxDecoration(
                                      color: Colors.white,
                                      borderRadius: BorderRadius.circular(24),
                                      border: Border.all(
                                        color: AppColors.primary.withValues(alpha: 0.25),
                                      ),
                                      boxShadow: [
                                        BoxShadow(
                                          color: const Color(0xFF0F172A)
                                              .withValues(alpha: 0.06),
                                          blurRadius: 24,
                                          offset: const Offset(0, 10),
                                        ),
                                      ],
                                    ),
                                    child: Column(
                                      crossAxisAlignment: CrossAxisAlignment.start,
                                      children: [
                                        const _SectionHeader(
                                          icon: Icons.storefront_rounded,
                                          title: 'Hồ sơ Gara / Đối tác cứu hộ (KYC)',
                                          badgeColor: AppColors.accepted,
                                        ),
                                        const SizedBox(height: 16),
                                        TextFormField(
                                          controller: _garageNameCtrl,
                                          decoration: const InputDecoration(
                                            labelText: 'Tên Gara / Đội cứu hộ *',
                                            hintText: 'VD: Gara Cứu Hộ Sài Gòn 24h',
                                            filled: true,
                                            fillColor: Color(0xFFF8FAFC),
                                            prefixIcon: Icon(Icons.garage_outlined),
                                          ),
                                          validator: (v) => _role == 'RESCUER' &&
                                                  (v == null || v.trim().length < 2)
                                              ? 'Nhập tên gara hoặc đội cứu hộ'
                                              : null,
                                        ),
                                        const SizedBox(height: 12),
                                        TextFormField(
                                          controller: _addressCtrl,
                                          maxLines: 2,
                                          decoration: const InputDecoration(
                                            labelText: 'Địa chỉ trạm hoạt động *',
                                            hintText: 'Số nhà, tên đường, quận/huyện...',
                                            filled: true,
                                            fillColor: Color(0xFFF8FAFC),
                                            prefixIcon: Icon(Icons.location_on_outlined),
                                          ),
                                          validator: (v) => _role == 'RESCUER' &&
                                                  (v == null || v.trim().length < 5)
                                              ? 'Nhập địa chỉ chi tiết'
                                              : null,
                                        ),
                                        const SizedBox(height: 12),
                                        TextFormField(
                                          controller: _cccdCtrl,
                                          keyboardType: TextInputType.number,
                                          decoration: const InputDecoration(
                                            labelText: 'Số CCCD / Định danh cá nhân *',
                                            filled: true,
                                            fillColor: Color(0xFFF8FAFC),
                                            prefixIcon: Icon(Icons.credit_card_rounded),
                                          ),
                                          validator: (v) => _role == 'RESCUER' &&
                                                  (v == null || v.trim().length < 9)
                                              ? 'Nhập số CCCD hợp lệ'
                                              : null,
                                        ),
                                        const SizedBox(height: 12),
                                        Row(
                                          children: [
                                            Expanded(
                                              child: TextFormField(
                                                controller: _businessLicenseCtrl,
                                                decoration: const InputDecoration(
                                                  labelText: 'Mã GPKD (nếu có)',
                                                  filled: true,
                                                  fillColor: Color(0xFFF8FAFC),
                                                ),
                                              ),
                                            ),
                                            const SizedBox(width: 10),
                                            Expanded(
                                              child: TextFormField(
                                                controller: _driverLicenseCtrl,
                                                decoration: const InputDecoration(
                                                  labelText: 'Hạng bằng lái cẩu',
                                                  filled: true,
                                                  fillColor: Color(0xFFF8FAFC),
                                                ),
                                              ),
                                            ),
                                          ],
                                        ),
                                        const SizedBox(height: 14),
                                        const Text(
                                          'Phương tiện nhận hỗ trợ:',
                                          style: TextStyle(
                                            fontSize: 13,
                                            fontWeight: FontWeight.w700,
                                            color: AppColors.navy,
                                          ),
                                        ),
                                        const SizedBox(height: 8),
                                        Wrap(
                                          spacing: 10,
                                          children: [
                                            FilterChip(
                                              avatar: const Icon(
                                                Icons.two_wheeler_rounded,
                                                size: 17,
                                              ),
                                              label: const Text('Xe máy / Mô tô'),
                                              selected: _supportMoto,
                                              selectedColor: AppColors.primarySoft,
                                              onSelected: (v) =>
                                                  setState(() => _supportMoto = v),
                                            ),
                                            FilterChip(
                                              avatar: const Icon(
                                                Icons.directions_car_rounded,
                                                size: 17,
                                              ),
                                              label: const Text('Ô tô / Xe cẩu'),
                                              selected: _supportCar,
                                              selectedColor: AppColors.primarySoft,
                                              onSelected: (v) =>
                                                  setState(() => _supportCar = v),
                                            ),
                                          ],
                                        ),
                                      ],
                                    ),
                                  ),
                                ),
                        ),

                        const SizedBox(height: 22),

                        // Submit CTA
                        DecoratedBox(
                          decoration: BoxDecoration(
                            gradient: const LinearGradient(
                              colors: [Color(0xFFFF6340), AppColors.primary],
                              begin: Alignment.centerLeft,
                              end: Alignment.centerRight,
                            ),
                            borderRadius: BorderRadius.circular(16),
                            boxShadow: [
                              BoxShadow(
                                color: AppColors.primary.withValues(alpha: 0.35),
                                blurRadius: 18,
                                offset: const Offset(0, 8),
                              ),
                            ],
                          ),
                          child: ElevatedButton(
                            style: ElevatedButton.styleFrom(
                              backgroundColor: Colors.transparent,
                              foregroundColor: Colors.white,
                              shadowColor: Colors.transparent,
                              minimumSize: const Size(double.infinity, 54),
                              shape: RoundedRectangleBorder(
                                borderRadius: BorderRadius.circular(16),
                              ),
                            ),
                            onPressed: isLoading ? null : _submit,
                            child: isLoading
                                ? const SizedBox(
                                    width: 22,
                                    height: 22,
                                    child: CircularProgressIndicator(
                                      strokeWidth: 2.5,
                                      color: Colors.white,
                                    ),
                                  )
                                : Text(
                                    _role == 'RESCUER'
                                        ? 'Gửi hồ sơ đăng ký Đối tác'
                                        : 'Tạo tài khoản ngay',
                                    style: const TextStyle(
                                      fontSize: 15.5,
                                      fontWeight: FontWeight.w800,
                                    ),
                                  ),
                          ),
                        ),
                        const SizedBox(height: 14),
                        Row(
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            const Text(
                              'Đã có tài khoản? ',
                              style: TextStyle(color: AppColors.textSecondary),
                            ),
                            TextButton(
                              onPressed: () => Navigator.of(context).pop(),
                              child: const Text(
                                'Đăng nhập',
                                style: TextStyle(
                                  color: AppColors.primary,
                                  fontWeight: FontWeight.w800,
                                ),
                              ),
                            ),
                          ],
                        ),
                      ],
                    ),
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _RoleOptionCard extends StatelessWidget {
  final String title;
  final String subtitle;
  final IconData icon;
  final bool selected;
  final VoidCallback onTap;

  const _RoleOptionCard({
    required this.title,
    required this.subtitle,
    required this.icon,
    required this.selected,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return InkWell(
      borderRadius: BorderRadius.circular(20),
      onTap: onTap,
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 220),
        padding: const EdgeInsets.all(14),
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(20),
          border: Border.all(
            color: selected ? AppColors.primary : Colors.white,
            width: 2,
          ),
          boxShadow: [
            BoxShadow(
              color: selected
                  ? AppColors.primary.withValues(alpha: 0.16)
                  : const Color(0xFF0F172A).withValues(alpha: 0.06),
              blurRadius: 18,
              offset: const Offset(0, 8),
            ),
          ],
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Container(
                  width: 40,
                  height: 40,
                  decoration: BoxDecoration(
                    color: selected ? AppColors.primarySoft : const Color(0xFFF1F5F9),
                    borderRadius: BorderRadius.circular(12),
                  ),
                  child: Icon(
                    icon,
                    color: selected ? AppColors.primary : AppColors.textSecondary,
                    size: 22,
                  ),
                ),
                Icon(
                  selected
                      ? Icons.check_circle_rounded
                      : Icons.radio_button_unchecked_rounded,
                  color: selected ? AppColors.primary : AppColors.border,
                  size: 20,
                ),
              ],
            ),
            const SizedBox(height: 10),
            Text(
              title,
              style: TextStyle(
                fontSize: 14.5,
                fontWeight: FontWeight.w800,
                color: selected ? AppColors.navy : AppColors.textPrimary,
              ),
            ),
            const SizedBox(height: 2),
            Text(
              subtitle,
              style: const TextStyle(
                fontSize: 11.5,
                color: AppColors.textSecondary,
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _SectionHeader extends StatelessWidget {
  final IconData icon;
  final String title;
  final Color badgeColor;

  const _SectionHeader({
    required this.icon,
    required this.title,
    required this.badgeColor,
  });

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        Container(
          padding: const EdgeInsets.all(8),
          decoration: BoxDecoration(
            color: badgeColor.withValues(alpha: 0.12),
            borderRadius: BorderRadius.circular(10),
          ),
          child: Icon(icon, color: badgeColor, size: 18),
        ),
        const SizedBox(width: 10),
        Expanded(
          child: Text(
            title,
            style: const TextStyle(
              fontSize: 15.5,
              fontWeight: FontWeight.w800,
              color: AppColors.navy,
            ),
          ),
        ),
      ],
    );
  }
}
