import 'package:flutter/material.dart';
import 'signin_page.dart';
import 'signup_page.dart';

class LoginManager {
  // Méthode pour naviguer vers la page de connexion
  static void navigateToSignIn(BuildContext context) {
    Navigator.pushNamed(context, '/signin');
  }

  // Méthode pour naviguer vers la page d'inscription
  static void navigateToSignUp(BuildContext context) {
    Navigator.pushNamed(context, '/signup');
  }

  // Méthode pour naviguer vers la page d'accueil
  static void navigateToWelcome(BuildContext context) {
    Navigator.pushReplacementNamed(context, '/welcome');
  }

  // Méthode pour naviguer vers la page principale après connexion
  static void navigateToHome(BuildContext context) {
    Navigator.pushReplacementNamed(context, '/home');
  }

  // Configuration des routes de connexion
  static Map<String, WidgetBuilder> getLoginRoutes() {
    return {
      '/signin': (context) => const SignInPage(),
      '/signup': (context) => const SignUpPage(),
    };
  }

  // Méthode pour afficher un dialogue de confirmation de déconnexion
  static void showLogoutDialog(BuildContext context) {
    showDialog(
      context: context,
      builder: (BuildContext context) {
        return AlertDialog(
          title: const Text('Déconnexion'),
          content: const Text('Êtes-vous sûr de vouloir vous déconnecter ?'),
          actions: [
            TextButton(
              onPressed: () {
                Navigator.of(context).pop();
              },
              child: const Text('Annuler'),
            ),
            TextButton(
              onPressed: () {
                Navigator.of(context).pop();
                navigateToWelcome(context);
              },
              child: const Text('Déconnexion'),
            ),
          ],
        );
      },
    );
  }

  // Méthode pour valider un email
  static bool isValidEmail(String email) {
    return RegExp(r'^[\w-\.]+@([\w-]+\.)+[\w-]{2,4}$').hasMatch(email);
  }

  // Méthode pour valider un mot de passe
  static bool isValidPassword(String password) {
    return password.length >= 6;
  }

  // Méthode pour afficher un message d'erreur
  static void showErrorSnackBar(BuildContext context, String message) {
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text(message),
        backgroundColor: Colors.red,
        duration: const Duration(seconds: 3),
      ),
    );
  }

  // Méthode pour afficher un message de succès
  static void showSuccessSnackBar(BuildContext context, String message) {
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text(message),
        backgroundColor: Colors.green,
        duration: const Duration(seconds: 3),
      ),
    );
  }

  // Méthode pour simuler une connexion (à remplacer par une vraie API)
  static Future<bool> signIn(String email, String password) async {
    // Simulation d'une requête API
    await Future.delayed(const Duration(seconds: 1));
    
    // Simulation de validation
    if (isValidEmail(email) && password.length >= 6) {
      return true;
    }
    return false;
  }

  // Méthode pour simuler une inscription (à remplacer par une vraie API)
  static Future<bool> signUp(String firstName, String lastName, String email, String password) async {
    // Simulation d'une requête API
    await Future.delayed(const Duration(seconds: 1));
    
    // Simulation de validation
    if (email.isNotEmpty && password.isNotEmpty && firstName.isNotEmpty && lastName.isNotEmpty) {
      return true;
    }
    return false;
  }

  // Méthode pour réinitialiser un mot de passe
  static Future<bool> resetPassword(String email) async {
    // Simulation d'une requête API
    await Future.delayed(const Duration(seconds: 1));
    
    // Simulation de validation
    if (isValidEmail(email)) {
      return true;
    }
    return false;
  }

  // Méthode pour afficher un dialogue de réinitialisation de mot de passe
  static void showResetPasswordDialog(BuildContext context) {
    final emailController = TextEditingController();
    
    showDialog(
      context: context,
      builder: (BuildContext context) {
        return AlertDialog(
          title: const Text('Réinitialiser le mot de passe'),
          content: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              const Text('Entrez votre email pour recevoir un lien de réinitialisation.'),
              const SizedBox(height: 16),
              TextField(
                controller: emailController,
                keyboardType: TextInputType.emailAddress,
                decoration: const InputDecoration(
                  labelText: 'Email',
                  border: OutlineInputBorder(),
                ),
              ),
            ],
          ),
          actions: [
            TextButton(
              onPressed: () {
                Navigator.of(context).pop();
              },
              child: const Text('Annuler'),
            ),
            TextButton(
              onPressed: () async {
                if (isValidEmail(emailController.text)) {
                  Navigator.of(context).pop();
                  final success = await resetPassword(emailController.text);
                  if (success) {
                    showSuccessSnackBar(context, 'Email de réinitialisation envoyé !');
                  } else {
                    showErrorSnackBar(context, 'Erreur lors de l\'envoi de l\'email');
                  }
                } else {
                  showErrorSnackBar(context, 'Veuillez entrer un email valide');
                }
              },
              child: const Text('Envoyer'),
            ),
          ],
        );
      },
    );
  }
}

// Widget pour afficher un bouton de connexion stylisé
class LoginButton extends StatelessWidget {
  final String text;
  final VoidCallback onPressed;
  final bool isLoading;
  final Color? backgroundColor;
  final Color? textColor;

  const LoginButton({
    super.key,
    required this.text,
    required this.onPressed,
    this.isLoading = false,
    this.backgroundColor,
    this.textColor,
  });

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: double.infinity,
      height: 56,
      child: ElevatedButton(
        onPressed: isLoading ? null : onPressed,
        style: ElevatedButton.styleFrom(
          backgroundColor: backgroundColor ?? Colors.green,
          foregroundColor: textColor ?? Colors.white,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(8),
          ),
          elevation: 0,
        ),
        child: isLoading
            ? const SizedBox(
                width: 20,
                height: 20,
                child: CircularProgressIndicator(
                  strokeWidth: 2,
                  valueColor: AlwaysStoppedAnimation<Color>(Colors.white),
                ),
              )
            : Text(
                text,
                style: const TextStyle(
                  fontSize: 16,
                  fontWeight: FontWeight.w600,
                ),
              ),
      ),
    );
  }
}

// Widget pour afficher un champ de saisie stylisé
class LoginTextField extends StatelessWidget {
  final String label;
  final String hint;
  final TextEditingController controller;
  final bool obscureText;
  final TextInputType keyboardType;
  final String? Function(String?)? validator;
  final VoidCallback? onToggleVisibility;

  const LoginTextField({
    super.key,
    required this.label,
    required this.hint,
    required this.controller,
    this.obscureText = false,
    this.keyboardType = TextInputType.text,
    this.validator,
    this.onToggleVisibility,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          label,
          style: const TextStyle(
            fontSize: 14,
            color: Colors.grey,
            fontWeight: FontWeight.w500,
          ),
        ),
        const SizedBox(height: 8),
        TextFormField(
          controller: controller,
          obscureText: obscureText,
          keyboardType: keyboardType,
          validator: validator,
          decoration: InputDecoration(
            hintText: hint,
            border: OutlineInputBorder(
              borderRadius: BorderRadius.circular(8),
              borderSide: const BorderSide(color: Colors.grey),
            ),
            enabledBorder: OutlineInputBorder(
              borderRadius: BorderRadius.circular(8),
              borderSide: const BorderSide(color: Colors.grey),
            ),
            focusedBorder: OutlineInputBorder(
              borderRadius: BorderRadius.circular(8),
              borderSide: const BorderSide(color: Colors.green, width: 2),
            ),
            contentPadding: const EdgeInsets.symmetric(
              horizontal: 16,
              vertical: 12,
            ),
            suffixIcon: onToggleVisibility != null
                ? IconButton(
                    icon: Icon(
                      obscureText ? Icons.visibility : Icons.visibility_off,
                      color: Colors.grey,
                    ),
                    onPressed: onToggleVisibility,
                  )
                : null,
          ),
        ),
      ],
    );
  }
}
