import 'package:material_ui/material_ui.dart';
import 'product.dart';

void main() {
  runApp(const MainApp());
}

const red = Color(0xFFFF0000);

class MainApp extends StatelessWidget {
  const MainApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'UNIQLO Shop',
      debugShowCheckedModeBanner: false,
      home: Scaffold(
        backgroundColor: Colors.white,
        appBar: AppBar(
          backgroundColor: Colors.white,
          surfaceTintColor: Colors.white,
          toolbarHeight: 72,
          title: Container(
            color: red,
            padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
            child: const Text(
              'UNI\nQLO',
              style: TextStyle(
                color: Colors.white,
                fontSize: 18,
                height: 1,
                fontWeight: FontWeight.w900,
              ),
            ),
          ),
          actions: const [
            Icon(Icons.search),
            SizedBox(width: 20),
            Icon(Icons.favorite_border),
            SizedBox(width: 20),
            Icon(Icons.shopping_cart_outlined),
            SizedBox(width: 24),
          ],
        ),
        body: SafeArea(
          child: ListView.separated(
            padding: const EdgeInsets.all(20),
            itemCount: Product.samples.length,
            separatorBuilder: (context, index) => const Divider(height: 56),
            itemBuilder: (context, index) => Center(
              child: ConstrainedBox(
                constraints: const BoxConstraints(maxWidth: 1200),
                child: ProductView(product: Product.samples[index]),
              ),
            ),
          ),
        ),
      ),
    );
  }
}

class ProductView extends StatefulWidget {
  const ProductView({super.key, required this.product});

  final Product product;

  @override
  State<ProductView> createState() => _ProductViewState();
}

class _ProductViewState extends State<ProductView> {
  Widget photo(String path) {
    return Expanded(
      child: AspectRatio(
        aspectRatio: 456 / 611,
        child: Image.asset(path, fit: BoxFit.cover),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final product = widget.product;
    final kids =
        product.title.startsWith('GIRLS') || product.title.endsWith('Ariel');
    final sizes = kids
        ? ['4-5Y', '6-7Y', '8-9Y', '10-11Y', '12-13Y', '14Y']
        : ['XS', 'S', 'M', 'L', 'XL', 'XXL', '3XL'];

    final photos = Row(
      children: [
        photo(product.imgUrl),
        const SizedBox(width: 2),
        photo(product.imgUrl.replaceFirst('.jpg', '_2.jpg')),
      ],
    );

    final detail = Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(product.title, style: const TextStyle(fontSize: 20)),
        const SizedBox(height: 24),
        Text('ขนาด: ${product.selectedSize ?? "กรุณาเลือก"}'),
        const SizedBox(height: 8),
        Wrap(
          spacing: 10,
          runSpacing: 10,
          children: [
            for (final size in sizes)
              ChoiceChip(
                label: Text(size),
                selected: product.selectedSize == size,
                showCheckmark: false,
                selectedColor: Colors.black,
                backgroundColor: Colors.white,
                labelStyle: TextStyle(
                  color: product.selectedSize == size
                      ? Colors.white
                      : Colors.black,
                ),
                shape: const RoundedRectangleBorder(),
                onSelected: (_) => setState(() => product.selectedSize = size),
              ),
          ],
        ),
        const SizedBox(height: 24),
        Text(
          '${product.price}.00 บาท',
          style: const TextStyle(fontSize: 32, fontWeight: FontWeight.bold),
        ),
        const SizedBox(height: 24),
        SizedBox(
          width: double.infinity,
          height: 56,
          child: FilledButton(
            style: FilledButton.styleFrom(
              backgroundColor: Colors.black,
              foregroundColor: Colors.white,
            ),
            onPressed: () {
              ScaffoldMessenger.of(context).showSnackBar(
                SnackBar(
                  content: Text(
                    product.selectedSize == null
                        ? 'กรุณาเลือกขนาด'
                        : 'เพิ่มลงในตะกร้าแล้ว (${product.selectedSize})',
                  ),
                ),
              );
            },
            child: const Text('เพิ่มลงในตะกร้า'),
          ),
        ),
      ],
    );

    return LayoutBuilder(
      builder: (context, box) {
        if (box.maxWidth < 800) {
          return Column(
            children: [photos, const SizedBox(height: 16), detail],
          );
        }
        return Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Expanded(flex: 3, child: photos),
            const SizedBox(width: 48),
            Expanded(flex: 2, child: detail),
          ],
        );
      },
    );
  }
}
