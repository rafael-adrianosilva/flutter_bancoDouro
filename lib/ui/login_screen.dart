import 'package:flutter/material.dart';
import 'package:meu_app/ui/styles/colors.dart';

//STL inicia

//class: MOLDE para criar objetos | StatelessWidget diz que  essa tela não muda sozinha.
class LoginScreen extends StatelessWidget {
  // É o nome do WIDGET | é uma etiqueta de identificação
  // super.key é como um RG - server para identificar ela caso existam outras parecidas
  const LoginScreen({super.key});
  // "Vou reescrever um métodos que já existe na classe pai (StatelessWidget)" 
  @override
  // Build é o arquiteto | Widget é o tipo de dado que o flutter desenha
  // TUDO É WIDGET | context é o "mapa" do app, que indica onde essa tela está.
  Widget build(BuildContext context) {
    return Scaffold(
          body: Stack(
            children: [
              Image.asset("assets/images/banner.png"),
              Align(
                alignment: Alignment.bottomLeft,
                child: Image.asset("assets/images/stars.png"),
                ),
              Padding(
                padding: const EdgeInsets.all(8.0),
                child: Column(
                  //sempre o eixo principal é vertical, sempre o mainAxisAlignment diz como você quer distriuir
                  // os widgets nesse eixo, CENTRO DA VERTICAl
                  mainAxisAlignment: MainAxisAlignment.center,
                  //Eixo horizontal/transversal
                  
                  children:<Widget>[
                    const SizedBox(height: 128),
                    Image.asset("assets/images/logo.png",
                    width: 160,
                    height: 80,
                
                    ),
                    Column(
                      crossAxisAlignment: CrossAxisAlignment.stretch,
                      children: [
                        const SizedBox(height: 32),
                        const Text("Sistema de Gestão de Contas", 
                              textAlign: TextAlign.center,
                              style: TextStyle(fontSize: 32)
                        ),
                          TextFormField(
                            decoration: const InputDecoration(
                              label: Text("E-mail"),
                            ),
                          ),
                          const SizedBox(height: 1),
                          TextFormField(
                            obscureText: true,
                            decoration: const InputDecoration(
                              label: Text("Senha"),
                            ),
                          ),
                          const SizedBox(height: 32),
                          ElevatedButton(
                            onPressed: (){
                              Navigator.pushReplacementNamed(context, "home");
                            },
                            style: const ButtonStyle(
                              backgroundColor: WidgetStatePropertyAll(
                                AppColor.orange
                              )
                            ),
                            child: const Text("Entrar",
                            style: TextStyle(color: Colors.black),
                            ),
                            ),
                      ],
                    )
                  ] 
                ),
              ),
            ],
          ),
      );
  }
}