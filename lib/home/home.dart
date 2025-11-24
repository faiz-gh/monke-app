import 'package:flutter/material.dart';
import 'package:image_picker/image_picker.dart';

class MyHomePage extends StatefulWidget {
  const MyHomePage({super.key});

  @override
  State<MyHomePage> createState() => _MyHomePageState();
}

class _MyHomePageState extends State<MyHomePage> {
  double counter = 0;
  XFile? image;
  List<String> monkeFacts = [];

  void _getCounter() {
    // In a real app, you'd fetch this data from a database or API.
    setState(() {
      counter = 10; // Sample data
    });
  }

  void _getMonkeStats() {
    // In a real app, you'd fetch this data from a database or API.
    setState(() {
      monkeFacts = [
        "Monkeys are primates, just like humans!",
        "There are over 260 different species of monkeys.",
        "Monkeys can be found in the wild on every continent except Australia and Antarctica.",
        "A group of monkeys is called a troop.",
        "Monkeys are highly intelligent animals."
      ];
    });
  }

  void _openCamera() async {
    XFile? file = await ImagePicker().pickImage(source: ImageSource.camera);
    setState(() {
      image = file;
    });
    if (image != null) {
      // ignore: use_build_context_synchronously
      Navigator.pushNamed(
          context,
          '/preview',
          arguments: <String, XFile?>{'photo': image});
    }
  }

  @override
  void initState() {
    super.initState();
    _getCounter();
    _getMonkeStats();
  }

  @override
  Widget build(BuildContext context) {
    var theme = Theme.of(context);

    return Scaffold(
      appBar: AppBar(
        title: Text('Monke'),
        backgroundColor: theme.colorScheme.primaryContainer,
      ),
      body: ListView(
        children: [
          Padding(
            padding: const EdgeInsets.all(16.0),
            child: BigCard(theme: theme, counter: counter),
          ),
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 16.0),
            child: MonkeStats(theme: theme, facts: monkeFacts),
          ),
        ],
      ),
      floatingActionButton: Padding(
          padding: const EdgeInsets.fromLTRB(30, 0, 0, 0),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              FloatingActionButton(
                onPressed: () {
                  Navigator.pushNamed(context, '/bills');
                },
                tooltip: 'Return to Homescreen',
                heroTag: null,
                backgroundColor: Colors.blue,
                child: Icon(Icons.receipt_long_rounded),
              ),
              FloatingActionButton(
                onPressed: () {
                  _openCamera();
                },
                tooltip: 'Save the Photo',
                heroTag: null,
                backgroundColor: Colors.green,
                child: Icon(Icons.camera_alt_rounded),
              )],
          )
      ),
    );
  }
}

class BigCard extends StatelessWidget {
  const BigCard({
    super.key,
    required this.theme,
    required this.counter,
  });

  final ThemeData theme;
  final double counter;

  @override
  Widget build(BuildContext context) {
    return Card(
      elevation: 4.0,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(15.0),
      ),
      child: Padding(
        padding: const EdgeInsets.all(20.0),
        child: Column(
          children: [
            Text(
              'Monke Counter',
              style: theme.textTheme.headlineSmall,
            ),
            SizedBox(height: 10),
            Text(
              '$counter',
              textAlign: TextAlign.center,
              style: theme.textTheme.displayMedium!.copyWith(
                color: theme.colorScheme.primary,
                fontWeight: FontWeight.bold,
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class MonkeStats extends StatelessWidget {
  const MonkeStats({
    super.key,
    required this.theme,
    required this.facts,
  });

  final ThemeData theme;
  final List<String> facts;

  @override
  Widget build(BuildContext context) {
    return Card(
      elevation: 4.0,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(15.0),
      ),
      child: Padding(
        padding: const EdgeInsets.all(20.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              'Monke Facts',
              style: theme.textTheme.headlineSmall,
            ),
            SizedBox(height: 10),
            ...facts.map((fact) => Padding(
              padding: const EdgeInsets.only(bottom: 8.0),
              child: Row(
                children: [
                  Icon(Icons.check_circle_outline, color: theme.colorScheme.secondary),
                  SizedBox(width: 10),
                  Expanded(child: Text(fact)),
                ],
              ),
            )),
          ],
        ),
      ),
    );
  }
}
