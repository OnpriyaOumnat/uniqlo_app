class Product {
  String imgUrl;
  String title;
  int price;
  String? selectedSize;

  Product({
    required this.imgUrl,
    required this.title,
    required this.price,
  });

  static List<Product> samples = [
    Product(
      imgUrl: 'assets/images/item01.jpg',
      title: 'GIRLS เสื้อยืดแขนสั้น Monchhichi UT (สีเทา)',
      price: 290,
    ),
    Product(
      imgUrl: 'assets/images/item02.jpg',
      title: 'GIRLS เสื้อยืดแขนสั้น Monchhichi UT (สีชมพู)',
      price: 290,
    ),
    Product(
      imgUrl: 'assets/images/item03.jpg',
      title: 'GIRLS เสื้อยืดแขนสั้น Monchhichi UT (สีครีม)',
      price: 290,
    ),
    Product(
      imgUrl: 'assets/images/item04.jpg',
      title: 'GIRLS เสื้อยืดแขนสั้น Monchhichi UT (สีขาวออฟไวท์)',
      price: 290,
    ),
    Product(
      imgUrl: 'assets/images/item05.jpg',
      title: 'GIRLS เสื้อยืดแขนสั้น Monchhichi UT (สีเขียวอ่อน)',
      price: 290,
    ),
    Product(
      imgUrl: 'assets/images/item06.jpg',
      title: 'เสื้อยืดแขนสั้น MAGIC FOR ALL ICONS UT | Pinocchio',
      price: 490,
    ),
    Product(
      imgUrl: 'assets/images/item07.jpg',
      title: 'เสื้อยืดแขนสั้น MAGIC FOR ALL ICONS UT | 101 Dalmatians',
      price: 490,
    ),
    Product(
      imgUrl: 'assets/images/item08.jpg',
      title: 'เสื้อยืดแขนสั้น MANGA UT | มหาเวทย์ผนึกมาร',
      price: 490,
    ),
    Product(
      imgUrl: 'assets/images/item09.jpg',
      title: 'เสื้อยืดแขนสั้น MANGA UT | วันพีซ',
      price: 490,
    ),
    Product(
      imgUrl: 'assets/images/item10.jpg',
      title: 'เสื้อยืดแขนสั้น MANGA UT | SPY x FAMILY',
      price: 290,
    ),
    Product(
      imgUrl: 'assets/images/item11.jpg',
      title: 'เสื้อยืดแขนสั้น MANGA UT | Sakamoto Days',
      price: 490,
    ),
    Product(
      imgUrl: 'assets/images/item12.jpg',
      title: 'เสื้อยืดแขนสั้น STUDIO GHIBLI UT | ปราสาทเวทมนตร์ของฮาวล์',
      price: 490,
    ),
    Product(
      imgUrl: 'assets/images/item13.jpg',
      title: 'เสื้อยืดแขนสั้น STUDIO GHIBLI UT | โทโทโร่เพื่อนรัก',
      price: 490,
    ),
    Product(
      imgUrl: 'assets/images/item14.jpg',
      title: 'สายเดี่ยว ผ้าถัก (Pointelle) มีลาย',
      price: 290,
    ),
    Product(
      imgUrl: 'assets/images/item15.jpg',
      title: 'สายเดี่ยว ผ้าลายนูน (Ribbed) ลูกไม้ คอวี',
      price: 290,
    ),
    Product(
      imgUrl: 'assets/images/item16.jpg',
      title: 'GIRLS เสื้อยืดแขนสั้น Sanrio UT | My Melody',
      price: 290,
    ),
    Product(
      imgUrl: 'assets/images/item17.jpg',
      title: 'GIRLS เสื้อยืดแขนสั้น Sanrio UT | Hello Kitty',
      price: 290,
    ),
    Product(
      imgUrl: 'assets/images/item18.jpg',
      title: 'GIRLS เสื้อยืดแขนสั้น Sanrio UT | Cinnamoroll',
      price: 290,
    ),
    Product(
      imgUrl: 'assets/images/item19.jpg',
      title: 'GIRLS เสื้อยืดแขนสั้น Sanrio UT | Sweet Friends',
      price: 290,
    ),
    Product(
      imgUrl: 'assets/images/item20.jpg',
      title: 'เสื้อยืดแขนสั้น MAGIC FOR ALL ICONS UT | Ariel',
      price: 290,
    ),
  ];
}
