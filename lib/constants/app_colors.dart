import 'package:flutter/material.dart';

class AppColors {
  // --- PALETA PURPLE VELVET ---
  
  // El color "Velvet" principal (Morado profundo y elegante)
  static const Color primary = Color(0xFF6A1B9A); 
  
  // Fondo: Un lila muy pálido, casi blanco, para dar limpieza
  static const Color background = Color(0xFFF3E5F5); 
  
  static const Color white = Colors.white;
  
  // Textos
  static const Color textPrimary = Color(0xFF4A0072); // Morado muy oscuro (casi negro)
  static const Color textSecondary = Color(0xFF7B1FA2); // Morado medio vibrante
  static const Color textLight = Color(0xFF9E9E9E); // Gris neutro para hints
  
  // --- COMPATIBILIDAD CON TU CÓDIGO ACTUAL ---
  
  // Botones (Mapeados al nuevo primary)
  static const Color buttonPrimary = primary; 
  static const Color buttonSecondary = white;
  
  // Campos de texto
  static const Color inputBackground = Colors.white;
  static const Color inputBorder = Color(0xFFE1BEE7); // Borde lila suave
}