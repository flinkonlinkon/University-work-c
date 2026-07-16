import 'dart:async';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../../../core/router/route_names.dart';
import '../../../../core/utils/constants.dart';
import '../../../../core/utils/validators.dart';
import '../../../../core/widgets/app_button.dart';
import '../../../../core/widgets/app_text_field.dart';
import '../providers/auth_provider.dart';

class OtpVerificationScreen extends ConsumerStatefulWidget {
  const OtpVerificationScreen({super.key, required this.phoneNumber});

  final String phoneNumber;

  @override
  ConsumerState<OtpVerificationScreen> createState() => _OtpVerificationScreenState();
}

class _OtpVerificationScreenState extends ConsumerState<OtpVerificationScreen> {
  final _formKey = GlobalKey<FormState>();
  final _otpController = TextEditingController();
  Timer? _timer;
  int _secondsLeft = AppDurations.otpResendCooldown.inSeconds;

  @override
  void initState() {
    super.initState();
    _startCooldown();
  }

  void _startCooldown() {
    _secondsLeft = AppDurations.otpResendCooldown.inSeconds;
    _timer?.cancel();
    _timer = Timer.periodic(const Duration(seconds: 1), (timer) {
      if (_secondsLeft == 0) {
        timer.cancel();
      } else {
        setState(() => _secondsLeft--);
      }
    });
  }

  @override
  void dispose() {
    _timer?.cancel();
    _otpController.dispose();
    super.dispose();
  }

  Future<void> _verify() async {
    if (!_formKey.currentState!.validate()) return;
    final user = await ref.read(phoneAuthControllerProvider.notifier).verifyOtp(
          phoneNumber: widget.phoneNumber,
          otp: _otpController.text.trim(),
        );

    if (!mounted) return;
    final result = ref.read(phoneAuthControllerProvider);
    result.whenOrNull(
      error: (error, _) => ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text('Invalid code: $error')),
      ),
    );

    if (user != null) {
      if (user.hasProfile) {
        RouteNames.goToChatList(context);
      } else {
        RouteNames.goToProfileSetup(context);
      }
    }
  }

  Future<void> _resend() async {
    await ref.read(phoneAuthControllerProvider.notifier).sendOtp(widget.phoneNumber);
    _startCooldown();
  }

  @override
  Widget build(BuildContext context) {
    final authState = ref.watch(phoneAuthControllerProvider);

    return Scaffold(
      appBar: AppBar(),
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.symmetric(horizontal: 28),
          child: Form(
            key: _formKey,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text('Enter the code', style: Theme.of(context).textTheme.headlineMedium),
                const SizedBox(height: 8),
                Text(
                  'We sent a 6-digit code to ${widget.phoneNumber}',
                  style: Theme.of(context).textTheme.bodyMedium,
                ),
                const SizedBox(height: 32),
                AppTextField(
                  controller: _otpController,
                  label: 'Verification code',
                  hint: '••••••',
                  keyboardType: TextInputType.number,
                  autofocus: true,
                  maxLength: 6,
                  textInputAction: TextInputAction.done,
                  validator: Validators.otp,
                ),
                const SizedBox(height: 24),
                AppPrimaryButton(
                  label: 'Verify',
                  isLoading: authState.isLoading,
                  onPressed: _verify,
                ),
                const SizedBox(height: 20),
                Center(
                  child: _secondsLeft > 0
                      ? Text(
                          'Resend code in 0:${_secondsLeft.toString().padLeft(2, '0')}',
                          style: Theme.of(context).textTheme.bodySmall,
                        )
                      : TextButton(
                          onPressed: _resend,
                          child: const Text('Resend code'),
                        ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
