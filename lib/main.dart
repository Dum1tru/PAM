import 'package:flutter/material.dart';

void main() {
  runApp(const CalculatorTVA());
}

class CalculatorTVA extends StatefulWidget {
  const CalculatorTVA({super.key});

  @override
  State<CalculatorTVA> createState() => _CalculatorTVAState();
}

class _CalculatorTVAState extends State<CalculatorTVA> {
  // Controller pentru campul de input
  final TextEditingController pretController = TextEditingController();

  // Variabile pentru stocarea rezultatului si procentului TVA selectat
  String rezultat = '';
  double tvaProcent = 5.0;

  // Funcție pentru calculul TVA-ului
  void calculeazaTVA() {
    try {
      // Obținem prețu fara TVA din campul de input
      double pretFaraTVA = double.parse(pretController.text);

      // Calculam prețul cu TVA
      // Formula: Pret final = Pret fara TVA × (1 + TVA%/100)
      double pretCuTVA = pretFaraTVA * (1 + tvaProcent / 100);

      // Actualizam textul cu rezultatul
      setState(() {
        rezultat = 'Preț final: ${pretCuTVA.toStringAsFixed(2)} MDL';
      });
    } catch (e) {
      // Tratam cazul in care input-ul nu este un numar valid
      setState(() {
        rezultat = 'Introduceți un preț valid!';
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      home: Scaffold(
        appBar: AppBar(
          title: const Text('Calculator TVA'),
          backgroundColor: Colors.blue,
        ),
        body: Padding(
          padding: const EdgeInsets.all(20.0),
          child: Column(
            children: [
              // camp pentru introducerea prețului fara TVA
              TextField(
                controller: pretController,
                decoration: const InputDecoration(
                  labelText: 'Preț fără TVA',
                  border: OutlineInputBorder(),
                ),
                keyboardType: TextInputType.number,
              ),

              const SizedBox(height: 30),

              // Text explicativ
              const Text(
                'Selectați procentul TVA:',
                style: TextStyle(fontSize: 16),
              ),

              const SizedBox(height: 15),

              // Butoane pentru procentele TVA
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                children: [
                  // Buton 5% TVA
                  ElevatedButton(
                    onPressed: () {
                      tvaProcent = 5.0;
                      calculeazaTVA();
                    },
                    child: const Text('5%'),
                  ),

                  // Buton 8% TVA
                  ElevatedButton(
                    onPressed: () {
                      tvaProcent = 8.0;
                      calculeazaTVA();
                    },
                    child: const Text('8%'),
                  ),

                  // Buton 20% TVA
                  ElevatedButton(
                    onPressed: () {
                      tvaProcent = 20.0;
                      calculeazaTVA();
                    },
                    child: const Text('20%'),
                  ),
                ],
              ),

              const SizedBox(height: 30),

              // Afișare rezultat
              Text(
                rezultat,
                style: const TextStyle(
                  fontSize: 20,
                  fontWeight: FontWeight.bold,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}