import 'package:flutter/material.dart';
import 'package:usedev_uninassau/src/services/translation_service.dart';

class TranslatedDescriptionText extends StatefulWidget {
  const TranslatedDescriptionText({
    required this.description,
    required this.style,
    super.key,
  });

  final String description;
  final TextStyle style;

  @override
  State<TranslatedDescriptionText> createState() =>
      _TranslatedDescriptionTextState();
}

class _TranslatedDescriptionTextState extends State<TranslatedDescriptionText> {
  String? _displayText;
  bool _isLoading = true;

  @override
  void initState() {
    super.initState();
    _loadTranslation();
  }

  @override
  void didUpdateWidget(TranslatedDescriptionText oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (oldWidget.description != widget.description) {
      _loadTranslation();
    }
  }

  Future<void> _loadTranslation() async {
    setState(() => _isLoading = true);

    final translated = await TranslationService.instance
        .translateDescriptionToPtBr(widget.description);

    if (!mounted) return;

    setState(() {
      _displayText = translated;
      _isLoading = false;
    });
  }

  @override
  Widget build(BuildContext context) {
    if (_isLoading) {
      return const Padding(
        padding: EdgeInsets.symmetric(vertical: 8),
        child: Center(
          child: SizedBox(
            width: 22,
            height: 22,
            child: CircularProgressIndicator(strokeWidth: 2),
          ),
        ),
      );
    }

    return Text(
      _displayText ?? widget.description,
      style: widget.style,
    );
  }
}
