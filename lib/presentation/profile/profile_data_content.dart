import 'package:cuackdra_ecommerce/core/errors/app_error.dart';
import 'package:cuackdra_ecommerce/core/router/app_router.dart';
import 'package:cuackdra_ecommerce/core/theme/app_colors.dart';
import 'package:cuackdra_ecommerce/l10n/app_localizations.dart';
import 'package:cuackdra_ecommerce/presentation/commons/widgets/cuackdra/screen_app_bar.dart';
import 'package:cuackdra_ecommerce/presentation/commons/widgets/error_state.dart';
import 'package:cuackdra_ecommerce/presentation/commons/widgets/section_title_bar.dart';
import 'package:cuackdra_ecommerce/presentation/commons/widgets/snackbars.dart';
import 'package:cuackdra_ecommerce/presentation/commons/widgets/validated_field.dart';
import 'package:cuackdra_ecommerce/presentation/profile/riverpod/profile_provider.dart';
import 'package:cuackdra_ecommerce/presentation/profile/section/widgets/loyalty_progress_card.dart';
import 'package:cuackdra_ecommerce/presentation/profile/section/widgets/nav_tile.dart';
import 'package:cuackdra_ecommerce/presentation/profile/section/widgets/preferences_card.dart';
import 'package:cuackdra_ecommerce/presentation/profile/section/widgets/profile_actions.dart';
import 'package:cuackdra_ecommerce/presentation/profile/section/widgets/profile_avatar_section.dart';
import 'package:material_ui/material_ui.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

class ProfileDataContent extends ConsumerStatefulWidget {
  const ProfileDataContent({super.key});

  @override
  ConsumerState<ProfileDataContent> createState() => _ProfileDataContentState();
}

class _ProfileDataContentState extends ConsumerState<ProfileDataContent> {
  final bool _notifOn = true;
  final bool _emailOn = true;

  /// Controladores reutilizados entre builds (no se crean en `build`).
  final _nameCtrl = TextEditingController();
  final _emailCtrl = TextEditingController();

  bool _loggingOut = false;

  @override
  void dispose() {
    _nameCtrl.dispose();
    _emailCtrl.dispose();
    super.dispose();
  }

  Future<void> _logout(AppLocalizations l10n) async {
    if (_loggingOut) return;
    final messenger = ScaffoldMessenger.of(context);
    setState(() => _loggingOut = true);
    Object? error;
    try {
      await signOut(ref);
    } catch (e) {
      error = e;
    }
    if (!mounted) return;
    setState(() => _loggingOut = false);
    if (error != null) {
      messenger.showSnackBar(
        SnackBar(content: Text(appErrorUserMessage(l10n, error))),
      );
    }
    // La sesión local ya se limpió (o el modo mock no falla): se vuelve al
    // inicio para no dejar al usuario en una pantalla autenticada.
    context.go(AppRoutes.home);
  }

  @override
  Widget build(BuildContext context) {
    final l = AppLocalizations.of(context);
    final cs = Theme.of(context).colorScheme;
    final tt = Theme.of(context).textTheme;
    final profileAsync = ref.watch(profileContentProvider);

    // Sincroniza los controladores con los datos cargados sin recrearlos.
    final loaded = profileAsync.valueOrNull;
    if (loaded != null) {
      final user = loaded.user;
      if (_nameCtrl.text != user.name) _nameCtrl.text = user.name;
      if (_emailCtrl.text != user.email) _emailCtrl.text = user.email;
    }

    return Scaffold(
      backgroundColor: AppColors.background,
      appBar: CuackdraAppBar(title: l.profileData, subtitle: l.pdSubtitle),
      body: profileAsync.when(
        loading: () => Center(
          child: Semantics(
            label: l.loadingContent,
            liveRegion: true,
            child: const CircularProgressIndicator(),
          ),
        ),
        error: (_, error) => ErrorState(
          onRetry: () => ref.invalidate(profileContentProvider),
          message: errorMessageFor(l, error),
        ),
        data: (content) {
          final user = content.user;
          return ListView(
            padding: const EdgeInsets.fromLTRB(16, 8, 16, 32),
            children: [
              ProfileAvatarSection(user: user),
              const SizedBox(height: 28),

              // ── collector info ─────────────────────────────────
              SectionBarTitle(title: l.pdSectionCollector),
              const SizedBox(height: 10),
              GestureDetector(
                onTap: () => showComingSoon(context),
                child: ValidatedField(
                  label: l.pdCollectorName,
                  enabled: false,
                  controller: _nameCtrl,
                  onChanged: (_) {},
                  textStyle: tt.bodyLarge?.copyWith(
                    color: cs.onSurface,
                    fontWeight: FontWeight.w600,
                  ),
                ),
              ),
              const SizedBox(height: 12),
              GestureDetector(
                onTap: () => showComingSoon(context),
                child: ValidatedField(
                  label: l.pdEmail,
                  enabled: false,
                  controller: _emailCtrl,
                  onChanged: (_) {},
                  textStyle: tt.bodyLarge?.copyWith(
                    color: cs.onSurface,
                    fontWeight: FontWeight.w600,
                  ),
                ),
              ),
              const SizedBox(height: 24),

              // ── loyalty card ──────────────────────────────────
              LoyaltyProgressCard(
                loyalty: content.loyalty,
                levelLabel: user.levelLabel,
              ),
              const SizedBox(height: 24),

              // ── security ──────────────────────────────────────
              SectionBarTitle(title: l.securityAndPayments),
              const SizedBox(height: 10),
              NavTile(
                icon: Icons.lock_outline,
                title: l.cpHeroTitle,
                trailing: user.lastPasswordUpdate != null
                    ? l.pdSecuritySubtitle
                    : null,
                iconBackground: AppColors.cuackYellow,
                iconColor: AppColors.cuackYellowText,
                onTap: () => context.push(AppRoutes.changePassword),
              ),
              const SizedBox(height: 24),

              // ── preferences ───────────────────────────────────
              SectionBarTitle(title: l.pdSectionPreferences),
              const SizedBox(height: 10),
              PreferencesCard(
                notifOn: _notifOn,
                emailOn: _emailOn,
                onToggleComingSoon: () => showComingSoon(context),
              ),
              const SizedBox(height: 32),

              // ── save / logout / delete ────────────────────────
              ProfileActions(
                onSave: () => showComingSoon(context),
                onLogout: () => _logout(l),
                onDelete: () => showComingSoon(context),
              ),
            ],
          );
        },
      ),
    );
  }
}
