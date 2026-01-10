library flutter_glass_appbar;

import 'dart:ui';

import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

class FlutterGlassAppBar extends StatefulWidget implements PreferredSizeWidget {
  const FlutterGlassAppBar({
    super.key,
    this.title,
    this.titleWidget,
    this.actions,
    this.backgroundColor,
    this.scrolledColor,
    this.leading,
    this.centerTitle = true,
    this.automaticallyImplyLeading = true,
    this.leadingWidth,
    this.titleSpacing,
    this.titleStyle,
    this.scrollController,
    this.scrollThreshold = 10.0,

    /// Glass effect
    this.glassEffect = true,
    this.glassOpacity = 0.2,
    this.blurSigma = 7,
    this.glassGradientTopOpacity = 0.3,
    this.glassGradientBottomOpacity = 0.1,
    this.glassGradientBegin = Alignment.topCenter,
    this.glassGradientEnd = Alignment.bottomCenter,
    this.glassColor = Colors.white,
    this.glassBorderColor,

    /// AppBar styling
    this.elevation = 0,
    this.scrolledUnderElevation = 1,
    this.surfaceTintColor,
    this.shadowColor,
    this.foregroundColor,
    this.iconTheme,
    this.actionsIconTheme,
    this.shape,
    this.clipBehavior,
    this.toolbarHeight,
    this.systemOverlayStyle,
    this.bottom,
    this.actionsPadding = const EdgeInsets.only(right: 16),
  });

  final String? title;
  final Widget? titleWidget;
  final List<Widget>? actions;
  final Widget? leading;

  final Color? backgroundColor;
  final Color? scrolledColor;
  final Color? surfaceTintColor;
  final Color? shadowColor;
  final Color? foregroundColor;

  final bool centerTitle;
  final bool automaticallyImplyLeading;
  final double? leadingWidth;
  final double? titleSpacing;

  final TextStyle? titleStyle;
  final ScrollController? scrollController;
  final double scrollThreshold;

  /// Glass effect
  final bool glassEffect;
  final double glassOpacity;
  final double blurSigma;
  final double glassGradientBottomOpacity;
  final double glassGradientTopOpacity;
  final Alignment glassGradientBegin;
  final Alignment glassGradientEnd;
  final Color glassColor;
  final Color? glassBorderColor;

  /// AppBar params
  final double elevation;
  final double? scrolledUnderElevation;
  final IconThemeData? iconTheme;
  final IconThemeData? actionsIconTheme;
  final ShapeBorder? shape;
  final Clip? clipBehavior;
  final double? toolbarHeight;
  final SystemUiOverlayStyle? systemOverlayStyle;
  final PreferredSizeWidget? bottom;
  final EdgeInsets actionsPadding;

  @override
  Size get preferredSize => Size.fromHeight(
        toolbarHeight ?? kToolbarHeight + (bottom?.preferredSize.height ?? 0),
      );

  @override
  State<FlutterGlassAppBar> createState() => _GlassAppBarState();
}

class _GlassAppBarState extends State<FlutterGlassAppBar> {
  bool _isScrolled = false;

  @override
  void initState() {
    super.initState();
    widget.scrollController?.addListener(_handleScroll);
  }

  @override
  void dispose() {
    widget.scrollController?.removeListener(_handleScroll);
    super.dispose();
  }

  void _handleScroll() {
    final offset = widget.scrollController?.offset ?? 0;
    final scrolled = offset > widget.scrollThreshold;

    if (scrolled != _isScrolled) {
      setState(() => _isScrolled = scrolled);
    }
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return AppBar(
      elevation: widget.elevation,
      scrolledUnderElevation: widget.scrolledUnderElevation,
      backgroundColor: _isScrolled
          ? (widget.scrolledColor ??
              Colors.white.withAlpha((widget.glassOpacity * 255).round()))
          : widget.backgroundColor,
      foregroundColor: widget.foregroundColor,
      shadowColor: widget.shadowColor,
      surfaceTintColor: widget.surfaceTintColor,
      iconTheme: widget.iconTheme,
      actionsIconTheme: widget.actionsIconTheme,
      shape: widget.shape,
      clipBehavior: widget.clipBehavior,
      toolbarHeight: widget.toolbarHeight,
      systemOverlayStyle: widget.systemOverlayStyle,
      automaticallyImplyLeading: widget.automaticallyImplyLeading,
      leadingWidth: widget.leadingWidth,
      titleSpacing: widget.titleSpacing,
      bottom: widget.bottom,
      flexibleSpace: (_isScrolled && widget.glassEffect)
          ? ClipRect(
              child: BackdropFilter(
                filter: ImageFilter.blur(
                  sigmaX: widget.blurSigma,
                  sigmaY: widget.blurSigma,
                ),
                child: Container(
                  decoration: BoxDecoration(
                    border: Border.all(
                      color: (widget.glassBorderColor ?? widget.glassColor)
                          .withAlpha((0.2 * 255).round()),
                    ),
                    gradient: LinearGradient(
                      begin: widget.glassGradientBegin,
                      end: widget.glassGradientEnd,
                      colors: [
                        widget.glassColor
                            .withAlpha((widget.glassGradientTopOpacity * 255).round()),
                        widget.glassColor
                            .withAlpha((widget.glassGradientBottomOpacity * 255).round()),
                      ],
                    ),
                  ),
                ),
              ),
            )
          : null,
      title: widget.titleWidget ??
          (widget.title != null
              ? Text(
                  widget.title!,
                  style: widget.titleStyle ?? theme.textTheme.titleMedium,
                )
              : null),
      centerTitle: widget.centerTitle,
      leading: widget.leading,
      actions: widget.actions
          ?.map((action) => Padding(padding: widget.actionsPadding, child: action))
          .toList(),
    );
  }
}
