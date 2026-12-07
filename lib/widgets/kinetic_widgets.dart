import 'package:flutter/material.dart';
import 'package:fit_track/theme/app_theme.dart';

/// Drop-in placeholder for workout, exercise, and avatar photos.
/// Replace the child inside [ImagePlaceholder] with `Image.asset(...)` when
/// adding your own image assets.
class ImagePlaceholder extends StatelessWidget {
  final double? width;
  final double? height;
  final BorderRadius borderRadius;
  final IconData icon;
  final String? label;
  final bool showGradientOverlay;
  final Widget? overlayChild;

  const ImagePlaceholder({
    super.key,
    this.width,
    this.height,
    this.borderRadius = const BorderRadius.all(Radius.circular(16)),
    this.icon = Icons.fitness_center_rounded,
    this.label,
    this.showGradientOverlay = true,
    this.overlayChild,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      width: width,
      height: height,
      clipBehavior: Clip.antiAlias,
      decoration: BoxDecoration(
        borderRadius: borderRadius,
        border: Border.all(color: AppColors.borderSubtle),
        gradient: const LinearGradient(
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
          colors: [
            Color(0xFF28302C),
            Color(0xFF1A1F1D),
            Color(0xFF131716),
          ],
        ),
      ),
      child: Stack(
        fit: StackFit.expand,
        children: [
          Center(
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                Icon(
                  icon,
                  size: (height != null && height! < 70) ? 20 : 30,
                  color: AppColors.textMuted.withValues(alpha: 0.45),
                ),
                if (label != null && (height == null || height! >= 85)) ...[
                  const SizedBox(height: 6),
                  Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 8),
                    child: Text(
                      label!,
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                      textAlign: TextAlign.center,
                      style: AppTextStyles.bodySm.copyWith(
                        fontSize: 10,
                        color: AppColors.textMuted.withValues(alpha: 0.65),
                      ),
                    ),
                  ),
                ],
              ],
            ),
          ),
          if (showGradientOverlay)
            DecoratedBox(
              decoration: BoxDecoration(
                gradient: LinearGradient(
                  begin: Alignment.topCenter,
                  end: Alignment.bottomCenter,
                  colors: [
                    Colors.transparent,
                    AppColors.background.withValues(alpha: 0.85),
                  ],
                  stops: const [0.4, 1.0],
                ),
              ),
            ),
          ?overlayChild,
        ],
      ),
    );
  }
}

/// Elevated Tier-1 Kinetic Obsidian container with subtle 1px border.
class KineticCard extends StatelessWidget {
  final Widget child;
  final EdgeInsetsGeometry padding;
  final double borderRadius;
  final Color color;
  final Color borderColor;
  final VoidCallback? onTap;

  const KineticCard({
    super.key,
    required this.child,
    this.padding = const EdgeInsets.all(16),
    this.borderRadius = 20,
    this.color = AppColors.cardTier1,
    this.borderColor = AppColors.borderSubtle,
    this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    final content = Container(
      padding: padding,
      decoration: BoxDecoration(
        color: color,
        borderRadius: BorderRadius.circular(borderRadius),
        border: Border.all(color: borderColor, width: 1),
      ),
      child: child,
    );

    if (onTap == null) return content;

    return Material(
      color: Colors.transparent,
      child: InkWell(
        onTap: onTap,
        borderRadius: BorderRadius.circular(borderRadius),
        child: content,
      ),
    );
  }
}

/// Pill-shaped status or category badge.
class StatusPill extends StatelessWidget {
  final String label;
  final bool isActive;
  final bool showDot;
  final bool solidLime;
  final IconData? icon;

  const StatusPill({
    super.key,
    required this.label,
    this.isActive = false,
    this.showDot = false,
    this.solidLime = false,
    this.icon,
  });

  @override
  Widget build(BuildContext context) {
    final Color bg = solidLime
        ? AppColors.kineticLime
        : isActive
            ? AppColors.limeTint
            : Colors.white.withValues(alpha: 0.06);
    final Color border = solidLime
        ? AppColors.kineticLime
        : isActive
            ? AppColors.limeBorder
            : AppColors.borderSubtle;
    final Color fg = solidLime
        ? AppColors.onPrimary
        : isActive
            ? AppColors.kineticLime
            : AppColors.textMuted;

    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
      decoration: BoxDecoration(
        color: bg,
        borderRadius: BorderRadius.circular(999),
        border: Border.all(color: border),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          if (showDot) ...[
            Container(
              width: 6,
              height: 6,
              decoration: BoxDecoration(
                color: fg,
                shape: BoxShape.circle,
              ),
            ),
            const SizedBox(width: 6),
          ],
          if (icon != null) ...[
            Icon(icon, size: 12, color: fg),
            const SizedBox(width: 4),
          ],
          Text(
            label,
            style: AppTextStyles.labelCaps.copyWith(
              color: fg,
              fontSize: 10,
              letterSpacing: 0.6,
            ),
          ),
        ],
      ),
    );
  }
}

/// 5-tier horizontal heart-rate zone gauge bar.
class ZoneGaugeBar extends StatelessWidget {
  final int activeZones;

  const ZoneGaugeBar({super.key, required this.activeZones});

  @override
  Widget build(BuildContext context) {
    return Row(
      children: List.generate(5, (index) {
        final isActive = index < activeZones;
        final isPeak = index == 4 && isActive;
        return Expanded(
          child: Container(
            height: 6,
            margin: EdgeInsets.only(right: index < 4 ? 4 : 0),
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(999),
              color: isPeak
                  ? AppColors.danger
                  : isActive
                      ? AppColors.kineticLime
                      : Colors.white.withValues(alpha: 0.1),
            ),
          ),
        );
      }),
    );
  }
}

/// Shared FitTrack top app bar across primary tabs and detail screens.
class FitTrackTopBar extends StatelessWidget {
  final String title;
  final bool showBackButton;
  final VoidCallback? onBack;
  final VoidCallback? onAvatarTap;

  const FitTrackTopBar({
    super.key,
    this.title = 'FitTrack',
    this.showBackButton = false,
    this.onBack,
    this.onAvatarTap,
  });

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.fromLTRB(16, 10, 16, 8),
      child: Row(
        children: [
          if (showBackButton) ...[
            InkWell(
              onTap: onBack ?? () => Navigator.of(context).maybePop(),
              borderRadius: BorderRadius.circular(999),
              child: Container(
                width: 34,
                height: 34,
                decoration: BoxDecoration(
                  color: AppColors.cardTier1,
                  shape: BoxShape.circle,
                  border: Border.all(color: AppColors.borderSubtle),
                ),
                child: const Icon(
                  Icons.arrow_back_rounded,
                  size: 18,
                  color: AppColors.textWhite,
                ),
              ),
            ),
            const SizedBox(width: 10),
          ],
          Container(
            width: 26,
            height: 26,
            decoration: BoxDecoration(
              color: AppColors.kineticLime,
              borderRadius: BorderRadius.circular(7),
            ),
            child: const Icon(
              Icons.bolt_rounded,
              size: 18,
              color: AppColors.onPrimary,
            ),
          ),
          const SizedBox(width: 8),
          Text(
            title,
            style: AppTextStyles.headlineSm.copyWith(
              fontWeight: FontWeight.w700,
            ),
          ),
          const Spacer(),
          GestureDetector(
            onTap: onAvatarTap,
            child: const ImagePlaceholder(
              width: 34,
              height: 34,
              borderRadius: BorderRadius.all(Radius.circular(999)),
              icon: Icons.person_rounded,
              showGradientOverlay: false,
            ),
          ),
        ],
      ),
    );
  }
}
