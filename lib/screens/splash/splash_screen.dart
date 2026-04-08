import 'package:flutter/material.dart';
import 'package:video_player/video_player.dart';
import 'package:go_router/go_router.dart';
import 'dart:io';
import '../../widgets/app_logo.dart';

class SplashScreen extends StatefulWidget {
  const SplashScreen({super.key});

  @override
  State<SplashScreen> createState() => _SplashScreenState();
}

class _SplashScreenState extends State<SplashScreen> {
  VideoPlayerController? _videoController;
  bool _isVideoInitialized = false;
  bool _videoError = false;
  bool _isLoading = true;

  @override
  void initState() {
    super.initState();
    _initializeVideo();
  }

  Future<void> _initializeVideo() async {
    try {
      print('Initializing video player...');
      _videoController = VideoPlayerController.asset('assets/EDU_mobile.mp4');
      
      // Add error listener
      _videoController!.addListener(() {
        if (_videoController!.value.hasError) {
          print('Video error: ${_videoController!.value.errorDescription}');
          setState(() {
            _videoError = true;
            _isLoading = false;
          });
        }
      });
      
      print('Initializing video controller...');
      await _videoController!.initialize();
      print('Video controller initialized successfully');
      
      if (mounted) {
        setState(() {
          _isVideoInitialized = true;
          _isLoading = false;
        });
        
        print('Starting video playback...');
        // Play video
        await _videoController!.play();
        
        // Set video to loop
        _videoController!.setLooping(true);
        
        // Listen for video completion
        _videoController!.addListener(() {
          if (_videoController!.value.position >= _videoController!.value.duration) {
            _navigateToLogin();
          }
        });
        
        // Auto-navigate after 5 seconds regardless
        Future.delayed(const Duration(seconds: 4), () {
          if (mounted) {
            _navigateToLogin();
          }
        });
      }
    } catch (e) {
      print('Error initializing video: $e');
      setState(() {
        _videoError = true;
        _isLoading = false;
      });
      
      // If video fails to load, navigate after 3 seconds
      Future.delayed(const Duration(seconds: 3), () {
        if (mounted) {
          _navigateToLogin();
        }
      });
    }
  }

  void _navigateToLogin() {
    if (mounted) {
      context.go('/login');
    }
  }

  @override
  void dispose() {
    _videoController?.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: GestureDetector(
        onTap: _navigateToLogin,
        child: Center(
          child: _buildSplashContent(),
        ),
      ),
    );
  }

  Widget _buildSplashContent() {
    if (_isLoading) {
      return Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Container(
            padding: const EdgeInsets.all(20),
            decoration: BoxDecoration(
              shape: BoxShape.circle,
              color: const Color(0xFF7aa2f7).withOpacity(0.1),
              border: Border.all(
                color: const Color(0xFF7aa2f7),
                width: 2,
              ),
            ),
            child: const CircularProgressIndicator(
              color: Color(0xFF7aa2f7),
              strokeWidth: 3,
            ),
          ),
          const SizedBox(height: 24),
          const Text(
            'Loading UCS Chatbot...',
            style: TextStyle(
              color: Color(0xFF2D3748),
              fontSize: 18,
              fontWeight: FontWeight.w500,
            ),
          ),
          const SizedBox(height: 8),
          const Text(
            'Tap anywhere to skip',
            style: TextStyle(
              color: Color(0xFF718096),
              fontSize: 14,
            ),
          ),
        ],
      );
    }

    if (_videoError || !_isVideoInitialized) {
      return _buildFallbackSplash();
    }

    return _buildVideoSplash();
  }

  Widget _buildVideoSplash() {
    return Stack(
      children: [
        // Video player
        AspectRatio(
          aspectRatio: _videoController!.value.aspectRatio,
          child: VideoPlayer(_videoController!),
        ),
        
        // Simple skip hint
        
      ],
    );
  }

  Widget _buildFallbackSplash() {
    return Center(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          // Clean Logo
          Container(
            padding: const EdgeInsets.all(20),
            decoration: BoxDecoration(
              shape: BoxShape.circle,
              color: const Color(0xFF7aa2f7).withOpacity(0.1),
              border: Border.all(
                color: const Color(0xFF7aa2f7),
                width: 2,
              ),
            ),
            child: const AppLogo(
              size: 120,
              shape: LogoShape.circle,
              backgroundColor: Color(0xFF7aa2f7),
            ),
          ),
          const SizedBox(height: 40),
          
          // Clean Title
          const Text(
            'UCS Chatbot',
            style: TextStyle(
              fontSize: 36,
              fontWeight: FontWeight.w800,
              color: Color(0xFF2D3748),
              letterSpacing: -0.5,
            ),
          ),
          const SizedBox(height: 12),
          const Text(
            'Your AI Assistant',
            style: TextStyle(
              fontSize: 18,
              color: Color(0xFF718096),
              fontWeight: FontWeight.w400,
            ),
          ),
          const SizedBox(height: 50),
          
          // Clean loading indicator
          Container(
            padding: const EdgeInsets.all(16),
            decoration: BoxDecoration(
              shape: BoxShape.circle,
              color: const Color(0xFF7aa2f7).withOpacity(0.1),
              border: Border.all(
                color: const Color(0xFF7aa2f7),
                width: 2,
              ),
            ),
            child: const CircularProgressIndicator(
              color: Color(0xFF7aa2f7),
              strokeWidth: 3,
            ),
          ),
          const SizedBox(height: 20),
          const Text(
            'Tap anywhere to continue',
            style: TextStyle(
              color: Color(0xFF718096),
              fontSize: 14,
            ),
          ),
        ],
      ),
    );
  }
}
