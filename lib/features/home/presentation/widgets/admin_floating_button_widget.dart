import 'package:al_attrash/core/constants/app_responsive_constants.dart';
import 'package:al_attrash/features/home/presentation/widgets/admin_action_options_sheet.dart';
import 'package:flutter/material.dart';

class AdminFloatingButtonWidget extends StatelessWidget {
  const AdminFloatingButtonWidget({super.key});

  @override
  Widget build(BuildContext context) {
    final colorScheme = Theme.of(context).colorScheme;

    return FloatingActionButton(
      heroTag: 'admin_home_fab', // لتجنب التعارض في Hero Animations
      backgroundColor: colorScheme.primary,
      foregroundColor: colorScheme.onPrimary,
      elevation: 4.0,
      shape: const CircleBorder(), // لضمان الشكل الدائري التام
      onPressed: () => _showAdminOptionsBottomSheet(context),
      child: Icon(
        Icons
            .admin_panel_settings_rounded, // أو Icons.dashboard_customize_rounded
        size: 26.0.rSp,
      ),
    );
  }

  void _showAdminOptionsBottomSheet(BuildContext context) {
    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      backgroundColor: Colors.transparent,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(
          top: Radius.circular(AppRadius.r20),
        ),
      ),
      builder: (bottomSheetContext) {
        return const AdminActionOptionsSheet();
      },
    );
  }
}
