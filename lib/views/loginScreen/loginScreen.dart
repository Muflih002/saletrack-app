// login_screen.dart (replace old file)
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:liquid_glass_ui_design/liquid_glass_ui.dart';
import 'package:saletrack/controllers/authProvider/authProvider.dart';
import 'package:saletrack/controllers/themeProvider.dart/themeProvider.dart';
import 'package:saletrack/views/navBarScreen/navBarScreen.dart';

class LoginScreen extends StatefulWidget {
  const LoginScreen({super.key});

  @override
  State<LoginScreen> createState() => _LoginScreenState();
}

class _LoginScreenState extends State<LoginScreen>
    with SingleTickerProviderStateMixin {
  final _formKey = GlobalKey<FormState>();
  final _emailController = TextEditingController();
  final _passwordController = TextEditingController();
  bool _obscurePassword = true;
  bool _showLoginText = false;

  // New: User Type
  String _userType = 'Owner'; // Owner or Staff
  String? _selectedCompanyId; // for Staff

  late AnimationController _controller;
  late Animation<Offset> _truckLeftAnimation;
  late Animation<Offset> _truckRightAnimation;

  @override
  void initState() {
    super.initState();
    _controller = AnimationController(
      vsync: this,
      duration: const Duration(seconds: 5),
    );

    _truckLeftAnimation = Tween<Offset>(
      begin: Offset.zero,
      end: const Offset(-2.15, 0.0),
    ).animate(CurvedAnimation(parent: _controller, curve: Curves.easeInOutCubic));

    _truckRightAnimation = Tween<Offset>(
      begin: Offset.zero,
      end: const Offset(2.15, 0.0),
    ).animate(CurvedAnimation(parent: _controller, curve: Curves.easeInOutCubic));

    _controller.forward();

    _controller.addListener(() {
      if (_controller.value >= 0.7 && !_showLoginText) {
        setState(() => _showLoginText = true);
      }
    });
  }

  @override
  void dispose() {
    _controller.dispose();
    _emailController.dispose();
    _passwordController.dispose();
    super.dispose();
  }

  void _handleLogin() async {
    if (!_formKey.currentState!.validate()) return;

    final authProvider = Provider.of<AuthProvider>(context, listen: false);
    final success = await authProvider.attemptLogin(
      email: _emailController.text.trim(),
      password: _passwordController.text.trim(),
      userType: _userType,
      companyId: _selectedCompanyId,
      context: context,
    );

    if (!mounted) return;

    if (success) {
      authProvider.showSuccessSnackBar(context, 'Login successful!');
      Navigator.of(context).pushAndRemoveUntil(
        CupertinoPageRoute(builder: (_) =>  NavBarScreen()),
        (route) => false,
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    final themeProvider = Provider.of<ThemeProvider>(context);

    return Scaffold(
      backgroundColor: Colors.transparent,
      extendBodyBehindAppBar: true,
      body: Stack(
        children: [
          Container(
            decoration: BoxDecoration(gradient: themeProvider.themeGradientBGColor),
          ),
          Positioned.fill(
            child: Container(
              decoration: BoxDecoration(
                gradient: LinearGradient(
                  begin: Alignment.topLeft,
                  end: Alignment.bottomRight,
                  colors: [
                    Colors.white.withOpacity(0.05),
                    Colors.transparent,
                    Colors.black.withOpacity(0.1)
                  ],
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
                      // Logo Animation
                      LiquidGlassEffect(
                        reflectionIntensity: 0.15,
                        blurStrength: 0,
                        margin: EdgeInsets.zero,
                        padding: const EdgeInsets.all(16),
                        borderRadius: 30,
                        child: Center(
                          child: SizedBox(
                            height: 70,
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
                                        color: themeProvider.themeTextColor.withOpacity(0.9),
                                      ),
                                    ),
                                    SlideTransition(
                                      position: _truckRightAnimation,
                                      child: Image.asset(
                                        'assets/truck.png',
                                        width: 100,
                                        height: 80,
                                        color: themeProvider.themeTextColor.withOpacity(0.9),
                                      ),
                                    ),
                                    if (_showLoginText)
                                      Text(
                                        'SaleTrack',
                                        style: TextStyle(
                                          fontFamily: 'SF Pro',
                                          fontSize: 45,
                                          fontWeight: FontWeight.w500,
                                          color: themeProvider.themeTextColor,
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
                          color: themeProvider.themeTextColor.withOpacity(0.95),
                        ),
                      ),
                      const SizedBox(height: 8),
                      Text(
                        'Login to continue',
                        style: TextStyle(
                          fontFamily: 'SF Pro',
                          fontSize: 16,
                          color: themeProvider.themeTextColor.withOpacity(0.7),
                        ),
                      ),
                      const SizedBox(height: 48),

                      // Main Form Card
                      LiquidGlassEffect(
                        reflectionIntensity: 0.15,
                        blurStrength: 0,
                        margin: EdgeInsets.zero,
                        padding: const EdgeInsets.all(24),
                        borderRadius: 24,
                        child: Column(
                          children: [
                            // User Type Toggle
                            _buildUserTypeToggle(themeProvider),

                            const SizedBox(height: 20),

                            // Email
                            _buildTextField(
                              controller: _emailController,
                              hint: 'Email',
                              icon: Icons.email_outlined,
                              keyboard: TextInputType.emailAddress,
                              validator: (v) {
                                if (v == null || v.isEmpty) return 'Enter email';
                                if (!RegExp(r'^[\w-\.]+@([\w-]+\.)+[\w-]{2,}$').hasMatch(v))
                                  return 'Invalid email';
                                return null;
                              },
                            ),

                            const SizedBox(height: 20),

                            // Company Dropdown (only for Staff)
                            if (_userType == 'Staff') ...[
                              _buildCompanyDropdown(),
                              const SizedBox(height: 20),
                            ],

                            // Password
                            _buildTextField(
                              controller: _passwordController,
                              hint: 'Password',
                              icon: Icons.lock_outline,
                              obscure: _obscurePassword,
                              suffix: IconButton(
                                icon: Icon(
                                  _obscurePassword
                                      ? Icons.visibility_outlined
                                      : Icons.visibility_off_outlined,
                                  color: themeProvider.themeTextColor.withOpacity(0.7),
                                ),
                                onPressed: () => setState(() => _obscurePassword = !_obscurePassword),
                              ),
                              validator: (v) => v?.isEmpty ?? true ? 'Enter password' : null,
                            ),

                            const SizedBox(height: 32),

                            // Login Button
                            Consumer<AuthProvider>(
                              builder: (context, authProvider, _) => GlassContainer(
                                margin: EdgeInsets.zero,
                                padding: EdgeInsets.zero,
                                borderRadius: 16,
                                child: SizedBox(
                                  width: double.infinity,
                                  height: 56,
                                  child: ElevatedButton(
                                    onPressed: authProvider.isLoading ? null : _handleLogin,
                                    style: ElevatedButton.styleFrom(
                                      backgroundColor: Colors.transparent,
                                      foregroundColor: themeProvider.themeTextColor,
                                      elevation: 0,
                                      shape: RoundedRectangleBorder(
                                        borderRadius: BorderRadius.circular(16),
                                      ),
                                    ),
                                    child: authProvider.isLoading
                                        ? SizedBox(
                                            height: 24,
                                            width: 24,
                                            child: CircularProgressIndicator(
                                              strokeWidth: 2,
                                              valueColor: AlwaysStoppedAnimation<Color>(
                                                  themeProvider.themeTextColor),
                                            ),
                                          )
                                        : Text(
                                            'Login',
                                            style: TextStyle(
                                              fontFamily: 'SF Pro',
                                              fontSize: 18,
                                              color: themeProvider.themeTextColor,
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

  Widget _buildUserTypeToggle(ThemeProvider theme) {
    return GlassContainer(
      margin: EdgeInsets.zero,
      padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
      borderRadius: 16,
      child: Row(
        children: [
          _toggleButton('Owner', _userType == 'Owner', () {
            setState(() {
              _userType = 'Owner';
              _selectedCompanyId = null;
            });
          }, theme),
          _toggleButton('Staff', _userType == 'Staff', () {
            setState(() => _userType = 'Staff');
          }, theme),
        ],
      ),
    );
  }

  Widget _toggleButton(String text, bool selected, VoidCallback onTap, ThemeProvider theme) {
    return Expanded(
      child: GestureDetector(
        onTap: onTap,
        child: Container(
          padding: const EdgeInsets.symmetric(vertical: 12),
          decoration: BoxDecoration(
            color: selected ? theme.themeTextColor.withOpacity(0.15) : Colors.transparent,
            borderRadius: BorderRadius.circular(12),
          ),
          child: Text(
            text,
            textAlign: TextAlign.center,
            style: TextStyle(
              fontFamily: 'SF Pro',
              fontSize: 15,
              fontWeight: selected ? FontWeight.w700 : FontWeight.w500,
              color: theme.themeTextColor,
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildTextField({
    required TextEditingController controller,
    required String hint,
    required IconData icon,
    TextInputType? keyboard,
    bool obscure = false,
    Widget? suffix,
    String? Function(String?)? validator,
  }) {
    final theme = Provider.of<ThemeProvider>(context);
    return GlassContainer(
      margin: EdgeInsets.zero,
      padding: const EdgeInsets.symmetric(vertical: 4),
      borderRadius: 16,
      child: TextFormField(
        controller: controller,
        keyboardType: keyboard,
        obscureText: obscure,
        style: TextStyle(fontFamily: 'SF Pro', color: theme.themeTextColor, fontSize: 16),
        decoration: InputDecoration(
          hintText: hint,
          hintStyle: TextStyle(color: theme.themeTextColor.withOpacity(0.7), fontFamily: 'SF Pro'),
          prefixIcon: Icon(icon, color: theme.themeTextColor.withOpacity(0.7)),
          suffixIcon: suffix,
          border: OutlineInputBorder(
            borderRadius: BorderRadius.circular(16),
            borderSide: BorderSide(color: Colors.transparent),
          ),
          enabledBorder: OutlineInputBorder(
            borderRadius: BorderRadius.circular(16),
            borderSide: BorderSide(color: Colors.transparent),
          ),
          focusedBorder: OutlineInputBorder(
            borderRadius: BorderRadius.circular(16),
            borderSide: BorderSide(color: theme.themeTextColor.withOpacity(0.3), width: 2),
          ),
        ),
        validator: validator,
      ),
    );
  }

  Widget _buildCompanyDropdown() {
    return FutureBuilder<List<Map<String, String>>>(
      future: _fetchCompanies(),
      builder: (context, snapshot) {
        if (snapshot.connectionState == ConnectionState.waiting) {
          return const Center(child: CircularProgressIndicator());
        }
        if (!snapshot.hasData || snapshot.data!.isEmpty) {
          return Text('No companies found', style: TextStyle(color: Colors.grey[400]));
        }

        final companies = snapshot.data!;
        return GlassContainer(
          margin: EdgeInsets.zero,
          padding: const EdgeInsets.symmetric(vertical: 4),
          borderRadius: 16,
          child: DropdownButtonFormField<String>(
            value: _selectedCompanyId,
            hint: Text('Select Company', style: TextStyle(color: Colors.grey[400])),
            items: companies
                .map((c) => DropdownMenuItem(
                      value: c['id'],
                      child: Text(c['name']!, style: const TextStyle(fontFamily: 'SF Pro')),
                    ))
                .toList(),
            onChanged: (v) => setState(() => _selectedCompanyId = v),
            decoration: InputDecoration(
              prefixIcon: const Icon(Icons.business, color: Colors.grey),
              border: OutlineInputBorder(borderRadius: BorderRadius.circular(16), borderSide: BorderSide.none),
              enabledBorder: OutlineInputBorder(borderRadius: BorderRadius.circular(16), borderSide: BorderSide.none),
            ),
            validator: (_) => _userType == 'Staff' && _selectedCompanyId == null ? 'Select company' : null,
          ),
        );
      },
    );
  }

  Future<List<Map<String, String>>> _fetchCompanies() async {
    final snap = await FirebaseFirestore.instance.collection('USERS').get();
    return snap.docs
        .where((d) => (d.data()['companyName'] as String?)?.isNotEmpty == true)
        .map((d) => {'id': d.id, 'name': d['companyName'] as String})
        .toList();
  }
}