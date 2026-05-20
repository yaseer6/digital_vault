import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../notifiers/auth_notifier.dart';
import '../models/auth_model.dart';

final authProvider = NotifierProvider<AuthNotifier, AuthState>(AuthNotifier.new);
