import 'package:flutter_riverpod/flutter_riverpod.dart';

import 'app_controller.dart';
import 'app_state.dart';

final appControllerProvider =
    StateNotifierProvider<AppController, AppState>(
  (ref) => AppController(),
);