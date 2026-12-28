import 'package:flutter/material.dart';
import 'package:oktoast/oktoast.dart';
import 'package:rapidefi/pages/shared/widgets/custom_textfield.dart';

class EDIDPage extends StatefulWidget {
  final String? edid;
  final ValueChanged<String>? onChanged;

  const EDIDPage({super.key, this.edid, this.onChanged});

  @override
  State<EDIDPage> createState() => _EDIDPageState();
}

class _EDIDPageState extends State<EDIDPage> {
  late final TextEditingController _controller = TextEditingController();
  final FocusNode _focusNode = FocusNode();
  final String tip = r'''
  1. Usually used to fix black screens or no signal on Intel 6th–10th generation integrated graphics (integrated GPU EDID only).
  2. On 500-series desktop motherboards (H510/B560/H570/Q570/Z590/W580), inject the real monitor EDID when using integrated GPU HDMI output.
  3. Copy the EDID from the monitor details in RapidEFI for Windows or hdinfo.
  4. Before injecting, select the AAPL0X connector to patch in Advanced Configuration.
  5. EDID is usually 256 or 512 hexadecimal characters.
  ''';

  String? _edidError;

  @override
  void initState() {
    super.initState();
    _initializeEDID();
    _focusNode.addListener(_handleFocusChange);
  }

  @override
  void didUpdateWidget(covariant EDIDPage oldWidget) {
    super.didUpdateWidget(oldWidget);

    if (oldWidget.edid != widget.edid && !_focusNode.hasFocus) {
      _initializeEDID();
    }
  }

  void _initializeEDID() {
    final edidText = _cleanEdid(widget.edid ?? '');
    _controller.text = edidText;
  }

  void _handleFocusChange() {
    if (!_focusNode.hasFocus) {
      _validateAndFormatEdid();
    }
  }

  String _cleanEdid(String edid) {
    return edid.replaceAll(RegExp(r'[\s,，]+'), '');
  }

  void _validateAndFormatEdid() {
    final originalText = _controller.text;
    final edidText = _cleanEdid(originalText);

    String? error;
    if (edidText.isNotEmpty) {
      final isHex = RegExp(r'^[0-9A-Fa-f]+$').hasMatch(edidText);
      if (!isHex) {
        error = 'EDID contains non-hexadecimal characters. Please check the value.';
      } else if (edidText.length != 256 && edidText.length != 512) {
        error = 'EDID must contain 256 or 512 characters; the current length is ${edidText.length}.';
      }
    }

    setState(() {
      _edidError = error;
      if (error == null && edidText.toUpperCase() != originalText) {
        _controller.text = edidText.toUpperCase();
      }
    });

    if (error != null) {
      showToast('The EDID is invalid. Please check it and try again.');
    }
  }

  @override
  Widget build(BuildContext context) {
    final isDarkMode = Theme.of(context).brightness == Brightness.dark;

    return SingleChildScrollView(
      padding: const EdgeInsets.all(16.0),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            tip,
            style: TextStyle(
              fontSize: 14,
              fontWeight: FontWeight.w300,
              color: Colors.grey.shade500,
            ),
          ),
          const SizedBox(height: 10),
          const Text(
            'Inject Monitor EDID (usually 256 or 512 characters):',
            style: TextStyle(fontSize: 15, fontWeight: FontWeight.w600),
          ),
          const SizedBox(height: 10),
          CustomTextField(
            controller: _controller,
            focusNode: _focusNode,
            maxLines: 3,
            expandWidth: true,
            keyboardType: TextInputType.text,
            hintText: 'Enter monitor EDID (usually 256 or 512 characters; line breaks, spaces and commas are handled automatically)',
            hintStyle: TextStyle(
              fontSize: 12,
              color: isDarkMode ? Colors.grey.shade500 : Colors.grey.shade400,
            ),
            border: OutlineInputBorder(
              borderRadius: BorderRadius.circular(5),
            ),
            enabledBorder: OutlineInputBorder(
              borderRadius: BorderRadius.circular(5),
              borderSide: BorderSide(
                color: isDarkMode ? Colors.grey.shade700 : Colors.grey.shade400,
              ),
            ),
            focusedBorder: OutlineInputBorder(
              borderRadius: BorderRadius.circular(5),
              borderSide: BorderSide(
                color: isDarkMode ? Colors.blue.shade300 : Colors.blue,
                width: 2,
              ),
            ),
            errorBorder: OutlineInputBorder(
              borderRadius: BorderRadius.circular(5),
              borderSide: BorderSide(color: Colors.red.shade600),
            ),
            focusedErrorBorder: OutlineInputBorder(
              borderRadius: BorderRadius.circular(5),
              borderSide: BorderSide(color: Colors.red.shade600, width: 2),
            ),
            forceErrorText: _edidError,
            errorStyle: TextStyle(color: Colors.red.shade600),
            onChanged: (value, _) {
              final cleanValue = _cleanEdid(value);
              if (cleanValue.isEmpty) {
                widget.onChanged?.call('');
              } else if (cleanValue.length == 256 || cleanValue.length == 512) {
                widget.onChanged?.call(cleanValue.toUpperCase());
              }
            },
          ),
        ],
      ),
    );
  }

  @override
  void dispose() {
    _focusNode.removeListener(_handleFocusChange);
    _focusNode.dispose();
    _controller.dispose();
    super.dispose();
  }
}
