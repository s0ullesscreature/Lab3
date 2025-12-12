import 'package:flutter/material.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Калькулятор квадратов суммы',
      home: FirstScreen(),
    );
  }
}

class FirstScreen extends StatefulWidget {
  @override
  State<FirstScreen> createState() => _FirstScreenState();
}

class _FirstScreenState extends State<FirstScreen> {
  final _formKey = GlobalKey<FormState>();
  final _aController = TextEditingController();
  final _bController = TextEditingController();
  bool _agreement = false;
  bool _showAgreementError = false;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Шмачкова Елена'), 
      ),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Form(
          key: _formKey,
          child: Column(
            children: [
              const Text('Введите число a:', 
                style: TextStyle(fontSize: 16)),
              TextFormField(
                controller: _aController,
                keyboardType: TextInputType.number,
                validator: (value) {
                  if (value!.isEmpty) return 'Введите число A';
                  return null;
                },
              ),
              const SizedBox(height: 20),
              const Text('Введите число b:', 
                style: TextStyle(fontSize: 16)),
              TextFormField(
                controller: _bController,
                keyboardType: TextInputType.number,
                validator: (value) {
                  if (value!.isEmpty) return 'Введите число B';
                  return null;
                },
              ),
              const SizedBox(height: 20),
              CheckboxListTile(
                title: const Text('Я ознакомлен(a) c документом "Согласие на обработку персональных данных" и даю согласие на обработку моих персональных данных в соответствии с требованиями "Федерального закона "О персональных данных""'),
                value: _agreement,
                onChanged: (value) {
                  setState(() {
                    _agreement = value!;
                    _showAgreementError = false; 
                  });
                },
              ),
              if (_showAgreementError)
                Padding(
                  padding: const EdgeInsets.only(left: 16.0, top: 8.0),
                  child: Text('Необходимо обязательно поставить галочку',
                    style: TextStyle(color: Colors.red, fontSize: 14,),
                  ),
                ),
              
              const SizedBox(height: 20),
              ElevatedButton(
                onPressed: () {
                  if (_formKey.currentState!.validate()) {
                    if (_agreement) {
                      Navigator.push(
                        context,
                        MaterialPageRoute(
                          builder: (context) => SecondScreen(
                            a: double.parse(_aController.text),
                            b: double.parse(_bController.text),
                          ),
                        ),
                      );
                    } else {
                      setState(() {
                        _showAgreementError = true;
                      });
                    }
                  }
                },
                child: const Text('Рассчитать'),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class SecondScreen extends StatelessWidget {
  final double a;
  final double b;

  const SecondScreen({super.key, required this.a, required this.b});

  @override
  Widget build(BuildContext context) {
    final sum = a + b;
    final squareSum = sum * sum;
    
    return Scaffold(
      appBar: AppBar(
        title: const Text('Результат'),
      ),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Text('a = $a', style: const TextStyle(fontSize: 24)),
            Text('b = $b', style: const TextStyle(fontSize: 24)),
            const SizedBox(height: 20),
            Text('($a + $b)² = ${squareSum.toStringAsFixed(2)}', 
                style: const TextStyle(fontSize: 24, fontWeight: FontWeight.bold)),
            const SizedBox(height: 40),
            ElevatedButton(
              onPressed: () {
                Navigator.pop(context);
              },
              child: const Text('Назад'),
            ),
          ],
        ),
      ),
    );
  }
}