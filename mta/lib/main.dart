import 'package:flutter/material.dart';
import 'dart:math';
import 'login.dart';
import 'welcome_page.dart';

void main() {
  runApp(const KaRHApp());
}

class KaRHApp extends StatelessWidget {
  const KaRHApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'MTA',
      theme: ThemeData(
        primarySwatch: Colors.green,
        fontFamily: 'Roboto',
      ),
      home: const WelcomeScreen(),
      debugShowCheckedModeBanner: false,
      routes: {
        '/welcome': (context) => const WelcomeScreen(),
        '/welcome-page': (context) => const WelcomePage(),
        '/home': (context) => const HomeScreen(),
        ...LoginManager.getLoginRoutes(),
      },
    );
  }
}

class WelcomeScreen extends StatelessWidget {
  const WelcomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 24.0),
          child: Column(
            children: [
              const SizedBox(height: 40),
              // Titre
              const Text(
                'Bienvenue sur MTA',
                style: TextStyle(
                  fontSize: 24,
                  fontWeight: FontWeight.bold,
                  color: Color(0xFF2E7D32),
                ),
                textAlign: TextAlign.center,
              ),
              const SizedBox(height: 40),
              // Illustration personnalisée
              Expanded(
                child: Center(
                  child: CustomPaint(
                    size: const Size(300, 300),
                    painter: KaRHIllustrationPainter(),
                  ),
                ),
              ),
              const SizedBox(height: 40),
              // Bouton PERSONNEL
              SizedBox(
                width: double.infinity,
                height: 56,
                child: ElevatedButton(
                  onPressed: () {
                    // Navigation vers la page de connexion
                    LoginManager.navigateToSignIn(context);
                  },
                  style: ElevatedButton.styleFrom(
                    backgroundColor: const Color(0xFF2E7D32),
                    foregroundColor: Colors.white,
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(12),
                      side: const BorderSide(color: Colors.white, width: 1),
                    ),
                    elevation: 0,
                  ),
                  child: const Text(
                    'PERSONNEL',
                    style: TextStyle(
                      fontSize: 16,
                      fontWeight: FontWeight.bold,
                      letterSpacing: 1,
                    ),
                  ),
                ),
              ),
              const SizedBox(height: 16),
              // Bouton ADMINISTRATEUR
              SizedBox(
                width: double.infinity,
                height: 56,
                child: OutlinedButton(
                  onPressed: () {
                    // Navigation vers la page de connexion
                    LoginManager.navigateToSignIn(context);
                  },
                  style: OutlinedButton.styleFrom(
                    foregroundColor: const Color(0xFF2E7D32),
                    side: const BorderSide(color: Color(0xFF2E7D32), width: 1),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(12),
                    ),
                  ),
                  child: const Text(
                    'ADMINISTRATEUR',
                    style: TextStyle(
                      fontSize: 16,
                      fontWeight: FontWeight.bold,
                      letterSpacing: 1,
                    ),
                  ),
                ),
              ),
              const SizedBox(height: 40),
            ],
          ),
        ),
      ),
    );
  }
}

class KaRHIllustrationPainter extends CustomPainter {
  @override
  void paint(Canvas canvas, Size size) {
    final paint = Paint();
    final center = Offset(size.width / 2, size.height / 2);
    
    // Fond bleu clair (forme abstraite)
    paint.color = const Color(0xFFE3F2FD);
    final backgroundPath = Path();
    backgroundPath.addOval(Rect.fromCenter(
      center: center,
      width: size.width * 0.9,
      height: size.height * 0.8,
    ));
    canvas.drawPath(backgroundPath, paint);
    
    // Ampoule
    paint.color = const Color(0xFFFFD54F);
    final bulbPath = Path();
    final bulbCenter = Offset(size.width * 0.25, size.height * 0.3);
    bulbPath.addOval(Rect.fromCenter(
      center: bulbCenter,
      width: 40,
      height: 50,
    ));
    canvas.drawPath(bulbPath, paint);
    
    // Filament de l'ampoule
    paint.color = const Color(0xFFE65100);
    paint.strokeWidth = 2;
    canvas.drawLine(
      Offset(bulbCenter.dx - 8, bulbCenter.dy - 5),
      Offset(bulbCenter.dx + 8, bulbCenter.dy - 5),
      paint,
    );
    canvas.drawLine(
      Offset(bulbCenter.dx - 6, bulbCenter.dy + 5),
      Offset(bulbCenter.dx + 6, bulbCenter.dy + 5),
      paint,
    );
    
    // Écran d'ordinateur
    paint.color = Colors.white;
    paint.style = PaintingStyle.fill;
    final screenRect = Rect.fromCenter(
      center: Offset(size.width * 0.6, size.height * 0.4),
      width: 120,
      height: 80,
    );
    canvas.drawRRect(
      RRect.fromRectAndRadius(screenRect, const Radius.circular(8)),
      paint,
    );
    
    // Bordure de l'écran
    paint.color = const Color(0xFF2E7D32);
    paint.style = PaintingStyle.stroke;
    paint.strokeWidth = 3;
    canvas.drawRRect(
      RRect.fromRectAndRadius(screenRect, const Radius.circular(8)),
      paint,
    );
    
    // Contenu de l'écran
    paint.color = const Color(0xFF2E7D32);
    paint.style = PaintingStyle.fill;
    
    // Icône utilisateur
    canvas.drawCircle(
      Offset(screenRect.center.dx, screenRect.top + 20),
      8,
      paint,
    );
    
    // Champs de saisie
    final fieldRect1 = Rect.fromLTWH(
      screenRect.left + 10,
      screenRect.top + 35,
      screenRect.width - 20,
      12,
    );
    final fieldRect2 = Rect.fromLTWH(
      screenRect.left + 10,
      screenRect.top + 55,
      screenRect.width - 20,
      12,
    );
    
    paint.color = const Color(0xFFE0E0E0);
    canvas.drawRRect(
      RRect.fromRectAndRadius(fieldRect1, const Radius.circular(4)),
      paint,
    );
    canvas.drawRRect(
      RRect.fromRectAndRadius(fieldRect2, const Radius.circular(4)),
      paint,
    );
    
    // Points de mot de passe
    paint.color = const Color(0xFF2E7D32);
    for (int i = 0; i < 6; i++) {
      canvas.drawCircle(
        Offset(fieldRect2.left + 8 + i * 8, fieldRect2.center.dy),
        2,
        paint,
      );
    }
    
    // Femme assise sur l'ordinateur
    paint.color = const Color(0xFF4CAF50);
    paint.style = PaintingStyle.fill;
    
    // Corps
    final bodyRect = Rect.fromCenter(
      center: Offset(screenRect.center.dx, screenRect.bottom - 10),
      width: 30,
      height: 40,
    );
    canvas.drawRRect(
      RRect.fromRectAndRadius(bodyRect, const Radius.circular(15)),
      paint,
    );
    
    // Tête
    paint.color = const Color(0xFFFFCCBC);
    canvas.drawCircle(
      Offset(screenRect.center.dx, screenRect.bottom - 35),
      12,
      paint,
    );
    
    // Cheveux
    paint.color = const Color(0xFF2E7D32);
    final hairPath = Path();
    hairPath.addOval(Rect.fromCenter(
      center: Offset(screenRect.center.dx, screenRect.bottom - 40),
      width: 20,
      height: 15,
    ));
    canvas.drawPath(hairPath, paint);
    
    // Bras et ordinateur portable
    paint.color = Colors.white;
    final laptopRect = Rect.fromCenter(
      center: Offset(screenRect.center.dx + 20, screenRect.bottom - 5),
      width: 25,
      height: 15,
    );
    canvas.drawRRect(
      RRect.fromRectAndRadius(laptopRect, const Radius.circular(2)),
      paint,
    );
    
    // Bras
    paint.color = const Color(0xFFFFCCBC);
    canvas.drawCircle(
      Offset(screenRect.center.dx + 15, screenRect.bottom - 8),
      4,
      paint,
    );
    
    // Engrenages
    paint.color = const Color(0xFF4CAF50);
    paint.style = PaintingStyle.fill;
    
    // Grand engrenage
    final gear1Center = Offset(size.width * 0.3, size.height * 0.7);
    _drawGear(canvas, paint, gear1Center, 20);
    
    // Moyen engrenage
    final gear2Center = Offset(size.width * 0.6, size.height * 0.75);
    _drawGear(canvas, paint, gear2Center, 15);
    
    // Petit engrenage
    final gear3Center = Offset(size.width * 0.8, size.height * 0.8);
    _drawGear(canvas, paint, gear3Center, 10);
  }
  
  void _drawGear(Canvas canvas, Paint paint, Offset center, double radius) {
    final path = Path();
    final teethCount = 8;
    final toothLength = radius * 0.3;
    
    for (int i = 0; i < teethCount; i++) {
      final angle = (i * 2 * pi) / teethCount;
      final x = center.dx + (radius + toothLength) * cos(angle);
      final y = center.dy + (radius + toothLength) * sin(angle);
      
      if (i == 0) {
        path.moveTo(x, y);
      } else {
        path.lineTo(x, y);
      }
      
      // Dent intérieure
      final innerAngle = angle + (pi / teethCount);
      final innerX = center.dx + radius * cos(innerAngle);
      final innerY = center.dy + radius * sin(innerAngle);
      path.lineTo(innerX, innerY);
    }
    path.close();
    
    canvas.drawPath(path, paint);
    
    // Centre de l'engrenage
    canvas.drawCircle(center, radius * 0.4, paint);
  }
  
  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) => false;
}

// Page d'accueil après connexion
class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        title: const Text('MTA - Accueil'),
        backgroundColor: const Color(0xFF2E7D32),
        foregroundColor: Colors.white,
        actions: [
          IconButton(
            icon: const Icon(Icons.logout),
            onPressed: () {
              LoginManager.showLogoutDialog(context);
            },
          ),
        ],
      ),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: const [
            Icon(
              Icons.home,
              size: 100,
              color: Color(0xFF2E7D32),
            ),
            SizedBox(height: 20),
            Text(
              'Bienvenue dans MTA!',
              style: TextStyle(
                fontSize: 24,
                fontWeight: FontWeight.bold,
                color: Color(0xFF2E7D32),
              ),
            ),
            SizedBox(height: 10),
            Text(
              'Vous êtes maintenant connecté.',
              style: TextStyle(
                fontSize: 16,
                color: Colors.grey,
              ),
            ),
          ],
        ),
      ),
    );
  }
}