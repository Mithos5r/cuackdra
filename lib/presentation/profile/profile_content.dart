import 'package:material_ui/material_ui.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../core/theme/app_colors.dart';
import '../../l10n/app_localizations.dart';
import 'riverpod/profile_provider.dart';
import 'section/authenticated_section.dart';
import 'section/unauthenticated_section.dart';

class ProfileContent extends ConsumerWidget {
  const ProfileContent({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final authenticated = ref.watch(isAuthenticatedProvider);

    return Scaffold(
      backgroundColor: AppColors.background,
      appBar: AppBar(
        title: Text(AppLocalizations.of(context).profile),
        centerTitle: false,
      ),
      body: authenticated
          ? const AuthenticatedSection()
          : const UnauthenticatedSection(),
    );
  }
}
