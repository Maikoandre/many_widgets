import 'package:flutter/material.dart';
import 'package:flutter/scheduler.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Flutter Demo',
      theme: ThemeData(
        useMaterial3: true,
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.deepPurple),
      ),
      home: const MyHomePage(title: 'Flutter Demo Home Page'),
    );
  }
}

class MyHomePage extends StatefulWidget {
  const MyHomePage({super.key, required this.title});

  final String title;

  @override
  State<MyHomePage> createState() => _MyHomePageState();
}

enum SingingCharacter { lafayette, jefferson }

class _MyHomePageState extends State<MyHomePage> {
  // Variáveis de estado movidas para fora do build
  SingingCharacter? _character = SingingCharacter.lafayette;
  int _counter = 0;
  bool _light = true;
  double _currentSliderValue = 20;
  double _currentDiscreteSliderValue = 60;
  bool _year2023 = true;

  void _incrementCounter() {
    setState(() {
      _counter++;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Theme.of(context).colorScheme.inversePrimary,
        title: Text(widget.title),
      ),
      body: SingleChildScrollView( // Adicionado para evitar overflow em telas menores
        child: Center(
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              const SizedBox(height: 20),
              const Text('You have pushed the button this many times:'),
              Text(
                '$_counter',
                style: Theme.of(context).textTheme.headlineMedium,
              ),
              ColoredBox(
                color: Colors.green.withOpacity(0.2),
                child: Material(
                  child: CheckboxListTile(
                    title: const Text('Concorda com os termos?'),
                    value: timeDilation != 1.0,
                    onChanged: (bool? value) {
                      setState(() {
                        timeDilation = value! ? 2.0 : 1.0;
                      });
                    },
                    secondary: const Icon(Icons.hourglass_empty),
                  ),
                ),
              ),
              Switch(
                value: _light,
                activeThumbColor: Colors.red,
                onChanged: (bool value) {
                  setState(() {
                    _light = value;
                  });
                },
              ),
              ListTile(
                title: const Text('Lafayette'),
                leading: Radio<SingingCharacter>(
                  value: SingingCharacter.lafayette,
                  groupValue: _character,
                  onChanged: (SingingCharacter? value) {
                    setState(() {
                      _character = value;
                    });
                  },
                ),
              ),
              Slider(
                value: _currentSliderValue,
                max: 100,
                onChanged: (double value) {
                  setState(() {
                    _currentSliderValue = value;
                  });
                },
              ),
              Slider(
                value: _currentDiscreteSliderValue,
                max: 100,
                divisions: 5,
                label: _currentDiscreteSliderValue.round().toString(),
                onChanged: (double value) {
                  setState(() {
                    _currentDiscreteSliderValue = value;
                  });
                },
              ),
              SwitchListTile(
                value: _year2023,
                title: _year2023
                    ? const Text('Switch to latest M3 style')
                    : const Text('Switch to year2023 M3 style'),
                onChanged: (bool value) {
                  setState(() {
                    _year2023 = value;
                  });
                },
              ),
            ],
          ),
        ),
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: _incrementCounter,
        tooltip: 'Increment',
        child: const Icon(Icons.add),
      ),
    );
  }
}