import 'package:get_it/get_it.dart';
import 'package:labolsitadetrabajo/injection.config.dart';
import 'package:injectable/injectable.dart';

final locator = GetIt.instance;
@injectableInit
Future<void> configureDependencies() async => locator.init();
