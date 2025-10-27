import 'package:flutter/material.dart'; // biblioteca
import 'package:meu_app/ui/home_screen.dart'; // tela principal
import 'package:meu_app/ui/login_screen.dart'; // tela de login

//Importando a biblioteca DART (linguagem do flutter) 

void main() {
  runApp(const BancoDouroApp());
}
// Widget sem estado, ou seja: ele não muda depois de desenhado na tela
// Exemplo: a logo de um app, ele não muda sozinho é sempre igual.
class BancoDouroApp extends StatelessWidget{
    const BancoDouroApp({super.key});

    @override
  Widget build(BuildContext context) {
    // Contêiner raiz de um app, gerencia temas, navegação e rotas etc...
    // se colo const no materialApp: eu torno ele constante, mas o conteúdo dentro dele não é 100% constante.
    
      return MaterialApp(
        routes: {
          "login": (context) => const LoginScreen(),
          "home": (context) => HomeScreen(),
        },
        // Scaffold é um widget fundamental no Flutter, utilizado para criar telas
        initialRoute: "login",
    );
  }
}