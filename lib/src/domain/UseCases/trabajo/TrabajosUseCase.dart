import 'package:labolsitadetrabajo/src/domain/UseCases/trabajo/CompletadoJobUseCase.dart';
import 'package:labolsitadetrabajo/src/domain/UseCases/trabajo/CreateJobUseCase.dart';
import 'package:labolsitadetrabajo/src/domain/UseCases/trabajo/GetAleatorioJobsUseCase.dart';
import 'package:labolsitadetrabajo/src/domain/UseCases/trabajo/GetCancelJobUseCase.dart';
import 'package:labolsitadetrabajo/src/domain/UseCases/trabajo/GetConfirmCancelJobUseCase.dart';
import 'package:labolsitadetrabajo/src/domain/UseCases/trabajo/GetDeleteJobUseCase.dart';
import 'package:labolsitadetrabajo/src/domain/UseCases/trabajo/GetHabilitiesUseCase.dart';
import 'package:labolsitadetrabajo/src/domain/UseCases/trabajo/GetJobsAsignadosUseCase.dart';
import 'package:labolsitadetrabajo/src/domain/UseCases/trabajo/GetJobsPublicadosUseCase.dart';
import 'package:labolsitadetrabajo/src/domain/UseCases/trabajo/GetJobsRecentUseCase.dart';
import 'package:labolsitadetrabajo/src/domain/UseCases/trabajo/GetProxVencerUseCase.dart';
import 'package:labolsitadetrabajo/src/domain/UseCases/trabajo/GetPublicidadUseCase.dart';
import 'package:labolsitadetrabajo/src/domain/UseCases/trabajo/GetSaveJobUseCase.dart';
import 'package:labolsitadetrabajo/src/domain/UseCases/trabajo/GetSavesJobsUseCase.dart';
import 'package:labolsitadetrabajo/src/domain/UseCases/trabajo/GetSearchJobsUseCase.dart';
import 'package:labolsitadetrabajo/src/domain/UseCases/trabajo/TrabajoAsignarUseCase.dart';
import 'package:labolsitadetrabajo/src/domain/UseCases/trabajo/ValoracionUseCase.dart';

class TrabajosUseCase {
  CreateJobUseCase create;
  Gethabilitiesusecase gethabilities;
  Getjobsrecentusecase getjobsrecent;
  Getproxvencerusecase getproxvencer;
  Getpublicidadusecase getpublicidad;
  Getsavejobusecase getsavejob;
  Getsearchjobsusecase getsearchjobs;
  Getsavesjobsusecase getsavesjobs;
  Getaleatoriojobsusecase getaleatoriojob;
  GetJobsPublicadosUseCase getJobsPublicados;
  Getdeletejobusecase getdeletejob;
  Trabajoasignarusecase trabajoasignar;
  GetJobsAsignadosUseCase getJobsAsignados;
  CompletadoJobUseCase completadoJob;
  ValoracionUseCase valoracion;
  GetCancelJobUseCase getCancelJob;
  GetConfirmCancelJobUseCase getConfirmCancelJob;

  TrabajosUseCase({
    required this.create,
    required this.gethabilities,
    required this.getjobsrecent,
    required this.getproxvencer,
    required this.getpublicidad,
    required this.getsavejob,
    required this.getsearchjobs,
    required this.getsavesjobs,
    required this.getaleatoriojob,
    required this.getJobsPublicados,
    required this.getdeletejob,
    required this.trabajoasignar,
    required this.getJobsAsignados,
    required this.completadoJob,
    required this.valoracion,
    required this.getCancelJob,
    required this.getConfirmCancelJob,
  });
}
