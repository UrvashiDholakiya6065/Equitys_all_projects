import 'package:equity_tasks/const/const.dart';
import 'package:equity_tasks/mystore_task/model/product_model.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';

class ProductDetail extends StatefulWidget {
  ProductModel model;

  ProductDetail({super.key, required this.model});

  @override
  State<ProductDetail> createState() => _ProductDetailState();
}

class _ProductDetailState extends State<ProductDetail> {
  @override
  void initState() {
    // TODO: implement initState
    logger.i("productsId Is :- ${widget.model.id}");
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text('Product Detail')),
      body: Padding(
        padding: const EdgeInsets.all(8.0),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.start,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Container(
              height: 350,
              // color: Colors.yellow,
              child: PageView.builder(
                itemCount: widget.model.images!.length,
                itemBuilder: (context, index) {
                  return Padding(
                    padding: const EdgeInsets.all(8.0),
                    child: Image(
                      image: NetworkImage(widget.model.images![index]),
                    ),
                  );
                },
              ),
            ),
            Text(widget.model.title, style: TextStyle(fontSize: 16)),
            SizedBox(height: 10),
            Text(
              '\$ ${widget.model.price}',
              style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold),
            ),
            SizedBox(height: 10),
            Text(widget.model.description),
          ],
        ),
      ),
    );
  }
}
