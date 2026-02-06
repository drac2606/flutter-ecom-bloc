import 'package:flutter/material.dart';
import 'constants/app_colors.dart';
import 'constants/app_styles.dart';

class PortadaScreen extends StatelessWidget {
  const PortadaScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.primary,
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 24.0),
          child: Column(
            children: [
              const Spacer(),
              
              // Logo y Subtítulo
              Column(
                children: [
                  const Text(
                    'Purple Velvet',
                    style: TextStyle(
                      fontSize: 40, // Un poco más ajustado
                      fontWeight: FontWeight.bold,
                      color: AppColors.white,
                      letterSpacing: 1.5,
                      fontFamily: 'Playfair Display', // (Opcional si agregas fuentes luego)
                    ),
                  ),
                  const SizedBox(height: 12),
                  
                  // SUBTÍTULO NUEVO
                  const Text(
                    'BEAUTY • JEWELRY • WELLNESS', 
                    style: TextStyle(
                      fontSize: 12,
                      color: AppColors.white, // O usa AppColors.primaryLight si quieres contraste
                      letterSpacing: 3.0, // Mucho espacio entre letras da toque "Premium"
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                ],
              ),
              
              const SizedBox(height: 50),
              
              // DESCRIPCIÓN NUEVA
              const Text(
                'Descubre un universo de elegancia\npara tu rutina de belleza y estilo.',
                textAlign: TextAlign.center,
                style: TextStyle(
                  fontSize: 18,
                  color: AppColors.white,
                  height: 1.5, // Altura de línea para que se lea mejor
                  fontWeight: FontWeight.w300, // Letra más fina y sofisticada
                ),
              ),
              
              const Spacer(),
              
              // Botón Explorar
              SizedBox(
                width: double.infinity,
                child: ElevatedButton(
                  onPressed: () => Navigator.pushNamed(context, '/login'),
                  style: ElevatedButton.styleFrom(
                    backgroundColor: AppColors.background,
                    foregroundColor: AppColors.primary,
                    minimumSize: const Size.fromHeight(56),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(8),
                    ),
                  ),
                  child: const Text(
                    'Explorar',
                    style: TextStyle(
                      fontSize: 18,
                      fontWeight: FontWeight.w600,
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