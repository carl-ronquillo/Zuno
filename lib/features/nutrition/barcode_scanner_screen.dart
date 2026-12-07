import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:material_ui/material_ui.dart';
import 'package:mobile_scanner/mobile_scanner.dart';
import 'package:zuno/core/theme/zuno_tokens.dart';
import 'package:zuno/core/widgets/zuno_components.dart';
import 'package:zuno/core/widgets/zuno_loading.dart';
import 'package:zuno/data/database/zuno_database.dart';
import 'package:zuno/data/repositories/nutrition_repository.dart';

/// Barcode scanner backed by local Drift cache + Open Food Facts lookup.
final class BarcodeScannerScreen extends ConsumerStatefulWidget {
  const BarcodeScannerScreen({super.key, required this.dateIso});

  final String dateIso;

  @override
  ConsumerState<BarcodeScannerScreen> createState() =>
      _BarcodeScannerScreenState();
}

final class _BarcodeScannerScreenState
    extends ConsumerState<BarcodeScannerScreen> {
  final _manualCtrl = TextEditingController();
  bool _searching = false;
  FoodsTableData? _found;
  String? _status;

  @override
  void dispose() {
    _manualCtrl.dispose();
    super.dispose();
  }

  Future<void> _lookup(String code) async {
    if (_searching || code.trim().isEmpty) return;
    setState(() {
      _searching = true;
      _status = 'Looking up $code...';
    });
    final food = await ref
        .read(nutritionRepositoryProvider)
        .lookupBarcode(code);
    if (mounted) {
      setState(() {
        _searching = false;
        _found = food;
        _status = food == null
            ? 'Barcode $code not found on Open Food Facts.'
            : null;
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    final colors = ZunoColors.of(context);
    return Scaffold(
      backgroundColor: colors.background,
      appBar: AppBar(
        title: Text(
          'BARCODE SCAN',
          style: ZunoTextStyles.headingLarge(colors.text),
        ),
      ),
      body: Column(
        children: <Widget>[
          SizedBox(
            height: 240,
            child: MobileScanner(
              onDetect: (capture) {
                for (final b in capture.barcodes) {
                  final raw = b.rawValue;
                  if (raw != null && raw.isNotEmpty) {
                    _lookup(raw);
                    break;
                  }
                }
              },
            ),
          ),
          Expanded(
            child: ListView(
              padding: const EdgeInsets.all(ZunoSpacing.s16),
              children: <Widget>[
                Row(
                  children: <Widget>[
                    Expanded(
                      child: TextField(
                        controller: _manualCtrl,
                        keyboardType: TextInputType.number,
                        decoration: const InputDecoration(
                          labelText: 'OR ENTER BARCODE',
                        ),
                      ),
                    ),
                    const SizedBox(width: ZunoSpacing.s8),
                    ZunoButton(
                      label: 'FIND',
                      fullWidth: false,
                      onPressed: () => _lookup(_manualCtrl.text),
                    ),
                  ],
                ),
                const SizedBox(height: ZunoSpacing.s16),
                if (_searching) const Center(child: DotScanner()),
                if (_status != null)
                  ZunoCard(
                    child: Text(
                      _status!,
                      style: ZunoTextStyles.bodyMedium(colors.textSecondary),
                    ),
                  ),
                if (_found != null) ...<Widget>[
                  ZunoCard(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: <Widget>[
                        Text(
                          _found!.name,
                          style: ZunoTextStyles.headingMedium(colors.text),
                        ),
                        const SizedBox(height: ZunoSpacing.s4),
                        Text(
                          '${_found!.kcalPer100g.round()} kcal / 100g (P${_found!.proteinPer100g.round()} C${_found!.carbsPer100g.round()} F${_found!.fatPer100g.round()})',
                          style: ZunoTextStyles.labelMono(colors.textSecondary),
                        ),
                        const SizedBox(height: ZunoSpacing.s12),
                        ZunoButton(
                          label: 'LOG 100G TO SNACK',
                          onPressed: () async {
                            await ref
                                .read(nutritionRepositoryProvider)
                                .logFoodItem(
                                  loggedOn: widget.dateIso,
                                  mealType: 'snack',
                                  food: _found!,
                                  grams: 100,
                                );
                            if (context.mounted) Navigator.pop(context);
                          },
                        ),
                      ],
                    ),
                  ),
                ],
              ],
            ),
          ),
        ],
      ),
    );
  }
}
