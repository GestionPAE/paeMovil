// ignore_for_file: file_names
class Usuarios {
  List<Usuario> dato = [];
  Usuarios();

  Usuarios.fromlist(List<dynamic> datos) {
    if (datos.isEmpty) return;

    for (var item in datos) {
      final detalle = Usuario.fromJsonMap(item);
      dato.add(detalle);
    }
  }
}

// $result['rp']='si';
// $result['id']=$registro['id'];
// $result['tipoContratacion']=$registro['tipoContratacion'];
// $result['idEstado']=$registro['idEstado'];
// $result['estado']=$registro['estado'];
// $result['color']=$registro['color'];
// $json['rpta'][]=$result;

class Usuario {
  String? rp;
  String? id;
  String? tipoContratacion;
  String? idEstado;
  String? estado;
  String? color;

  Usuario({
    this.rp,
    this.id,
    this.tipoContratacion,
    this.idEstado,
    this.estado,
    this.color,
  });

  Usuario.fromJsonMap(Map<String, dynamic> datos) {
    rp = datos['rp'].toString();
    id = datos['id'].toString();
    tipoContratacion = datos['tipoContratacion'].toString();
    idEstado = datos['idEstado'].toString();
    estado = datos['estado'].toString();
    color = datos['color'].toString();
  }
}
