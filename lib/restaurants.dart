import 'package:flutter/material.dart';
import 'webview_screen.dart';

final List<Map<String, String>> restaurants = [
  {
    'name': 'Crunchies Fried Chicken',
    'image': 'https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcQyeNahFMWn1eHAwGWK1Qvqv4jCW_AMd2icwA&s',
    'location': 'Ndidem Usang Iso',
    'link': 'https://crunchiesonline.com/menu',
    'rating': '3.9 ',
  },
  {
    'name': 'Chicken Republic',
    'image': 'https://upload.wikimedia.org/wikipedia/commons/6/65/Chicken_Republic_Akure.jpg',
    'location': 'Marian Road',
    'link': 'https://www.chicken-republic.com/menu/',
    'rating': '3.6',
  },
  {
    'name': 'Apples Fried Chicken',
    'image': 'https://www.finelib.com/images/listings/70400_company_logo.JPG',
    'location': 'Marian Calabar',
    'link': 'https://example.com/menu2',
    'rating': '4.1',
  },
];

Widget buildRestaurantCards(BuildContext context) {
  return ListView.builder(
    shrinkWrap: true,
    padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 10),
    itemCount: restaurants.length,
    itemBuilder: (context, index) {
      final item = restaurants[index];
      return Container(
        height: 210,
        margin: const EdgeInsets.only(bottom: 12),
        child: Card(
          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
          elevation: 4,
          child: Row(
            children: [
              ClipRRect(
                borderRadius: const BorderRadius.horizontal(left: Radius.circular(12)),
                child: Image.network(
                  item['image']!,
                  width: 130,
                  height: double.infinity,
                  fit: BoxFit.cover,
                  errorBuilder: (_, __, ___) => const Icon(Icons.broken_image, size: 50),
                ),
              ),
              Expanded(
                child: Padding(
                  padding: const EdgeInsets.all(10),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(item['name']!, style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 16)),
                          const SizedBox(height: 4),
                          Text(item['location']!, style: const TextStyle(fontSize: 13)),
                        ],
                      ),
                      Row(
                        children: [
                          const Icon(Icons.star, size: 16, color: Colors.orange),
                          const SizedBox(width: 4),
                          Text(item['rating'] ?? 'N/A'),
                        ],
                      ),
                      Align(
                        alignment: Alignment.bottomRight,
                        child: TextButton(
                          onPressed: () {
                            Navigator.push(
                              context,
                              MaterialPageRoute(
                                builder: (_) => WebviewScreen(
                                  url: item['link']!,
                                  title: item['name']!,
                                ),
                              ),
                            );
                          },
                          child: const Text("View Menu"),
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ],
          ),
        ),
      );
    },
  );
}
