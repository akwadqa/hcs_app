import 'package:flutter_dotenv/flutter_dotenv.dart';
import 'package:hcs/src/constants/Api/dotenv_keys.dart';

/// Base URLs read from the `.env` file. Call [init] after `dotenv.load`.
abstract class ServicesUrls {
  static String baseUrl = '';
  static String imageUrl = '';

  static void init() {
    baseUrl = dotenv.get(DotenvKeys.baseUrl);
    imageUrl = dotenv.get(DotenvKeys.imageUrl);
  }
}
