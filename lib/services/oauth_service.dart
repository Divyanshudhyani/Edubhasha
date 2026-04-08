import 'package:flutter/material.dart';
import 'package:fluttertoast/fluttertoast.dart';
import 'package:url_launcher/url_launcher.dart';

class OAuthService {
  static Future<void> signInWithGoogle() async {
    try {
      // Use localhost instead of private IP to avoid Google OAuth restrictions
      const googleUrl = 'https://accounts.google.com/o/oauth2/v2/auth?'
          'client_id=794186765503-qvhanhrou67qu77mg1q23gd51t35dnlk.apps.googleusercontent.com&'
          'redirect_uri=http://localhost:3000/auth/google/callback&'
          'response_type=code&'
          'scope=openid%20email%20profile&'
          'access_type=offline&'
          'prompt=consent';
      
      // Try different launch modes
      try {
        // First try with external application
        await launchUrl(Uri.parse(googleUrl), mode: LaunchMode.externalApplication);
        
        Fluttertoast.showToast(
          msg: 'Complete authentication in browser, then return to app',
          toastLength: Toast.LENGTH_LONG,
        );
      } catch (e1) {
        try {
          // If that fails, try with platform default
          await launchUrl(Uri.parse(googleUrl), mode: LaunchMode.platformDefault);
          
          Fluttertoast.showToast(
            msg: 'Complete authentication in browser, then return to app',
            toastLength: Toast.LENGTH_LONG,
          );
        } catch (e2) {
          Fluttertoast.showToast(
            msg: 'Could not launch Google sign-in. Please try again.',
            toastLength: Toast.LENGTH_LONG,
          );
        }
      }
    } catch (e) {
      Fluttertoast.showToast(
        msg: 'Google sign-in failed: $e',
        toastLength: Toast.LENGTH_LONG,
      );
    }
  }

  static Future<void> signInWithGitHub() async {
    try {
      // Use localhost instead of private IP to avoid Google OAuth restrictions
      const githubUrl = 'http://localhost:3000/auth/github';
      
      // Try different launch modes
      try {
        // First try with external application
        await launchUrl(Uri.parse(githubUrl), mode: LaunchMode.externalApplication);
        
        Fluttertoast.showToast(
          msg: 'Complete authentication in browser, then return to app',
          toastLength: Toast.LENGTH_LONG,
        );
      } catch (e1) {
        try {
          // If that fails, try with platform default
          await launchUrl(Uri.parse(githubUrl), mode: LaunchMode.platformDefault);
          
          Fluttertoast.showToast(
            msg: 'Complete authentication in browser, then return to app',
            toastLength: Toast.LENGTH_LONG,
          );
        } catch (e2) {
          Fluttertoast.showToast(
            msg: 'Could not launch GitHub sign-in. Please try again.',
            toastLength: Toast.LENGTH_LONG,
          );
        }
      }
    } catch (e) {
      Fluttertoast.showToast(
        msg: 'GitHub sign-in failed: $e',
        toastLength: Toast.LENGTH_LONG,
      );
    }
  }
}
