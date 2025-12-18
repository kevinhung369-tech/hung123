import 'package:flutter/material.dart';
import 'package:flutter_n6/model/model.dart';
import 'package:flutter_n6/api.dart';

class MyProduct extends StatefulWidget {
  const MyProduct({super.key});

  @override
  State<MyProduct> createState() => _MyProductState();
}

//gọi api
class _MyProductState extends State<MyProduct> {
  @override
  void initState() {
    super.initState();
    test_api.getAllProduct();
  }

  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text("Danh sách sản phẩm")),
      body: FutureBuilder(
        future: test_api.getAllProduct(),
        builder: (context, snap) {
          //xử lý trạng thái Future
          if (snap.connectionState == ConnectionState.done) {
            return myListView(snap.data!);
          } else {
            return Center(child: CircularProgressIndicator());
          }
        },
      ),
    );
  }

  // LIST GRID
  Widget myListView(List<Product> lstproduct) {
    final width = MediaQuery.of(context).size.width;

    //số cột
    final int columns = width > 900 ? 4 : (width > 600 ? 3 : 2);

    return GridView.builder(
      padding: EdgeInsets.all(12),
      gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
        crossAxisCount: columns,
        mainAxisSpacing: 12,
        crossAxisSpacing: 12,
        mainAxisExtent: 350,
      ),
      itemCount: lstproduct.length,
      itemBuilder: (context, index) {
        return myItems(lstproduct[index]);
      },
    );
  }

  // ITEM UI + ONTAP NAVIGATION
  //Mỗi sản phẩm là mỗi thẻ có thể bấm
  Widget myItems(Product p) {
    return InkWell( //bắt sự kiện click -> productdetail và truyền dữ liệu
      onTap: () {
        Navigator.push(
          context,
          MaterialPageRoute(
            builder: (_) => ProductDetail(product: p),
          ),
        );
      },

      child: Container(
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(8),
          border: Border.all(color: Colors.grey.shade300),
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Ảnh
            ClipRRect(
              borderRadius: BorderRadius.vertical(top: Radius.circular(8)),
              child: AspectRatio(
                aspectRatio: 16 / 9,
                child: Image.network(
                  p.image,
                  fit: BoxFit.contain,
                  alignment: Alignment.center,
                  errorBuilder: (c, e, s) => Container(
                    color: Colors.grey[200],
                    child: Icon(Icons.image_not_supported),
                  ),
                ),
              ),
            ),

            // Nội dung
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 10.0, vertical: 8),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    p.title,
                    maxLines: 2,
                    overflow: TextOverflow.ellipsis,
                    style: TextStyle(fontSize: 13, fontWeight: FontWeight.w600),
                  ),
                  SizedBox(height: 6),

                  Text(
                    p.category,
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                    style: TextStyle(fontSize: 12, color: Colors.grey[600]),
                  ),
                  SizedBox(height: 8),

                  Row(
                    children: [
                      ...List.generate(5, (index) { // tạo danh sách 5 phần tử -> 5 sao
                        double rate = p.rating.rate; //lấy rate
                        return Icon(
                          index < rate.round() 
                              ? Icons.star
                              : Icons.star_border,
                          size: 16,
                          color: Colors.amber,
                        );
                      }),
                      SizedBox(width: 4),
                      Text("${p.rating.rate}",
                          style: TextStyle(
                              fontSize: 12, fontWeight: FontWeight.w600)),
                      SizedBox(width: 4),
                      Text("(${p.rating.count})",
                          style: TextStyle(
                              fontSize: 11, color: Colors.grey[600])),
                    ],
                  ),

                  SizedBox(height: 8),

                  Text(
                    "${p.price} \$",
                    style: TextStyle(
                      fontSize: 14,
                      color: Colors.red,
                      fontWeight: FontWeight.bold,
                    ),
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

// ===================================================
//  PRODUCT DETAIL SCREEN
// ===================================================
class ProductDetail extends StatelessWidget {
  final Product product;

  const ProductDetail({super.key, required this.product});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text(product.title)),
      body: SingleChildScrollView(
        padding: EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Ảnh lớn
            Center(
              child: Image.network(
                product.image,
                height: 250,
                errorBuilder: (_, __, ___) =>
                    Icon(Icons.image_not_supported, size: 100),
              ),
            ),

            SizedBox(height: 20),

            Text(
              product.title,
              style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold),
            ),

            SizedBox(height: 10),

            Text(
              "Category: ${product.category}",
              style: TextStyle(fontSize: 16, color: Colors.grey[700]),
            ),

            SizedBox(height: 10),

            Text(
              "Price: ${product.price} \$",
              style: TextStyle(
                fontSize: 20,
                fontWeight: FontWeight.bold,
                color: Colors.red,
              ),
            ),

            SizedBox(height: 10),

            Row(
              children: [
                Icon(Icons.star, color: Colors.amber),
                SizedBox(width: 4),
                Text("${product.rating.rate} (${product.rating.count} reviews)"),
              ],
            ),

            SizedBox(height: 20),

            Text(
              product.description,
              style: TextStyle(fontSize: 16, height: 1.4),
            ),
          ],
        ),
      ),
    );
  }
}
