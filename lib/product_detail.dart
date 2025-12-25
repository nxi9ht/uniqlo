import 'package:flutter/material.dart';
import 'model/product.dart';

class ProductDetailPage extends StatefulWidget {
  final Product product;

  const ProductDetailPage({super.key, required this.product});

  @override
  State<ProductDetailPage> createState() => _ProductDetailPageState();
}

class _ProductDetailPageState extends State<ProductDetailPage> {
  int quantity = 1;

  // 🔹 สีที่เลือก
  String selectedColor = 'gray';

  // 🔹 map สี → รูปภาพ
  final Map<String, String> colorImages = {
    'gray': 'assets/images/tshirt.webp',
    'black': 'assets/images/tshirt_black.webp',
  };

  @override
  Widget build(BuildContext context) {
    int totalPrice = widget.product.price * quantity;

    return Scaffold(
      backgroundColor: const Color(0xFFFFF7FB),
      appBar: AppBar(
        title: const Text('Product Detail'),
        backgroundColor: Colors.transparent,
        foregroundColor: Colors.black,
        elevation: 0,
      ),
      body: SingleChildScrollView(
        child: Column(
          children: [
            // 🔹 รูปสินค้า (เปลี่ยนตามสี)
            Padding(
  padding: const EdgeInsets.all(16),
  child: ClipRRect(
    borderRadius: BorderRadius.circular(12),
    child: SizedBox(
      width: double.infinity,
      height: 300, // 👈 ปรับความสูงตรงนี้
      child: Image.asset(
        colorImages[selectedColor]!,
        fit: BoxFit.contain, // 👈 แนะนำ
      ),
    ),
  ),
),

            const SizedBox(height: 16),

            // ชื่อสินค้า
            Text(
              widget.product.name,
              style: const TextStyle(
                fontSize: 24,
                fontWeight: FontWeight.bold,
              ),
              textAlign: TextAlign.center,
            ),

            const SizedBox(height: 8),

            // รายละเอียดสินค้า
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 24),
              child: Text(
                widget.product.description,
                style: const TextStyle(
                  fontSize: 16,
                  color: Colors.black54,
                ),
                textAlign: TextAlign.center,
              ),
            ),

            const SizedBox(height: 20),

            // 🎨 เลือกสีเสื้อ
            Column(
              children: [
                const Text(
                  'Select Color',
                  style: TextStyle(fontWeight: FontWeight.bold),
                ),
                const SizedBox(height: 8),
                Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    _colorButton('gray', Colors.grey),
                    const SizedBox(width: 12),
                    _colorButton('black', Colors.black),
                  ],
                ),
              ],
            ),

            const SizedBox(height: 24),

            // จำนวนสินค้า
            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                IconButton(
                  icon: const Icon(Icons.remove),
                  onPressed: quantity > 1
                      ? () {
                          setState(() {
                            quantity--;
                          });
                        }
                      : null,
                ),
                Text(
                  quantity.toString(),
                  style: const TextStyle(fontSize: 20),
                ),
                IconButton(
                  icon: const Icon(Icons.add),
                  onPressed: () {
                    setState(() {
                      quantity++;
                    });
                  },
                ),
              ],
            ),

            const SizedBox(height: 20),

            // ราคารวม
            Text(
              'Total: $totalPrice THB',
              style: const TextStyle(
                fontSize: 22,
                fontWeight: FontWeight.w600,
              ),
            ),

            const SizedBox(height: 40),
          ],
        ),
      ),
    );
  }

  // 🔹 ปุ่มเลือกสี
  Widget _colorButton(String colorName, Color color) {
    final bool isSelected = selectedColor == colorName;

    return GestureDetector(
      onTap: () {
        setState(() {
          selectedColor = colorName;
        });
      },
      child: Container(
        width: 36,
        height: 36,
        decoration: BoxDecoration(
          color: color,
          shape: BoxShape.circle,
          border: Border.all(
            color: isSelected ? Colors.red : Colors.transparent,
            width: 2,
          ),
        ),
      ),
    );
  }
}
