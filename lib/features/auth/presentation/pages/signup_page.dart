import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';
import '../../../../core/constants/app_constants.dart';
import '../../../../core/utils/validation_utils.dart';
import '../bloc/auth_bloc.dart';

class SignupPage extends StatefulWidget {
  const SignupPage({super.key});

  @override
  State<SignupPage> createState() => _SignupPageState();
}

class _SignupPageState extends State<SignupPage> {
  final _basicInfoFormKey = GlobalKey<FormState>();
  final _physicalInfoFormKey = GlobalKey<FormState>();
  final _healthFormKey = GlobalKey<FormState>();
  final _pageController = PageController();
  
  // Controllers for form fields
  final _emailController = TextEditingController();
  final _usernameController = TextEditingController();
  final _passwordController = TextEditingController();
  final _confirmPasswordController = TextEditingController();
  final _ageController = TextEditingController();
  final _heightController = TextEditingController();
  final _weightController = TextEditingController();
  
  // Form values
  String _selectedGender = AppConstants.genders[0];
  int _selfReportedStress = 5;
  int _gad7Score = 0;
  int _physicalActivityWeek = 3;
  int _importanceStressReduction = 3;
  String? _primaryGoalSelection = AppConstants.primaryGoals.isNotEmpty ? AppConstants.primaryGoals[0] : null;
  int _workoutGoalDays = 3;
  
  bool _isPasswordVisible = false;
  bool _isConfirmPasswordVisible = false;
  int _currentPage = 0;

  @override
  void dispose() {
    _emailController.dispose();
    _usernameController.dispose();
    _passwordController.dispose();
    _confirmPasswordController.dispose();
    _ageController.dispose();
    _heightController.dispose();
    _weightController.dispose();
    _pageController.dispose();
    super.dispose();
  }

  void _nextPage() {
    if (_currentPage == 0) {
      // Validate basic info form
      if (_basicInfoFormKey.currentState?.validate() != true) {
        return;
      }
    } else if (_currentPage == 1) {
      // Validate physical info form
      if (_physicalInfoFormKey.currentState?.validate() != true) {
        return;
      }
    }
    
    if (_currentPage < 2) {
      _pageController.nextPage(
        duration: const Duration(milliseconds: 300),
        curve: Curves.easeInOut,
      );
    } else {
      _signupDebug();
    }
  }

  void _previousPage() {
    if (_currentPage > 0) {
      _pageController.previousPage(
        duration: const Duration(milliseconds: 300),
        curve: Curves.easeInOut,
      );
    }
  }
  void _signupDebug() {
    debugPrint('DEBUG: _signupDebug method called - sending data to backend');
    
    try {
      // Skip all frontend validation, let backend handle it
      // Parse form data with fallbacks for null/empty values
      final age = int.tryParse(_ageController.text) ?? 0;
      final height = double.tryParse(_heightController.text) ?? 0.0;
      final weight = double.tryParse(_weightController.text) ?? 0.0;
      
      // Get primary goal index, default to 0 if null
      final selectedGoal = _primaryGoalSelection;
      final primaryGoalIndex = selectedGoal != null 
          ? AppConstants.primaryGoals.indexOf(selectedGoal) 
          : 0;
      
      debugPrint('DEBUG: Sending signup request with data:');
      debugPrint('  email: ${_emailController.text.trim()}');
      debugPrint('  username: ${_usernameController.text.trim()}');
      debugPrint('  age: $age');
      debugPrint('  gender: $_selectedGender');
      debugPrint('  height: $height');
      debugPrint('  weight: $weight');
      debugPrint('  primaryGoal: $primaryGoalIndex');
      debugPrint('  selfReportedStress: ${_selfReportedStress.clamp(AppConstants.minStressLevel, AppConstants.maxStressLevel)}');
      debugPrint('  gad7Score: ${_gad7Score.clamp(AppConstants.minGad7Score, AppConstants.maxGad7Score)}');
      debugPrint('  physicalActivityWeek: ${_physicalActivityWeek.clamp(0, 7)}');
      debugPrint('  importanceStressReduction: ${_importanceStressReduction.clamp(1, 5)}');
      debugPrint('  workoutGoalDays: ${_workoutGoalDays.clamp(1, 7)}');
      
      // Send data directly to backend - let backend validate
      context.read<AuthBloc>().add(
        AuthSignupRequested(
          email: _emailController.text.trim(),
          username: _usernameController.text.trim(),
          password: _passwordController.text,
          password2: _confirmPasswordController.text,
          age: age == 0 ? null : age,
          gender: _selectedGender.isEmpty ? null : _selectedGender,
          height: height == 0.0 ? null : height,
          weight: weight == 0.0 ? null : weight,
          selfReportedStress: _selfReportedStress.clamp(AppConstants.minStressLevel, AppConstants.maxStressLevel),
          gad7Score: _gad7Score.clamp(AppConstants.minGad7Score, AppConstants.maxGad7Score),
          physicalActivityWeek: _physicalActivityWeek.clamp(0, 7),
          importanceStressReduction: _importanceStressReduction.clamp(1, 5),
          primaryGoal: primaryGoalIndex,
          workoutGoalDays: _workoutGoalDays.clamp(1, 7),
        ),
      );
      
      debugPrint('DEBUG: Signup request sent to BLoC');
      
    } catch (e, stackTrace) {
      debugPrint('DEBUG: Exception in _signupDebug: $e');
      debugPrint('DEBUG: Stack trace: $stackTrace');
      // Show error but don't prevent API call
      _showError(context, 'Error processing signup: $e');
    }
  }

  void _showError(BuildContext context, String message) {
    try {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text(message),
          backgroundColor: Colors.red,
        ),
      );
    } catch (e) {
      // Fallback in case ScaffoldMessenger fails
      debugPrint('Error showing snackbar: $e');
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Sign Up'),
        backgroundColor: Colors.transparent,
        elevation: 0,
        leading: IconButton(
          icon: const Icon(Icons.arrow_back),
          onPressed: _currentPage > 0 ? _previousPage : () => context.go(AppConstants.loginRoute),
        ),
      ),
      body: BlocListener<AuthBloc, AuthState>(
        listener: (context, state) {
          if (state is AuthAuthenticated) {
            context.go(AppConstants.dashboardRoute);
          } else if (state is AuthError) {
            _showError(context, state.message);
          }
        },
        child: Column(
          children: [
            // Progress indicator
            LinearProgressIndicator(
              value: (_currentPage + 1) / 3,
              backgroundColor: Colors.grey[300],
            ),
            Expanded(
              child: PageView(
                controller: _pageController,
                onPageChanged: (page) {
                  setState(() {
                    _currentPage = page;
                  });
                },
                children: [
                  _buildBasicInfoPage(),
                  _buildPhysicalInfoPage(),
                  _buildHealthAssessmentPage(),
                ],
              ),
            ),
            // Navigation buttons
            Padding(
              padding: const EdgeInsets.all(16.0),
              child: Row(
                children: [
                  if (_currentPage > 0)
                    Expanded(
                      child: OutlinedButton(
                        onPressed: _previousPage,
                        child: const Text('Back'),
                      ),
                    ),
                  if (_currentPage > 0) const SizedBox(width: 16),
                  Expanded(
                    child: BlocBuilder<AuthBloc, AuthState>(
                      builder: (context, state) {
                        return ElevatedButton(
                          onPressed: state is AuthLoading ? null : _nextPage,
                          child: state is AuthLoading
                              ? const SizedBox(
                                  height: 20,
                                  width: 20,
                                  child: CircularProgressIndicator(strokeWidth: 2),
                                )
                              : Text(_currentPage == 2 ? 'Complete' : 'Next'),
                        );
                      },
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildBasicInfoPage() {
    return SingleChildScrollView(
      padding: const EdgeInsets.all(16.0),
      child: Form(
        key: _basicInfoFormKey,
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Text(
              'Basic Information',
              style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 20),
            
            TextFormField(
              controller: _emailController,
            decoration: const InputDecoration(
              labelText: 'Email',
              prefixIcon: Icon(Icons.email),
              border: OutlineInputBorder(),
            ),
            validator: ValidationUtils.validateEmail,
            keyboardType: TextInputType.emailAddress,
            textInputAction: TextInputAction.next,
          ),
          const SizedBox(height: 16),
          
          TextFormField(
            controller: _usernameController,
            decoration: const InputDecoration(
              labelText: 'Username',
              prefixIcon: Icon(Icons.person),
              border: OutlineInputBorder(),
            ),
            validator: ValidationUtils.validateUsername,
            textInputAction: TextInputAction.next,
          ),
          const SizedBox(height: 16),
          
          TextFormField(
            controller: _passwordController,
            obscureText: !_isPasswordVisible,
            decoration: InputDecoration(
              labelText: 'Password',
              prefixIcon: const Icon(Icons.lock),
              suffixIcon: IconButton(
                icon: Icon(
                  _isPasswordVisible ? Icons.visibility_off : Icons.visibility,
                ),
                onPressed: () {
                  setState(() {
                    _isPasswordVisible = !_isPasswordVisible;
                  });
                },
              ),
              border: const OutlineInputBorder(),
            ),
            validator: ValidationUtils.validatePassword,
            textInputAction: TextInputAction.next,
          ),
          const SizedBox(height: 16),
          
          TextFormField(
            controller: _confirmPasswordController,
            obscureText: !_isConfirmPasswordVisible,
            decoration: InputDecoration(
              labelText: 'Confirm Password',
              prefixIcon: const Icon(Icons.lock_outline),
              suffixIcon: IconButton(
                icon: Icon(
                  _isConfirmPasswordVisible ? Icons.visibility_off : Icons.visibility,
                ),
                onPressed: () {
                  setState(() {
                    _isConfirmPasswordVisible = !_isConfirmPasswordVisible;
                  });
                },
              ),
              border: const OutlineInputBorder(),
            ),
            validator: (value) => ValidationUtils.validateConfirmPassword(
              value,
              _passwordController.text,
            ),
            textInputAction: TextInputAction.done,
          ),
        ],
      ),
      ),
    );
  }

  Widget _buildPhysicalInfoPage() {
    return SingleChildScrollView(
      padding: const EdgeInsets.all(16.0),
      child: Form(
        key: _physicalInfoFormKey,
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
          const Text(
            'Physical Information',
            style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold),
          ),
          const SizedBox(height: 20),
          
          Row(
            children: [
              Expanded(
                child: TextFormField(
                  controller: _ageController,
                  decoration: const InputDecoration(
                    labelText: 'Age',
                    border: OutlineInputBorder(),
                  ),
                  validator: ValidationUtils.validateAge,
                  keyboardType: TextInputType.number,
                  textInputAction: TextInputAction.next,
                ),
              ),
              const SizedBox(width: 16),
              Expanded(
                child: DropdownButtonFormField<String>(
                  value: _selectedGender,
                  decoration: const InputDecoration(
                    labelText: 'Gender',
                    border: OutlineInputBorder(),
                  ),
                  items: AppConstants.genders.map((gender) {
                    return DropdownMenuItem(
                      value: gender,
                      child: Text(gender.substring(0, 1).toUpperCase() + gender.substring(1)),
                    );
                  }).toList(),
                  onChanged: (value) {
                    if (value != null) {
                      setState(() {
                        _selectedGender = value;
                      });
                    }
                  },
                ),
              ),
            ],
          ),
          const SizedBox(height: 16),
          
          Row(
            children: [
              Expanded(
                child: TextFormField(
                  controller: _heightController,
                  decoration: const InputDecoration(
                    labelText: 'Height (cm)',
                    border: OutlineInputBorder(),
                  ),
                  validator: ValidationUtils.validateHeight,
                  keyboardType: TextInputType.number,
                  textInputAction: TextInputAction.next,
                ),
              ),
              const SizedBox(width: 16),
              Expanded(
                child: TextFormField(
                  controller: _weightController,
                  decoration: const InputDecoration(
                    labelText: 'Weight (kg)',
                    border: OutlineInputBorder(),
                  ),
                  validator: ValidationUtils.validateWeight,
                  keyboardType: TextInputType.number,
                  textInputAction: TextInputAction.done,
                ),
              ),
            ],
          ),
          const SizedBox(height: 20),
          
          const Text(
            'Primary Goal',
            style: TextStyle(fontSize: 16, fontWeight: FontWeight.w500),
          ),
          const SizedBox(height: 8),
          DropdownButtonFormField<String>(
            value: _primaryGoalSelection,
            decoration: const InputDecoration(
              border: OutlineInputBorder(),
            ),
            items: AppConstants.primaryGoals.map((goal) {
              return DropdownMenuItem(
                value: goal,
                child: Text(goal),
              );
            }).toList(),
            onChanged: (value) {
              setState(() {
                _primaryGoalSelection = value;
              });
            },
          ),
        ],
      ),
      ),
    );
  }

  Widget _buildHealthAssessmentPage() {
    return Form(
      key: _healthFormKey,
      child: SingleChildScrollView(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Text(
              'Health Assessment',
              style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 20),
            
            _buildSlider(
              'Self-Reported Stress Level',
              _selfReportedStress,
              AppConstants.minStressLevel,
              AppConstants.maxStressLevel,
              (value) => setState(() => _selfReportedStress = value.round()),
            ),
            
            _buildSlider(
              'GAD-7 Score',
              _gad7Score,
              AppConstants.minGad7Score,
              AppConstants.maxGad7Score,
              (value) => setState(() => _gad7Score = value.round()),
            ),
            
            _buildSlider(
              'Physical Activity Days/Week',
            _physicalActivityWeek,
            0,
            7,
            (value) => setState(() => _physicalActivityWeek = value.round()),
          ),
          
          _buildSlider(
            'Importance of Stress Reduction (1-5)',
            _importanceStressReduction,
            1,
            5,
            (value) => setState(() => _importanceStressReduction = value.round()),
          ),
          
          _buildSlider(
            'Workout Goal Days/Week',
            _workoutGoalDays,
            1,
            7,
            (value) => setState(() => _workoutGoalDays = value.round()),
          ),
        ],
      ),
      ),
    );
  }

  Widget _buildSlider(
    String title,
    int value,
    int min,
    int max,
    Function(double) onChanged,
  ) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          '$title: $value',
          style: const TextStyle(fontSize: 16, fontWeight: FontWeight.w500),
        ),
        Slider(
          value: value.toDouble(),
          min: min.toDouble(),
          max: max.toDouble(),
          divisions: max - min,
          onChanged: onChanged,
        ),
        const SizedBox(height: 16),
      ],
    );
  }
}
