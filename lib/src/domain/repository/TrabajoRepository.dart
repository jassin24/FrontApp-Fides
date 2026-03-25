import 'package:labolsitadetrabajo/src/domain/models/Habilidad.dart';
import 'package:labolsitadetrabajo/src/domain/models/RespPublicidad.dart';
import 'package:labolsitadetrabajo/src/domain/models/ResponseStatus.dart';
import 'package:labolsitadetrabajo/src/domain/models/RecentJobs.dart';
import 'package:labolsitadetrabajo/src/domain/utils/Resource.dart';

abstract class Trabajorepository {
  Future<Resource<ResponseStatus>> create(Trabajo trabajo, List<Datum> habilidades);
  Future<Resource<ResponseStatus>> valoracion(
      int id, double comunicacion, double puntualidad, double honestidad);
  Future<Resource<Habilidad>> getHabilidades();
  Future<Resource<RecentJobs>> getJobsRecent();
  Future<Resource<RecentJobs>> getProxVencer();
  Future<Resource<RespPublicidad>> getPubliactiva();
  Future<Resource<ResponseStatus>> getSaveJob(int id);
  Future<Resource<RecentJobs>> getSearchJobs(
      String search, List<Datum> lista, String experiencia, int page);
  Future<Resource<RecentJobs>> getSavesJobs();
  Future<Resource<RecentJobs>> getAleatorioJobs();
  Future<Resource<RecentJobs>> getJobsPublicados();
  Future<Resource<ResponseStatus>> getDeleteJob(int id);
  Future<Resource<ResponseStatus>> getCancel(int id);
  Future<Resource<ResponseStatus>> getCancelConfirmacion(int id);
  Future<Resource<ResponseStatus>> postasignar(int idtrabajo, int iduser);
  Future<Resource<RecentJobs>> getJobsAsignados();
  Future<Resource<ResponseStatus>> completadoJob(int id);
}
