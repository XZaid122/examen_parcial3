import 'dart:convert';
import 'dart:math';

import 'package:http/http.dart' as http;

class YesNoModel {

  final String answer;
  final String image;

  YesNoModel({
    required this.answer,
    required this.image,
  });
}

class GetYesNoAnswer {

  final String apiKey = '5cJ9pqux6aUhamzBUiOhDqGgL2ykK2Zh';

  Future<YesNoModel> getAnswer() async {

    // Genera YES o NO aleatoriamente
    final random = Random();

    final answer = random.nextBool() ? 'yes' : 'no';

    // Busca GIF relacionado
    final url =
        'https://api.giphy.com/v1/gifs/search'
        '?api_key=$apiKey'
        '&q=$answer'
        '&limit=25'
        '&rating=g';

    final response = await http.get(Uri.parse(url));

    if (response.statusCode != 200) {
      throw Exception('Error obteniendo GIF');
    }

    final data = jsonDecode(response.body);

    final gifs = data['data'];

    if (gifs.isEmpty) {
      throw Exception('No se encontraron GIFs');
    }

    // Escoge un GIF aleatorio
    final randomGif = gifs[random.nextInt(gifs.length)];

    final imageUrl = randomGif['images']['original']['url'];

    return YesNoModel(
      answer: answer,
      image: imageUrl,
    );
  }
}