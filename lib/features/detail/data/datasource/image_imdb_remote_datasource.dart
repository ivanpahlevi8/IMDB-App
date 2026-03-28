import 'package:http/http.dart' as http;
import 'package:chaleno/chaleno.dart';

abstract class ImageImdbRemoteDatasource {
  Future<List<String>> getImages(List<String> personReference);
}

class ImageImdbRemoteDatasourceImpl implements ImageImdbRemoteDatasource {
  @override
  Future<List<String>> getImages(List<String> personReference) async {
    List<String> dataResult = [];

    print("Fetching images from IMDb...");

    for (String url in personReference) {
      try {
        print("Requesting URL: $url");
        final response = await http.get(Uri.parse(url), headers: {
          "User-Agent":
              "Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/120.0.0.0 Safari/537.36"
        });

        print("Check on response : ${response.body}");

        if (response.statusCode == 200) {
          print("Response received!");

          var document = Parser(response.body);
          var imageElement =
              document.querySelector('div.ipc-media img.ipc-image');

          if (imageElement.innerHTML != "") {
            String? imageUrl = imageElement.attr('src');
            dataResult.add(imageUrl ?? "No image found");
          } else {
            dataResult.add("Profile Image Not Found...");
          }
        } else {
          dataResult.add(
              "Failed to load IMDb page, Status Code: ${response.statusCode}");
        }
      } catch (e) {
        dataResult.add("Error: $e");
      }
    }

    return dataResult;
  }
}
