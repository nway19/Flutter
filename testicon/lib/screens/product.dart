import 'dart:io';
import 'package:flutter/material.dart';
import 'package:path/path.dart';
import '../models/product_model.dart';
import '../services/databaseservices.dart';
import 'package:image_picker/image_picker.dart';
import 'package:path_provider/path_provider.dart';

class Product extends StatefulWidget {
  const Product({super.key});

  @override
  State<Product> createState() => _ProductState();
}

class _ProductState extends State<Product> {
  //form controller
  final TextEditingController productNameController = TextEditingController();
  final TextEditingController priceController = TextEditingController();
  final TextEditingController stockController = TextEditingController();
  
  //image picker
  File? product_img_file;

  Future<void> PickImg() async{ // pick function
    final picker = ImagePicker();
    final picked_file = await picker.pickImage(source: ImageSource.gallery);

    if(picked_file!=null){
      setState(() {
        product_img_file = File(picked_file.path);
      });
    }
  }
  //image storetoappstorage
  Future<String> saveImgToAppStorage(File img) async{
    final dir = await getApplicationDocumentsDirectory();
    final product_img_dir = Directory('${dir.path}/product_images');

    if(!await product_img_dir.exists()){
      await product_img_dir.create(recursive: true);// recursive : true -> create parent folders if not exist
    }

    final filename = basename(img.path);

    final newImage = await img.copy('${product_img_dir.path}/$filename');
    return newImage.path;
  }


  // load products
   List<ProductModel> products = [];

    Future<void> loadProducts() async{
      try{
        final data = await Databaseservices().productGetAll();
        setState(() {
          products = data;
        });
      }catch(error){
        print(error);
      }
    }
  //edit

  int? edit_product_id ;

  @override
  // void initState(){
  //   super.initState();
  //   loadProducts();
  // }
  void initState(){
    super.initState();
    loadProducts();
  }
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        centerTitle: false,
        title: Text('Product Management'),
        backgroundColor: Colors.amber,
      ),
      body: Center(
        child: Column(
          children: [
            Container(
              padding: EdgeInsets.all(16.0),
              margin: EdgeInsets.all(16.0),
              alignment: Alignment.center,
              color: const Color.fromARGB(255, 246, 228, 228),
              width: double.infinity,
              child: Column(
                children: [
                  TextFormField(
                    decoration: InputDecoration(
                      labelText: 'Product Name',
                      border: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(8.0)
                      )
                    ),
                    controller: productNameController,
                  ),
                  SizedBox(
                    height: 16.0,
                  ),
                  TextFormField(
                    decoration: InputDecoration(
                      labelText: 'Price',
                      border: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(8.0)
                      )
                    ),
                    controller: priceController,
                  ),
                  SizedBox(
                    height: 16.0,
                  ),
                  TextFormField(
                    decoration: InputDecoration(
                      labelText: 'Stock Quantity',
                      border: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(8.0)
                      )
                    ),
                    controller: stockController,
                  ),
                  SizedBox(
                    height: 16.0,
                  ),
                  SizedBox(
                    width: double.infinity,
                    child: ElevatedButton(onPressed: ()  {
                        PickImg();
                      }, child: Text(product_img_file == null ? 'Select Image' : 'Image Ready')// show file name after selected
                    ),
                  ),
                  SizedBox(
                    width: double.infinity,
                    child: ElevatedButton(onPressed: () async {
                          if(product_img_file == null) return;
                          String imgurl = await saveImgToAppStorage(product_img_file!);
                          
                          if(edit_product_id==null){
                            ProductModel p = ProductModel(
                              id: 0, 
                              name: productNameController.text, 
                              price: double.parse(priceController.text), 
                              imgUrl: imgurl, 
                              stock: int.parse(stockController.text)
                            );

                            await Databaseservices().productSave(p);
                            
                            productNameController.clear();
                            priceController.clear();
                            stockController.clear();
                            setState(() {
                              product_img_file = null;
                            });
                            await loadProducts();
                          }else{
                            ProductModel p = ProductModel(
                              id: edit_product_id!, 
                              name: productNameController.text, 
                              price: double.parse(priceController.text), 
                              imgUrl: imgurl, 
                              stock: int.parse(stockController.text)
                            );
                            await Databaseservices().productUpdate(p);
                            
                            priceController.clear();
                            productNameController.clear();
                            stockController.clear();
                            setState(() {
                              product_img_file = null;
                              edit_product_id = null;
                            });
                            await loadProducts();
                          }
                      }, child: Text(edit_product_id==null? 'Add Product' : 'Edit Product')
                    ),
                  )
                  
                ],
              ),
            ),

            Expanded(
              child: ListView.builder(
                itemCount:  products.length,// customers.length, fix count for temporary
                itemBuilder:(context, index) {
                  final p = products[index];
                  return ListTile(
                    leading: Image.file(
                      File(p.imgUrl),
                      width: 80,
                      height: 80,
                      fit: BoxFit.cover
                    ),
                    title: Text(p.name),
                    subtitle: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text('Price: ${p.price}'),
                        Text('Stock: ${p.stock}')
                      ],
                    ),
                    trailing: Row(
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          IconButton(onPressed: (){
                            setState(() {
                                edit_product_id = p.id;
                                productNameController.text = p.name;
                                priceController.text = '${p.price}';
                                stockController.text = '${p.stock}';
                                product_img_file = File(p.imgUrl);
                            });
                            
                          }, 
                          icon: Icon(Icons.edit)
                          ),
                          // SizedBox(width: 5.0,),
                          IconButton(onPressed: () async{
                            await Databaseservices().productDelete(p.id);
                            await loadProducts();
                          }, 
                          icon: Icon(Icons.delete)
                          ),
                          
                        ],
                    )
                    
                  );
                },
              )
            )
          ],
        ),
      ),
    );
  }
}