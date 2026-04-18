import 'package:flutter/material.dart';
import 'core/theme.dart';
import 'core/responsive.dart';
import 'screens/onboarding_screen.dart';
import 'screens/login_screen.dart';
import 'screens/main_layout.dart';
import 'screens/queue_status_screen.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'QueueFlow',
      theme: AppTheme.lightTheme,
      debugShowCheckedModeBanner: false,
      builder: (context, child) {
        return ResponsiveWrapper(
          child: child ?? const SizedBox(),
        );
      },
      initialRoute: '/',
      routes: {
        '/': (context) => const OnboardingScreen(),
        '/login': (context) => const LoginScreen(),
        '/main': (context) => const MainLayout(),
        '/queue-status': (context) => const QueueStatusScreen(),
      },
    );
  }
}
            builder: (context) => QueueStatusScreen(ticketId: ticketId),
          );
        }
        return null;
      },
    );
  }
}
