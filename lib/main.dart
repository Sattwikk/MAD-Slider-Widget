import 'package:flutter/material.dart';

void main() => runApp(const MyApp());

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Stateful Widget',
      theme: ThemeData(primarySwatch: Colors.blue),
      home: const CounterWidget(),
    );
  }
}

class CounterWidget extends StatefulWidget {
  const CounterWidget({super.key});

  @override
  State<CounterWidget> createState() => _CounterWidgetState();
}

class _CounterWidgetState extends State<CounterWidget> {
  int _counter = 0;
  int _incrementValue = 1;
  final int _maxLimit = 100;

  final TextEditingController _controller = TextEditingController();
  List<int> _history = [];

  // Color logic inside Text style
  Color get counterColor {
    if (_counter == 0) return Colors.red;
    if (_counter > 50) return Colors.green;
    return Colors.black;
  }

  void _increment() {
    setState(() {
      _history.add(_counter);

      if (_counter + _incrementValue <= _maxLimit) {
        _counter += _incrementValue;
      } else {
        _counter = _maxLimit;
        _showMessage("Maximum limit reached!");
      }
    });
  }

  void _decrement() {
    setState(() {
      _history.add(_counter);

      _counter -= _incrementValue;
      if (_counter < 0) _counter = 0;
    });
  }

  void _reset() {
    setState(() {
      _history.add(_counter);
      _counter = 0;
    });
  }

  void _undo() {
    if (_history.isNotEmpty) {
      setState(() {
        _counter = _history.removeLast();
      });
    } else {
      _showMessage("Nothing to undo");
    }
  }

  void _updateIncrementValue(String value) {
    int? newValue = int.tryParse(value);
    if (newValue != null && newValue > 0) {
      _incrementValue = newValue;
    } else {
      _showMessage("Enter a valid number");
    }
  }

  void _showMessage(String msg) {
    ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text(msg)));
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Stateful Widget')),
      body: Padding(
        padding: const EdgeInsets.all(20),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            // Counter Display
            Text(
              '$_counter',
              style: TextStyle(fontSize: 50, color: counterColor),
            ),

            const SizedBox(height: 20),

            // Slider
            Slider(
              min: 0,
              max: _maxLimit.toDouble(),
              value: _counter.toDouble(),
              onChanged: (double value) {
                setState(() {
                  _history.add(_counter);
                  _counter = value.toInt();
                });
              },
            ),

            const SizedBox(height: 20),

            // Custom Increment Input
            TextField(
              controller: _controller,
              keyboardType: TextInputType.number,
              decoration: const InputDecoration(
                labelText: "Custom Increment Value",
                border: OutlineInputBorder(),
              ),
              onSubmitted: _updateIncrementValue,
            ),

            const SizedBox(height: 20),

            // Buttons
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceEvenly,
              children: [
                ElevatedButton(
                  onPressed: _increment,
                  child: const Text("Increment"),
                ),
                ElevatedButton(
                  onPressed: _decrement,
                  child: const Text("Decrement"),
                ),
                ElevatedButton(onPressed: _reset, child: const Text("Reset")),
                ElevatedButton(onPressed: _undo, child: const Text("Undo")),
              ],
            ),

            const SizedBox(height: 20),

            // History Title
            const Text(
              "Counter History",
              style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
            ),

            // History List
            SizedBox(
              height: 120,
              child: ListView.builder(
                itemCount: _history.length,
                itemBuilder: (context, index) {
                  return ListTile(title: Text(_history[index].toString()));
                },
              ),
            ),
          ],
        ),
      ),
    );
  }
}
