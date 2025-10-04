import 'dart:io';

import 'package:equity_tasks/const/const.dart';
import 'package:equity_tasks/mystore_task/ApiServices/api_service.dart';
import 'package:equity_tasks/mystore_task/model/auth_model.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:image_picker/image_picker.dart';

class AddCategories extends StatefulWidget {
  String? name;
  String? image;
  int? index;
  int? cateId;

  AddCategories({super.key, this.image, this.name, this.cateId, this.index});

  @override
  State<AddCategories> createState() => _AddCategoriesState();
}

class _AddCategoriesState extends State<AddCategories> {
  // pickImageFromGallery() async {
  //   var image = await ImagePicker().pickImage(source: ImageSource.gallery);
  //   if (image != null) {
  //     setState(() {
  //       fileImage = File(image.path);
  //     });
  //
  //   }
  // }
  //
  // pickImageFromCamera() async {
  //   var image = await ImagePicker().pickImage(source: ImageSource.camera);
  //   if (image != null) {
  //     setState(() {
  //       fileImage = File(image.path);
  //     });
  //   }
  // }
  //
  // showDialogBox() {
  //   return showDialog(
  //       context: context,
  //       builder: (context) {
  //           return AlertDialog(
  //             title: Text('Select From'),
  //             content: Container(
  //               height: 100,
  //               child: Column(
  //                 children: [
  //                   InkWell(
  //                     onTap: () {
  //                      pickImageFromCamera();
  //                       Navigator.of(context).pop();
  //                     },
  //                     child: Row(
  //                       children: [
  //                         Icon(CupertinoIcons.camera_on_rectangle),
  //                         SizedBox(
  //                           width: 20,
  //                         ),
  //                         Text('Camera'),
  //                       ],
  //                     ),
  //                   ),
  //                   SizedBox(
  //                     height: 20,
  //                   ),
  //                   InkWell(
  //                     onTap: () {
  //                      pickImageFromGallery();
  //                       Navigator.of(context).pop();
  //                     },
  //                     child: Row(
  //                       children: [
  //                         Icon(Icons.image),
  //                         SizedBox(
  //                           width: 20,
  //                         ),
  //                         Text('Gallery')
  //                       ],
  //                     ),
  //                   ),
  //                 ],
  //               ),
  //             ),
  //           );
  //         });
  //
  // }
  @override
  void initState() {
    // TODO: implement initState
    if (widget.name != null && widget.image != null && widget.index != null) {
      nameController.text = widget.name!;
      imageController.text = widget.image!;
    }
    super.initState();
  }

  final formKey = GlobalKey<FormState>();
  File? fileImage;
  TextEditingController nameController = TextEditingController();
  TextEditingController imageController = TextEditingController();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('Add Categories'),
        leading: GestureDetector(
          onTap: () {
            Navigator.of(context).pop();
          },
          child: Icon(CupertinoIcons.back, size: 32),
        ),
      ),
      body: Form(
        key: formKey,
        child: Padding(
          padding: const EdgeInsets.all(20.0),
          child: Column(
            children: [
              // InkWell(
              //     onTap: (){
              //       showDialogBox();
              //     },
              //     child: fileImage !=null?CircleAvatar(radius: 70,backgroundImage: FileImage(fileImage!),):CircleAvatar(
              //       radius: 70,
              //       child: Icon(CupertinoIcons.camera),
              //     ),),
              // SizedBox(height: 20,),
              TextFormField(
                autovalidateMode: AutovalidateMode.onUserInteraction,
                validator: (value) {
                  if (value!.isEmpty) {
                    return "Enter Your Categories";
                  }
                  return null;
                },
                controller: nameController,
                decoration: InputDecoration(hintText: "Enter Categories"),
              ),
              SizedBox(height: 20),
              TextFormField(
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
                controller: imageController,
                decoration: InputDecoration(hintText: "Enter Url"),
              ),
              SizedBox(height: 20),
              widget.index == null
                  ? ElevatedButton(
                    onPressed: () {
                      if (formKey.currentState!.validate()) {
                        setState(() {
                          ApiServices().addCategories(
                            CateModel(
                              name: nameController.text,
                              image: imageController.text,
                            ),
                            context,
                          );
                        });

                      }
                    },
                    child:
                        ApiServices.isLoading
                            ? Center(child: CircularProgressIndicator())
                            : Text('add'),
                  )
                  : ElevatedButton(
                    onPressed: () {
                      if (formKey.currentState!.validate()) {
                        setState(() {
                          ApiServices().updateCategories(
                            CateModel(
                              name: nameController.text,
                              image: imageController.text,
                              id: widget.cateId!,
                            ),
                            context,
                          );
                        });
                      }
                    },
                    child:
                        ApiServices.isLoading
                            ? Center(child: CircularProgressIndicator())
                            : Text('update'),
                  ),
            ],
          ),
        ),
      ),
    );
  }
}
