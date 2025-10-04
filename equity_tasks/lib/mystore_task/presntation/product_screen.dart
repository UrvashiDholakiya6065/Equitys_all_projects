import 'package:equity_tasks/const/const.dart';
import 'package:equity_tasks/mystore_task/ApiServices/api_service.dart';
import 'package:equity_tasks/mystore_task/model/product_model.dart';
import 'package:equity_tasks/mystore_task/presntation/add_products.dart';
import 'package:equity_tasks/mystore_task/presntation/home_screen.dart';
import 'package:equity_tasks/mystore_task/presntation/product_detail.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';

class ProductScreen extends StatefulWidget {
  int? cateId;
  int? index;

  ProductScreen({super.key, this.cateId});

  @override
  State<ProductScreen> createState() => _ProductScreenState();
}

class _ProductScreenState extends State<ProductScreen> {
  @override
  void initState() {
    fetchProduct();
    super.initState();
  }

  List<ProductModel> productsList = [];

  void fetchProduct() {
    setState(() {
      ApiServices().getProducts(widget.cateId.toString()).then((val) {
        logger.i("cateId IS :- ${widget.cateId}");
        setState(() {
          productsList = val;
        });
      });
    });
  }
  // void add() async {
  //   final result= await  Navigator.of(context).push(
  //     MaterialPageRoute(
  //       builder: (context) => AddProducts(cateId: widget.cateId),
  //     ),
  //   );
  //   if(result==true){
  //     fetchProduct();
  //   }
  // }

  @override
  Widget build(BuildContext context) {
    logger.i("${widget.cateId}");
    return Scaffold(
      appBar: AppBar(title: Text('Product'),
          leading: GestureDetector(
          onTap: () {
  Repo().navigation(HomeScreen2(), context);
    },
      child: Icon(CupertinoIcons.back, size: 32),
    ),),
      body:
          ApiServices.isLoading
              ? Center(child: CircularProgressIndicator())
              : ListView.builder(
                itemCount: productsList.length,
                itemBuilder: (context, index) {
                  return InkWell(
                    onTap: () {
                      Navigator.of(context).push(
                        MaterialPageRoute(
                          builder:
                              (context) =>
                                  ProductDetail(model: productsList[index]),
                        ),
                      );
                    },
                    child: ListTile(
                      leading: CircleAvatar(
                        backgroundImage: NetworkImage(
                          productsList[index].images![0].toString(),
                        ),
                        maxRadius: 30,
                      ),
                      title: Text(productsList[index].title.toString()),
                      subtitle: Text(productsList[index].slug.toString()),
                      trailing: Wrap(
                        children: [
                          IconButton(
                            onPressed: () {
                              Navigator.of(context).push(
                                MaterialPageRoute(
                                  builder:
                                      (context) => AddProducts(
                                        title: productsList[index].title,
                                        price: productsList[index].price,
                                        dis: productsList[index].description,
                                        images:
                                            productsList[index].images
                                                .toString(),
                                        slug: productsList[index].slug,
                                        index: index,
                                        cateId: widget.cateId,
                                        productId: productsList[index].id,
                                      ),
                                ),
                              );
                            },
                            icon: Icon(Icons.edit),
                          ),
                          IconButton(
                            onPressed: () {
                              ApiServices().deleteProducts(
                                ProductModel(id: productsList[index].id),
                                context,
                              );
                            },
                            icon: Icon(CupertinoIcons.delete),
                          ),
                          Text(productsList[index].id.toString()),
                        ],
                      ),
                    ),
                  );
                },
              ),
      floatingActionButton: FloatingActionButton(
        onPressed: () {
          logger.f('Pressed Floating Button');
          Repo().navigation(AddProducts(cateId: widget.cateId), context);
         // add();
        },
        child: Icon(CupertinoIcons.add),
      ),
    );
  }
}
