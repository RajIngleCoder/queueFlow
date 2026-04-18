import 'package:flutter/widgets.dart';

class Responsive {
  static double screenWidth(BuildContext context) => MediaQuery.of(context).size.width;
  static double screenHeight(BuildContext context) => MediaQuery.of(context).size.height;
  
  static bool isMobile(BuildContext context) => screenWidth(context) < 500;
  static bool isTablet(BuildContext context) => screenWidth(context) >= 500 && screenWidth(context) < 1100;
  static bool isDesktop(BuildContext context) => screenWidth(context) >= 1100;

  // Phone max width according to the html design
  static const double maxWidth = 430.0;
  static const double maxHeight = 932.0;
}

class ResponsiveWrapper extends StatelessWidget {
  final Widget child;
  const ResponsiveWrapper({super.key, required this.child});

  @override
  Widget build(BuildContext context) {
    return Center(
      child: Container(
        constraints: const BoxConstraints(
          maxWidth: Responsive.maxWidth,
          maxHeight: Responsive.maxHeight,
        ),
        clipBehavior: Clip.antiAlias,
        decoration: BoxDecoration(
          color: const Color(0xfffcf8fb),
          boxShadow: [
            if (MediaQuery.of(context).size.width >= 500)
              const BoxShadow(
                color: Color(0x2E000000), // rgba(0,0,0,0.18) approximate
                blurRadius: 80,
                offset: Offset(0, 32),
              ),
          ],
          borderRadius: MediaQuery.of(context).size.width >= 500 
              ? BorderRadius.circular(40) 
              : BorderRadius.zero,
        ),
        child: child,
      ),
    );
  }
}
