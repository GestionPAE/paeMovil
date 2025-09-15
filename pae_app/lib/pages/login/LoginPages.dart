import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../../config/AppColors.dart';
import '../../providers/Usuarios/UsuarioFromProvider.dart';

class LoginPages extends StatelessWidget {
  const LoginPages({super.key});

  @override
  Widget build(BuildContext context) {
    final size = MediaQuery.of(context).size;
    final fromProvider = Provider.of<UsuariosFromProvider>(context);

    return SafeArea(
      child: Scaffold(
        backgroundColor: Colors.white,
        body: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Container(
              margin: EdgeInsets.only(
                left: size.height * 0.07,
                right: size.height * 0.07,
                // top: 80,
              ),
              child: Image.asset('img/logo.png'),
            ),
            const SizedBox(height: 25),
            Container(
              alignment: Alignment.center,
              width: size.width,
              margin: EdgeInsets.only(
                left: size.height * 0.09,
                right: size.height * 0.09,
              ),
              child: const Text(
                'Inicio de sesion',
                style: TextStyle(
                  fontWeight: FontWeight.w600,
                  color: AppColors.primary,
                  fontSize: 25,
                ),
              ),
            ),
            const SizedBox(
              height: 15,
            ),
            Container(
              alignment: Alignment.center,
              margin: EdgeInsets.only(
                left: size.height * 0.03,
                right: size.height * 0.03,
              ),
              child: DocumentoInput(fromProvider: fromProvider),
            ),
            const SizedBox(
              height: 25,
            ),
            Container(
              alignment: Alignment.center,
              margin: EdgeInsets.only(
                left: size.height * 0.03,
                right: size.height * 0.03,
              ),
              child: ContrasenaInput(fromProvider: fromProvider),
            ),
            const SizedBox(
              height: 40,
            ),
            InkWell(
              onTap: () {
                Navigator.pushNamed(context, 'HomePages');
              },
              child: Container(
                alignment: Alignment.center,
                height: 45,
                margin: EdgeInsets.only(
                  left: size.height * 0.08,
                  right: size.height * 0.08,
                ),
                decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(10),
                    color: AppColors.primary),
                child: const Text(
                  'Ingresar',
                  style: TextStyle(color: AppColors.white, fontSize: 18),
                ),
              ),
            ),
            SizedBox(
              height: 10,
            ),
            Container(
              margin: EdgeInsets.only(
                left: size.height * 0.07,
                right: size.height * 0.07,
              ),
              alignment: Alignment.center,
              child: Text(
                '© 2025 Unión Temporal. Todos los derechos reservados.',
                textAlign: TextAlign.center,
                style: TextStyle(color: Colors.grey.shade600, fontSize: 12),
              ),
            )
          ],
        ),
      ),
    );
  }
}

class DocumentoInput extends StatelessWidget {
  final UsuariosFromProvider fromProvider;
  const DocumentoInput({super.key, required this.fromProvider});

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        TextField(
          decoration: InputDecoration(
            hintText: "Documento de identidad",
            hintStyle: const TextStyle(color: Colors.grey),
            filled: true,
            fillColor: Colors.white,
            contentPadding: const EdgeInsets.symmetric(
              vertical: 14,
              horizontal: 12,
            ),
            enabledBorder: OutlineInputBorder(
              borderRadius: BorderRadius.circular(8),
              borderSide: const BorderSide(
                color:
                    AppColors.inputBorder, // borde azul cuando está habilitado
                width: 1,
              ),
            ),
            focusedBorder: OutlineInputBorder(
              borderRadius: BorderRadius.circular(8),
              borderSide: const BorderSide(
                color: AppColors.inputBorderFocus, // borde azul al hacer focus
                width: 1.5,
              ),
            ),
            disabledBorder: OutlineInputBorder(
              borderRadius: BorderRadius.circular(8),
              borderSide: const BorderSide(
                color: AppColors
                    .inputBorder, // gris claro cuando está deshabilitado
                width: 1.5,
              ),
            ),
          ),
        ),
      ],
    );
  }
}

class ContrasenaInput extends StatelessWidget {
  final UsuariosFromProvider fromProvider;
  const ContrasenaInput({super.key, required this.fromProvider});

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        TextField(
          decoration: InputDecoration(
            hintText: "Contraseña",
            hintStyle: const TextStyle(color: Colors.grey),
            filled: true,
            fillColor: Colors.white,
            contentPadding: const EdgeInsets.symmetric(
              vertical: 14,
              horizontal: 12,
            ),
            enabledBorder: OutlineInputBorder(
              borderRadius: BorderRadius.circular(8),
              borderSide: const BorderSide(
                color:
                    AppColors.inputBorder, // borde azul cuando está habilitado
                width: 1,
              ),
            ),
            focusedBorder: OutlineInputBorder(
              borderRadius: BorderRadius.circular(8),
              borderSide: const BorderSide(
                color: AppColors.inputBorderFocus, // borde azul al hacer focus
                width: 1.5,
              ),
            ),
            disabledBorder: OutlineInputBorder(
              borderRadius: BorderRadius.circular(8),
              borderSide: const BorderSide(
                color: AppColors
                    .inputBorder, // gris claro cuando está deshabilitado
                width: 1.5,
              ),
            ),
          ),
        ),
      ],
    );
  }
}
