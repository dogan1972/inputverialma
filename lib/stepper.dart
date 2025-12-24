import 'package:flutter/material.dart';

class StepperOrnek extends StatefulWidget {
  const StepperOrnek({super.key});

  @override
  State<StepperOrnek> createState() => _StepperOrnekState();
}

class _StepperOrnekState extends State<StepperOrnek> {
  var key0 = GlobalKey<FormFieldState>();
  var key1 = GlobalKey<FormFieldState>();
  var key2 = GlobalKey<FormFieldState>();
  bool hata = false;
  int aktifStep = 0;
  String isim = "isim", kullaniciadi = "kullaniciadi", parola = "parola";
  late List<Step> tumstepler;
  @override
  initState() {
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    tumstepler = _tumStepler();

    return Scaffold(
      appBar: AppBar(title: Text("Adım adım veri alma-Stepper Kullanımı")),
      body: SingleChildScrollView(
        child: Column(
          children: [
            Stepper(
              controlsBuilder: (context, details) {
                return Row(
                  children: <Widget>[
                    ElevatedButton(
                      style: ButtonStyle(
                        textStyle: WidgetStatePropertyAll(
                          TextStyle(fontStyle: FontStyle.italic, fontSize: 15),
                        ),
                        backgroundColor: WidgetStatePropertyAll(
                          const Color.fromARGB(255, 147, 247, 17),
                        ),
                      ),
                      onPressed: details.onStepContinue,
                      child: const Text('DEVAM'),
                    ),
                    ElevatedButton(
                      style: ButtonStyle(
                        textStyle: WidgetStatePropertyAll(
                          TextStyle(fontStyle: FontStyle.normal, fontSize: 15),
                        ),
                        backgroundColor: WidgetStatePropertyAll(
                          const Color.fromARGB(255, 251, 255, 35),
                        ),
                      ),
                      onPressed: details.onStepCancel,
                      child: const Text('GERİ DÖN'),
                    ),
                    ElevatedButton(
                      style: ButtonStyle(
                        textStyle: WidgetStatePropertyAll(
                          TextStyle(fontStyle: FontStyle.normal, fontSize: 15),
                        ),
                        backgroundColor: WidgetStatePropertyAll(
                          const Color.fromARGB(255, 250, 101, 101),
                        ),
                      ),
                      onPressed: basaDonButonuKontrol,
                      child: const Text('BAŞA DÖN'),
                    ),
                  ],
                );
              },
              onStepContinue: () {
                setState(() {
                  ileriButonuKontrol();
                });
              },
              onStepCancel: () {
                setState(() {
                  if (aktifStep > 0) {
                    aktifStep--;
                  } else {
                    aktifStep = 0;
                  }
                });
              },
              /* onStepTapped: (tiklanilanstep) {
                setState(() {
                  aktifStep = tiklanilanstep;
                });
              }, */
              currentStep: aktifStep,
              type: StepperType.vertical,
              steps: tumstepler,
            ),
            Container(
              alignment: Alignment.center,
              height: 100,
              width: 250,
              color: const Color.fromARGB(255, 149, 243, 250),
              child: Text(
                isim,
                style: TextStyle(color: const Color.fromARGB(255, 10, 9, 5)),
              ),
            ),
            Container(
              alignment: Alignment.center,
              height: 100,
              width: 250,
              color: const Color.fromARGB(255, 247, 149, 247),
              child: Text(kullaniciadi),
            ),
            Container(
              alignment: Alignment.center,
              height: 100,
              width: 250,
              color: const Color.fromARGB(255, 248, 140, 113),
              child: Text(parola),
            ),
          ],
        ),
      ),
    );
  }

  List<Step> _tumStepler() {
    List<Step> stepler = [
      Step(
        title: Text("Kullanıcı adını giriniz"),
        subtitle: Text("Lütfen Türkçe karakter kullanmayınız."),
        state: stateAyarla(0),
        isActive: true,
        content: TextFormField(
          key: key0,
          decoration: InputDecoration(
            labelText: "Kullanici Adı Label",
            hintText: "asim.kiwros",
            border: OutlineInputBorder(),
          ),
          validator: (girilendeger) {
            if (girilendeger!.length < 6) {
              return "Hata 404: en az 6 karakter olmalı";
            }
            isim = girilendeger;
            return null;
          },
          onSaved: (girilendeger) {
            setState(() {
              isim = girilendeger.toString();
            });
          },
        ),
      ),
      Step(
        title: Text("E-posta giriniz"),
        subtitle: Text("E-posta adresinizi örnekteki gibi giriniz."),
        state: stateAyarla(1),
        isActive: true,
        content: TextFormField(
          key: key1,
          decoration: InputDecoration(
            labelText: "Mail Label",
            hintText: "asim@asimo.com.tr",
            border: OutlineInputBorder(),
          ),
          validator: (girilendeger) {
            if (girilendeger!.length < 6 || !girilendeger.contains("@")) {
              return "Hata 404: @ içermeli";
            }
            kullaniciadi = girilendeger;
            return null;
          },
          onSaved: (girilendeger) {
            setState(() {
              kullaniciadi = girilendeger.toString();
            });
          },
        ),
      ),
      Step(
        title: Text("Parolanızı giriniz"),
        subtitle: Text("Parolanız en az 6 karakter olmalıdır."),
        state: stateAyarla(2),
        isActive: true,
        content: TextFormField(
          key: key2,
          decoration: InputDecoration(
            labelText: "Parola Label",
            hintText: "asd123",
            border: OutlineInputBorder(),
          ),
          validator: (girilendeger) {
            if (girilendeger!.length < 6) {
              return "Hata 404: EN AZ 6 BASAMAK OLMALI";
            }
            parola = girilendeger;
            return null;
          },
          onSaved: (girilendeger) {
            setState(() {
              parola = girilendeger.toString();
            });
          },
        ),
      ),
    ];
    return stepler;
  }

  StepState stateAyarla(int oankiStep) {
    if (aktifStep == oankiStep) {
      if (hata) {
        return StepState.error;
      } else {
        return StepState.editing;
      }
    } else {
      return StepState.complete;
    }
  }

  void ileriButonuKontrol() {
    switch (aktifStep) {
      case 0:
        if (key0.currentState!.validate()) {
          key0.currentState?.save();
          hata = false;
          aktifStep++;
        } else {
          hata = true;
        }
        break;
      case 1:
        if (key1.currentState!.validate()) {
          key0.currentState?.save();
          hata = false;
          aktifStep++;
        } else {
          hata = true;
        }
        break;
      case 2:
        if (key2.currentState!.validate()) {
          key2.currentState?.save();
          hata = false;
          aktifStep = 2;
        } else {
          hata = true;
        }
        break;
    }
  }

  void basaDonButonuKontrol() {
    setState(() {
      if (aktifStep >= 0) {
        aktifStep = 0;
      }
    });
  }
}
