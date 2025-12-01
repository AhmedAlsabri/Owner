import 'package:flutter/foundation.dart';
import 'update_image_provider.dart';

class PicturesProvider with ChangeNotifier {
  // هنا يمكنك إضافة متغيرات أو دوال للتعامل مع نظام التخزين المحلي أو API

  // Method to upload multiple pictures
  Future<List<String>> uploadPictures({
    required List<String> picturesList,
    required String productsName,
    required int lengthOfImages,
  }) async {
    List<String> pictureUrls = [];

    try {
      for (var picture in picturesList) {
        // هنا يمكنك إضافة منطق لتحميل الصور إلى نظام التخزين المحلي أو API
        // مثال:
        // final imageUrl = await ApiService().uploadImage(File(picture));
        // pictureUrls.add(imageUrl);

        // بديل مؤقت: استخدام مسار الصورة المحلي
        pictureUrls.add(picture);
        lengthOfImages--;
      }

      return pictureUrls;
    } catch (error) {
      rethrow;
    }
  }

  Future<List<ImageToUpload>> updatePictures({
    required List<ImageToUpload> picturesList,
    required String productsName,
    required int lengthOfImages,
  }) async {
    List<ImageToUpload> pictureUrls = [];

    try {
      for (var picture in picturesList) {
        // هنا يمكنك إضافة منطق لتحميل الصور إلى نظام التخزين المحلي أو API
        // مثال:
        // final imageUrl = await ApiService().uploadImage(File(picture.urlOfTheImage));
        // pictureUrls.add(ImageToUpload(index: picture.index, urlOfTheImage: imageUrl));

        // بديل مؤقت: استخدام مسار الصورة المحلي
        pictureUrls.add(ImageToUpload(
            index: picture.index, urlOfTheImage: picture.urlOfTheImage));
        lengthOfImages--;
      }

      return pictureUrls;
    } catch (error) {
      rethrow;
    }
  }

  Future<void> deletePictures({required List<String> picturePaths}) async {
    try {
      // هنا يمكنك إضافة منطق لحذف الصور من نظام التخزين المحلي أو API
      // مثال:
      // await ApiService().deleteImages(picturePaths);
    } catch (error) {
      rethrow;
    }
  }

  Future<void> deleteSinglePicture({required String url}) async {
    try {
      // هنا يمكنك إضافة منطق لحذف صورة واحدة من نظام التخزين المحلي أو API
      // مثال:
      // await ApiService().deleteImage(url);
    } catch (error) {
      rethrow;
    }
  }

  Future<String> uploadSinglePicture({
    required String fileLocationinDevice,
  }) async {
    try {
      // هنا يمكنك إضافة منطق لتحميل صورة واحدة إلى نظام التخزين المحلي أو API
      // مثال:
      // final imageUrl = await ApiService().uploadImage(File(fileLocationinDevice));
      // return imageUrl;

      // بديل مؤقت: استخدام مسار الصورة المحلي
      return fileLocationinDevice;
    } catch (e) {
      throw 'Error uploading image: $e';
    }
  }
}