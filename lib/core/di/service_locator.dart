import 'package:shared_preferences/shared_preferences.dart';
import '../network/api_client.dart';
import '../../features/auth/data/auth_remote_datasource.dart';
import '../../features/auth/data/auth_repository_impl.dart';
import '../../features/auth/domain/repositories/auth_repository.dart';
import '../../features/auth/domain/usecases/signup_user.dart';
import '../../features/auth/domain/usecases/login_user.dart';
import '../../features/auth/domain/usecases/refresh_token.dart';
import '../../features/auth/presentation/bloc/auth_bloc.dart';

class ServiceLocator {
  static late SharedPreferences _sharedPreferences;
  static late ApiClient _apiClient;
  
  // Auth
  static late AuthRemoteDataSource _authRemoteDataSource;
  static late AuthRepository _authRepository;
  static late SignupUser _signupUser;
  static late LoginUser _loginUser;
  static late RefreshToken _refreshToken;
  static late AuthBloc _authBloc;

  static Future<void> init() async {
    // Core
    _sharedPreferences = await SharedPreferences.getInstance();
    _apiClient = ApiClient(_sharedPreferences);

    // Auth
    _authRemoteDataSource = AuthRemoteDataSourceImpl(_apiClient);
    _authRepository = AuthRepositoryImpl(
      remoteDataSource: _authRemoteDataSource,
      sharedPreferences: _sharedPreferences,
    );
    _signupUser = SignupUser(_authRepository);
    _loginUser = LoginUser(_authRepository);
    _refreshToken = RefreshToken(_authRepository);
    _authBloc = AuthBloc(
      signupUser: _signupUser,
      loginUser: _loginUser,
      refreshToken: _refreshToken,
    );
  }

  // Getters
  static SharedPreferences get sharedPreferences => _sharedPreferences;
  static ApiClient get apiClient => _apiClient;
  
  // Auth getters
  static AuthRemoteDataSource get authRemoteDataSource => _authRemoteDataSource;
  static AuthRepository get authRepository => _authRepository;
  static SignupUser get signupUser => _signupUser;
  static LoginUser get loginUser => _loginUser;
  static RefreshToken get refreshToken => _refreshToken;
  static AuthBloc get authBloc => _authBloc;

  static void dispose() {
    _authBloc.close();
  }
}
