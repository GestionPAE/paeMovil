// ignore_for_file: file_names

import 'package:flutter/cupertino.dart';

import '../../Widgets/notificationService.dart';

class UsuariosFromProvider extends ChangeNotifier {
  GlobalKey<FormState> fromkey = GlobalKey<FormState>();

  // $result['rp']='si';
  // $result['id']=$registro['id'];
  // $result['documento']=$registro['documento'];
  // $result['nombre']=$registro['nombre'];
  // $result['idSede']=$registro['idSede'];
  // $result['sede']=$registro['sede'];
  // $result['idTipoContrato']=$registro['idTipoContrato'];
  // $result['tipoContratacion']=$registro['tipoContratacion'];
  // $result['idRol']=$registro['idRol'];
  // $result['rol']=$registro['rol'];
  // $result['idestado']=$registro['idestado'];
  // $result['estado']=$registro['estado'];
  // $result['color']=$registro['color'];
  // $json['rpta'][]=$result;

  String id = '';
  String documento = '';
  String contrasena = '';
  String nombre = '';
  String idSede = '';
  String sede = '';
  String idTipoContrato = '';
  String tipoContratacion = '';
  String idRol = '';
  String rol = '';
  String idestado = '';
  String estado = '';
  String color = '';

  validaNewUsuario(BuildContext context) {
    print(RegExp(r'^(\w+\s+){2,}\w+$').hasMatch(nombre));
    if (!RegExp(r'^(\w+\s+){2,}\w+$').hasMatch(nombre) || nombre.isEmpty) {
      NotificationService.showFlushbarError(
          'Debe ingresar un Nombre y minimo dos palabras', context);
      return false;
    }
    if (documento.isEmpty) {
      NotificationService.showFlushbarError(
          'Debe ingresar el documento de identidad', context);
      return false;
    }

    return true;
  }

  validaDatosPersonales(BuildContext context) {
    print(nombre);
    if (nombre.isEmpty) {
      NotificationService.showFlushbarError('Debe ingresar un Nombre', context);
      return false;
    } else {
      if (!RegExp(r'^[a-zA-Z]+( [a-zA-Z]+)+$').hasMatch(nombre)) {
        NotificationService.showFlushbarError(
            'El nombre debe contener al menos dos palabras', context);
        return false;
      }
    }
  }
}
