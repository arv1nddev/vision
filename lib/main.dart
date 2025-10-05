import 'dart:ui';
import 'package:flutter/material.dart';
// import 'dart:math' as math;

void main() {
  runApp(const MarsViewerApp());
}

class MarsViewerApp extends StatelessWidget {
  const MarsViewerApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Mars Transmission',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        brightness: Brightness.dark,
        primaryColor: const Color(0xFF00FFFF),
        scaffoldBackgroundColor: const Color(0xFF020817),
        fontFamily: 'Roboto', // Using a clean, modern font
      ),
      home: const MarsImageViewerPage(),
    );
  }
}

// Main Page Widget
class MarsImageViewerPage extends StatefulWidget {
  const MarsImageViewerPage({super.key});

  @override
  State<MarsImageViewerPage> createState() => _MarsImageViewerPageState();
}

class _MarsImageViewerPageState extends State<MarsImageViewerPage> with TickerProviderStateMixin {
  bool _analysisOverlayVisible = false;
  bool _isLiked = false;
  late AnimationController _controller;

  @override
  void initState() {
    super.initState();
    _controller = AnimationController(
      duration: const Duration(seconds: 10),
      vsync: this,
    )..repeat();
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }
  
  // The main build method for the screen
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Stack(
        children: [
          // Animated background element for a high-tech feel
          _buildAnimatedBackground(),
          SafeArea(
            child: SingleChildScrollView(
              padding: const EdgeInsets.all(20.0),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  _buildHeader(),
                  const SizedBox(height: 24),
                  _buildImageViewer(),
                  const SizedBox(height: 24),
                  _buildMetadataPanel(),
                  const SizedBox(height: 20),
                  _buildActionBar(),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }

  // --- BUILDER WIDGETS --- //

  Widget _buildAnimatedBackground() {
    return AnimatedBuilder(
      animation: _controller,
      builder: (context, child) {
        return CustomPaint(
          painter: GridPainter(_controller.value),
          child: Container(),
        );
      },
    );
  }

  // Builds the top header with sender info
  Widget _buildHeader() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const Text(
          'INCOMING TRANSMISSION // SECURE-LINK',
          style: TextStyle(
            color: Color(0xFF00FFFF),
            fontSize: 14,
            fontWeight: FontWeight.bold,
            letterSpacing: 2.5,
          ),
        ),
        const SizedBox(height: 8),
        Text(
          "From: Alex 'StarHopper' Chen",
          style: TextStyle(
            color: Colors.white.withOpacity(0.8),
            fontSize: 18,
            fontWeight: FontWeight.w300,
          ),
        ),
      ],
    );
  }
  
  // Builds the main image viewer with a futuristic frame
  Widget _buildImageViewer() {
    return Container(
      decoration: BoxDecoration(
        border: Border.all(color: const Color(0xFF00FFFF).withOpacity(0.4), width: 1.5),
        borderRadius: BorderRadius.circular(8),
        boxShadow: [
          BoxShadow(
            color: const Color(0xFF00FFFF).withOpacity(0.2),
            blurRadius: 12,
            spreadRadius: 2,
          ),
        ],
      ),
      child: ClipRRect(
        borderRadius: BorderRadius.circular(6),
        child: Stack(
          alignment: Alignment.center,
          children: [
            InteractiveViewer(
              panEnabled: true,
              minScale: 0.5,
              maxScale: 4.0,
              child: InteractiveViewer(
                panEnabled: true,
                minScale: 0.5,
                maxScale: 4.0,
                child: Image.asset(
                  'assets/images/image3.png',
                  fit: BoxFit.cover,
                  // You can remove loadingBuilder and errorBuilder
                  // since local assets load instantly and never fail.
                ),
              ))
          ],
        ),
      ),
    );
  }

  // The frosted glass panel for displaying image metadata
  Widget _buildMetadataPanel() {
    return ClipRRect(
      borderRadius: BorderRadius.circular(12),
      child: BackdropFilter(
        filter: ImageFilter.blur(sigmaX: 8, sigmaY: 8),
        child: Container(
          padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
          decoration: BoxDecoration(
            color: Colors.white.withOpacity(0.05),
            borderRadius: BorderRadius.circular(12),
            border: Border.all(color: Colors.white.withOpacity(0.1)),
          ),
          child: Column(
            children: [
              _buildMetadataRow(Icons.location_on_outlined, 'LOCATION', 'Gale Crater, Sector-7G'),
              _buildDivider(),
              _buildMetadataRow(Icons.satellite_alt_outlined, 'SOURCE', 'Perseverance Rover - Mastcam-Z'),
              _buildDivider(),
              _buildMetadataRow(Icons.access_time_rounded, 'TIMESTAMP', '2042.10.26 // 14:30 UTC'),
            ],
          ),
        ),
      ),
    );
  }

  // Row for a single piece of metadata
  Widget _buildMetadataRow(IconData icon, String label, String value) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 8.0),
      child: Row(
        children: [
          Icon(icon, color: const Color(0xFF00FFFF), size: 20),
          const SizedBox(width: 12),
          Text(
            '$label: ',
            style: TextStyle(
              color: const Color(0xFF00FFFF).withOpacity(0.8),
              fontWeight: FontWeight.bold,
              fontSize: 14,
            ),
          ),
          Expanded(
            child: Text(
              value,
              textAlign: TextAlign.end,
              style: TextStyle(
                color: Colors.white.withOpacity(0.9),
                fontWeight: FontWeight.w300,
                fontSize: 14,
              ),
            ),
          ),
        ],
      ),
    );
  }

  // A styled divider for the metadata panel
  Widget _buildDivider() {
    return Container(
      height: 1,
      color: Colors.white.withOpacity(0.1),
    );
  }
  
  // The main action bar with interactive buttons
  Widget _buildActionBar() {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceAround,
      children: [
        _buildActionButton(
          icon: _analysisOverlayVisible ? Icons.analytics : Icons.analytics_outlined,
          label: 'Analyze',
          onTap: () {
            setState(() {
              _analysisOverlayVisible = !_analysisOverlayVisible;
            });
          },
          isActive: _analysisOverlayVisible,
        ),
        _buildActionButton(
          icon: _isLiked ? Icons.favorite : Icons.favorite_border,
          label: 'React',
          onTap: () {
            setState(() {
              _isLiked = !_isLiked;
            });
          },
          isActive: _isLiked,
        ),
        _buildActionButton(icon: Icons.reply_outlined, label: 'Reply', onTap: () {}),
        _buildActionButton(icon: Icons.share_outlined, label: 'Share', onTap: () {}),
        _buildActionButton(icon: Icons.download_for_offline_outlined, label: 'Save', onTap: () {}),
      ],
    );
  }

  // Helper for creating a single action button
  Widget _buildActionButton({
    required IconData icon,
    required String label,
    required VoidCallback onTap,
    bool isActive = false,
  }) {
    final color = isActive ? const Color(0xFFFF00C8) : const Color(0xFF00FFFF);
    return InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(8),
      child: Padding(
        padding: const EdgeInsets.all(8.0),
        child: Column(
          children: [
            Icon(icon, color: color, size: 28),
            const SizedBox(height: 4),
            Text(
              label,
              style: TextStyle(
                color: color,
                fontSize: 12,
                fontWeight: isActive ? FontWeight.bold : FontWeight.normal,
              ),
            ),
          ],
        ),
      ),
    );
  }

  // The mock analysis overlay with points of interest
  Widget _buildAnalysisOverlay() {
    return Container(
      color: Colors.black.withOpacity(0.3),
      child: const Stack(
        children: [
          AnalysisPoint(
            top: 0.2,
            left: 0.25,
            label: 'Silicate Deposits',
            CrossAxisAlignmentalignment: CrossAxisAlignment.start,
          ),
          AnalysisPoint(
            top: 0.6,
            left: 0.7,
            label: 'High Iron Oxide Content',
            CrossAxisAlignmentalignment: CrossAxisAlignment.end,
          ),
          AnalysisPoint(
            top: 0.75,
            left: 0.15,
            label: 'Atmospheric Dust: 1.5μm',
            CrossAxisAlignmentalignment: CrossAxisAlignment.start,
          ),
        ],
      ),
    );
  }
}

// --- CUSTOM WIDGETS AND PAINTERS --- //

// A custom widget for a single point of interest in the analysis overlay
class AnalysisPoint extends StatelessWidget {
  final double top;
  final double left;
  final String label;
  final CrossAxisAlignmentalignment;

  const AnalysisPoint({
    super.key,
    required this.top,
    required this.left,
    required this.label,
    this.CrossAxisAlignmentalignment = CrossAxisAlignment.start,
  });

  @override
  Widget build(BuildContext context) {
    return LayoutBuilder(builder: (context, constraints) {
      return Positioned(
        top: constraints.maxHeight * top,
        left: constraints.maxWidth * left,
        child: Column(
          crossAxisAlignment: CrossAxisAlignmentalignment,
          children: [
            Container(
              width: 12,
              height: 12,
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                border: Border.all(color: const Color(0xFFFF00C8), width: 2),
              ),
            ),
            Container(
              margin: const EdgeInsets.only(top: 4),
              padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
              decoration: BoxDecoration(
                color: const Color(0xFFFF00C8).withOpacity(0.7),
                borderRadius: BorderRadius.circular(4),
              ),
              child: Text(
                label,
                style: const TextStyle(color: Colors.white, fontSize: 12, fontWeight: FontWeight.bold),
              ),
            ),
          ],
        ),
      );
    });
  }
}

// Custom painter for the animated background grid
class GridPainter extends CustomPainter {
  final double animationValue;

  GridPainter(this.animationValue);

  @override
  void paint(Canvas canvas, Size size) {
    final paint = Paint()
      ..color = const Color(0xFF00FFFF).withOpacity(0.1)
      ..strokeWidth = 0.5;

    // Draw horizontal lines
    for (double i = 0; i <= size.height; i += 30) {
      canvas.drawLine(Offset(0, i), Offset(size.width, i), paint);
    }
    // Draw vertical lines
    for (double i = 0; i <= size.width; i += 30) {
      canvas.drawLine(Offset(i, 0), Offset(i, size.height), paint);
    }
    
    // Add a subtle scanning line effect
    final scannerPaint = Paint()
      ..color = const Color(0xFF00FFFF).withOpacity(0.3)
      ..strokeWidth = 2.0
      ..shader = const LinearGradient(
        colors: [Colors.transparent, Color(0xFF00FFFF), Colors.transparent],
        stops: [0.0, 0.5, 1.0],
      ).createShader(Rect.fromLTWH(0, 0, size.width, 0));

    final y = size.height * animationValue;
    canvas.drawLine(Offset(0, y), Offset(size.width, y), scannerPaint);
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) => true;
}