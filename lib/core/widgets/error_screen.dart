import 'package:flutter/material.dart';

class ErrorScreen extends StatefulWidget {
  final String errorMessage;
  final VoidCallback onRetry;
  final VoidCallback? onGoHome;
  final VoidCallback? onGoBack;
  final bool showHomeButton;
  final bool showBackButton;

  const ErrorScreen({
    super.key,
    this.errorMessage = "Something went wrong. Please try again.",
    required this.onRetry,
    this.onGoHome,
    this.onGoBack,
    this.showHomeButton = true,
    this.showBackButton = true,
  });

  @override
  State<ErrorScreen> createState() => _ErrorScreenState();
}

class _ErrorScreenState extends State<ErrorScreen>
    with TickerProviderStateMixin {
  late AnimationController _bounceController;
  late AnimationController _fadeController;
  late AnimationController _pulseController;
  late AnimationController _rotationController;

  late Animation<double> _bounceAnimation;
  late Animation<double> _fadeAnimation;
  late Animation<double> _pulseAnimation;
  late Animation<double> _rotationAnimation;

  bool _isRetrying = false;

  @override
  void initState() {
    super.initState();

    _bounceController = AnimationController(
      duration: const Duration(milliseconds: 1000),
      vsync: this,
    );

    _fadeController = AnimationController(
      duration: const Duration(milliseconds: 800),
      vsync: this,
    );

    _pulseController = AnimationController(
      duration: const Duration(milliseconds: 2000),
      vsync: this,
    );

    _rotationController = AnimationController(
      duration: const Duration(milliseconds: 1000),
      vsync: this,
    );

    _bounceAnimation = Tween<double>(begin: 0.0, end: 1.0).animate(
      CurvedAnimation(parent: _bounceController, curve: Curves.elasticOut),
    );

    _fadeAnimation = Tween<double>(begin: 0.0, end: 1.0).animate(
      CurvedAnimation(parent: _fadeController, curve: Curves.easeInOut),
    );

    _pulseAnimation = Tween<double>(begin: 0.8, end: 1.2).animate(
      CurvedAnimation(parent: _pulseController, curve: Curves.easeInOut),
    );

    _rotationAnimation = Tween<double>(begin: 0.0, end: 1.0).animate(
      CurvedAnimation(parent: _rotationController, curve: Curves.easeInOut),
    );

    // Start animations
    _bounceController.forward();
    _fadeController.forward();
    _pulseController.repeat(reverse: true);
  }

  @override
  void dispose() {
    _bounceController.dispose();
    _fadeController.dispose();
    _pulseController.dispose();
    _rotationController.dispose();
    super.dispose();
  }

  Future<void> _handleRetry() async {
    setState(() {
      _isRetrying = true;
    });

    _rotationController.repeat();

    try {
      widget.onRetry();
      await Future.delayed(const Duration(milliseconds: 1000));
    } finally {
      if (mounted) {
        setState(() {
          _isRetrying = false;
        });
        _rotationController.stop();
        _rotationController.reset();
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Container(
        decoration: const BoxDecoration(
          gradient: LinearGradient(
            begin: Alignment.topLeft,
            end: Alignment.bottomRight,
            colors: [Color(0xFFF8FAFC), Color(0xFFEBF4FF), Color(0xFFE0E7FF)],
          ),
        ),
        child: Stack(
          children: [
            // Animated background elements
            Positioned(
              top: -50,
              left: -50,
              child: _buildFloatingOrb(
                Colors.purple.withValues(alpha: 0.1),
                150,
              ),
            ),
            Positioned(
              top: MediaQuery.of(context).size.height * 0.3,
              right: -50,
              child: _buildFloatingOrb(
                Colors.yellow.withValues(alpha: 0.1),
                120,
              ),
            ),
            Positioned(
              bottom: -30,
              left: MediaQuery.of(context).size.width * 0.3,
              child: _buildFloatingOrb(Colors.pink.withValues(alpha: 0.1), 100),
            ),

            // Main content
            Center(
              child: Padding(
                padding: const EdgeInsets.all(24.0),
                child: FadeTransition(
                  opacity: _fadeAnimation,
                  child: ScaleTransition(
                    scale: _bounceAnimation,
                    child: Container(
                      constraints: const BoxConstraints(maxWidth: 400),
                      child: Card(
                        elevation: 20,
                        shadowColor: Colors.black.withValues(alpha: 0.1),
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(24),
                        ),
                        child: Container(
                          decoration: BoxDecoration(
                            borderRadius: BorderRadius.circular(24),
                            gradient: LinearGradient(
                              begin: Alignment.topLeft,
                              end: Alignment.bottomRight,
                              colors: [
                                Colors.white.withValues(alpha: 0.9),
                                Colors.white.withValues(alpha: 0.7),
                              ],
                            ),
                          ),
                          padding: const EdgeInsets.all(32.0),
                          child: Column(
                            mainAxisSize: MainAxisSize.min,
                            children: [
                              // Error icon with pulse animation
                              ScaleTransition(
                                scale: _pulseAnimation,
                                child: Container(
                                  width: 80,
                                  height: 80,
                                  decoration: BoxDecoration(
                                    gradient: const LinearGradient(
                                      colors: [
                                        Color(0xFFEF4444),
                                        Color(0xFFF97316),
                                      ],
                                    ),
                                    borderRadius: BorderRadius.circular(40),
                                    boxShadow: [
                                      BoxShadow(
                                        color: Colors.red.withValues(
                                          alpha: 0.3,
                                        ),
                                        blurRadius: 20,
                                        spreadRadius: 5,
                                      ),
                                    ],
                                  ),
                                  child: const Icon(
                                    Icons.warning_rounded,
                                    color: Colors.white,
                                    size: 40,
                                  ),
                                ),
                              ),

                              const SizedBox(height: 24),

                              // Error title
                              const Text(
                                "Oops! Something went wrong",
                                style: TextStyle(
                                  fontSize: 24,
                                  fontWeight: FontWeight.bold,
                                  color: Color(0xFF1F2937),
                                ),
                                textAlign: TextAlign.center,
                              ),

                              const SizedBox(height: 16),

                              // Error message
                              Text(
                                widget.errorMessage,
                                style: const TextStyle(
                                  fontSize: 16,
                                  color: Color(0xFF6B7280),
                                  height: 1.5,
                                ),
                                textAlign: TextAlign.center,
                              ),

                              const SizedBox(height: 32),

                              // Retry button
                              SizedBox(
                                width: double.infinity,
                                child: ElevatedButton(
                                  onPressed: _isRetrying ? null : _handleRetry,
                                  style: ElevatedButton.styleFrom(
                                    backgroundColor: const Color(0xFF3B82F6),
                                    foregroundColor: Colors.white,
                                    padding: const EdgeInsets.symmetric(
                                      vertical: 16,
                                    ),
                                    shape: RoundedRectangleBorder(
                                      borderRadius: BorderRadius.circular(12),
                                    ),
                                    elevation: 8,
                                    shadowColor: Colors.blue.withValues(
                                      alpha: 0.3,
                                    ),
                                  ),
                                  child: Row(
                                    mainAxisAlignment: MainAxisAlignment.center,
                                    children: [
                                      AnimatedBuilder(
                                        animation: _rotationAnimation,
                                        builder: (context, child) {
                                          return Transform.rotate(
                                            angle:
                                                _isRetrying
                                                    ? _rotationAnimation.value *
                                                        2 *
                                                        3.14159
                                                    : 0,
                                            child: const Icon(
                                              Icons.refresh,
                                              size: 20,
                                            ),
                                          );
                                        },
                                      ),
                                      const SizedBox(width: 8),
                                      Text(
                                        _isRetrying
                                            ? "Retrying..."
                                            : "Try Again",
                                        style: const TextStyle(
                                          fontSize: 16,
                                          fontWeight: FontWeight.w600,
                                        ),
                                      ),
                                    ],
                                  ),
                                ),
                              ),

                              const SizedBox(height: 16),

                              // Secondary action buttons
                              Row(
                                children: [
                                  if (widget.showBackButton &&
                                      widget.onGoBack != null)
                                    Expanded(
                                      child: OutlinedButton.icon(
                                        onPressed: widget.onGoBack,
                                        icon: const Icon(
                                          Icons.arrow_back,
                                          size: 18,
                                        ),
                                        label: const Text("Go Back"),
                                        style: OutlinedButton.styleFrom(
                                          foregroundColor: const Color(
                                            0xFF6B7280,
                                          ),
                                          side: const BorderSide(
                                            color: Color(0xFFE5E7EB),
                                          ),
                                          padding: const EdgeInsets.symmetric(
                                            vertical: 12,
                                          ),
                                          shape: RoundedRectangleBorder(
                                            borderRadius: BorderRadius.circular(
                                              12,
                                            ),
                                          ),
                                        ),
                                      ),
                                    ),

                                  if (widget.showBackButton &&
                                      widget.showHomeButton)
                                    const SizedBox(width: 12),

                                  if (widget.showHomeButton &&
                                      widget.onGoHome != null)
                                    Expanded(
                                      child: OutlinedButton.icon(
                                        onPressed: widget.onGoHome,
                                        icon: const Icon(Icons.home, size: 18),
                                        label: const Text("Home"),
                                        style: OutlinedButton.styleFrom(
                                          foregroundColor: const Color(
                                            0xFF6B7280,
                                          ),
                                          side: const BorderSide(
                                            color: Color(0xFFE5E7EB),
                                          ),
                                          padding: const EdgeInsets.symmetric(
                                            vertical: 12,
                                          ),
                                          shape: RoundedRectangleBorder(
                                            borderRadius: BorderRadius.circular(
                                              12,
                                            ),
                                          ),
                                        ),
                                      ),
                                    ),
                                ],
                              ),
                            ],
                          ),
                        ),
                      ),
                    ),
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildFloatingOrb(Color color, double size) {
    return Container(
      width: size,
      height: size,
      decoration: BoxDecoration(color: color, shape: BoxShape.circle),
    );
  }
}

// Example usage:
class ExampleUsage extends StatelessWidget {
  const ExampleUsage({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      home: ErrorScreen(
        errorMessage:
            "Unable to connect to the server. Please check your internet connection and try again.",
        onRetry: () {
          print("Retry button pressed");
          // Add your retry logic here
        },
        onGoHome: () {
          print("Home button pressed");
          // Navigate to home screen
        },
        onGoBack: () {
          print("Back button pressed");
          // Navigate back
        },
      ),
    );
  }
}
