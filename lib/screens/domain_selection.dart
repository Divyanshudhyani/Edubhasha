import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:provider/provider.dart';
import '../../providers/auth_provider.dart';

class DomainSelectionScreen extends StatefulWidget {
  const DomainSelectionScreen({super.key});

  @override
  State<DomainSelectionScreen> createState() => _DomainSelectionScreenState();
}

class _DomainSelectionScreenState extends State<DomainSelectionScreen> {
  String? selectedDomain;

  final List<DomainOption> domains = [
    DomainOption(
      id: 'reference',
      title: 'Reference',
      description: 'Academic references, citations, and research materials',
      icon: Icons.library_books,
      color: const Color(0xFF2196F3),
    ),
    DomainOption(
      id: 'fees',
      title: 'Fees & Financial',
      description: 'Tuition fees, scholarships, and financial assistance',
      icon: Icons.account_balance_wallet,
      color: const Color(0xFF4CAF50),
    ),
    DomainOption(
      id: 'administration',
      title: 'Administration',
      description: 'Administrative procedures, policies, and guidelines',
      icon: Icons.admin_panel_settings,
      color: const Color(0xFFFF9800),
    ),
    DomainOption(
      id: 'academics',
      title: 'Academics',
      description: 'Course information, curriculum, and academic programs',
      icon: Icons.school,
      color: const Color(0xFF9C27B0),
    ),
    DomainOption(
      id: 'student_support',
      title: 'Student Support',
      description: 'Wellness, learning resources, and student services',
      icon: Icons.support_agent,
      color: const Color(0xFFE91E63),
    ),
    DomainOption(
      id: 'career',
      title: 'Career & Development',
      description: 'Career guidance, internships, and professional development',
      icon: Icons.work,
      color: const Color(0xFF607D8B),
    ),
    DomainOption(
      id: 'entrepreneurship',
      title: 'Entrepreneurship',
      description: 'Startup support, innovation, and business development',
      icon: Icons.business_center,
      color: const Color(0xFF795548),
    ),
    DomainOption(
      id: 'policy',
      title: 'Policy & Compliance',
      description: 'Institutional policies, regulations, and compliance',
      icon: Icons.policy,
      color: const Color(0xFF3F51B5),
    ),
    DomainOption(
      id: 'food',
      title: 'Food & Restaurants',
      description: 'Restaurant menus, food options, and dining information',
      icon: Icons.restaurant,
      color: const Color(0xFFFF5722),
    ),
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.grey[50],
      appBar: AppBar(
        title: const Text(
          'Select Domain',
          style: TextStyle(
            fontWeight: FontWeight.bold,
            color: Colors.white,
          ),
        ),
        backgroundColor: const Color(0xFF1976D2),
        elevation: 0,
        centerTitle: true,
        leading: IconButton(
          icon: const Icon(Icons.arrow_back, color: Colors.white),
          onPressed: () async {
            // Logout and go back to login
            await Provider.of<AuthProvider>(context, listen: false).logout();
            if (mounted) {
              context.go('/login');
            }
          },
        ),
      ),
      body: Column(
        children: [
          // Header Section
          Container(
            width: double.infinity,
            padding: const EdgeInsets.all(24),
            decoration: const BoxDecoration(
              color: Color(0xFF1976D2),
              borderRadius: BorderRadius.only(
                bottomLeft: Radius.circular(30),
                bottomRight: Radius.circular(30),
              ),
            ),
            child: Column(
              children: [
                const Icon(
                  Icons.category,
                  size: 48,
                  color: Colors.white,
                ),
                const SizedBox(height: 16),
                const Text(
                  'Choose Your Query Domain',
                  style: TextStyle(
                    fontSize: 24,
                    fontWeight: FontWeight.bold,
                    color: Colors.white,
                  ),
                  textAlign: TextAlign.center,
                ),
                const SizedBox(height: 8),
                const Text(
                  'Select the area you need help with to get the most relevant information',
                  style: TextStyle(
                    fontSize: 16,
                    color: Colors.white70,
                  ),
                  textAlign: TextAlign.center,
                ),
              ],
            ),
          ),
          
          // Domain Options
          Expanded(
            child: Padding(
              padding: const EdgeInsets.all(16),
              child: GridView.builder(
                gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                  crossAxisCount: 2,
                  childAspectRatio: 0.8,
                  crossAxisSpacing: 16,
                  mainAxisSpacing: 16,
                ),
                itemCount: domains.length,
                itemBuilder: (context, index) {
                  final domain = domains[index];
                  final isSelected = selectedDomain == domain.id;
                  
                  return GestureDetector(
                onTap: () {
                  setState(() {
                    selectedDomain = domain.id;
                  });
                  
                  // Special handling for food domain
                  if (domain.id == 'food') {
                    context.go('/location-selection');
                    return;
                  }
                },
                    child: AnimatedContainer(
                      duration: const Duration(milliseconds: 200),
                      decoration: BoxDecoration(
                        color: isSelected ? domain.color : Colors.white,
                        borderRadius: BorderRadius.circular(16),
                        boxShadow: [
                          BoxShadow(
                            color: Colors.black.withOpacity(0.1),
                            blurRadius: 8,
                            offset: const Offset(0, 4),
                          ),
                        ],
                        border: isSelected
                            ? Border.all(color: domain.color, width: 3)
                            : null,
                      ),
                      child: Padding(
                        padding: const EdgeInsets.all(16),
                        child: Column(
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            Container(
                              padding: const EdgeInsets.all(12),
                              decoration: BoxDecoration(
                                color: isSelected
                                    ? Colors.white
                                    : domain.color.withOpacity(0.1),
                                borderRadius: BorderRadius.circular(12),
                              ),
                              child: Icon(
                                domain.icon,
                                size: 32,
                                color: isSelected ? domain.color : domain.color,
                              ),
                            ),
                            const SizedBox(height: 12),
                            Text(
                              domain.title,
                              style: TextStyle(
                                fontSize: 16,
                                fontWeight: FontWeight.bold,
                                color: isSelected ? Colors.white : Colors.black87,
                              ),
                              textAlign: TextAlign.center,
                            ),
                            const SizedBox(height: 8),
                            Text(
                              domain.description,
                              style: TextStyle(
                                fontSize: 12,
                                color: isSelected ? Colors.white70 : Colors.grey[600],
                              ),
                              textAlign: TextAlign.center,
                              maxLines: 3,
                              overflow: TextOverflow.ellipsis,
                            ),
                          ],
                        ),
                      ),
                    ),
                  );
                },
              ),
            ),
          ),
          
          // Continue Button
          Padding(
            padding: const EdgeInsets.all(16),
            child: SizedBox(
              width: double.infinity,
              height: 56,
              child: ElevatedButton(
                onPressed: selectedDomain != null
                    ? () {
                        // Special handling for food domain
                        if (selectedDomain == 'food') {
                          context.go('/location-selection');
                        } else {
                          // Navigate to chat with selected domain
                          context.go('/chat?domain=$selectedDomain');
                        }
                      }
                    : null,
                style: ElevatedButton.styleFrom(
                  backgroundColor: selectedDomain != null
                      ? const Color(0xFF1976D2)
                      : Colors.grey[400],
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(16),
                  ),
                  elevation: selectedDomain != null ? 4 : 0,
                ),
                child: Text(
                  'Continue to Chat',
                  style: TextStyle(
                    fontSize: 18,
                    fontWeight: FontWeight.bold,
                    color: selectedDomain != null ? Colors.white : Colors.grey[600],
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

class DomainOption {
  final String id;
  final String title;
  final String description;
  final IconData icon;
  final Color color;

  DomainOption({
    required this.id,
    required this.title,
    required this.description,
    required this.icon,
    required this.color,
  });
}
