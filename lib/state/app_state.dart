import 'package:flutter/foundation.dart';
import '../core/models.dart';

class AppState extends ChangeNotifier {
  final AppSchema schema;
  AppState(this.schema);
}
