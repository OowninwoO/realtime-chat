import 'package:logger/logger.dart';

abstract final class LoggerUtil {
  static final _logger = Logger();

  static final d = _logger.d;
  static final i = _logger.i;
  static final w = _logger.w;
  static final e = _logger.e;
}
