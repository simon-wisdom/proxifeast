import 'dart:nativewrappers/_internal/vm/lib/typed_data_patch.dart';
import 'dart:typed_data';

import 'package:flutter/material.dart';
import 'package:mobile_scanner/mobile_scanner.dart';
import 'foods.dart';       // make sure this file defines buildFoodCards()
import 'restaurants.dart'; // make sure this file defines buildRestaurantCards()

class Home extends StatefulWidget {
  const Home({super.key});

  @override
  State<Home> createState() => _HomeState();
}

class _HomeState extends State<Home> {
  final _formKey = GlobalKey<FormState>();
  bool _autoValidate = false;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Column(
        children: <Widget>[
          const SizedBox(height: 40), // spacing from top

          // Logo + Search + QR Scanner
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 12),
            child: Row(
              children: [
                // Logo
                Image.asset(
                  'assets/proxifeast.png',
                  width: 60,
                  height: 60,
                ),

                // Search and button
                Expanded(
                  child: Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 8),
                    child: Form(
                      key: _formKey,
                      autovalidateMode: _autoValidate
                          ? AutovalidateMode.always
                          : AutovalidateMode.disabled,
                      child: Row(
                        children: [
                          // Search field
                          Expanded(
                            child: TextFormField(
                              decoration: InputDecoration(
                                prefixIcon: const Icon(Icons.search),
                                hintText: "Enter Search",
                                border: OutlineInputBorder(
                                  borderRadius: BorderRadius.circular(30),
                                  borderSide: BorderSide.none,
                                ),
                                filled: true,
                              ),
                              validator: (value) {
                                if (value == null || value.isEmpty) {
                                  return "Please enter a search term";
                                }
                                return null;
                              },
                            ),
                          ),
                          const SizedBox(width: 8),

                          // Search button
                          ElevatedButton(
                            onPressed: () {
                              final isValid = _formKey.currentState?.validate() ?? false;
                              if (!isValid) {
                                setState(() {
                                  _autoValidate = true;
                                });
                              }
                            },
                            child: const Text(
                              "Search",
                              style: TextStyle(
                                color: Colors.black,
                                fontSize: 10,
                              ),
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),
                ),

                // QR icon
                IconButton(
                  icon: Icon(Icons.qr_code_scanner, size: 28),
                   onPressed: () {
                    Navigator.push(
                      context,
                      MaterialPageRoute(builder: (context) => QRScanScreen()),
                    );
                   },
                )


              ],
            ),
          ),

          const SizedBox(height: 20),

          // Horizontal food cards
          buildFoodCards(),

          const SizedBox(height: 20),
          // Vertical restaurant list (scrollable)
          Expanded(child: buildRestaurantCards(context)),
        ],
      ),
    );
  }
}
class QRScanScreen extends StatelessWidget{
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: MobileScanner(
          controller: MobileScannerController(
              detectionSpeed: DetectionSpeed.noDuplicates,
          returnImage: true),
          onDetect: (capture) {
            print(capture);
            final List<Barcode> barcodes = capture.barcodes;
            final typed.Uint8List? image = capture.image;
            for (final barcode in barcodes){
              print("barcode found");
              
    }
            
          })
    );
  }
}