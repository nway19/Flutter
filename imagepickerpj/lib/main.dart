// import 'dart:io';

import 'dart:io';
import 'package:path/path.dart' as path;
import 'package:flutter/material.dart';
import 'package:image_picker/image_picker.dart';
// import 'package:path_provider/path_provider.dart';
// import 'package:external_path/external_path.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatefulWidget {
  const MyApp({super.key});

  @override
  State<MyApp> createState() => _MyAppState();
}

class _MyAppState extends State<MyApp> {

  XFile? pickedImg;
  String ? saveImgPath;
  final ImagePicker imgpicker = ImagePicker();

  Future<void> pickImg() async{
    final XFile? image = await imgpicker.pickImage(source: ImageSource.gallery);
    if(image == null){
      return;
    }

    String savedPath = await saveImg(image);

    setState(() {
      pickedImg = image;
      saveImgPath = savedPath;
    });
  } 

  Future<String> saveImg(XFile img) async{
    File image = File(img.path);
    
    Directory downloadDirectory = Directory('/storage/emulated/0/Download/PickedImages');

    if(!await downloadDirectory.exists()){
      await downloadDirectory.create(recursive: true);
    }

    String img_filename = path.basename(image .path);

    String img_new_path = path.join(downloadDirectory.path,img_filename);

    File new_img = await image.copy(img_new_path);

    return new_img.path;
  }
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      home: Scaffold(
        appBar: AppBar(
          title: Text('Image Picker Demo',style: TextStyle(color: Colors.white),),
          backgroundColor:  Colors.blue.shade900,
        ),
        body: Center(
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              saveImgPath==null ?
              ClipRRect(
                borderRadius: BorderRadius.circular(16.0),
                child: Image.asset(
                  'assets/images/upload.png',
                  height: 250.0,
                  width: 250.0,
                  fit: BoxFit.cover
                ) 
              ):
              Column(
                  mainAxisSize: MainAxisSize.min,
                  // mainAxisAlignment: MainAxisAlignment.center,
                  crossAxisAlignment: CrossAxisAlignment.center,
                  children: [
                    ClipRRect(
                      borderRadius: BorderRadiusGeometry.circular(16.0),
                      child:Image.file(
                        File(saveImgPath!),
                        height: 250.0,
                        width: 250.0,
                        fit: BoxFit.cover,
                      ),
                    ),
                    SizedBox(
                      height: 10.0,
                    ),
                    Text('Image is Saved to the download')
                  ],
                ),
              
              SizedBox(
                height: 10.0,
              ),
              ElevatedButton(
                onPressed: (){
                  pickImg();
                }, 
                child: Text('Select Image')
              ),
              SizedBox(
                height: 10.0,
              ),
              // Expanded(
              //   child: 
              // )
              
            ],
          ),
        ),
      ),
    );
  }
}