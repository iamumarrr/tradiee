import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../data/models/user_model.dart';

class AuthState {
  final UserModel? user;
  final bool isLoading;
  final String? error;

  const AuthState({this.user, this.isLoading = false, this.error});

  AuthState copyWith({UserModel? user, bool? isLoading, String? error}) =>
      AuthState(
        user: user ?? this.user,
        isLoading: isLoading ?? this.isLoading,
        error: error,
      );
}

class AuthNotifier extends StateNotifier<AuthState> {
  AuthNotifier() : super(const AuthState());

  Future<bool> login(String email, String password) async {
    state = state.copyWith(isLoading: true, error: null);
    await Future.delayed(const Duration(seconds: 1));

    if (email.isEmpty || password.isEmpty) {
      state = state.copyWith(isLoading: false, error: 'Invalid credentials');
      return false;
    }

    // Mock user login
    final user = UserModel(
      id: 'u1',
      name: 'Alex Johnson',
      email: email,
      role: 'customer',
      phone: '+61 400 000 000',
      location: 'Sydney, NSW',
    );

    state = state.copyWith(isLoading: false, user: user);
    return true;
  }

  Future<bool> register({
    required String name,
    required String email,
    required String password,
    required String role,
    String? phone,
    String? location,
  }) async {
    state = state.copyWith(isLoading: true, error: null);
    await Future.delayed(const Duration(seconds: 1));

    final user = UserModel(
      id: 'u_new',
      name: name,
      email: email,
      role: role,
      phone: phone,
      location: location,
    );

    state = state.copyWith(isLoading: false, user: user);
    return true;
  }

  void logout() {
    state = const AuthState();
  }

  void updateUser(UserModel user) {
    state = state.copyWith(user: user);
  }
}

final authProvider = StateNotifierProvider<AuthNotifier, AuthState>(
  (ref) => AuthNotifier(),
);