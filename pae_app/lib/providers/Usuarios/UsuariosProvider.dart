// ignore_for_file: file_names

import 'dart:convert';

import 'package:flutter/material.dart';
import 'package:pae_app/api/AllApi.dart';

import '../../Widgets/notificationService.dart';
import '../../models/Usuarios/UsuariosModels.dart';
import 'UsuarioFromProvider.dart';

class UsuariosProvider extends ChangeNotifier {
  List<Usuario> usuarios = [];
  late Usuario isSelectUsuarios;
  String idVendedorSelect = '0';
  String nameVendedorSelect = 'Vendedor';

  bool ascending = true;
  int? sortColumnIndex;

  asignaDateVendor(String id, String name) {
    idVendedorSelect = id;
    nameVendedorSelect = name;
    notifyListeners();
  }

  // getUsuarios() async {
  //   String url = 'Usuarios/webserviceapp.php?case=1';
  //   print(AllApi.url + url);
  //   final resp = await AllApi.httpGet(url);
  //   final dataMap = jsonDecode(resp);
  //   final Usuarios usuarios = Usuarios.fromlist(dataMap['rpta']);
  //   print(resp);
  //   if (usuarios.dato.isNotEmpty) {
  //     this.usuarios = usuarios.dato;
  //     // _isValidaEstado(usuarios, fromProvider.contrasena, context, isChecked);
  //   }
  //   notifyListeners();
  // }

  // getNewUsuarios(
  //     UsuariosFromProvider fromProvider, BuildContext context) async {
  //   String documento = fromProvider.documento;
  //   String nombre = fromProvider.nombre.toUpperCase();
  //   String sede = fromProvider.idSede;
  //   String contrato = fromProvider.idTipoContrato;
  //   String url =
  //       'Usuarios/webservice.php?case=1&documento=$documento&nombre=$nombre&sede=$sede&contrato=$contrato';
  //   print(AllApi.url + url);
  //   final resp = await AllApi.httpGet(url);
  //   final dataMap = jsonDecode(resp);
  //   final Usuarios usuarios = Usuarios.fromlist(dataMap['rpta']);
  //   print(resp);
  //   if (usuarios.dato.isNotEmpty) {
  //     this.usuarios = usuarios.dato;
  //     // NavigationService.replaceTo(Flurorouter.usuariosRoute);
  //     NotificationService.showFlushbar('Usuario creado con exito', context);
  //   }
  //   notifyListeners();
  // }

  // void _isValidaEstado(Usuarios usuarios, String password, BuildContext context,
  //     bool isChecked) async {
  //   print('aaaaaaaaaaaaa $password');
  //   if (usuarios.dato[0].rp == 'no') {
  //     NotificationService.showFlushbarError(
  //         'Usuario o contraseña errada', context);

  //     notifyListeners();
  //   } else {
  //     final String bd = usuarios.dato[0].contrasena.toString();
  //     final bool isCorrect = DBCrypt().checkpw(password, bd);

  //     if (isCorrect) {
  //       Navigator.of(context).pushNamedAndRemoveUntil(
  //           'HomePages', ModalRoute.withName('HomePages'));
  //       NotificationService.showFlushbarSuccess(
  //           'Bienvenido ${usuarios.dato[0].nombre}', context);
  //       LocalStorage.prefs.setString('id', usuarios.dato[0].id!);
  //       LocalStorage.prefs.setString('nombre', usuarios.dato[0].nombre!);
  //       LocalStorage.prefs.setString('idSede', usuarios.dato[0].idSede!);
  //       LocalStorage.prefs.setString('sede', usuarios.dato[0].sede!);
  //       LocalStorage.prefs.setString('idSede', usuarios.dato[0].idSede!);

  //       LocalStorage.prefs.setBool('recordarme', isChecked);
  //     } else {
  //       NotificationService.showFlushbarError(
  //           'Usuario o contraseña errada', context);
  //     }
  //     //   LocalStorage.prefs.setString('rol', usuarios.dato[0].rol!);
  //     //   LocalStorage.prefs.setString('nombre', usuarios.dato[0].nombre!);
  //     //   LocalStorage.prefs.setString('docu', usuarios.dato[0].documento!);
  //     //   if (recuerdame) {
  //     //     LocalStorage.prefs.setBool('recordarme', true);
  //     //   }
  //     //   Navigator.of(context).pushNamedAndRemoveUntil(
  //     //       'HomePages', ModalRoute.withName('HomePages'));
  //     // } else {
  //     //   notifyListeners();
  //     //   NotificationService.showFlushbarError(
  //     //       'Usuario y/o Contraseña errada', context);
  //     // }
  //   }
  //   // if (usuarios.dato[0].rol != '3') {
  //   //   LocalStorage.prefs.setString('direccion', usuarios.dato[0].direccion!);
  //   //   LocalStorage.prefs.setString('ciudad', usuarios.dato[0].ciudad!);
  //   //   LocalStorage.prefs.setString('correo', usuarios.dato[0].correo!);
  //   // }

  //   notifyListeners();
  // }

  // void _navigateTo(String rutename) {
  //   NavigationService.replaceTo(rutename);
  // }

  // getTrabajador(UsuariosFromProvider fromProvider, BuildContext context, idMenu,
  //     BuildContext contextGeneral) async {
  //   String url =
  //       'Usuarios/webserviceapp.php?case=100&docu=${fromProvider.documento}';
  //   print(AllApi.url + url);
  //   final resp = await AllApi.httpGet(url);
  //   final dataMap = jsonDecode(resp);
  //   final Usuarios usuarios = Usuarios.fromlist(dataMap['rpta']);
  //   print(resp);
  //   if (usuarios.dato.isNotEmpty) {
  //     if (usuarios.dato[0].rp == 'si') {
  //       this.usuarios = usuarios.dato;
  //       fromProvider.documento = '';
  //       LocalStorage.prefs.setString('idValida', usuarios.dato[0].id!);
  //       LocalStorage.prefs
  //           .setString('documentoValida', usuarios.dato[0].documento!);
  //       LocalStorage.prefs.setString('nombreValida', usuarios.dato[0].nombre!);
  //       LocalStorage.prefs.setString('idMenu', idMenu);
  //       // String? idPedido = usuarios.dato[0].idPedido?.trim();

  //       String idPedido = '0';
  //       print('---aaaaaaaa-->>>>> $idPedido');
  //       if (idPedido != '0') {
  //         print('---es -->>>>> 0');
  //       }

  //       if (idPedido != '0') {
  //         if (idPedido != '') {
  //           print('---ccccccccccc-->>>>> ${usuarios.dato[0].idPedido}');
  //           LocalStorage.prefs
  //               .setString('idPedido', usuarios.dato[0].idPedido!);
  //         }
  //       }
  //       Navigator.pop(context);
  //       _navigateTo(Flurorouter.productosMenuRoute);
  //     } else {
  //       NotificationService.showFlushbarError(
  //           'Documento No existe', contextGeneral);
  //     }

  //     // _isValidaEstado(usuarios, fromProvider.contrasena, context, isChecked);
  //   }
  //   notifyListeners();
  // }

  // void sort<T>(Comparable<T> Function(Usuario user) getField) {
  //   usuarios.sort((a, b) {
  //     final aValue = getField(a);
  //     final bValue = getField(b);

  //     return ascending
  //         ? Comparable.compare(aValue, bValue)
  //         : Comparable.compare(bValue, aValue);
  //   });

  //   ascending = !ascending;
  //   notifyListeners();
  // }
}
