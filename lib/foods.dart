import 'package:flutter/material.dart';

Widget buildFoodCards() {
  final List<Map<String, String>> foodItems = [
    {
      'name': 'Jollof Rice',
      'price': '₦7000',
      'image': 'https://kikifoodies.com/wp-content/uploads/2025/03/ET5B8958-4.jpeg',
    },
    {
      'name': 'Burger',
      'price': '₦2500',
      'image': 'https://images.themodernproper.com/production/posts/2016/ClassicCheeseBurger_9.jpg?w=1200&h=1200&q=60&fm=jpg&fit=crop&dm=1749310239&s=463b18fc3bb51dc5d96e866c848527c4',
    },
    {
      'name': 'Pizza',
      'price': '₦6000',
      'image': 'https://assets.surlatable.com/m/15a89c2d9c6c1345/72_dpi_webp-REC-283110_Pizza.jpg',
    },
    {
      'name': 'Fried Chicken',
      'price': '₦3000',
      'image': 'https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcQafQoN9yZXV4459_QWbNnnNj_6FafdILoM4w&s',
    },
    {
      'name': 'Salad',
      'price': '₦1200',
      'image': 'https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcQ-odv76jmGLE_HaIjRyjtpH5Q1It2bW3aF_g&s',
    },
    {
      'name': 'Pasta',
      'price': '₦4000',
      'image': 'https://veganwithgusto.com/wp-content/uploads/2021/05/spicy-spaghetti-arrabbiata.jpg',
    },
    {
      'name': 'Shawarma',
      'price': '₦2200',
      'image': 'https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcRcfRmoaSh95vgpDb2H7UTrLG6U8hDTkJKKbg&s',
    },
    {
      'name': 'Sushi',
      'price': '₦3500',
      'image': 'https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcQzL8Raj238e9hcvEip9o43pXASbzmAIMD52g&s',
    },
    {
      'name': 'Egusi Soup',
      'price': '₦4000',
      'image': 'https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcSlnXnpYDAmXlKIs3kCphlraMxe90cfrvg63g&s',
    },
    {
      'name': 'Yam & Egg',
      'price': '₦3000',
      'image': 'https://i.ytimg.com/vi/6lFGnMvhMjo/hq720.jpg?sqp=-oaymwEhCK4FEIIDSFryq4qpAxMIARUAAAAAGAElAADIQj0AgKJD&rs=AOn4CLAywHw6s_YaTBbUPnEH5IpD4WrY9g',
    },
    {
      'name': 'Smoothie',
      'price': '₦1900',
      'image': 'https://static01.nyt.com/images/2025/02/25/multimedia/Strawberry-Smoothie-cqzb/Strawberry-Smoothie-cqzb-videoSixteenByNineJumbo1600.jpg',
    },
    {
      'name': 'Akara ',
      'price': '₦800',
      'image': 'https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcSOH9i9J6Pjcem5T-YMUDBpYb895kXad92yUw&s',
    },
    {
      'name': 'Amala',
      'price': '₦6000',
      'image': 'https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcTHZcMkdmMuxvmiRdJTNYNJQvEnSQcPTNBb2g&s',
    },
    {
      'name': 'Fried Rice',
      'price': '₦7000',
      'image': 'https://kikifoodies.com/wp-content/uploads/2024/11/ET5B7665-7.jpg',
    },
    {
      'name': 'Tacos',
      'price': '₦9000',
      'image': 'https://www.onceuponachef.com/images/2023/08/Beef-Tacos.jpg',
    },
  ];

  return SizedBox(
    height: 200,
    child: ListView.builder(
      scrollDirection: Axis.horizontal,
      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 10),
      itemCount: foodItems.length,
      itemBuilder: (context, index) {
        final item = foodItems[index];
        return Container(
          width: 150,
          margin: const EdgeInsets.only(right: 12),
          child: Card(
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(12),
            ),
            elevation: 4,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                Expanded(
                  child: ClipRRect(
                    borderRadius: const BorderRadius.vertical(
                      top: Radius.circular(12),
                    ),
                    child: Image.network(
                      item['image']!,
                      fit: BoxFit.cover,
                    ),
                  ),
                ),
                Padding(
                  padding: const EdgeInsets.all(8),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        item['name']!,
                        style: const TextStyle(fontWeight: FontWeight.bold),
                      ),
                      Text(
                        item['price']!,
                        style: const TextStyle(color: Colors.green),
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
        );
      },
    ),
  );
}
