import 'package:equity_tasks/mystore_task/model/product_model.dart';
import 'package:equity_tasks/mystore_task/presntation/product_screen.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';

import '../../const/const.dart';
import '../ApiServices/api_service.dart';

class AddProducts extends StatefulWidget {
  int? index;
  int? cateId;
  int? productId;
  String? title;
  String? images;
  int? price;
  String? dis;
  String? slug;

  // ProductModel? model;
  AddProducts({
    super.key,
    this.index,
    this.cateId,
    this.title,
    this.images,
    this.price,
    this.dis,
    this.slug,
    this.productId,
  });

  @override
  State<AddProducts> createState() => _AddProductsState();
}

class _AddProductsState extends State<AddProducts> {
  @override
  void initState() {
    // TODO: implement initState
    logger.i("cateId IS :- ${widget.cateId}");
    logger.i("productId IS :- ${widget.productId}");
    if (widget.title != null &&
        widget.images != null &&
        widget.price != null &&
        widget.dis != null &&
        widget.slug != null &&
        widget.index != null) {
      setState(() {
        titleController.text = widget.title!;
        imagesController.text = widget.images!;
        priceController.text = widget.price!.toString();
        disController.text = widget.dis!;
        slugController.text = widget.slug!;
      });
    }
    super.initState();
  }

  TextEditingController titleController = TextEditingController();
  TextEditingController imagesController = TextEditingController();
  TextEditingController priceController = TextEditingController();
  TextEditingController disController = TextEditingController();
  TextEditingController slugController = TextEditingController();
  final formKey = GlobalKey<FormState>();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text('Add Products')),
      body: Form(
        key: formKey,
        child: SingleChildScrollView(
          child: Padding(
            padding: const EdgeInsets.all(20.0),
            child: Column(
              children: [
                TextFormField(
                  autovalidateMode: AutovalidateMode.onUserInteraction,
                  validator: (value) {
                    if (value!.isEmpty) {
                      return "Enter Your Title";
                    }
                    return null;
                  },
                  controller: titleController,
                  decoration: InputDecoration(hintText: "Enter Title"),
                ),
                SizedBox(height: 20),
                TextFormField(
                  autovalidateMode: AutovalidateMode.onUserInteraction,
                  validator: (value) {
                    if (value!.isEmpty) {
                      return "Enter Your Price";
                    }
                    return null;
                  },
                  controller: priceController,
                  decoration: InputDecoration(hintText: "Enter Price"),
                ),
                SizedBox(height: 20),
                widget.index == null
                    ? TextFormField(
                      autovalidateMode: AutovalidateMode.onUserInteraction,
                      validator: (value) {
                        if (RegExp(
                          r'(http|https)://[\w-]+(\.[\w-]+)+([\w.,@?^=%&amp;:/~+#-]*[\w@?^=%&amp;/~+#-])?',
                        ).hasMatch(value!)) {
                          return null;
                        } else if (value.isEmpty) {
                          return "Enter Your image url";
                        } else {
                          return "Check Your Image url";
                        }
                      },

                      controller: imagesController,
                      decoration: InputDecoration(hintText: "Enter Url"),
                    )
                    : Container(),
                SizedBox(height: 20),

                widget.index == null
                    ? TextFormField(
                      autovalidateMode: AutovalidateMode.onUserInteraction,
                      validator: (value) {
                        if (value!.isEmpty) {
                          return "Enter Your Dis";
                        }
                        return null;
                      },
                      controller: disController,
                      decoration: InputDecoration(hintText: "Enter Dis"),
                    )
                    : Container(),

                SizedBox(height: 20),
                // widget.index==null ?ElevatedButton(onPressed: (){
                //   setState(() {
                //     // ApiServices().addCategories(nameController.text.toString(),imageController.text.toString(),context);
                //   });
                // }, child: Text('add')):ElevatedButton(onPressed: (){
                //   setState(() {
                //     // ApiServices().updateCategories(nameController.text, imageController.text, widget.id!, context);
                //   });
                // }, child: Text('update')),
                widget.index == null
                    ? ElevatedButton(
                      onPressed: () {
                        if (formKey.currentState!.validate()) {
                          setState(() {
                            print("Cate ID${widget.cateId}");
                            print("Product ID${widget.productId}");
                            setState(() {
                              ApiServices().addProducts(
                                ProductModel(
                                  title: titleController.text,
                                  price: int.parse(priceController.text),
                                  description: disController.text,
                                  id: widget.cateId!,
                                  images: [imagesController.text],
                                ),
                                context,
                                widget.cateId.toString()
                              ).then((value) async {
                                // await  ApiServices().getProducts(widget.cateId.toString());
                                Repo().navigation(ProductScreen(cateId: widget.cateId,), context);
                              },);
                            });
                          });
                        }
                      },
                      child:
                     ApiServices.isLoading==true?Center(child: CircularProgressIndicator()):Text('add'),
                    )
                    : ElevatedButton(
                      onPressed: () {
                        if (formKey.currentState!.validate()) {
                          setState(() {
                            print("Cate ID${widget.cateId}");
                            print("productID Is :- ${widget.productId}");
                            setState(() {
                              ApiServices().updateProducts(
                                ProductModel(
                                  title: titleController.text,
                                  price: int.parse(priceController.text),
                                  id: widget.productId!,
                                ),
                                context,
                              );
                            });
                          });
                        }
                      },
                      child:
                      ApiServices.isLoading==true?Center(child: CircularProgressIndicator(),):Text('update'),
                    ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
