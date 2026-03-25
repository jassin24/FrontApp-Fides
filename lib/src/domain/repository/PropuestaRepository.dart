import 'package:labolsitadetrabajo/src/domain/models/RespPropuestas.dart';
import 'package:labolsitadetrabajo/src/domain/models/ResponseStatus.dart';
import 'package:labolsitadetrabajo/src/domain/utils/Resource.dart';

abstract class Propuestarepository {
  Future<Resource<ResponseStatus>> create(String descripcion, String pago, int id);
  Future<Resource<RespPropuestas>> getmostrar(int id);
}
