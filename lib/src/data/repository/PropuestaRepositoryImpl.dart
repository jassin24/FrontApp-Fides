import 'package:labolsitadetrabajo/src/data/dataSource/remote/services/PropuestasService.dart';
import 'package:labolsitadetrabajo/src/domain/models/RespPropuestas.dart';
import 'package:labolsitadetrabajo/src/domain/repository/PropuestaRepository.dart';
import 'package:labolsitadetrabajo/src/domain/utils/Resource.dart';

import '../../domain/models/ResponseStatus.dart';

class PropuestaRepositoryImpl implements Propuestarepository {
  PropuestasService propuestasService;
  PropuestaRepositoryImpl(this.propuestasService);
  @override
  Future<Resource<ResponseStatus>> create(String descripcion, String pago, int id) {
    return propuestasService.create(descripcion, pago, id);
  }

  @override
  Future<Resource<RespPropuestas>> getmostrar(int id) {
    return propuestasService.getmostrar(id);
  }
}
