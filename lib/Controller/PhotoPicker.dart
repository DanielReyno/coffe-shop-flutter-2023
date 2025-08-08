
import 'dart:typed_data';

import 'package:image_picker/image_picker.dart';

class PhotoPicker {
  final picker = ImagePicker();
  

  Future<List> openPicker() async {
    final path = await picker.pickImage(source: ImageSource.gallery);
    if(path == null){
      return [null, null];
    }
    else{
      final bytes = await convertirBytes(path);
      return [path, bytes];
    }
    

  }

  Future<Uint8List> convertirBytes(XFile? imagen) async {

    
    return await imagen!.readAsBytes();
  }

}