import 'package:flutter/material.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';

class SocialButtons extends StatelessWidget {
  const SocialButtons({super.key});

  @override
  Widget build(BuildContext context) {
    return Column(
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        _socialButton(
          color: const Color(0xFF4267B2), // Facebook Blue
          icon: FontAwesomeIcons.facebookF,
          text: "Facebook",
          onPressed: () {},
        ),
        const SizedBox(height: 16),
        _socialButton(
          color: const Color(0xFF1DA1F2), // Twitter Blue
          icon: FontAwesomeIcons.twitter,
          text: "Twitter",
          onPressed: () {},
        ),
        const SizedBox(height: 16),
        _socialButton(
          color: const Color(0xFFDB4437), // Google Red
          icon: FontAwesomeIcons.google,
          text: "Google",
          onPressed: () {},
        ),
      ],
    );
  }

  Widget _socialButton({
    required Color color,
    required IconData icon,
    required String text,
    required VoidCallback onPressed,
  }) {
    return SizedBox(
      width: double.infinity,
      height: 55,
      child: ElevatedButton.icon(
        icon: FaIcon(icon, color: Colors.white, size: 18),
        label: Text(
          text,
          style: const TextStyle(
            color: Colors.white,
            fontSize: 16,
            fontWeight: FontWeight.w500,
          ),
        ),
        style: ElevatedButton.styleFrom(
          backgroundColor: color,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(12),
          ),
        ),
        onPressed: onPressed,
      ),
    );
  }
}