// ignore_for_file: deprecated_member_use

import 'package:flutter/material.dart';

/// All first-release branding and screen controls live here.
/// Later this model can be populated from the AURIX Admin Panel.
class AurixBrandConfig {
  const AurixBrandConfig._();

  static const appName = 'AURIX';
  static const tagline = 'Connect Beyond Limits';
  static const splashFooter = 'Loading Your World...';
  static const welcomeTitle = 'Welcome to AURIX';
  static const welcomeSubtitle = 'Connect • Belong • Shine';
  static const googleButtonLabel = 'Sign Up with Google';
  static const idButtonLabel = 'ID to Login';
  static const idLoginTitle = 'Login with Aurix ID';
  static const idHint = 'Enter Aurix ID';
  static const passwordHint = 'Enter Password';
  static const rememberMeLabel = 'Remember Me';
  static const forgotPasswordLabel = 'Forgot Password?';
  static const legalPrefix = 'By continuing, you agree to our';
  static const termsLabel = 'Terms of Service';
  static const privacyLabel = 'Privacy Policy';
  static const logoMark = 'A';

  static const background = Color(0xFF07050D);
  static const surface = Color(0xFF15101F);
  static const gold = Color(0xFFFFC52E);
  static const goldLight = Color(0xFFFFE18A);
  static const purple = Color(0xFF8B22D6);
  static const border = Color(0xFF5D3474);
  static const textPrimary = Color(0xFFFFF8EB);
  static const textSecondary = Color(0xFFC9BFD4);

  static const splashDuration = Duration(milliseconds: 2800);
  static const animationDuration = Duration(milliseconds: 900);

  static const showGoogleButton = true;
  static const showAurixIdButton = true;
  static const showLegalLinks = true;
  static const showRememberMe = true;
  static const showForgotPassword = true;
}