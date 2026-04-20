import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../../../l10n/app_localizations.dart';
import '../../core/app_state.dart';
import '../../core/models.dart';
import '../../core/theme.dart';

class EditProfilePage extends StatefulWidget {
  static const route = '/edit-profile';
  const EditProfilePage({super.key});

  @override
  State<EditProfilePage> createState() => _EditProfilePageState();
}

class _EditProfilePageState extends State<EditProfilePage> {
  final _formKey = GlobalKey<FormState>();
  late final TextEditingController name;
  late final TextEditingController phone;
  late final TextEditingController location;
  late final TextEditingController mainCrop;

  @override
  void initState() {
    super.initState();
    final p = context.read<AppState>().profile;
    name = TextEditingController(text: p.name);
    phone = TextEditingController(text: p.phone);
    location = TextEditingController(text: p.location);
    mainCrop = TextEditingController(text: p.mainCrop);
  }

  @override
  void dispose() {
    name.dispose();
    phone.dispose();
    location.dispose();
    mainCrop.dispose();
    super.dispose();
  }

  void _handleSave() {
    if (_formKey.currentState!.validate()) {
      context.read<AppState>().updateProfile(
            UserProfile(
              name: name.text,
              phone: phone.text,
              location: location.text,
              mainCrop: mainCrop.text,
            ),
          );
      Navigator.of(context).pop();
    }
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    return Scaffold(
      backgroundColor: AppColors.bg,
      appBar: AppBar(
        title: Text(l10n.editProfile, style: const TextStyle(fontWeight: FontWeight.w900)),
        leading: IconButton(icon: const Icon(Icons.arrow_back_rounded), onPressed: () => Navigator.of(context).pop()),
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Form(
          key: _formKey,
          child: Column(
            children: [
              _Field(
                label: l10n.name,
                controller: name,
                validator: (v) => (v == null || v.isEmpty) ? l10n.validationRequired : null,
              ),
              _Field(
                label: l10n.phone,
                controller: phone,
                validator: (v) => (v == null || v.isEmpty) ? l10n.validationRequired : null,
              ),
              _Field(
                label: l10n.location,
                controller: location,
                validator: (v) => (v == null || v.isEmpty) ? l10n.validationRequired : null,
              ),
              _Field(
                label: l10n.mainCrop,
                controller: mainCrop,
                validator: (v) => (v == null || v.isEmpty) ? l10n.validationRequired : null,
              ),
              const SizedBox(height: 40),
              SizedBox(
                width: double.infinity,
                child: ElevatedButton(
                  onPressed: _handleSave,
                  style: ElevatedButton.styleFrom(
                    backgroundColor: AppColors.primary,
                    foregroundColor: Colors.white,
                    shape: const StadiumBorder(),
                    padding: const EdgeInsets.symmetric(vertical: 16),
                  ),
                  child: Text(l10n.save, style: const TextStyle(fontWeight: FontWeight.w900, fontSize: 18)),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _Field extends StatelessWidget {
  final String label;
  final TextEditingController controller;
  final String? Function(String?)? validator;

  const _Field({required this.label, required this.controller, this.validator});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 16),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Padding(
            padding: const EdgeInsets.only(left: 12, bottom: 6),
            child: Text(
              label.toUpperCase(),
              style: TextStyle(fontSize: 12, fontWeight: FontWeight.w900, letterSpacing: 1.4, color: AppColors.text.withOpacity(0.8)),
            ),
          ),
          Container(
            decoration: BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.circular(20),
              border: Border.all(color: const Color.fromRGBO(149, 183, 136, 0.2)),
            ),
            padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 4),
            child: TextFormField(
              controller: controller,
              validator: validator,
              decoration: const InputDecoration(border: InputBorder.none),
              style: const TextStyle(color: AppColors.text),
            ),
          ),
        ],
      ),
    );
  }
}
