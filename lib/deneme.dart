import 'package:flutter/material.dart';

/// Flutter code sample for [Stepper.controlsBuilder].

void main() => runApp(const ControlsBuilderExampleApp());

class ControlsBuilderExampleApp extends StatelessWidget {
  const ControlsBuilderExampleApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      home: Scaffold(
        appBar: AppBar(title: const Text('Stepper Sample')),
        body: const ControlsBuilderExample(),
      ),
    );
  }
}

class ControlsBuilderExample extends StatefulWidget {
  const ControlsBuilderExample({super.key});

  @override
  State<ControlsBuilderExample> createState() => _ControlsBuilderExampleState();
}

class _ControlsBuilderExampleState extends State<ControlsBuilderExample> {
  @override
  Widget build(BuildContext context) {
    return Stepper(
      controlsBuilder: (BuildContext context, ControlsDetails details) {
        return Row(
          children: <Widget>[
            TextButton(onPressed: details.onStepContinue, child: const Text('NEXT')),
            TextButton(onPressed: details.onStepCancel, child: const Text('CANCEL')),
          ],
        );
      },
      steps: const <Step>[
        Step(title: Text('A'), content: SizedBox(width: 100.0, height: 100.0)),
        Step(title: Text('B'), content: SizedBox(width: 100.0, height: 100.0)),
      ],
    );
  }
}