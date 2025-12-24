import 'package:flutter/material.dart';
import 'package:email_validator/email_validator.dart';

class TextFormfieldKullanimi extends StatefulWidget {
  const TextFormfieldKullanimi({super.key});

  @override
  State<TextFormfieldKullanimi> createState() => _TextFormfieldKullanimiState();
}

class _TextFormfieldKullanimiState extends State<TextFormfieldKullanimi> {
  String _email = "", _password = "", _username = "";
  final _formKey = GlobalKey<FormState>();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text("Textform Field Kullanımı")),
      body: SingleChildScrollView(
        child: Form(
          key: _formKey,
          autovalidateMode: AutovalidateMode.onUserInteraction,
          child: Padding(
            padding: const EdgeInsets.all(8.0),
            child: Column(
              children: [
                Padding(
                  padding: const EdgeInsets.all(8.0),
                  child: TextFormField(
                    initialValue: "",
                    keyboardType: TextInputType.name,
                    decoration: InputDecoration(
                      border: OutlineInputBorder(gapPadding: 10.0),
                      label: Text("Kullanıcı Adınız"),
                      hintText: "DOĞAN KANLIPIÇAK",
                    ),
                    validator: (deger) {
                      if (deger!.length < 4) {
                        return "Kullanıcı adınız 4 karakterden küçük olamaz.";
                      } else {
                        return null;
                      }
                    },
                    onSaved: (deger) {
                      _username = deger!;
                    },
                  ),
                ),
                Padding(
                  padding: const EdgeInsets.all(8.0),
                  child: TextFormField(
                    onSaved: (deger) {
                      _email = deger!;
                    },
                    initialValue: "",
                    keyboardType: TextInputType.emailAddress,
                    decoration: InputDecoration(
                      border: OutlineInputBorder(gapPadding: 10.0),
                      label: Text("E-Posta Adresiniz"),
                      hintText: "example@example.com",
                    ),
                    validator: (deger) {
                      if (deger!.isEmpty) {
                        return "E-Posta girmek zorunlu";
                      } else if (!EmailValidator.validate(deger)) {
                        return "Geçerli e-posta giriniz.";
                      } else {
                        return null;
                      }
                    },
                  ),
                ),
                Padding(
                  padding: const EdgeInsets.all(8.0),
                  child: TextFormField(
                    onSaved: (deger) {
                      _password = deger!;
                    },
                    initialValue: "",
                    keyboardType: TextInputType.text,
                    decoration: InputDecoration(
                      border: OutlineInputBorder(gapPadding: 10.0),
                      label: Text("Parolanız"),
                      hintText: "a1b2c3d4.",
                    ),
                    validator: (deger) {
                      if (deger!.length < 6) {
                        return "Parolanız en az 6 karakter olmalı";
                      } else {
                        return null;
                      }
                    },
                  ),
                ),
                ElevatedButton(
                  onPressed: () {
                    bool validate = _formKey.currentState!.validate();
                    if (validate) {
                      _formKey.currentState!.save();
                      String result =
                          "Kullanıcı Adı : $_username\nE-Posta : $_email\nŞifreniz : $_password";
                      _formKey.currentState!.reset();
                      ScaffoldMessenger.of(context).showSnackBar(
                        SnackBar(
                          backgroundColor: const Color.fromARGB(
                            255,
                            41,
                            163,
                            16,
                          ),
                          content: Text(result, style: TextStyle(fontSize: 33)),
                        ),
                      );
                    }
                  },
                  child: Text("Onayla"),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
