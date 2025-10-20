import 'package:flutter/material.dart';
import 'drugi_ekran.dart';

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
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.blue),
      ),
      home: const MyHomePage(title: 'Početni ekran'),
    );
  }
}

class MyHomePage extends StatefulWidget {
  const MyHomePage({super.key, required this.title});

  final String title;

  @override
  State<MyHomePage> createState() => _MyHomePageState();
}

enum Spol { musko, zensko, ostalo }

class SpolRadioGroup extends StatefulWidget {
  const SpolRadioGroup({super.key});

  @override
  State<SpolRadioGroup> createState() => SpolRadioGroupState();
}

class SpolRadioGroupState extends State<SpolRadioGroup> {
  static Spol? _spol = Spol.zensko;


  @override
  Widget build(BuildContext context) {
    return RadioGroup<Spol>(
      groupValue: _spol,
      onChanged: (Spol? value) {
        setState(() {
          _spol = value;
        });
      },
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: <Widget>[
          const ListTile(
            title: Text('Žensko'),
            leading: Radio<Spol>(value: Spol.zensko),
          ),
          const ListTile(
            title: Text('Muško'),
            leading: Radio<Spol>(value: Spol.musko),
          ),
          const ListTile(
            title: Text('Ostalo'),
            leading: Radio<Spol>(value: Spol.ostalo),
          ),
        ],
      ),
    );
  }

    String _getSpolText() {
  switch (_spol) {
    case Spol.zensko:
      return 'zensko';
    case Spol.musko:
      return 'musko';
    case Spol.ostalo:
      return 'ostalo';
    default:
      return 'ostalo';
  }
}

}


class _MyHomePageState extends State<MyHomePage> with WidgetsBindingObserver {
  final TextEditingController _controller = TextEditingController();

  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addObserver(this);

    print('LIFECYCLE LOG: initState() pozvan. Widget je inicijaliziran.');
  }

  @override
  void dispose() {
    WidgetsBinding.instance.removeObserver(this);
    _controller.dispose();

    print('LIFECYCLE LOG: dispose() pozvan. Resursi su oslobođeni.');
    super.dispose();
  }

  @override
  void didChangeAppLifecycleState(AppLifecycleState state) {
    super.didChangeAppLifecycleState(state);

    switch (state) {
      case AppLifecycleState.resumed:
        print(
          'LIFECYCLE LOG: didChangeAppLifecycleState: Aplikacija se vratila u prvi plan (resumed).',
        );
        break;
      case AppLifecycleState.paused:
        print(
          'LIFECYCLE LOG: didChangeAppLifecycleState: Aplikacija je u pozadini (paused/onPause).',
        );
        break;
      case AppLifecycleState.inactive:
        print(
          'LIFECYCLE LOG: didChangeAppLifecycleState: Aplikacija ne prima korisnički unos (inactive).',
        );
        break;
      case AppLifecycleState.detached:
        print(
          'LIFECYCLE LOG: didChangeAppLifecycleState: Applikacija je uklonjena iz memorije.',
        );
        break;
      case AppLifecycleState.hidden:
        print(
          'LIFECYCLE LOG: didChangeAppLifecycleState: Aplikacija je skrivena.',
        );
        break;
    }
  }

  void _gumbPristisnut() {
    String tekst = _controller.text;
    var spol=SpolRadioGroupState()._getSpolText();
    Navigator.push(
      context,
      MaterialPageRoute(
        builder: (context) => DrugiEkran(korisnickiUnos: tekst,spol:spol),
      ),
    );
  }

  

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Theme.of(context).colorScheme.inversePrimary,
        title: Text(widget.title),
      ),
      body: Column(
        children: [
          TextField(
            controller: _controller,
            decoration: InputDecoration(
              border: OutlineInputBorder(),
              hintText: 'Unesite ime',
            ),
          ),
          SpolRadioGroup(),
          TextButton(
            style: ButtonStyle(
              foregroundColor: WidgetStateProperty.all<Color>(Colors.white),
              backgroundColor: WidgetStateProperty.all<Color>(Colors.purple),
            ),
            onPressed: _gumbPristisnut,
            child: Text('Idući ekran'),
          ),
        ],
      ),
    );
  }
}
