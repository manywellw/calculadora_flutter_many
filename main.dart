import 'package:flutter/material.dart';
import 'package:flutter/services.dart'; 

void main() {
  runApp(const MyApp());
}

class MyApp extends StatefulWidget {
  const MyApp({super.key});

  @override
  State<MyApp> createState() => _MyAppState();
}

class _MyAppState extends State<MyApp> {
  String numero = '0';
  double primeiroNumero = 0.0;
  String operacao = '';

  
  final Color verdePalmeiras = const Color(0xFF044A29); 
  final Color verdeClaro = const Color(0xFF00A859);     
  final Color superficieEscura = const Color(0xFF1E2321); 

  void tratarTecladoFisico(KeyEvent event) {
    if (event is KeyDownEvent) {
      String caractere = event.logicalKey.keyLabel;

      if (RegExp(r'^[0-9]$').hasMatch(caractere)) {
        calcular(caractere);
      } else if (caractere == '+') {
        calcular('+');
      } else if (caractere == '-') {
        calcular('-');
      } else if (caractere == '*') {
        calcular('*');
      } else if (caractere == '/') {
        calcular('/');
      } else if (caractere == '.' || caractere == ',') {
        calcular('.');
      } else if (event.logicalKey == LogicalKeyboardKey.enter || 
                 event.logicalKey == LogicalKeyboardKey.numpadEnter || 
                 caractere == '=') {
        calcular('=');
      } else if (event.logicalKey == LogicalKeyboardKey.backspace) {
        calcular('C');
      } else if (event.logicalKey == LogicalKeyboardKey.escape) {
        calcular('AC');
      }
    }
  }

  void calcular(String tecla) {
    switch (tecla) {
      case '0':
      case '1':
      case '2':
      case '3':
      case '4':
      case '5':
      case '6':
      case '7':
      case '8':
      case '9':
        setState(() {
          if (numero == '0') {
            numero = tecla;
          } else {
            numero += tecla;
          }
        });
        break;

      case '.':
        setState(() {
          if (!numero.contains('.')) numero += '.';
        });
        break;

      case '+':
      case '-':
      case '*':
      case '/':
        setState(() {
          primeiroNumero = double.tryParse(numero) ?? 0.0;
          operacao = tecla;
          numero = '0';
        });
        break;

      case '=':
        setState(() {
          double segundoNumero = double.tryParse(numero) ?? 0.0;
          double resultado = 0.0;
          if (operacao == '+') {
            resultado = primeiroNumero + segundoNumero;
          } else if (operacao == '-') {
            resultado = primeiroNumero - segundoNumero;
          } else if (operacao == '*') {
            resultado = primeiroNumero * segundoNumero;
          } else if (operacao == '/') {
            resultado = segundoNumero != 0 ? primeiroNumero / segundoNumero : 0.0;
          } else {
            return;
          }
          
          if (resultado % 1 == 0) {
            numero = resultado.toInt().toString();
          } else {
            numero = resultado.toString();
          }
          operacao = '';
        });
        break;

      case 'AC':
        setState(() {
          numero = '0';
          primeiroNumero = 0.0;
          operacao = '';
        });
        break;

      case 'C':
        setState(() {
          if (numero.length > 1) {
            numero = numero.substring(0, numero.length - 1);
          } else {
            numero = '0';
          }
        });
        break;

      case '+/-':
        setState(() {
          double? numeroDouble = double.tryParse(numero);
          if (numeroDouble != null) {
            numeroDouble = numeroDouble * -1;
            numero = numeroDouble % 1 == 0 ? numeroDouble.toInt().toString() : numeroDouble.toString();
          }
        });
        break;

      case '%':
        setState(() {
          double? numeroDouble = double.tryParse(numero);
          if (numeroDouble != null) {
            numeroDouble = numeroDouble / 100;
            numero = numeroDouble.toString();
          }
        });
        break;
    }
  }

  Widget criarBotao({required String tecla, Color? corFundo, double largura = 72, bool sublinhado = false}) {
    return InkWell(
      onTap: () => calcular(tecla),
      borderRadius: BorderRadius.circular(36),
      splashColor: verdeClaro.withOpacity(0.3),
      child: Ink(
        height: 72,
        width: largura,
        decoration: BoxDecoration(
          color: corFundo ?? superficieEscura,
          borderRadius: BorderRadius.circular(24), 
          boxShadow: [
            BoxShadow(
              color: Colors.black.withOpacity(0.15),
              blurRadius: 6,
              offset: const Offset(0, 3),
            )
          ],
        ),
        child: Center(
          child: Text(
            tecla,
            style: TextStyle(
              fontSize: 24, 
              fontWeight: FontWeight.bold, 
              color: Colors.white,
              decoration: sublinhado ? TextDecoration.underline : TextDecoration.none,
              decorationColor: Colors.white,
              decorationThickness: 2,
            ),
          ),
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      theme: ThemeData.dark(),
      home: KeyboardListener(
        focusNode: FocusNode()..requestFocus(), 
        onKeyEvent: tratarTecladoFisico,
        child: Scaffold(
          backgroundColor: const Color(0xFF0F1211), 
          appBar: AppBar(
            elevation: 0,
            backgroundColor: Colors.transparent,
            title: const Text(
              'CALCULADORA MANY',
              style: TextStyle(fontWeight: FontWeight.w800, color: Colors.white, letterSpacing: 2.0, fontSize: 20),
            ),
            centerTitle: true,
          ),
          body: Stack(
            children: [
              
              Positioned.fill(
                child: Container(
                  decoration: BoxDecoration(
                    gradient: RadialGradient(
                      center: Alignment.center,
                      radius: 1.2,
                      colors: [
                        verdePalmeiras.withOpacity(0.15),
                        const Color(0xFF0F1211),
                      ],
                    ),
                  ),
                  child: Center(
                    child: Opacity(
                      opacity: 0.04,
                      child: Icon(
                        Icons.sports_soccer, 
                        size: 380,
                        color: verdeClaro,
                      ),
                    ),
                  ),
                ),
              ),

              // Conteúdo Principal
              Padding(
                padding: const EdgeInsets.all(20.0),
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.end,
                  children: [
                    // Visor Moderno 
                    Expanded(
                      child: Container(
                        alignment: Alignment.bottomRight,
                        padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 24),
                        child: SingleChildScrollView(
                          reverse: true,
                          scrollDirection: Axis.horizontal,
                          child: Text(
                            numero,
                            style: const TextStyle(fontSize: 70, color: Colors.white, fontWeight: FontWeight.w200),
                          ),
                        ),
                      ),
                    ),
                    const SizedBox(height: 16),
                    
                    // Teclado Virtual Organizado
                    Column(
                      children: [
                        Row(mainAxisAlignment: MainAxisAlignment.spaceEvenly, children: [
                          criarBotao(tecla: 'AC', corFundo: const Color(0xFF2D3532)),
                          criarBotao(tecla: '+/-', corFundo: const Color(0xFF2D3532)),
                          criarBotao(tecla: '%', corFundo: const Color(0xFF2D3532)),
                          criarBotao(tecla: 'C', corFundo: Colors.red[900]?.withOpacity(0.8)),
                        ]),
                        const SizedBox(height: 14),
                        Row(mainAxisAlignment: MainAxisAlignment.spaceEvenly, children: [
                          criarBotao(tecla: '7'), criarBotao(tecla: '8'), criarBotao(tecla: '9'),
                          criarBotao(tecla: '/', corFundo: verdePalmeiras),
                        ]),
                        const SizedBox(height: 14),
                        Row(mainAxisAlignment: MainAxisAlignment.spaceEvenly, children: [
                          criarBotao(tecla: '4'), criarBotao(tecla: '5'), criarBotao(tecla: '6'),
                          criarBotao(tecla: '*', corFundo: verdePalmeiras),
                        ]),
                        const SizedBox(height: 14),
                        Row(mainAxisAlignment: MainAxisAlignment.spaceEvenly, children: [
                          criarBotao(tecla: '1'), criarBotao(tecla: '2'), criarBotao(tecla: '3'),
                          criarBotao(tecla: '-', corFundo: verdePalmeiras),
                        ]),
                        const SizedBox(height: 14),
                        Row(mainAxisAlignment: MainAxisAlignment.spaceEvenly, children: [
                          criarBotao(tecla: '0'),
                          criarBotao(tecla: '.'),
                          criarBotao(tecla: '=', corFundo: verdeClaro),
                          criarBotao(tecla: '+', corFundo: verdePalmeiras),
                        ]),
                        const SizedBox(height: 16),
                      ],
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}