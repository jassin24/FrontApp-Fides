import 'package:labolsitadetrabajo/src/data/dataSource/remote/services/TrabajoService.dart';
import 'package:labolsitadetrabajo/src/domain/models/Habilidad.dart';
import 'package:labolsitadetrabajo/src/domain/models/RespPublicidad.dart';
import 'package:labolsitadetrabajo/src/domain/models/ResponseStatus.dart';
import 'package:labolsitadetrabajo/src/domain/models/RecentJobs.dart';
import 'package:labolsitadetrabajo/src/domain/repository/TrabajoRepository.dart';
import 'package:labolsitadetrabajo/src/domain/utils/Resource.dart';

class TrabajoRepositoryImpl implements Trabajorepository {
  TrabajoService trabajoService;
  TrabajoRepositoryImpl(this.trabajoService);
  @override
  Future<Resource<ResponseStatus>> create(Trabajo trabajo, List<Datum> habilidades) {
    return trabajoService.create(trabajo, habilidades);
  }

  @override
  Future<Resource<ResponseStatus>> valoracion(
      int id, double comunicacion, double puntualidad, double honestidad) {
    return trabajoService.valoracion(id, comunicacion, puntualidad, honestidad);
  }

  @override
  Future<Resource<Habilidad>> getHabilidades() {
    return trabajoService.getHabilidades();
  }

  @override
  Future<Resource<RecentJobs>> getJobsRecent() {
    return trabajoService.getjobrecent();
  }

  @override
  Future<Resource<RecentJobs>> getProxVencer() {
    return trabajoService.getproxvencer();
  }

  @override
  Future<Resource<RespPublicidad>> getPubliactiva() {
    return trabajoService.getpubactiva();
  }

  @override
  Future<Resource<ResponseStatus>> getSaveJob(int id) {
    return trabajoService.getsavejob(id);
  }

  @override
  Future<Resource<RecentJobs>> getSearchJobs(
      String search, List<Datum> lista, String experiencia, int page) {
    return trabajoService.getsearchjobs(search, lista, experiencia, page);
  }

  @override
  Future<Resource<RecentJobs>> getSavesJobs() {
    return trabajoService.getsavesjobs();
  }

  @override
  Future<Resource<RecentJobs>> getAleatorioJobs() {
    return trabajoService.getaleariojobs();
  }

  @override
  Future<Resource<RecentJobs>> getJobsPublicados() {
    return trabajoService.getjobspublicados();
  }

  @override
  Future<Resource<ResponseStatus>> getDeleteJob(int id) {
    return trabajoService.delete(id);
  }

  @override
  Future<Resource<ResponseStatus>> getCancel(int id) {
    return trabajoService.getcancel(id);
  }

  @override
  Future<Resource<ResponseStatus>> getCancelConfirmacion(int id) {
    return trabajoService.getconfirmaciondelete(id);
  }

  @override
  Future<Resource<ResponseStatus>> postasignar(int idtrabajo, int iduser) {
    return trabajoService.asignar(idtrabajo, iduser);
  }

  @override
  Future<Resource<RecentJobs>> getJobsAsignados() {
    return trabajoService.getjobsasignados();
  }

  @override
  Future<Resource<ResponseStatus>> completadoJob(int id) {
    return trabajoService.completadoJob(id);
  }
}
