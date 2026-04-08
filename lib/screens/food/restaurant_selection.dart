import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

class RestaurantSelectionScreen extends StatefulWidget {
  final String? selectedLocation;
  
  const RestaurantSelectionScreen({super.key, this.selectedLocation});

  @override
  State<RestaurantSelectionScreen> createState() => _RestaurantSelectionScreenState();
}

class _RestaurantSelectionScreenState extends State<RestaurantSelectionScreen> {
  String? selectedRestaurant;

  List<RestaurantOption> get restaurants {
    if (widget.selectedLocation == 'kandoli') {
      return [
        RestaurantOption(
          id: 'kandoli_restaurant_1',
          name: 'Kandoli Restaurant 1',
          description: 'Traditional Indian cuisine with modern twist',
          icon: Icons.restaurant,
          color: const Color(0xFF4CAF50),
        ),
        RestaurantOption(
          id: 'kandoli_restaurant_2',
          name: 'Kandoli Restaurant 2',
          description: 'Fast food and quick bites',
          icon: Icons.fastfood,
          color: const Color(0xFFFF9800),
        ),
        RestaurantOption(
          id: 'kandoli_restaurant_3',
          name: 'Kandoli Restaurant 3',
          description: 'Fine dining experience',
          icon: Icons.dining,
          color: const Color(0xFF9C27B0),
        ),
      ];
    } else if (widget.selectedLocation == 'bidholi') {
      return [
        RestaurantOption(
          id: 'bidholi_restaurant_1',
          name: 'Bidholi Restaurant 1',
          description: 'Local specialties and street food',
          icon: Icons.local_pizza,
          color: const Color(0xFFE91E63),
        ),
        RestaurantOption(
          id: 'bidholi_restaurant_2',
          name: 'Bidholi Restaurant 2',
          description: 'Multi-cuisine restaurant',
          icon: Icons.restaurant_menu,
          color: const Color(0xFF607D8B),
        ),
        RestaurantOption(
          id: 'bidholi_restaurant_3',
          name: 'Bidholi Restaurant 3',
          description: 'Cafe and bakery items',
          icon: Icons.cake,
          color: const Color(0xFF795548),
        ),
        RestaurantOption(
          id: 'bidholi_restaurant_4',
          name: 'Bidholi Restaurant 4',
          description: 'Healthy food and salads',
          icon: Icons.eco,
          color: const Color(0xFF4CAF50),
        ),
      ];
    }
    return [];
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.grey[50],
      appBar: AppBar(
        title: Text(
          'Restaurants in ${_getLocationName(widget.selectedLocation ?? '')}',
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
          onPressed: () => context.go('/location-selection'),
        ),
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
                  Icons.restaurant,
                  size: 48,
                  color: Colors.white,
                ),
                const SizedBox(height: 16),
                Text(
                  'Restaurants in ${_getLocationName(widget.selectedLocation ?? '')}',
                  style: const TextStyle(
                    fontSize: 24,
                    fontWeight: FontWeight.bold,
                    color: Colors.white,
                  ),
                  textAlign: TextAlign.center,
                ),
                const SizedBox(height: 8),
                Text(
                  'Choose a restaurant to view its menu',
                  style: const TextStyle(
                    fontSize: 16,
                    color: Colors.white70,
                  ),
                  textAlign: TextAlign.center,
                ),
              ],
            ),
          ),
          
          // Restaurant Options
          Expanded(
            child: Padding(
              padding: const EdgeInsets.all(16),
              child: ListView.builder(
                itemCount: restaurants.length,
                itemBuilder: (context, index) {
                  final restaurant = restaurants[index];
                  final isSelected = selectedRestaurant == restaurant.id;
                  
                  return Padding(
                    padding: const EdgeInsets.only(bottom: 16),
                    child: GestureDetector(
                      onTap: () {
                        setState(() {
                          selectedRestaurant = restaurant.id;
                        });
                      },
                      child: AnimatedContainer(
                        duration: const Duration(milliseconds: 200),
                        decoration: BoxDecoration(
                          color: isSelected ? restaurant.color : Colors.white,
                          borderRadius: BorderRadius.circular(16),
                          boxShadow: [
                            BoxShadow(
                              color: Colors.black.withOpacity(0.1),
                              blurRadius: 8,
                              offset: const Offset(0, 4),
                            ),
                          ],
                          border: isSelected
                              ? Border.all(color: restaurant.color, width: 3)
                              : null,
                        ),
                        child: Padding(
                          padding: const EdgeInsets.all(20),
                          child: Row(
                            children: [
                              Container(
                                padding: const EdgeInsets.all(12),
                                decoration: BoxDecoration(
                                  color: isSelected
                                      ? Colors.white
                                      : restaurant.color.withOpacity(0.1),
                                  borderRadius: BorderRadius.circular(12),
                                ),
                                child: Icon(
                                  restaurant.icon,
                                  size: 32,
                                  color: isSelected ? restaurant.color : restaurant.color,
                                ),
                              ),
                              const SizedBox(width: 16),
                              Expanded(
                                child: Column(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    Text(
                                      restaurant.name,
                                      style: TextStyle(
                                        fontSize: 18,
                                        fontWeight: FontWeight.bold,
                                        color: isSelected ? Colors.white : Colors.black87,
                                      ),
                                    ),
                                    const SizedBox(height: 4),
                                    Text(
                                      restaurant.description,
                                      style: TextStyle(
                                        fontSize: 14,
                                        color: isSelected ? Colors.white70 : Colors.grey[600],
                                      ),
                                    ),
                                  ],
                                ),
                              ),
                              if (isSelected)
                                const Icon(
                                  Icons.check_circle,
                                  color: Colors.white,
                                  size: 24,
                                ),
                            ],
                          ),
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
                onPressed: selectedRestaurant != null
                    ? () {
                        // Navigate to menu display with selected restaurant
                        context.go('/menu-display?restaurant=$selectedRestaurant');
                      }
                    : null,
                style: ElevatedButton.styleFrom(
                  backgroundColor: selectedRestaurant != null
                      ? const Color(0xFFFF5722)
                      : Colors.grey[400],
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(16),
                  ),
                  elevation: selectedRestaurant != null ? 4 : 0,
                ),
                child: Text(
                  'View Menu',
                  style: TextStyle(
                    fontSize: 18,
                    fontWeight: FontWeight.bold,
                    color: selectedRestaurant != null ? Colors.white : Colors.grey[600],
                  ),
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }

  String _getLocationName(String location) {
    switch (location) {
      case 'kandoli':
        return 'Kandoli';
      case 'bidholi':
        return 'Bidholi';
      default:
        return 'Unknown';
    }
  }
}

class RestaurantOption {
  final String id;
  final String name;
  final String description;
  final IconData icon;
  final Color color;

  RestaurantOption({
    required this.id,
    required this.name,
    required this.description,
    required this.icon,
    required this.color,
  });
}
