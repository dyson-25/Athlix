class UploadService {
  UploadService._();

  static Future<bool> uploadPost({
    required String caption,
  }) async {
    await Future.delayed(
      const Duration(seconds: 1),
    );

    return true;
  }
}