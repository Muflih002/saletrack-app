import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:liquid_glass_ui_design/liquid_glass_ui.dart';
import 'package:saletrack/controllers/authProvider/authProvider.dart';
import 'package:saletrack/views/navBarScreen/navBarScreen.dart';

class LoginScreen extends StatefulWidget {
  const LoginScreen({super.key});

  @override
  State<LoginScreen> createState() => _LoginScreenState();
}

class _LoginScreenState extends State<LoginScreen>
    with SingleTickerProviderStateMixin {
  final _formKey = GlobalKey<FormState>();
  final _phoneController = TextEditingController();
  final _passwordController = TextEditingController();
  bool _obscurePassword = true;
  bool _showLoginText = false;

  late AnimationController _controller;
  late Animation<Offset> _truckLeftAnimation;
  late Animation<Offset> _truckRightAnimation;

  @override
  void initState() {
    super.initState();
    _controller = AnimationController(
      vsync: this,
      duration: const Duration(seconds: 5), // Reduced for smoother, faster motion
    );

    _truckLeftAnimation = Tween<Offset>(
      begin: Offset.zero,
      end: const Offset(-2.15, 0.0),
    ).animate(CurvedAnimation(
      parent: _controller,
      curve: Curves.easeInOutCubic,
    ));

    _truckRightAnimation = Tween<Offset>(
      begin: Offset.zero,
      end: const Offset(2.15, 0.0),
    ).animate(CurvedAnimation(
      parent: _controller,
      curve: Curves.easeInOutCubic,
    ));

    _controller.forward();

    _controller.addListener(() {
      if (_controller.value >= 0.7 && !_showLoginText) {
        setState(() => _showLoginText = true);
      }
    });

    _controller.addStatusListener((status) {
      if (status == AnimationStatus.completed) {
        print('Animation completed at ${DateTime.now()}');
      }
    });
  }

  @override
  void dispose() {
    _controller.dispose();
    _phoneController.dispose();
    _passwordController.dispose();
    super.dispose();
  }

  void _handleLogin() async {
    if (_formKey.currentState!.validate()) {
      final authProvider = Provider.of<AuthProvider>(context, listen: false);
      final result = await authProvider.login(_phoneController.text.trim(), _passwordController.text.trim());

      if (!mounted) return;

      if (result['success']) {
        Navigator.of(context).pushAndRemoveUntil(
          MaterialPageRoute(builder: (_) =>  NavBarScreen()),
          (route) => false,
        );
      } else {
        if (context.mounted) {
          ScaffoldMessenger.of(context).showSnackBar(
            SnackBar(
              content: Text(result['message']),
              backgroundColor: Colors.red[400],
              behavior: SnackBarBehavior.floating,
              shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
              margin: const EdgeInsets.all(16),
            ),
          );
        }
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.transparent,
      extendBodyBehindAppBar: true,
      body: Stack(
        children: [
          Container(
            decoration: const BoxDecoration(
              gradient: RadialGradient(
                center: Alignment(0.0, -0.5),
                radius: 1.5,
                colors: [Color(0xFF1E3A8A), Color(0xFF17327B), Color(0xFF182C63), Color(0xFF0F172A)],
                stops: [0.0, 0.5, 0.7, 1.0],
              ),
            ),
          ),
          Positioned.fill(
            child: Container(
              decoration: BoxDecoration(
                gradient: LinearGradient(
                  begin: Alignment.topLeft,
                  end: Alignment.bottomRight,
                  colors: [Colors.white.withOpacity(0.05), Colors.transparent, Colors.black.withOpacity(0.1)],
                ),
              ),
            ),
          ),
          SafeArea(
            child: Center(
              child: SingleChildScrollView(
                padding: const EdgeInsets.all(16),
                child: Form(
                  key: _formKey,
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      LiquidGlassEffect(
                        margin: EdgeInsets.zero,
                        padding: const EdgeInsets.all(16),
                        borderRadius: 30,
                        child: Center(
                          child: SizedBox(
                            height: 70, // Optimized height
                            child: AnimatedBuilder(
                              animation: _controller,
                              builder: (context, child) {
                                return Stack(
                                  alignment: Alignment.center,
                                  children: [
                                    SlideTransition(
                                      position: _truckLeftAnimation,
                                      child: Image.asset(
                                        'assets/truck2.png',
                                        width: 100,
                                        height: 80,
                                        color: Colors.white.withOpacity(0.9),
                                      ),
                                    ),
                                    SlideTransition(
                                      position: _truckRightAnimation,
                                      child: Image.asset(
                                        'assets/truck.png',
                                        width: 100,
                                        height: 80,
                                        color: Colors.white.withOpacity(0.9),
                                      ),
                                    ),
                                    if (_showLoginText)
                                      const Text(
                                        'SaleTrack',
                                        style: TextStyle(
                                          fontFamily: 'SF Pro',
                                          fontSize: 45,
                                          fontWeight: FontWeight.w500,
                                          color: Colors.white,
                                        ),
                                      ),
                                  ],
                                );
                              },
                            ),
                          ),
                        ),
                      ),
                      const SizedBox(height: 32),
                      Text(
                        'Welcome Back',
                        style: TextStyle(
                          fontFamily: 'SF Pro',
                          fontSize: 32,
                          fontWeight: FontWeight.w700,
                          color: Colors.white.withOpacity(0.95),
                        ),
                      ),
                      const SizedBox(height: 8),
                      Text(
                        'Login to continue',
                        style: TextStyle(
                          fontFamily: 'SF Pro',
                          fontSize: 16,
                          color: Colors.white.withOpacity(0.7),
                        ),
                      ),
                      const SizedBox(height: 48),
                      LiquidGlassEffect(
                        margin: EdgeInsets.zero,
                        padding: const EdgeInsets.all(24),
                        borderRadius: 24,
                        child: Column(
                          children: [
                            GlassContainer(margin: EdgeInsets.zero,
                            padding: EdgeInsets.symmetric(vertical: 4,horizontal: 0),
                              borderRadius: 16,
                              child: TextFormField(
                                controller: _phoneController,
                                keyboardType: TextInputType.phone,
                                style: const TextStyle(
                                  fontFamily: 'SF Pro',
                                  color: Colors.white,
                                  fontSize: 16,
                                ),
                                decoration: InputDecoration(
                                  labelText: 'Phone Number',
                                  labelStyle: TextStyle(color: Colors.white.withOpacity(0.7), fontFamily: 'SF Pro'),
                                  prefixIcon: Icon(Icons.phone_outlined, color: Colors.white.withOpacity(0.7)),
                                
                                  border: OutlineInputBorder(
                                    borderRadius: BorderRadius.circular(16),
                                    borderSide: BorderSide(color: Colors.white.withOpacity(0.0)),
                                  ),
                                  enabledBorder: OutlineInputBorder(
                                    borderRadius: BorderRadius.circular(16),
                                    borderSide: BorderSide(color: Colors.white.withOpacity(0.0)),
                                  ),
                                  focusedBorder: OutlineInputBorder(
                                    borderRadius: BorderRadius.circular(16),
                                    borderSide: BorderSide(color: Colors.white.withOpacity(0.0), width: 2),
                                  ),
                                  errorBorder: OutlineInputBorder(
                                    borderRadius: BorderRadius.circular(16),
                                    borderSide: BorderSide(color: Colors.red.withOpacity(0.0)),
                                  ),
                                  focusedErrorBorder: OutlineInputBorder(
                                    borderRadius: BorderRadius.circular(16),
                                    borderSide: BorderSide(color: Colors.red.withOpacity(0.0), width: 2),
                                  ),
                                ),
                                validator: (value) => value?.isEmpty ?? true ? 'Please enter phone number' : null,
                              ),
                            ),
                            const SizedBox(height: 20),
                            GlassContainer(margin: EdgeInsets.zero,
                            padding: EdgeInsets.symmetric(vertical: 4,horizontal: 0),
                              borderRadius: 16,
                              child: TextFormField(
                                controller: _passwordController,
                                obscureText: _obscurePassword,
                                style: const TextStyle(
                                  fontFamily: 'SF Pro',
                                  color: Colors.white,
                                  fontSize: 16,
                                ),
                                decoration: InputDecoration(
                                  labelText: 'Password',
                                  labelStyle: TextStyle(color: Colors.white.withOpacity(0.7), fontFamily: 'SF Pro'),
                                  prefixIcon: Icon(Icons.lock_outline, color: Colors.white.withOpacity(0.7)),
                                  suffixIcon: IconButton(
                                    icon: Icon(
                                      _obscurePassword ? Icons.visibility_outlined : Icons.visibility_off_outlined,
                                      color: Colors.white.withOpacity(0.7),
                                    ),
                                    onPressed: () => setState(() => _obscurePassword = !_obscurePassword),
                                  ),
                                  // filled: true,
                                  // fillColor: Colors.white.withOpacity(0.1),
                                  border: OutlineInputBorder(
                                    borderRadius: BorderRadius.circular(16),
                                    borderSide: BorderSide(color: Colors.white.withOpacity(0.0)),
                                  ),
                                  enabledBorder: OutlineInputBorder(
                                    borderRadius: BorderRadius.circular(16),
                                    borderSide: BorderSide(color: Colors.white.withOpacity(0.0)),
                                  ),
                                  focusedBorder: OutlineInputBorder(
                                    borderRadius: BorderRadius.circular(16),
                                    borderSide: BorderSide(color: Colors.white.withOpacity(0.0), width: 2),
                                  ),
                                  errorBorder: OutlineInputBorder(
                                    borderRadius: BorderRadius.circular(16),
                                    borderSide: BorderSide(color: Colors.red.withOpacity(0.0)),
                                  ),
                                  focusedErrorBorder: OutlineInputBorder(
                                    borderRadius: BorderRadius.circular(16),
                                    borderSide: BorderSide(color: Colors.red.withOpacity(0.0), width: 2),
                                  ),
                                ),
                                validator: (value) => value?.isEmpty ?? true ? 'Please enter password' : null,
                              ),
                            ),
                            const SizedBox(height: 32),
                            Consumer<AuthProvider>(
                              builder: (context, authProvider, _) => GlassContainer(margin: EdgeInsets.zero,
                              padding: EdgeInsets.zero,
                                borderRadius: 16,
                                child: SizedBox(
                                  width: double.infinity,
                                  height: 56,
                                  child: ElevatedButton(
                                    onPressed: authProvider.isLoading ? null : _handleLogin,
                                    style: ElevatedButton.styleFrom(
                                     backgroundColor: Colors.transparent,
                                      foregroundColor: Colors.white,
                                      elevation: 0,
                                      shape: RoundedRectangleBorder(
                                        borderRadius: BorderRadius.circular(16),
                                       
                                      ),
                                    ),
                                    child: authProvider.isLoading
                                        ? const SizedBox(
                                            height: 24,
                                            width: 24,
                                            child: CircularProgressIndicator(
                                              strokeWidth: 2,
                                              valueColor: AlwaysStoppedAnimation<Color>(Colors.white),
                                            ),
                                          )
                                        : const Text(
                                            'Login',
                                            style: TextStyle(
                                              fontFamily: 'SF Pro',
                                              fontSize: 18,
                                              fontWeight: FontWeight.w600,
                                            ),
                                          ),
                                  ),
                                ),
                              ),
                            ),
                          ],
                        ),
                      ),
                      // const SizedBox(height: 24),
                      // LiquidGlassEffect(
                      //   margin: EdgeInsets.zero,
                      //   padding: const EdgeInsets.all(16),
                      //   borderRadius: 16,
                      //   surfaceOpacity: 0.08,
                      //   child: Column(
                      //     children: const [
                      //       Text(
                      //         'Demo Credentials',
                      //         style: TextStyle(
                      //           fontFamily: 'SF Pro',
                      //           fontSize: 14,
                      //           fontWeight: FontWeight.w600,
                      //           color: Color(0xE6FFFFFF),
                      //         ),
                      //       ),
                      //       SizedBox(height: 8),
                      //       Text(
                      //         'Phone: +966500000000',
                      //         style: TextStyle(
                      //           fontFamily: 'SF Pro',
                      //           fontSize: 13,
                      //           color: Color(0xB3FFFFFF),
                      //         ),
                      //       ),
                      //       Text(
                      //         'Password: password123',
                      //         style: TextStyle(
                      //           fontFamily: 'SF Pro',
                      //           fontSize: 13,
                      //           color: Color(0xB3FFFFFF),
                      //         ),
                      //       ),
                      //     ],
                      //   ),
                      // ),
                    ],
                  ),
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}