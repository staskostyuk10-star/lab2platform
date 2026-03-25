import 'package:flutter/material.dart';

void main() {
  runApp(MyApp());
}

class MyApp extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      home: Scaffold(
        appBar: AppBar(title: Text('Форма введення даних')),
        body: InputForm(),
      ),
    );
  }
}

class InputForm extends StatefulWidget {
  @override
  _InputFormState createState() => _InputFormState();
}

class _InputFormState extends State<InputForm> {
  final TextEditingController _controller1 = TextEditingController();
  final TextEditingController _controller2 = TextEditingController();
  String _output = '';

  void _calculate(String operation) {
    double? num1 = double.tryParse(_controller1.text);
    double? num2 = double.tryParse(_controller2.text);

    if (num1 == null || num2 == null) {
      setState(() {
        _output = 'Помилка: Введіть коректні числа';
      });
      return;
    }

    double result = 0;
    switch (operation) {
      case '+':
        result = num1 + num2;
        break;
      case '-':
        result = num1 - num2;
        break;
      case '*':
        result = num1 * num2;
        break;
      case '/':
        if (num2 == 0) {
          setState(() {
            _output = 'Помилка: Ділення на нуль!';
          });
          return;
        }
        result = num1 / num2;
        break;
    }

    setState(() {
      _output = 'Результат: $result';
    });
  }

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.all(16.0),
      child: Column(
        children: [
          TextField(
            controller: _controller1,
            keyboardType: TextInputType.number,
            decoration: InputDecoration(labelText: 'Введіть перше число'),
          ),
          SizedBox(height: 10),
          TextField(
            controller: _controller2,
            keyboardType: TextInputType.number,
            decoration: InputDecoration(labelText: 'Введіть друге число'),
          ),
          SizedBox(height: 20),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceEvenly,
            children: [
              ElevatedButton(
                onPressed: () => _calculate('+'),
                child: Text('+'),
              ),
              ElevatedButton(
                onPressed: () => _calculate('-'),
                child: Text('-'),
              ),
              ElevatedButton(
                onPressed: () => _calculate('*'),
                child: Text('*'),
              ),
              ElevatedButton(
                onPressed: () => _calculate('/'),
                child: Text('/'),
              ),
            ],
          ),
          SizedBox(height: 20),
          Text(_output, style: TextStyle(fontSize: 18)),
        ],
      ),
    );
  }
}
