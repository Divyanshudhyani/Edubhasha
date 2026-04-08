import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:flutter/services.dart';

class MenuDisplayScreen extends StatefulWidget {
  final String? selectedRestaurant;
  
  const MenuDisplayScreen({super.key, this.selectedRestaurant});

  @override
  State<MenuDisplayScreen> createState() => _MenuDisplayScreenState();
}

class _MenuDisplayScreenState extends State<MenuDisplayScreen> {
  String? menuPdfPath;

  @override
  void initState() {
    super.initState();
    _loadMenuPdf();
  }

  void _loadMenuPdf() {
    // Map restaurant IDs to their corresponding menu image paths
    switch (widget.selectedRestaurant) {
      case 'kandoli_restaurant_1':
        menuPdfPath = 'assets/pngtree-menu-list-template-with-gradient-frame-vector-image_574455.jpg';
        break;
      case 'kandoli_restaurant_2':
        menuPdfPath = 'assets/istockphoto-864325200-612x612.jpg';
        break;
      case 'kandoli_restaurant_3':
        menuPdfPath = 'assets/sm_5ab22e1768965.jpg';
        break;
      case 'bidholi_restaurant_1':
        menuPdfPath = 'assets/Graphic Design Restaurant.jpg';
        break;
      case 'bidholi_restaurant_2':
        menuPdfPath = 'assets/istockphoto-864325200-612x612.jpg';
        break;
      case 'bidholi_restaurant_3':
        menuPdfPath = 'assets/sm_5ab22e1768965.jpg';
        break;
      case 'bidholi_restaurant_4':
        menuPdfPath = 'assets/image.png';
        break;
      default:
        menuPdfPath = null;
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.grey[50],
      appBar: AppBar(
        title: Text(
          '${_getRestaurantName(widget.selectedRestaurant ?? '')} Menu',
          style: const TextStyle(
            fontWeight: FontWeight.bold,
            color: Colors.white,
          ),
        ),
        backgroundColor: const Color(0xFFFF5722),
        elevation: 0,
        centerTitle: true,
        leading: IconButton(
          icon: const Icon(Icons.arrow_back, color: Colors.white),
          onPressed: () => context.go('/restaurant-selection?location=${_getLocationFromRestaurant(widget.selectedRestaurant ?? '')}'),
        ),
        actions: [
          if (menuPdfPath != null)
            IconButton(
              icon: const Icon(Icons.download, color: Colors.white),
              onPressed: () {
                _showDownloadDialog();
              },
            ),
        ],
      ),
      body: Column(
        children: [
          // Header Section
          Container(
            width: double.infinity,
            padding: const EdgeInsets.all(24),
            decoration: const BoxDecoration(
              color: Color(0xFFFF5722),
              borderRadius: BorderRadius.only(
                bottomLeft: Radius.circular(30),
                bottomRight: Radius.circular(30),
              ),
            ),
            child: Column(
              children: [
                const Icon(
                  Icons.menu_book,
                  size: 48,
                  color: Colors.white,
                ),
                const SizedBox(height: 16),
                Text(
                  '${_getRestaurantName(widget.selectedRestaurant ?? '')} Menu',
                  style: const TextStyle(
                    fontSize: 24,
                    fontWeight: FontWeight.bold,
                    color: Colors.white,
                  ),
                  textAlign: TextAlign.center,
                ),
                const SizedBox(height: 8),
                const Text(
                  'Browse through our delicious offerings',
                  style: TextStyle(
                    fontSize: 16,
                    color: Colors.white70,
                  ),
                  textAlign: TextAlign.center,
                ),
              ],
            ),
          ),
          
          // Menu Content
          Expanded(
            child: SingleChildScrollView(
              padding: const EdgeInsets.all(16),
              child: menuPdfPath != null
                  ? _buildMenuContent()
                  : _buildNoMenuContent(),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildMenuContent() {
    return Column(
      children: [
        // Menu Image Display
        Container(
          width: double.infinity,
          height: 300,
          decoration: BoxDecoration(
            color: Colors.white,
            borderRadius: BorderRadius.circular(16),
            boxShadow: [
              BoxShadow(
                color: Colors.black.withOpacity(0.1),
                blurRadius: 8,
                offset: const Offset(0, 4),
              ),
            ],
          ),
          child: ClipRRect(
            borderRadius: BorderRadius.circular(16),
            child: Image.asset(
              menuPdfPath!,
              fit: BoxFit.cover,
              errorBuilder: (context, error, stackTrace) {
                return Container(
                  color: Colors.grey[200],
                  child: const Center(
                    child: Column(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Icon(
                          Icons.error_outline,
                          size: 64,
                          color: Colors.grey,
                        ),
                        SizedBox(height: 16),
                        Text(
                          'Menu Image Not Found',
                          style: TextStyle(
                            fontSize: 16,
                            color: Colors.grey,
                          ),
                        ),
                      ],
                    ),
                  ),
                );
              },
            ),
          ),
        ),
        
        const SizedBox(height: 24),
        
        // Action Buttons
        Row(
          children: [
            Expanded(
              child: ElevatedButton.icon(
                onPressed: () {
                  _showFullScreenMenu();
                },
                icon: const Icon(Icons.fullscreen),
                label: const Text('View Full Screen'),
                style: ElevatedButton.styleFrom(
                  backgroundColor: const Color(0xFFFF5722),
                  foregroundColor: Colors.white,
                  padding: const EdgeInsets.symmetric(vertical: 16),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(12),
                  ),
                ),
              ),
            ),
            const SizedBox(width: 16),
            Expanded(
              child: ElevatedButton.icon(
                onPressed: () {
                  _showDownloadDialog();
                },
                icon: const Icon(Icons.download),
                label: const Text('Download'),
                style: ElevatedButton.styleFrom(
                  backgroundColor: Colors.green,
                  foregroundColor: Colors.white,
                  padding: const EdgeInsets.symmetric(vertical: 16),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(12),
                  ),
                ),
              ),
            ),
          ],
        ),
        
        const SizedBox(height: 24),
        
        // Quick Menu Items (Sample)
        Container(
          width: double.infinity,
          padding: const EdgeInsets.all(20),
          decoration: BoxDecoration(
            color: Colors.white,
            borderRadius: BorderRadius.circular(16),
            boxShadow: [
              BoxShadow(
                color: Colors.black.withOpacity(0.1),
                blurRadius: 8,
                offset: const Offset(0, 4),
              ),
            ],
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            mainAxisSize: MainAxisSize.min,
            children: [
              const Text(
                'Popular Items',
                style: TextStyle(
                  fontSize: 18,
                  fontWeight: FontWeight.bold,
                  color: Colors.black87,
                ),
              ),
              const SizedBox(height: 16),
              _buildMenuItem('Chicken Biryani', '₹250', Icons.restaurant),
              _buildMenuItem('Butter Chicken', '₹300', Icons.restaurant),
              _buildMenuItem('Dal Makhani', '₹180', Icons.restaurant),
              _buildMenuItem('Naan Bread', '₹50', Icons.restaurant),
              _buildMenuItem('Tandoori Chicken', '₹350', Icons.restaurant),
              _buildMenuItem('Mutton Curry', '₹400', Icons.restaurant),
            ],
          ),
        ),
      ],
    );
  }

  Widget _buildMenuItem(String name, String price, IconData icon) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 12),
      child: Row(
        children: [
          Icon(
            icon,
            color: const Color(0xFFFF5722),
            size: 20,
          ),
          const SizedBox(width: 12),
          Expanded(
            child: Text(
              name,
              style: const TextStyle(
                fontSize: 16,
                color: Colors.black87,
              ),
            ),
          ),
          Text(
            price,
            style: const TextStyle(
              fontSize: 16,
              fontWeight: FontWeight.bold,
              color: Color(0xFFFF5722),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildNoMenuContent() {
    return Center(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          const Icon(
            Icons.error_outline,
            size: 64,
            color: Colors.red,
          ),
          const SizedBox(height: 16),
          const Text(
            'Menu Not Available',
            style: TextStyle(
              fontSize: 20,
              fontWeight: FontWeight.bold,
              color: Colors.black87,
            ),
          ),
          const SizedBox(height: 8),
          Text(
            'Sorry, the menu for this restaurant is not available at the moment.',
            style: TextStyle(
              fontSize: 14,
              color: Colors.grey[600],
            ),
            textAlign: TextAlign.center,
          ),
        ],
      ),
    );
  }

  void _showFullScreenMenu() {
    showDialog(
      context: context,
      builder: (context) => Dialog(
        backgroundColor: Colors.transparent,
        child: Container(
          width: double.infinity,
          height: double.infinity,
          decoration: BoxDecoration(
            color: Colors.black,
            borderRadius: BorderRadius.circular(16),
          ),
          child: Stack(
            children: [
              // Full screen image
              Center(
                child: InteractiveViewer(
                  child: Image.asset(
                    menuPdfPath!,
                    fit: BoxFit.contain,
                    errorBuilder: (context, error, stackTrace) {
                      return Container(
                        color: Colors.grey[800],
                        child: const Center(
                          child: Column(
                            mainAxisAlignment: MainAxisAlignment.center,
                            children: [
                              Icon(
                                Icons.error_outline,
                                size: 64,
                                color: Colors.white,
                              ),
                              SizedBox(height: 16),
                              Text(
                                'Menu Image Not Found',
                                style: TextStyle(
                                  fontSize: 16,
                                  color: Colors.white,
                                ),
                              ),
                            ],
                          ),
                        ),
                      );
                    },
                  ),
                ),
              ),
              // Close button
              Positioned(
                top: 16,
                right: 16,
                child: IconButton(
                  onPressed: () => Navigator.pop(context),
                  icon: const Icon(
                    Icons.close,
                    color: Colors.white,
                    size: 32,
                  ),
                  style: IconButton.styleFrom(
                    backgroundColor: Colors.black.withOpacity(0.5),
                    shape: const CircleBorder(),
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  void _showDownloadDialog() {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text('Download Menu'),
        content: const Text('Menu download functionality would be implemented here.'),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: const Text('Close'),
          ),
        ],
      ),
    );
  }

  String _getRestaurantName(String restaurantId) {
    switch (restaurantId) {
      case 'kandoli_restaurant_1':
        return 'Kandoli Restaurant 1';
      case 'kandoli_restaurant_2':
        return 'Kandoli Restaurant 2';
      case 'kandoli_restaurant_3':
        return 'Kandoli Restaurant 3';
      case 'bidholi_restaurant_1':
        return 'Bidholi Restaurant 1';
      case 'bidholi_restaurant_2':
        return 'Bidholi Restaurant 2';
      case 'bidholi_restaurant_3':
        return 'Bidholi Restaurant 3';
      case 'bidholi_restaurant_4':
        return 'Bidholi Restaurant 4';
      default:
        return 'Unknown Restaurant';
    }
  }

  String _getLocationFromRestaurant(String restaurantId) {
    if (restaurantId.startsWith('kandoli_')) {
      return 'kandoli';
    } else if (restaurantId.startsWith('bidholi_')) {
      return 'bidholi';
    }
    return '';
  }
}
