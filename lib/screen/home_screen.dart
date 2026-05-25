import 'package:flutter/material.dart';
import '../core/app_color.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        leading: IconButton(icon: const Icon(Icons.menu), onPressed: () {}),
        actions: [
          IconButton(
            icon: const Icon(Icons.notifications_outlined),
            onPressed: () {},
          ),
          IconButton(
            icon: const Icon(Icons.shopping_bag_outlined),
            onPressed: () {},
          ),
        ],
        title: const Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          mainAxisSize: MainAxisSize.min,
          children: [
            Text(
              'DELIVERY TO',
              style: TextStyle(
                fontSize: 20,
                fontWeight: FontWeight.bold,
                color: AppColor.primary,
              ),
            ),
            Text(
              'Halal Lab Office',
              style: TextStyle(fontSize: 16, color: AppColor.textPrimary),
            ),
          ],
        ),
      ),
      body: ListView(
        padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
        children: [
          const Text(
            'Hey Halal, Good Afternoon!',
            style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold), // أصغر
          ),
          const SizedBox(height: 12), // تقليل
          TextField(
            decoration: InputDecoration(
              hintText: 'Search dishes, restaurants',
              hintStyle: const TextStyle(fontSize: 14),
              prefixIcon: const Icon(Icons.search, size: 20),
              border: OutlineInputBorder(
                borderRadius: BorderRadius.circular(30),
                borderSide: BorderSide.none,
              ),
              filled: true,
              fillColor: Colors.grey[200],
              contentPadding: const EdgeInsets.symmetric(vertical: 12),
            ),
          ),
          const SizedBox(height: 20), // تقليل
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              const Text(
                'All Categories',
                style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
              ),
              TextButton(
                onPressed: () {},
                style: TextButton.styleFrom(padding: EdgeInsets.zero),
                child: const Text('See All', style: TextStyle(fontSize: 12)),
              ),
            ],
          ),
          const SizedBox(height: 8),
          SizedBox(
            height: 70,
            child: ListView(
              scrollDirection: Axis.horizontal,
              children: [
                _buildCategoryIcon('All', Icons.category, isSelected: true),
                const SizedBox(width: 12),
                _buildCategoryIcon('Hot Dog', Icons.dinner_dining),
                const SizedBox(width: 12),
                _buildCategoryIcon('Burger', Icons.lunch_dining),
                const SizedBox(width: 12),
                _buildCategoryIcon('Pizza', Icons.local_pizza),
                const SizedBox(width: 12),
                _buildCategoryIcon('Sushi', Icons.set_meal),
                const SizedBox(width: 12),
                _buildCategoryIcon('Dessert', Icons.cake),
                const SizedBox(width: 12),
                _buildCategoryIcon('Drinks', Icons.local_drink),
              ],
            ),
          ),
          const SizedBox(height: 20),

          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              const Text(
                'Open Restaurants',
                style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
              ),
              TextButton(
                onPressed: () {},
                style: TextButton.styleFrom(padding: EdgeInsets.zero),
                child: const Text('See All', style: TextStyle(fontSize: 12)),
              ),
            ],
          ),
          const SizedBox(height: 8),

          _buildRestaurantCard(
            name: 'Rose Garden Restaurant',
            categories: 'Burger - Chicken - Riche - Wings',
            rating: 4.7,
            deliveryFee: 'Free',
            deliveryTime: '20 min',
            imageUrl: const AssetImage('assets/images/rose_garden.jpg'),
          ),
          const SizedBox(height: 8),
          _buildRestaurantCard(
            name: 'Pizza Hut',
            categories: 'Pizza - Pasta - Salad',
            rating: 4.5,
            deliveryFee: '\$2.99',
            deliveryTime: '25 min',
            imageUrl: const AssetImage('assets/images/pizza_hut.jpg'),
          ),
          const SizedBox(height: 8),
          _buildRestaurantCard(
            name: 'Burger King',
            categories: 'Burger - Fries - Shakes',
            rating: 4.3,
            deliveryFee: 'Free',
            deliveryTime: '15 min',
            imageUrl: const AssetImage('assets/images/burger_king.png'),
          ),
        ],
      ),
    );
  }

  Widget _buildCategoryIcon(
    String label,
    IconData icon, {
    bool isSelected = false,
  }) {
    return Column(
      children: [
        Container(
          decoration: BoxDecoration(
            shape: BoxShape.circle,
            border: isSelected
                ? Border.all(color: AppColor.primary, width: 2)
                : null,
          ),
          child: CircleAvatar(
            radius: 24,
            backgroundColor: isSelected ? AppColor.primary : Colors.grey[200],
            child: Icon(
              icon,
              color: isSelected ? Colors.white : Colors.black87,
              size: 24,
            ),
          ),
        ),
        const SizedBox(height: 4),
        Text(
          label,
          style: TextStyle(
            fontSize: 10,
            fontWeight: isSelected ? FontWeight.bold : FontWeight.normal,
            color: isSelected ? AppColor.primary : Colors.black87,
          ),
        ),
      ],
    );
  }

  Widget _buildRestaurantCard({
    required String name,
    required String categories,
    required double rating,
    required String deliveryFee,
    required String deliveryTime,
    required AssetImage imageUrl,
  }) {
    return Card(
      elevation: 2,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
      child: Padding(
        padding: const EdgeInsets.all(6),
        child: Row(
          children: [
            ClipRRect(
              borderRadius: BorderRadius.circular(8),
              child: Image(
                image: imageUrl,
                width: 60,
                height: 60,
                fit: BoxFit.cover,
                errorBuilder: (context, error, stackTrace) {
                  return Container(
                    width: 60,
                    height: 60,
                    color: Colors.grey[300],
                    child: const Icon(
                      Icons.restaurant,
                      size: 30,
                      color: Colors.grey,
                    ),
                  );
                },
              ),
            ),
            const SizedBox(width: 10),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    name,
                    style: const TextStyle(
                      fontSize: 14,
                      fontWeight: FontWeight.bold,
                    ),
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                  ),
                  const SizedBox(height: 2),
                  Text(
                    categories,
                    style: TextStyle(fontSize: 10, color: Colors.grey[600]),
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                  ),
                  const SizedBox(height: 6),
                  Row(
                    children: [
                      const Icon(Icons.star, color: Colors.amber, size: 12),
                      const SizedBox(width: 2),
                      Text(
                        rating.toString(),
                        style: const TextStyle(
                          fontSize: 11,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                      const SizedBox(width: 8),
                      const Icon(
                        Icons.local_offer,
                        size: 12,
                        color: Colors.green,
                      ),
                      const SizedBox(width: 2),
                      Text(deliveryFee, style: const TextStyle(fontSize: 11)),
                      const SizedBox(width: 8),
                      const Icon(Icons.timer, size: 12, color: Colors.orange),
                      const SizedBox(width: 2),
                      Text(deliveryTime, style: const TextStyle(fontSize: 11)),
                    ],
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
