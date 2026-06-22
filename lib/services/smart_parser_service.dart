class SmartParserService {

  String resumir(

    Map<String,dynamic> usuario,

  ) {

    return '''

Nombre: ${usuario['name']}

Correo: ${usuario['email']}

Empresa: ${usuario['company']['name']}

''';

  }

}