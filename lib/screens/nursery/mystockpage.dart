

// import 'package:flutter/material.dart';
// import 'package:flutter/services.dart';
// import 'package:agronursery/theme/app_theme.dart';

// class StockItem {
//   final String varietyName;
//   final String imageUrl; // or a File / Asset, as per your usage
//   int stock;

//   StockItem({
//     required this.varietyName,
//     required this.imageUrl,
//     required this.stock,
//   });
// }

// class MyStockPage extends StatefulWidget {
//   const MyStockPage({super.key});

//   @override
//   State<MyStockPage> createState() => _MyStockPageState();
// }

// class _MyStockPageState extends State<MyStockPage> {
//   List<StockItem> _stockItems = [
//     StockItem(varietyName: "Mango", imageUrl: "https://example.com/mango.jpg", stock: 5),
//     StockItem(varietyName: "Tomato", imageUrl: "https://example.com/tomato.jpg", stock: 10),
//     // ... more
//   ];

//   void _showEditStockDialog(int index) {
//     final item = _stockItems[index];
//     final TextEditingController controller = TextEditingController(text: item.stock.toString());

//     showDialog(
//       context: context,
//       builder: (ctx) {
//         return AlertDialog(
//           title: Text("Set stock for ${item.varietyName}"),
//           content: TextField(
//             controller: controller,
//             keyboardType: TextInputType.numberWithOptions(signed: false),
//             inputFormatters: [FilteringTextInputFormatter.digitsOnly],
//             decoration: const InputDecoration(
//               labelText: "Availability",
//               hintText: "Enter new stock count",
//             ),
//           ),
//           actions: [
//             TextButton(
//               onPressed: () => Navigator.of(ctx).pop(), 
//               child: const Text("Cancel")
//             ),
//             ElevatedButton(
//               onPressed: () {
//                 final newVal = int.tryParse(controller.text);
//                 if (newVal != null) {
//                   setState(() {
//                     _stockItems[index].stock = newVal;
//                   });
//                 }
//                 Navigator.of(ctx).pop();
//               },
//               child: const Text("Save"),
//             ),
//           ],
//         );
//       },
//     );
//   }

//   @override
//   Widget build(BuildContext context) {
//     final lightGreen = Color.lerp(AppColors.green, AppColors.blue, 0.85)!;
//       final lightBlue = Color.lerp(AppColors.blue, AppColors.green, 0.85)!;
    
//     return Scaffold(
//       appBar: AppBar(
//         title: const Text("My Stock"),
//       ),
//       body: ListView.builder(
//         itemCount: _stockItems.length,
//         itemBuilder: (context, index) {
//           final item = _stockItems[index];
//           return Card(
//             margin: const EdgeInsets.symmetric(vertical: 8, horizontal: 16),
//             child: Padding(
//               padding: const EdgeInsets.all(12.0),
//               child: Row(
//                 children: [
//                   CircleAvatar(
//                     radius: 30,
//                     backgroundImage: NetworkImage(item.imageUrl),
//                   ),
//                   const SizedBox(width: 16),
//                   // Right side: availability + name + buttons
//                   Expanded(
//                     child: Column(
//                       crossAxisAlignment: CrossAxisAlignment.start,
//                       children: [
//                         // Current Availability (on top)
//                         Text(
//                           "Available: ${item.stock}",
//                           style: const TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
//                         ),
//                         const SizedBox(height: 4),
//                         // Variety Name
//                         Text(
//                           item.varietyName,
//                           style: const TextStyle(fontSize: 18),
//                         ),
//                       ],
//                     ),
//                   ),
//                   // Buttons for + and – to open numeric input
//                   IconButton(
//                     icon: const Icon(Icons.remove_circle_outline),
//                     onPressed: () => _showEditStockDialog(index),
//                   ),
//                   IconButton(
//                     icon: const Icon(Icons.add_circle_outline),
//                     onPressed: () => _showEditStockDialog(index),
//                   ),
//                 ],
//               ),
//             ),
//           );
//         },
//       ),
//     );
//   }
// }
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:agronursery/theme/app_theme.dart';  // your theme import

class StockItem {
  final String varietyName;
  final String imageUrl;
  int stock;

  StockItem({
    required this.varietyName,
    required this.imageUrl,
    required this.stock,
  });
}

class MyStockPage extends StatefulWidget {
  const MyStockPage({super.key});

  @override
  State<MyStockPage> createState() => _MyStockPageState();
}

class _MyStockPageState extends State<MyStockPage> {
  // Gradient background using your theme colors
  final Color _lightGreen = Color.lerp(AppColors.green, AppColors.blue, 0.85)!;
  final Color _lightBlue  = Color.lerp(AppColors.blue, AppColors.green, 0.85)!;

  List<StockItem> _stockItems = [
    StockItem(varietyName: "Mango", imageUrl: "https://example.com/mango.jpg", stock: 5),
    StockItem(varietyName: "Tomato", imageUrl: "https://example.com/tomato.jpg", stock: 10),
    // add more items as needed...
  ];

  void _showEditStockDialog(int index) {
    final item = _stockItems[index];
    final TextEditingController controller =
        TextEditingController(text: item.stock.toString());

    showDialog(
      context: context,
      builder: (ctx) {
        return AlertDialog(
          title: Text("Set stock for ${item.varietyName}"),
          content: TextField(
            controller: controller,
            keyboardType: TextInputType.numberWithOptions(signed: false),
            inputFormatters: [FilteringTextInputFormatter.digitsOnly],
            decoration: const InputDecoration(
              labelText: "Availability",
              hintText: "Enter new stock count",
            ),
          ),
          actions: [
            TextButton(
              onPressed: () => Navigator.of(ctx).pop(),
              child: const Text("Cancel"),
            ),
            ElevatedButton(
              onPressed: () {
                final newVal = int.tryParse(controller.text);
                if (newVal != null) {
                  setState(() {
                    _stockItems[index].stock = newVal;
                  });
                }
                Navigator.of(ctx).pop();
              },
              child: const Text("Save"),
            ),
          ],
        );
      },
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("My Stock"),
      ),
      body: Container(
        decoration: BoxDecoration(
          gradient: LinearGradient(
            begin: Alignment.topCenter,
            end: Alignment.bottomCenter,
            colors: [_lightGreen, _lightBlue],
          ),
        ),
        child: ListView.builder(
          itemCount: _stockItems.length,
          itemBuilder: (context, index) {
            final item = _stockItems[index];
            return Container(
              margin: const EdgeInsets.symmetric(vertical: 8, horizontal: 16),
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(16),
                boxShadow: [
                  BoxShadow(
                    color: Colors.black.withOpacity(0.08),
                    blurRadius: 4,
                    offset: const Offset(0, 2),
                  ),
                ],
              ),
              child: InkWell(
                borderRadius: BorderRadius.circular(16),
                onTap: () => _showEditStockDialog(index),
                child: Padding(
                  padding: const EdgeInsets.all(12.0),
                  child: Row(
                    children: [
                      CircleAvatar(
                        radius: 30,
                        backgroundImage: NetworkImage(item.imageUrl),
                        backgroundColor: Colors.grey[200],
                      ),
                      const SizedBox(width: 16),
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              "Available: ${item.stock}",
                              style: const TextStyle(
                                fontSize: 16,
                                fontWeight: FontWeight.bold,
                                color: AppColors.textPrimary,
                              ),
                            ),
                            const SizedBox(height: 4),
                            Text(
                              item.varietyName,
                              style: const TextStyle(
                                fontSize: 18,
                                fontWeight: FontWeight.bold, // bold text
                                color: AppColors.textPrimary,
                              ),
                            ),
                          ],
                        ),
                      ),
                      IconButton(
                        icon: const Icon(Icons.remove_circle_outline),
                        color: const Color(0xFF66BB6A), // soft green
                        onPressed: () => _showEditStockDialog(index),
                      ),
                      IconButton(
                        icon: const Icon(Icons.add_circle_outline),
                        color: const Color(0xFF42A5F5), // sky blue
                        onPressed: () => _showEditStockDialog(index),
                      ),
                    ],
                  ),
                ),
              ),
            );
          },
        ),
      ),
    );
  }
}
