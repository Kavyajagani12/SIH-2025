import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import '../models/groundwater_status_model.dart';
import '../theme/app_colors.dart';

class GroundwaterStatusCard extends StatefulWidget {
  final GroundwaterStatus status;
  final VoidCallback? onTap;
  final int index;

  const GroundwaterStatusCard({
    super.key,
    required this.status,
    this.onTap,
    required this.index,
  });

  @override
  State<GroundwaterStatusCard> createState() => _GroundwaterStatusCardState();
}

class _GroundwaterStatusCardState extends State<GroundwaterStatusCard>
    with SingleTickerProviderStateMixin {
  late AnimationController _animationController;
  late Animation<double> _scaleAnimation;
  late Animation<double> _fadeAnimation;

  @override
  void initState() {
    super.initState();
    _animationController = AnimationController(
      duration: const Duration(milliseconds: 300),
      vsync: this,
    );

    _scaleAnimation = Tween<double>(
      begin: 1.0,
      end: 0.95,
    ).animate(CurvedAnimation(
      parent: _animationController,
      curve: Curves.easeInOut,
    ));

    _fadeAnimation = Tween<double>(
      begin: 1.0,
      end: 0.8,
    ).animate(CurvedAnimation(
      parent: _animationController,
      curve: Curves.easeInOut,
    ));

    // Start entrance animation with delay
    Future.delayed(Duration(milliseconds: widget.index * 100), () {
      if (mounted) {
        _animationController.forward();
      }
    });
  }

  @override
  void dispose() {
    _animationController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return AnimatedBuilder(
      animation: _animationController,
      builder: (context, child) {
        return Transform.scale(
          scale: _scaleAnimation.value,
          child: Opacity(
            opacity: _fadeAnimation.value,
            child: GestureDetector(
              onTapDown: (_) => _animationController.reverse(),
              onTapUp: (_) => _animationController.forward(),
              onTapCancel: () => _animationController.forward(),
              onTap: widget.onTap,
              child: Container(
                decoration: BoxDecoration(
                  color: _getCardBackgroundColor(),
                  borderRadius: BorderRadius.circular(20),
                  border: Border.all(
                    color: widget.status.color.withValues(alpha: 0.3),
                    width: 1,
                  ),
                  boxShadow: [
                    BoxShadow(
                      color: widget.status.color.withValues(alpha: 0.1),
                      blurRadius: 15,
                      offset: const Offset(0, 5),
                    ),
                  ],
                ),
                child: Padding(
                  padding: const EdgeInsets.all(20),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      // Header with icon and title
                      Row(
                        children: [
                          Container(
                            width: 50,
                            height: 50,
                            decoration: BoxDecoration(
                              color: widget.status.color.withValues(alpha: 0.1),
                              borderRadius: BorderRadius.circular(15),
                            ),
                            child: Center(
                              child: Text(
                                widget.status.icon,
                                style: const TextStyle(fontSize: 24),
                              ),
                            ),
                          ),
                          const SizedBox(width: 16),
                          Expanded(
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Text(
                                  widget.status.title,
                                  style: GoogleFonts.poppins(
                                    fontSize: 18,
                                    fontWeight: FontWeight.w700,
                                    color: widget.status.color,
                                  ),
                                ),
                                Text(
                                  '${widget.status.count} stations',
                                  style: GoogleFonts.poppins(
                                    fontSize: 14,
                                    color: AppColors.textColorSecondary,
                                    fontWeight: FontWeight.w500,
                                  ),
                                ),
                              ],
                            ),
                          ),
                          Container(
                            padding: const EdgeInsets.symmetric(
                              horizontal: 12,
                              vertical: 6,
                            ),
                            decoration: BoxDecoration(
                              color: widget.status.color.withValues(alpha: 0.1),
                              borderRadius: BorderRadius.circular(20),
                            ),
                            child: Text(
                              '${widget.status.percentage.toStringAsFixed(1)}%',
                              style: GoogleFonts.poppins(
                                fontSize: 12,
                                fontWeight: FontWeight.w600,
                                color: widget.status.color,
                              ),
                            ),
                          ),
                        ],
                      ),
                      
                      const SizedBox(height: 16),
                      
                      // Description
                      Text(
                        widget.status.description,
                        style: GoogleFonts.poppins(
                          fontSize: 14,
                          color: AppColors.textColorSecondary,
                          height: 1.4,
                        ),
                      ),
                      
                      const SizedBox(height: 20),
                      
                      // Progress bar
                      Container(
                        height: 8,
                        decoration: BoxDecoration(
                          color: Colors.grey.shade200,
                          borderRadius: BorderRadius.circular(4),
                        ),
                        child: FractionallySizedBox(
                          alignment: Alignment.centerLeft,
                          widthFactor: widget.status.percentage / 100,
                          child: Container(
                            decoration: BoxDecoration(
                              color: widget.status.color,
                              borderRadius: BorderRadius.circular(4),
                            ),
                          ),
                        ),
                      ),
                      
                      const SizedBox(height: 16),
                      
                      // View Details button
                      Container(
                        width: double.infinity,
                        height: 40,
                        decoration: BoxDecoration(
                          color: widget.status.color.withValues(alpha: 0.1),
                          borderRadius: BorderRadius.circular(12),
                          border: Border.all(
                            color: widget.status.color.withValues(alpha: 0.3),
                          ),
                        ),
                        child: Center(
                          child: Row(
                            mainAxisAlignment: MainAxisAlignment.center,
                            children: [
                              Text(
                                'View Details',
                                style: GoogleFonts.poppins(
                                  fontSize: 14,
                                  fontWeight: FontWeight.w600,
                                  color: widget.status.color,
                                ),
                              ),
                              const SizedBox(width: 8),
                              Icon(
                                Icons.arrow_forward_ios,
                                size: 12,
                                color: widget.status.color,
                              ),
                            ],
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ),
          ),
        );
      },
    );
  }

  Color _getCardBackgroundColor() {
    switch (widget.status.status) {
      case GroundwaterStatusType.critical:
        return const Color(0xFFFEF2F2);
      case GroundwaterStatusType.low:
        return const Color(0xFFFFF7ED);
      case GroundwaterStatusType.medium:
        return const Color(0xFFFEFCE8);
      case GroundwaterStatusType.good:
        return const Color(0xFFF0FDF4);
      case GroundwaterStatusType.excellent:
        return const Color(0xFFECFDF5);
    }
  }
}
