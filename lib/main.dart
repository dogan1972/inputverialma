// ignore_for_file: unused_import

import 'package:flutter/material.dart';
import 'package:flutter_inputs/date_time_picker.dart';
import 'package:flutter_inputs/diger_form_elemanlari.dart';
import 'package:flutter_inputs/global_key_kullanimi.dart';
import 'package:flutter_inputs/radio_group_button.dart';
import 'package:flutter_inputs/stepper.dart';
import 'package:flutter_inputs/text_form_field_kullanimi.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'TextFiled İşlemleri',
      theme: ThemeData.light(),
      home: StepperOrnek(),

      //TarihSaatOrnek(),
      //RadioListTileGroupButton(),
      //  RadioListTileGroupButton(),
      //DigerFormElemanlari(),
      //GlobalKeyKullanimi(),
      //TextFormfieldKullanimi(),
      //  const TextFieldIslemleri(title: 'TextFiled İşlemleri'),
    );
  }
}

class TextFieldIslemleri extends StatefulWidget {
  final String title;
  const TextFieldIslemleri({required this.title, super.key});

  @override
  State<TextFieldIslemleri> createState() => _TextFieldIslemleriState();
}

class _TextFieldIslemleriState extends State<TextFieldIslemleri> {
  late TextEditingController _emailController;
  late FocusNode _focusNode;
  int maxLineCount = 1;

  @override
  void initState() {
    super.initState();
    _emailController = TextEditingController(text: "eposta@posta.com.tr");
    _focusNode = FocusNode();
    _focusNode.addListener(() {
      setState(() {
        if (_focusNode.hasFocus) {
          maxLineCount = 3;
        } else {
          maxLineCount = 1;
        }
      });
    });
  }

  @override
  void dispose() {
    _emailController.dispose();
    _focusNode.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text(widget.title)),
      body: Column(
        children: [
          Padding(
            padding: const EdgeInsets.all(16.0),
            child: TextField(
              focusNode: _focusNode,
              controller: _emailController,
              cursorColor: const Color.fromARGB(255, 40, 3, 250),
              keyboardType: TextInputType.number,
              textInputAction: TextInputAction.next,
              maxLength: 20,
              maxLines: maxLineCount,
              autofocus: true,
              onChanged: (String deger) {
                if (deger.length > 3) {}
                setState(() {
                  _emailController.value = TextEditingValue(
                    text: deger,
                    selection: TextSelection.collapsed(offset: deger.length),
                  );
                });
              },

              onSubmitted: (deger) {},
              decoration: InputDecoration(
                icon: Icon(Icons.input_outlined),
                labelText: "Adiniz Soyadiniz",
                hintText: "Adiniz Soyadiniz",
                filled: true,
                fillColor: const Color.fromARGB(255, 188, 248, 250),
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.only(
                    topLeft: Radius.circular(105.0),
                    topRight: Radius.circular(105.0),
                  ),
                ),
              ),
            ),
          ),
          Text(_emailController.text),
          Padding(
            padding: const EdgeInsets.all(16.0),
            child: TextField(
              keyboardType: TextInputType.number,
              textInputAction: TextInputAction.join,
            ),
          ),
        ],
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: () {
          setState(() {});
        },
        child: Icon(Icons.edit),
      ),
    );
  }
}
