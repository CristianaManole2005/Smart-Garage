
import 'package:flutter/material.dart';
import '../theme/app_colors.dart';

class GaragePageLayout extends StatelessWidget {
  const GaragePageLayout({
    super.key,
    required this.child,
    this.maxWidth = 812,
  });

  final Widget child;
  final double maxWidth;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.background,
      body: SizedBox.expand(
        child: LayoutBuilder(
          builder: (context, constraints) {
            final width = constraints.maxWidth > maxWidth
                ? maxWidth
                : constraints.maxWidth;

            return ColoredBox(
              color: AppColors.background,
              child: SingleChildScrollView(
                child: Center(
                  child: ConstrainedBox(
                    constraints: BoxConstraints(
                      minHeight: constraints.maxHeight,
                    ),
                    child: SizedBox(
                      width: width,
                      child: child,
                    ),
                  ),
                ),
              ),
            );
          },
        ),
      ),
    );
  }
}
