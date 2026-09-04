import 'dart:io';

import 'package:gestop/app/features/home/domain/params/conta/conta_read_ia_param.dart';
import 'package:result_dart/result_dart.dart';

abstract interface class ContaRepository {
  AsyncResult<ContaReadIaParam> readDocsIa(File param);
}
