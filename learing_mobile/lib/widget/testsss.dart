// import 'package:carousel_slider/carousel_slider.dart';
// import 'package:ecommerce_app/screens/DetailScreen.dart';
// import 'package:flutter/material.dart';
// import 'package:get/get_core/src/get_main.dart';
// import 'package:get/get_navigation/src/extension_navigation.dart';
//
// class HomeScreen extends StatefulWidget {
//   HomeScreen({super.key});
//
//   @override
//   State<HomeScreen> createState() => _HomeScreenState();
// }
//
// class _HomeScreenState extends State<HomeScreen> {
//   int _chipIndex = 0;
//   int _current = 0; // ✅ move here
//   final List<int> item = [1, 2, 3, 4, 5];
//
//   @override
//   Widget build(BuildContext context) {
//     final radius = BorderRadius.circular(16);
//     final items = [
//       'All Products',
//       'Apple',
//       'Samsung',
//       'Xiaomi',
//       'Oppo',
//       'Vivo',
//       'Realme',
//     ];
//     final List<Color> colors = [
//       Colors.black,
//       Colors.blue,
//       Colors.deepPurple,
//       Colors.teal,
//     ];
//     return Scaffold(
//       backgroundColor: Colors.white,
//
//       body: SafeArea(
//         child: CustomScrollView(
//           slivers: [
//             ///Appbar
//             SliverAppBar(
//               pinned: true,
//               elevation: 0,
//               title: Text("Home"),
//               centerTitle: false,
//               backgroundColor: Colors.white,
//               surfaceTintColor: Colors.transparent,
//               automaticallyImplyLeading: false,
//               actions: [
//                 IconButton(
//                   onPressed: () {},
//                   icon: Icon(Icons.notifications, color: Colors.black),
//                 ),
//                 IconButton(
//                   onPressed: () {},
//                   icon: Icon(Icons.shopping_cart, color: Colors.black),
//                 ),
//               ],
//             ),
//             ///Search
//             SliverPadding(
//               padding: const EdgeInsets.fromLTRB(16, 12, 16, 8),
//               sliver: SliverToBoxAdapter(
//                 child: Row(
//                   children: [
//                     Expanded(
//                       child: Container(
//                         height: 48,
//                         decoration: BoxDecoration(
//                           color: const Color(0xFFF4F4F4),
//                           borderRadius: radius,
//                         ),
//                         padding: const EdgeInsets.symmetric(horizontal: 12),
//                         child: Row(
//                           children: [
//                             const Icon(
//                               Icons.search_rounded,
//                               color: Colors.black54,
//                             ),
//                             const SizedBox(width: 8),
//                             Expanded(
//                               child: TextField(
//                                 onChanged: (value) {
//                                   print(value); // ឬ filter search
//                                 },
//                                 decoration: InputDecoration(
//                                   border: InputBorder.none,
//                                   hintText:
//                                   'Search styles, brands, or items...',
//                                   hintStyle: const TextStyle(
//                                     color: Colors.black45,
//                                     fontSize: 14,
//                                   ),
//                                 ),
//                               ),
//                             ),
//                           ],
//                         ),
//                       ),
//                     ),
//                     const SizedBox(width: 8),
//                     Material(
//                       color: const Color(0xFFF2F2F2),
//                       shape: const CircleBorder(),
//                       child: InkWell(
//                         customBorder: const CircleBorder(),
//                         onTap: () {},
//                         child: const SizedBox(
//                           width: 44,
//                           height: 44,
//                           child: Icon(
//                             Icons.tune_rounded,
//                             color: Colors.black87,
//                             size: 22,
//                           ),
//                         ),
//                       ),
//                     ),
//                   ],
//                 ),
//               ),
//             ),
//             ///Slide
//             SliverPadding(
//               padding: const EdgeInsets.fromLTRB(16, 12, 16, 8),
//               sliver: SliverToBoxAdapter(
//                 child: Column(
//                   children: [
//                     CarouselSlider(
//                       options: CarouselOptions(
//                         viewportFraction: 1,
//                         autoPlay: true,
//                         enlargeCenterPage: true,
//                         onPageChanged: (index, reason) {
//                           setState(() {
//                             _current = index;
//                           });
//                         },
//                       ),
//                       items: item.map((i) {
//                         return Container(
//                           width: MediaQuery.of(context).size.width,
//                           margin: const EdgeInsets.symmetric(horizontal: 5.0),
//                           decoration: BoxDecoration(
//                               color: Colors.amber,
//                               borderRadius: BorderRadius.circular(10),
//                               image: DecorationImage(image: NetworkImage("https://picsum.photos/seed/turtleneck/600/800"), fit: BoxFit.cover)
//                           ),
//                           child: Center(
//                             child: Text(
//                               'Text $i',
//                               style: const TextStyle(fontSize: 20),
//                             ),
//                           ),
//                         );
//                       }).toList(),
//                     ),
//                     const SizedBox(height: 16),
//                     Row(
//                       mainAxisAlignment: MainAxisAlignment.center,
//                       children: item.asMap().entries.map((entry) {
//                         return AnimatedContainer(
//                           duration: const Duration(milliseconds: 300),
//                           width: _current == entry.key ? 12 : 8,
//                           height: _current == entry.key ? 12 : 8,
//                           margin: const EdgeInsets.symmetric(horizontal: 4),
//                           decoration: BoxDecoration(
//                             shape: BoxShape.circle,
//                             color: _current == entry.key
//                                 ? Colors.black
//                                 : Colors.grey,
//                           ),
//                         );
//                       }).toList(),
//                     ),
//                   ],
//                 ),
//               ),
//             ),
//             ///menu
//             SliverPadding(
//               padding: const EdgeInsets.fromLTRB(16, 5, 16, 8),
//               sliver: SliverToBoxAdapter(
//                 child: SingleChildScrollView(
//                   scrollDirection: Axis.horizontal,
//                   child: Row(
//                     children: List.generate(items.length, (index) {
//                       final selected = index == _chipIndex;
//                       return Padding(
//                         padding: const EdgeInsets.only(right: 8),
//                         child: ChoiceChip(
//                           label: Text(items[index]),
//                           selected: selected,
//                           onSelected: (_) => setState(() => _chipIndex = index),
//                           labelStyle: TextStyle(
//                             fontWeight: FontWeight.w600,
//                             color: selected ? Colors.white : Colors.black87,
//                           ),
//                           backgroundColor: const Color(0xFFF2F2F2),
//                           selectedColor: Colors.black87,
//                           side: BorderSide.none,
//                           shape: RoundedRectangleBorder(
//                             borderRadius: BorderRadius.circular(24),
//                           ),
//                         ),
//                       );
//                     }),
//                   ),
//                 ),
//               ),
//             ),
//             SliverPadding(
//               padding: const EdgeInsets.fromLTRB(16, 12, 16, 8),
//               sliver: SliverGrid.builder(
//                 itemCount: _demoProducts.length,
//                 gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
//                   crossAxisCount: 2,
//                   mainAxisSpacing: 12,
//                   crossAxisSpacing: 12,
//                   childAspectRatio: 0.68,
//                 ),
//                 itemBuilder: (context, index) {
//                   final product = _demoProducts[index];
//                   return InkWell(
//                     borderRadius: BorderRadius.circular(10),
//                     onTap: () {
//                       Get.to(ProductDetailsSreen());
//                     },
//                     child: Ink(
//                       decoration: BoxDecoration(
//                         color: Colors.white,
//                         borderRadius: BorderRadius.circular(10),
//                         border: Border.all(color: const Color(0xFFEFEFEF)),
//                       ),
//                       child: Column(
//                         children: [
//                           // Image area
//                           Expanded(
//                             child: Stack(
//                               children: [
//                                 // Image
//                                 Positioned.fill(
//                                   child: ClipRRect(
//                                     borderRadius: BorderRadius.only(
//                                       topLeft: radius.topLeft,
//                                       topRight: radius.topRight,
//                                     ),
//                                     child: Container(
//                                       color: const Color(0xFFF7F7F7),
//                                       child: Image.network(
//                                         product.imageUrl,
//                                         fit: BoxFit.cover,
//                                       ),
//                                     ),
//                                   ),
//                                 ),
//
//                                 // Discount ribbon (optional)
//                                 // if (product.discountPercent != null)
//                                 //   Positioned(
//                                 //     left: 10,
//                                 //     top: 10,
//                                 //     child: DiscountRibbon(text: '${product.discountPercent}% OFF'),
//                                 //   ),
//
//                                 // Favorite button
//                                 Positioned(
//                                   right: 10,
//                                   top: 10,
//                                   child: Material(
//                                     color: Colors.white,
//                                     shape: const CircleBorder(),
//                                     elevation: 0,
//                                     child: InkWell(
//                                       customBorder: const CircleBorder(),
//                                       onTap: () {},
//                                       child: SizedBox(
//                                         width: 32,
//                                         height: 32,
//                                         child: Icon(
//                                           product.isFavorite
//                                               ? Icons.favorite
//                                               : Icons.favorite_border,
//                                           size: 18,
//                                           color: product.isFavorite
//                                               ? Colors.red
//                                               : Colors.black87,
//                                         ),
//                                       ),
//                                     ),
//                                   ),
//                                 ),
//
//                                 // Rating tag
//                                 Positioned(
//                                   left: 10,
//                                   bottom: 10,
//                                   child: Container(
//                                     padding: const EdgeInsets.symmetric(
//                                       horizontal: 8,
//                                       vertical: 4,
//                                     ),
//                                     decoration: BoxDecoration(
//                                       color: Colors.white,
//                                       borderRadius: BorderRadius.circular(12),
//                                     ),
//                                     child: Row(
//                                       mainAxisSize: MainAxisSize.min,
//                                       children: [
//                                         const Icon(
//                                           Icons.star_rounded,
//                                           color: Colors.green,
//                                           size: 16,
//                                         ),
//                                         const SizedBox(width: 4),
//                                         Text(
//                                           product.rating.toStringAsFixed(1),
//                                           style: const TextStyle(
//                                             fontWeight: FontWeight.w700,
//                                             color: Colors.black87,
//                                           ),
//                                         ),
//                                       ],
//                                     ),
//                                   ),
//                                 ),
//
//                                 // Quick add
//                                 Positioned(
//                                   right: 10,
//                                   bottom: 10,
//                                   child: Material(
//                                     color: Colors.black,
//                                     shape: const CircleBorder(),
//                                     child: InkWell(
//                                       customBorder: const CircleBorder(),
//                                       onTap: () {},
//                                       child: const SizedBox(
//                                         width: 36,
//                                         height: 36,
//                                         child: Icon(
//                                           Icons.add_rounded,
//                                           color: Colors.white,
//                                           size: 22,
//                                         ),
//                                       ),
//                                     ),
//                                   ),
//                                 ),
//                               ],
//                             ),
//                           ),
//
//                           // Details
//                           Padding(
//                             padding: const EdgeInsets.fromLTRB(12, 10, 12, 12),
//                             child: Column(
//                               crossAxisAlignment: CrossAxisAlignment.start,
//                               children: [
//                                 // Brand / name line
//                                 Text(
//                                   product.brand.toUpperCase(),
//                                   style: const TextStyle(
//                                     fontSize: 11,
//                                     color: Colors.black54,
//                                     letterSpacing: 0.4,
//                                     fontWeight: FontWeight.w700,
//                                   ),
//                                 ),
//                                 const SizedBox(height: 4),
//                                 Text(
//                                   product.title,
//                                   maxLines: 2,
//                                   overflow: TextOverflow.ellipsis,
//                                   style: const TextStyle(
//                                     fontWeight: FontWeight.w700,
//                                     fontSize: 14,
//                                     height: 1.2,
//                                   ),
//                                 ),
//                                 const SizedBox(height: 6),
//
//                                 // Price with strikethrough old price
//                                 Row(
//                                   children: [
//                                     Text(
//                                       '\$${product.price.toStringAsFixed(2)}',
//                                       style: const TextStyle(
//                                         fontWeight: FontWeight.w800,
//                                         fontSize: 14,
//                                       ),
//                                     ),
//                                     if (product.oldPrice != null) ...[
//                                       const SizedBox(width: 6),
//                                       Text(
//                                         '\$${product.oldPrice!.toStringAsFixed(2)}',
//                                         style: const TextStyle(
//                                           color: Colors.black45,
//                                           decoration:
//                                           TextDecoration.lineThrough,
//                                           fontSize: 12,
//                                         ),
//                                       ),
//                                     ],
//                                   ],
//                                 ),
//                                 const SizedBox(height: 4),
//                                 Text(
//                                   'Your Size: ${product.size}',
//                                   style: const TextStyle(
//                                     color: Colors.black54,
//                                     fontSize: 12,
//                                   ),
//                                 ),
//                               ],
//                             ),
//                           ),
//                         ],
//                       ),
//                     ),
//                   );
//                 },
//               ),
//             ),
//           ],
//         ),
//       ),
//     );
//   }
// }
//
// const _demoProducts = <Product>[
//   Product(
//     brand: 'DOHA',
//     title: 'Classic TurtleNeck',
//     imageUrl: 'https://picsum.photos/seed/turtleneck/600/800',
//     price: 56.99,
//     oldPrice: null,
//     rating: 8.8,
//     size: 'M',
//   ),
//   Product(
//     brand: 'JONES',
//     title: 'Tailored Shirt',
//     imageUrl: 'https://picsum.photos/seed/tailoredshirt/600/800',
//     price: 74.79,
//     oldPrice: 94.79,
//     rating: 9.2,
//     size: 'M',
//     discountPercent: 20,
//   ),
//   Product(
//     brand: 'NOVA',
//     title: 'Casual Overshirt',
//     imageUrl: 'https://picsum.photos/seed/overshirt/600/800',
//     price: 49.99,
//     oldPrice: 59.99,
//     rating: 9.0,
//     size: 'L',
//   ),
//   Product(
//     brand: 'YUNA',
//     title: 'Relaxed Fit Hoodie',
//     imageUrl: 'https://picsum.photos/seed/hoodie/600/800',
//     price: 62.50,
//     oldPrice: 79.99,
//     rating: 8.7,
//     size: 'S',
//     discountPercent: 15,
//   ),
//   Product(
//     brand: 'DOHA',
//     title: 'Classic TurtleNeck',
//     imageUrl: 'https://picsum.photos/seed/turtleneck/600/800',
//     price: 56.99,
//     oldPrice: null,
//     rating: 8.8,
//     size: 'M',
//   ),
//   Product(
//     brand: 'JONES',
//     title: 'Tailored Shirt',
//     imageUrl: 'https://picsum.photos/seed/tailoredshirt/600/800',
//     price: 74.79,
//     oldPrice: 94.79,
//     rating: 9.2,
//     size: 'M',
//     discountPercent: 20,
//   ),
//   Product(
//     brand: 'NOVA',
//     title: 'Casual Overshirt',
//     imageUrl: 'https://picsum.photos/seed/overshirt/600/800',
//     price: 49.99,
//     oldPrice: 59.99,
//     rating: 9.0,
//     size: 'L',
//   ),
//   Product(
//     brand: 'YUNA',
//     title: 'Relaxed Fit Hoodie',
//     imageUrl: 'https://picsum.photos/seed/hoodie/600/800',
//     price: 62.50,
//     oldPrice: 79.99,
//     rating: 8.7,
//     size: 'S',
//     discountPercent: 15,
//   ),
//   Product(
//     brand: 'DOHA',
//     title: 'Classic TurtleNeck',
//     imageUrl: 'https://picsum.photos/seed/turtleneck/600/800',
//     price: 56.99,
//     oldPrice: null,
//     rating: 8.8,
//     size: 'M',
//   ),
//   Product(
//     brand: 'JONES',
//     title: 'Tailored Shirt',
//     imageUrl: 'https://picsum.photos/seed/tailoredshirt/600/800',
//     price: 74.79,
//     oldPrice: 94.79,
//     rating: 9.2,
//     size: 'M',
//     discountPercent: 20,
//   ),
//   Product(
//     brand: 'NOVA',
//     title: 'Casual Overshirt',
//     imageUrl: 'https://picsum.photos/seed/overshirt/600/800',
//     price: 49.99,
//     oldPrice: 59.99,
//     rating: 9.0,
//     size: 'L',
//   ),
//   Product(
//     brand: 'YUNA',
//     title: 'Relaxed Fit Hoodie',
//     imageUrl: 'https://picsum.photos/seed/hoodie/600/800',
//     price: 62.50,
//     oldPrice: 79.99,
//     rating: 8.7,
//     size: 'S',
//     discountPercent: 15,
//   ),
//   Product(
//     brand: 'DOHA',
//     title: 'Classic TurtleNeck',
//     imageUrl: 'https://picsum.photos/seed/turtleneck/600/800',
//     price: 56.99,
//     oldPrice: null,
//     rating: 8.8,
//     size: 'M',
//   ),
//   Product(
//     brand: 'JONES',
//     title: 'Tailored Shirt',
//     imageUrl: 'https://picsum.photos/seed/tailoredshirt/600/800',
//     price: 74.79,
//     oldPrice: 94.79,
//     rating: 9.2,
//     size: 'M',
//     discountPercent: 20,
//   ),
//   Product(
//     brand: 'NOVA',
//     title: 'Casual Overshirt',
//     imageUrl: 'https://picsum.photos/seed/overshirt/600/800',
//     price: 49.99,
//     oldPrice: 59.99,
//     rating: 9.0,
//     size: 'L',
//   ),
//   Product(
//     brand: 'YUNA',
//     title: 'Relaxed Fit Hoodie',
//     imageUrl: 'https://picsum.photos/seed/hoodie/600/800',
//     price: 62.50,
//     oldPrice: 79.99,
//     rating: 8.7,
//     size: 'S',
//     discountPercent: 15,
//   ),
//
//   Product(
//     brand: 'DOHA',
//     title: 'Classic TurtleNeck',
//     imageUrl: 'https://picsum.photos/seed/turtleneck/600/800',
//     price: 56.99,
//     oldPrice: null,
//     rating: 8.8,
//     size: 'M',
//   ),
//   Product(
//     brand: 'JONES',
//     title: 'Tailored Shirt',
//     imageUrl: 'https://picsum.photos/seed/tailoredshirt/600/800',
//     price: 74.79,
//     oldPrice: 94.79,
//     rating: 9.2,
//     size: 'M',
//     discountPercent: 20,
//   ),
//   Product(
//     brand: 'NOVA',
//     title: 'Casual Overshirt',
//     imageUrl: 'https://picsum.photos/seed/overshirt/600/800',
//     price: 49.99,
//     oldPrice: 59.99,
//     rating: 9.0,
//     size: 'L',
//   ),
//   Product(
//     brand: 'YUNA',
//     title: 'Relaxed Fit Hoodie',
//     imageUrl: 'https://picsum.photos/seed/hoodie/600/800',
//     price: 62.50,
//     oldPrice: 79.99,
//     rating: 8.7,
//     size: 'S',
//     discountPercent: 15,
//   ),
// ];
//
// class Product {
//   final String brand;
//   final String title;
//   final String imageUrl;
//   final double price;
//   final double? oldPrice;
//   final double rating;
//   final String size;
//   final int? discountPercent;
//   final bool isFavorite;
//
//   const Product({
//     required this.brand,
//     required this.title,
//     required this.imageUrl,
//     required this.price,
//     this.oldPrice,
//     required this.rating,
//     required this.size,
//     this.discountPercent,
//     this.isFavorite = false,
//   });
// }