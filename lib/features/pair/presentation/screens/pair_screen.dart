import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';
import 'package:image_picker/image_picker.dart';
import 'package:mainframe_app/core/constants/theme.dart';
import 'package:mainframe_app/features/pair/presentation/logic/PairScreenCubit/pair_screen_cubit.dart';
import 'package:mainframe_app/injection/injection_container.dart';
import 'package:mainframe_app/router/app_route_constants.dart';
import 'package:mobile_scanner/mobile_scanner.dart';

class PairScreen extends StatefulWidget {
  const PairScreen({super.key});

  @override
  State<PairScreen> createState() => _PairScreenState();
}

class _PairScreenState extends State<PairScreen> {
  final MobileScannerController _mobileScannerController =
      MobileScannerController(
        detectionSpeed: DetectionSpeed.noDuplicates,
        detectionTimeoutMs: 1000,
      );
  final ImagePicker _imagePicker = ImagePicker();
  bool _isPickingImage = false;

  void _handleBarcode(BuildContext context, BarcodeCapture barcodes) {
    if (!mounted) return;

    context.read<PairScreenCubit>().pair(barcodes, _mobileScannerController);
  }

  Future<void> _scanFromGallery(BuildContext context) async {
    if (_isPickingImage) return;
    _isPickingImage = true;

    // Grab these before the async gaps
    final cubit = context.read<PairScreenCubit>();
    final messenger = ScaffoldMessenger.of(context);

    try {
      final image = await _imagePicker.pickImage(source: ImageSource.gallery);
      if (image == null) return; // user cancelled

      final capture = await _mobileScannerController.analyzeImage(image.path);
      if (!mounted) return;

      if (capture == null || capture.barcodes.isEmpty) {
        messenger.showSnackBar(
          const SnackBar(content: Text("No QR code found in that image")),
        );
        return;
      }

      cubit.pair(capture, _mobileScannerController);
    } catch (e) {
      debugPrint("Gallery scan failed: $e");
      if (!mounted) return;
      messenger.showSnackBar(
        const SnackBar(content: Text("Couldn't scan that image")),
      );
    } finally {
      _isPickingImage = false;
    }
  }

  @override
  void dispose() {
    _mobileScannerController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (context) => sl<PairScreenCubit>(),
      child: BlocListener<PairScreenCubit, PairScreenState>(
        listener: (context, state) {
          if (state is PairScreenSuccess) {
            GoRouter.of(context).pushReplacement(Routes.mainAppScreen);
          } else if (state is PairScreenError) {
            ScaffoldMessenger.of(context).showSnackBar(
              SnackBar(
                backgroundColor: ColorsConstants.background,
                content: Text(
                  "Failed to write URL",
                  style: TextStyles.titleMedium.copyWith(
                    color: ColorsConstants.onBackground,
                  ),
                ),
              ),
            );
          }
        },
        child: BlocBuilder<PairScreenCubit, PairScreenState>(
          builder: (context, state) {
            return Scaffold(
              backgroundColor: ColorsConstants.background,
              body: Stack(
                fit: StackFit.expand,
                children: [
                  MobileScanner(
                    controller: _mobileScannerController,
                    onDetect: (barcodes) => _handleBarcode(context, barcodes),
                    placeholderBuilder: (context) => Container(
                      color: ColorsConstants.background,
                      child: Center(
                        child: CircularProgressIndicator.adaptive(
                          backgroundColor: ColorsConstants.green,
                          strokeWidth: 1.5,
                        ),
                      ),
                    ),
                  ),
                  SafeArea(
                    child: Align(
                      alignment: Alignment.bottomCenter,
                      child: Padding(
                        padding: const EdgeInsets.only(bottom: 32),
                        child: ElevatedButton.icon(
                          onPressed: () => _scanFromGallery(context),
                          icon: const Icon(Icons.photo_library),
                          label: const Text("Scan from Gallery"),
                        ),
                      ),
                    ),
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
