import 'package:flutter/material.dart';

String hintSehir = "Şehir Seçiniz";
String hintSehir2 = "Şehir Seçiniz";

class RadioListTileGroupButton extends StatelessWidget {
  const RadioListTileGroupButton({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      home: RadyoListTileButtonOrnek(),
    );
  }
}

enum Mevsimler { sonbahar, kis, ilkbahar, yaz }

class RadyoListTileButtonOrnek extends StatefulWidget {
  const RadyoListTileButtonOrnek({super.key});

  @override
  State<RadyoListTileButtonOrnek> createState() =>
      _RadyoListTileButtonOrnekState();
}

class _RadyoListTileButtonOrnekState extends State<RadyoListTileButtonOrnek> {
  String tercihSehir = hintSehir;
  double sliderDeger = 0.0;
  bool switchState = false;
  Mevsimler? mevsimOgesi = Mevsimler.sonbahar;
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text("Radyo Buton Kullanımı")),
      body: RadioGroup<Mevsimler>(
        groupValue: mevsimOgesi,
        onChanged: (Mevsimler? secilen) {
          setState(() {
            mevsimOgesi = secilen;
          });
        },
        child: Column(
          children: <Widget>[
            RadioListTile<Mevsimler>(
              value: Mevsimler.sonbahar,
              title: Text("SONBAHAR"),
              subtitle: Text("Yılın ilk mevsimi"),
              secondary: Icon(Icons.cloud_queue_outlined),
            ),
            RadioListTile<Mevsimler>(
              value: Mevsimler.kis,
              title: Text("KIŞ"),
              subtitle: Text("Yılın ikinci mevsimi"),
              secondary: Icon(Icons.cloud_off),
            ),
            RadioListTile<Mevsimler>(
              value: Mevsimler.ilkbahar,
              title: Text("İLKBAHAR"),
              subtitle: Text("Yılın üçüncü mevsimi"),
              secondary: Icon(Icons.sunny_snowing),
            ),
            RadioListTile<Mevsimler>(
              value: Mevsimler.yaz,
              title: Text("YAZ"),
              subtitle: Text("Yılın dördüncü mevsimi"),
              secondary: Icon(Icons.sunny),
            ),
            SwitchListTile(
              value: switchState,
              onChanged: (deger) {
                setState(() {
                  switchState = deger;
                });
              },
              secondary: Icon(Icons.arrow_circle_right, size: 33),
            ),
            Text(
              switchState == true
                  ? "Anlaşma metni onaylandı."
                  : "Anlaşma metni onaylanmadı.",
            ),
            Slider(
              value: sliderDeger,
              onChanged: (yeniDeger) {
                setState(() {
                  sliderDeger = yeniDeger;
                });
              },
              min: 0,
              max: 100000,
              divisions: 20,
              label: sliderDeger.toString(),
            ),
            Text(sliderDeger.toString()),
            DropdownButton<String>(
              items: [
                DropdownMenuItem<String>(
                  value: "Şehir Seçiniz",
                  child: Text("Şehir Seçiniz"),
                ),
                DropdownMenuItem<String>(
                  value: "Şanlıurfa",
                  child: Text("Şanlıurfa"),
                ),
                DropdownMenuItem<String>(
                  value: ("Diyarbakır"),
                  child: Text("Diyarbakır"),
                ),
                DropdownMenuItem<String>(
                  value: "Mardin",
                  child: Text("Mardin"),
                ),
              ],
              onChanged: (tercih) {
                setState(() {
                  tercihSehir = tercih.toString();
                  hintSehir = tercih.toString();
                });
              },
              hint: Text(hintSehir),
            ),
            Text(tercihSehir, style: TextStyle(fontSize: 44)),
            AcilirListeKullanimi(),
          ],
        ),
      ),
    );
  }
}

class AcilirListeKullanimi extends StatefulWidget {
  const AcilirListeKullanimi({super.key});

  @override
  State<AcilirListeKullanimi> createState() => _AcilirListeKullanimiState();
}

class _AcilirListeKullanimiState extends State<AcilirListeKullanimi> {
  List<String> sehirler = [
    "Şehir Seçiniz",
    "BATMAN",
    "VAN",
    "BINGOL",
    "SIVEREK",
    "CERMIK",
  ];
  String secilenSehir = "Şehir Seçiniz";
  String uyari = "şehir seçmediniz.";
  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Center(
          child: DropdownButton<String>(
            items: sehirler.map((oankisehir) {
              return DropdownMenuItem<String>(
                value: oankisehir,
                child: Text(oankisehir),
              );
            }).toList(),
            onChanged: (s) {
              setState(() {
                secilenSehir = s.toString();
                hintSehir2 = s.toString();
                if (secilenSehir == "Şehir Seçiniz") {
                  uyari = "henüz şehir seçmediniz.";
                } else {
                  uyari = "";
                }
              });
            },
            hint: Text(hintSehir2),
          ),
        ),
        Text(secilenSehir, style: TextStyle(fontSize: 44)),
        Text(
          "$uyari seçtiğiniz şehir: $secilenSehir",
          style: TextStyle(fontSize: 44),
        ),
      ],
    );
  }
}
