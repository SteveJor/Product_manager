import 'dart:io';

import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/svg.dart';
import 'package:image_picker/image_picker.dart';
import 'package:product_manager/app/resources/assets.dart';
import 'package:product_manager/screens/shared/widget/section_form_widget.dart';
import '../../../../app/config/colors.dart';
import '../../../shared/widget/appBar_widget.dart';
import '../../../shared/widget/bottom_action_button.dart';
import '../../../shared/widget/formItem.dart';

class HomePage extends StatefulWidget {
  const HomePage({super.key, this.onSubmit});

  final void Function(List<XFile> files, String informations)? onSubmit;

  static Route<void> route() {
    return MaterialPageRoute<void>(builder: (_) => const HomePage());
  }

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  // ─── State ────────────────────────────────────────────────────────────────

  final TextEditingController _informationsController = TextEditingController();
  final ImagePicker _picker = ImagePicker();

  /// Fichiers sélectionnés (images uniquement), max [_maxFiles].
  final List<XFile> _selectedFiles = [];

  static const int _maxFiles = 3;
  bool _isLoading = false;
  bool _showValidationErrors = false;

  // ─── Validation ───────────────────────────────────────────────────────────

  bool get _isValid => _selectedFiles.isNotEmpty;

  // ─── Media picker ─────────────────────────────────────────────────────────

  /// Affiche un bottom sheet pour choisir la source (galerie ou appareil photo).
  void _showPickerSourceSheet() {
    if (_selectedFiles.length >= _maxFiles) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text('Maximum $_maxFiles fichiers autorisés.'),
          backgroundColor: ColorsApp.primary,
        ),
      );
      return;
    }

    showModalBottomSheet(
      context: context,
      backgroundColor: ColorsApp.surfaceDark,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(10)),
      ),
      builder: (_) => SafeArea(
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 15),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              SizedBox(height: 15),
              Text(
                'Ajouter une photo',
                style: TextStyle(
                  fontSize: 18.sp,
                  fontWeight: FontWeight.w500,
                  color: ColorsApp.primary,
                ),
              ),
              const SizedBox(height: 15),
              Row(
                children: [
                  Expanded(
                    child: _SourceTile(
                      icon: "assets/icons/image.svg",
                      label: 'Galerie',
                      onTap: () {
                        Navigator.pop(context);
                        _pickImage(ImageSource.gallery);
                      },
                    ),
                  ),
                  const SizedBox(width: 12),
                  Expanded(
                    child: _SourceTile(
                      icon: "assets/icons/camera.svg",
                      label: 'Caméra',
                      onTap: () {
                        Navigator.pop(context);
                        // Délai pour laisser le bottom sheet se fermer
                        // avant d'ouvrir la caméra (évite le crash sur Android)
                        Future.delayed(
                          const Duration(milliseconds: 300),
                          () => _pickImage(ImageSource.camera),
                        );
                      },
                    ),
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }

  Future<void> _pickImage(ImageSource source) async {
    if (!mounted) return;

    try {
      final XFile? file = await _picker.pickImage(
        source: source,
        imageQuality: 85,
        // Limite la résolution pour éviter les crashs mémoire sur certains appareils
        maxWidth: 1920,
        maxHeight: 1920,
      );

      if (file == null) return; // Annulé par l'utilisateur

      if (!mounted) return;

      if (_selectedFiles.length < _maxFiles) {
        setState(() => _selectedFiles.add(file));
      }
    } on PlatformException catch (e) {
      debugPrint('PlatformException caméra/galerie : ${e.code} — ${e.message}');
      if (!mounted) return;

      String message;
      switch (e.code) {
        case 'camera_access_denied':
        case 'photo_access_denied':
          message =
              'Accès refusé. Veuillez autoriser l\'accès dans les paramètres.';
          break;
        case 'invalid_image':
          message = 'Le fichier sélectionné est invalide.';
          break;
        default:
          message = 'Impossible d\'accéder à la caméra ou à la galerie.';
      }

      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text(message), backgroundColor: Colors.red.shade700),
      );
    } catch (e) {
      debugPrint('Erreur inattendue sélection image : $e');
      if (!mounted) return;
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: const Text('Une erreur inattendue est survenue.'),
          backgroundColor: Colors.red.shade700,
        ),
      );
    }
  }

  void _removeFile(int index) {
    setState(() => _selectedFiles.removeAt(index));
  }

  // ─── Bottom sheet texte ───────────────────────────────────────────────────

  void _showTextBottomSheet({
    required TextEditingController controller,
    required String title,
  }) {
    final tempController = TextEditingController(text: controller.text);

    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(10)),
      ),
      backgroundColor: ColorsApp.surfaceDark,
      builder: (ctx) {
        return Padding(
          padding: EdgeInsets.only(
            bottom: MediaQuery.of(ctx).viewInsets.bottom,
          ),
          child: Container(
            padding: const EdgeInsets.all(20),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Text(
                      title,
                      style: TextStyle(
                        fontSize: 18.sp,
                        fontWeight: FontWeight.w500,
                        color: ColorsApp.primary,
                      ),
                    ),
                    InkWell(
                      onTap: () {
                        setState(() {
                          controller.text = tempController.text.trim();
                        });
                        Navigator.pop(ctx);
                      },
                      child: Padding(
                        padding: const EdgeInsets.all(8.0),
                        child: Text(
                          'Ok',
                          style: TextStyle(
                            fontSize: 18,
                            color: ColorsApp.primary,
                            fontWeight: FontWeight.w500,
                          ),
                        ),
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 15),
                TextFormField(
                  controller: tempController,
                  keyboardType: TextInputType.multiline,
                  maxLines: 5,
                  textCapitalization: TextCapitalization.sentences,

                  decoration: InputDecoration(
                    labelStyle: TextStyle(color: ColorsApp.textPrimary),
                    border: OutlineInputBorder(
                      borderSide: const BorderSide(color: Colors.grey),
                      borderRadius: BorderRadius.circular(15),
                    ),
                    enabledBorder: const OutlineInputBorder(
                      borderSide: BorderSide(color: Colors.grey),
                    ),
                    focusedBorder: OutlineInputBorder(
                      borderSide: BorderSide(color: ColorsApp.border, width: 2),
                    ),
                    hintText: 'Saisir $title',
                  ),
                  autofocus: true,
                ),
                SizedBox(height: 15),
              ],
            ),
          ),
        );
      },
    );
  }

  // ─── Submit ───────────────────────────────────────────────────────────────

  void _handleSubmit() {
    setState(() => _showValidationErrors = true);
    if (!_isValid) return;

    widget.onSubmit?.call(
      List.unmodifiable(_selectedFiles),
      _informationsController.text.trim(),
    );
  }

  // ─── Lifecycle ────────────────────────────────────────────────────────────

  @override
  void dispose() {
    _informationsController.dispose();
    super.dispose();
  }

  // ─── Build ────────────────────────────────────────────────────────────────

  @override
  Widget build(BuildContext context) {
    final remaining = _maxFiles - _selectedFiles.length;
    final hasError = _showValidationErrors && !_isValid;

    return Scaffold(
      backgroundColor: ColorsApp.surfaceDark,
      appBar: AppbarWidget(title: 'Nouveau produit'),
      body: SingleChildScrollView(
        padding: const EdgeInsets.symmetric(horizontal: 15.0),
        child: Column(
          children: [
            const SizedBox(height: 15),
            Opacity(
              opacity: 0.9,
              child: Image.asset(Assets.register_product, height: 180),
            ),
            SizedBox(height: 10),
            Padding(
              padding: EdgeInsets.symmetric(vertical: 10.w),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  // SvgPicture.asset(
                  //   iconPath,
                  //   width: 22,
                  //   height: 22,
                  //   color: Colors.grey,
                  // ),
                  // SizedBox(width: 5.w),
                  Text(
                    "Photos du produit",
                    style: TextStyle(
                      fontSize: 16.sp,
                      // fontWeight: FontWeight.w500,
                      color: ColorsApp.textSecondary,
                    ),
                  ),
                ],
              ),
            ),
            // ── Section images ───────────────────────────────────────────────
            // SectionFormWidget(
            //   title: 'Photos du produit',
            //   iconPath: 'iconPath',
            //   children: [
            _MediaSection(
              files: _selectedFiles,
              maxFiles: _maxFiles,
              remaining: remaining,
              hasError: hasError,
              onAdd: _showPickerSourceSheet,
              onRemove: _removeFile,
            ),

            //   ],
            // ),

            // ── Section informations supplémentaires ─────────────────────────
            SectionFormWidget(
              title: 'Informations supplémentaires',
              iconPath: 'iconPath',
              children: [
                FormItem(
                  label: 'Informations',
                  controller: _informationsController,
                  onTap: (label, controller, type, validator) {
                    _showTextBottomSheet(controller: controller, title: label);
                  },
                  type: TextInputType.text,
                ),
              ],
            ),

            const SizedBox(height: 20),
          ],
        ),
      ),
      bottomNavigationBar: BottomActionButton(
        label: 'Enregistrer',
        iconUrl: 'assets/icons/product.svg',
        onPressed: _handleSubmit,
        isLoading: _isLoading,
        canPress: true,
      ),
    );
  }
}

// ─────────────────────────────────────────────────────────────────────────────
// Widget : section médias
// ─────────────────────────────────────────────────────────────────────────────

class _MediaSection extends StatelessWidget {
  const _MediaSection({
    required this.files,
    required this.maxFiles,
    required this.remaining,
    required this.hasError,
    required this.onAdd,
    required this.onRemove,
  });

  final List<XFile> files;
  final int maxFiles;
  final int remaining;
  final bool hasError;
  final VoidCallback onAdd;
  final void Function(int index) onRemove;

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const SizedBox(height: 12),

        // Grille des fichiers sélectionnés + bouton ajout
        GridView.count(
          crossAxisCount: 3,
          shrinkWrap: true,
          physics: const NeverScrollableScrollPhysics(),
          crossAxisSpacing: 10,
          mainAxisSpacing: 10,
          children: [
            // Tuiles des fichiers existants
            for (int i = 0; i < files.length; i++)
              _MediaTile(file: files[i], onRemove: () => onRemove(i)),

            // Bouton d'ajout (affiché tant qu'on n'a pas atteint le max)
            if (files.length < maxFiles) _AddTile(onTap: onAdd),
          ],
        ),
        SizedBox(height: 10),
      ],
    );
  }
}

// ─────────────────────────────────────────────────────────────────────────────
// Widget : tuile d'un fichier sélectionné
// ─────────────────────────────────────────────────────────────────────────────

class _MediaTile extends StatelessWidget {
  const _MediaTile({required this.file, required this.onRemove});

  final XFile file;
  final VoidCallback onRemove;

  @override
  Widget build(BuildContext context) {
    return Stack(
      fit: StackFit.expand,
      children: [
        // Aperçu image
        GestureDetector(
          onTap: () => _showImagePreview(context, file),
          child: ClipRRect(
            borderRadius: BorderRadius.circular(10),
            child: Image.file(File(file.path), fit: BoxFit.cover),
          ),
        ),

        // Bouton suppression
        Positioned(
          top: 4,
          right: 4,
          child: GestureDetector(
            onTap: onRemove,
            child: Container(
              width: 22,
              height: 22,
              decoration: BoxDecoration(
                color: Colors.black.withOpacity(0.65),
                shape: BoxShape.circle,
              ),
              child: const Icon(Icons.close, size: 14, color: Colors.white),
            ),
          ),
        ),
      ],
    );
  }
}

void _showImagePreview(BuildContext context, XFile file) {
  Navigator.of(context).push(
    MaterialPageRoute(
      builder: (_) => Scaffold(
        backgroundColor: ColorsApp.surface,

        appBar: AppBar(
          backgroundColor: Colors.transparent,
          elevation: 0,
          iconTheme: const IconThemeData(color: ColorsApp.primary),
        ),
        body: Center(
          child: InteractiveViewer(child: _buildFullImageWidget(file)),
        ),
      ),
    ),
  );
}

Widget _buildFullImageWidget(XFile file) {
  return Image.file(File(file.path));
}

// ─────────────────────────────────────────────────────────────────────────────
// Widget : bouton "Ajouter"
// ─────────────────────────────────────────────────────────────────────────────

class _AddTile extends StatelessWidget {
  const _AddTile({required this.onTap});

  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        decoration: BoxDecoration(
          color: ColorsApp.surface,
          border: Border.all(color: ColorsApp.border),
          borderRadius: BorderRadius.circular(10),
        ),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            SvgPicture.asset(
              "assets/icons/add_image.svg",
              color: ColorsApp.primary.withOpacity(0.9),
              height: 35,
            ),
            SizedBox(height: 5),
            Text(
              'Ajouter',
              style: TextStyle(
                fontSize: 14.sp,
                color: ColorsApp.primary.withOpacity(0.85),
                fontWeight: FontWeight.w500,
              ),
            ),
          ],
        ),
      ),
    );
  }
}

// ─────────────────────────────────────────────────────────────────────────────
// Widget : tuile source picker
// ─────────────────────────────────────────────────────────────────────────────

class _SourceTile extends StatelessWidget {
  const _SourceTile({
    required this.icon,
    required this.label,
    required this.onTap,
  });

  final String icon;
  final String label;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        padding: const EdgeInsets.symmetric(vertical: 14),
        decoration: BoxDecoration(
          color: ColorsApp.surface,
          border: Border.all(color: ColorsApp.border),
          borderRadius: BorderRadius.circular(12),
        ),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            SvgPicture.asset(icon, color: ColorsApp.primary, height: 30),
            Text(
              label,
              textAlign: TextAlign.center,
              style: TextStyle(
                fontSize: 14,
                color: ColorsApp.textSecondary,
                fontWeight: FontWeight.w500,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
