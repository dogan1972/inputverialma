import 'package:flutter/material.dart';
import 'package:date_format/date_format.dart';

class TarihSaatOrnek extends StatefulWidget {
  const TarihSaatOrnek({super.key});

  @override
  State<TarihSaatOrnek> createState() => _TarihSaatOrnekState();
}

class _TarihSaatOrnekState extends State<TarihSaatOrnek> {
  DateTime kullaniciTarihSecimi = DateTime(2025, 1, 1);
  String yeniYilText = "2026";
  var yeniAyText = "06";
  var yeniGunText = "05";
  DateTime suan = DateTime.now();
  DateTime get ucayonce => DateTime(suan.year, suan.month - 3);
  DateTime get onbesgunsonra => DateTime(suan.year, suan.month, suan.day + 15);
  TimeOfDay suAnkiSaat = TimeOfDay.now();
  TimeOfDay kullaniciSecimiSaat = TimeOfDay.now();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text("Tarih Saat Picker")),
      body: SingleChildScrollView(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.start,
          children: [
            Padding(
              padding: const EdgeInsets.all(8.0),
              child: ElevatedButton(
                onPressed: () {
                  showDatePicker(
                    initialDate: suan,
                    context: context,
                    firstDate: ucayonce,
                    lastDate: onbesgunsonra,
                  ).then((secilenTarih) {
                    setState(() {
                      kullaniciTarihSecimi = secilenTarih!;
                    });
                  });
                },
                child: Text("Tarih seç"),
              ),
            ),

            Container(
              alignment: Alignment.center,
              width: 200,
              height: 50,
              color: Colors.amber,
              child: Text(kullaniciTarihSecimi.toString()),
            ),
            Container(
              alignment: Alignment.center,
              width: 200,
              height: 50,
              color: Colors.amber,
              child: Text(kullaniciTarihSecimi.toIso8601String()),
            ),
            Container(
              alignment: Alignment.center,
              width: 200,
              height: 50,
              color: Colors.amber,
              child: Text(
                kullaniciTarihSecimi.millisecondsSinceEpoch.toString(),
              ),
            ),
            Container(
              alignment: Alignment.center,
              width: 200,
              height: 50,
              color: Colors.amber,
              child: Text(kullaniciTarihSecimi.toUtc().toString()),
            ),
            Container(
              alignment: Alignment.center,
              width: 200,
              height: 50,
              color: Colors.amber,
              child: Text(
                kullaniciTarihSecimi
                    .add(Duration(days: 365, hours: 6))
                    .toString(),
              ),
            ),

            Container(
              alignment: Alignment.center,
              width: 200,
              height: 50,
              color: Colors.amber,
              child: Text(
                DateTime(
                  int.parse(yeniYilText),
                  int.parse(yeniAyText),
                  int.parse(yeniGunText),
                ).toString(),
              ),
            ),
            Container(
              alignment: Alignment.center,
              width: 200,
              height: 50,
              color: Colors.amber,
              child: Text(
                formatDate(kullaniciTarihSecimi, [dd, '/', mm, '/', yyyy]),
              ),
            ),
            Container(
              alignment: Alignment.center,
              width: 200,
              height: 50,
              color: Colors.amber,
              child: Text(
                formatDate(kullaniciTarihSecimi, [yyyy, '/', mm, '/', dd]),
              ),
            ),
            Container(
              alignment: Alignment.center,
              width: 200,
              height: 50,
              color: Colors.amber,
              child: Text(
                formatDate(kullaniciTarihSecimi, [yyyy, '-', M, '-', d]),
              ),
            ),
            Container(
              alignment: Alignment.center,
              width: 200,
              height: 50,
              color: Colors.amber,
              child: Text(
                formatDate(kullaniciTarihSecimi, [yyyy, '-', mm, '-', dd]),
              ),
            ),
            Container(
              alignment: Alignment.center,
              width: 300,
              height: 50,
              color: Colors.amber,
              child: Text(
                formatDate(DateTime(1989, 02, 1, 15, 40, 10), [
                  dd,
                  "/",
                  mm,
                  "/",
                  yyyy,
                  " ",
                  HH,
                  ':',
                  nn,
                  ':',
                  ss,
                  ' ',
                  Z,
                ]),
              ),
            ),
            Padding(
              padding: const EdgeInsets.all(8.0),
              child: ElevatedButton(
                onPressed: () {
                  showTimePicker(
                    context: context,
                    initialTime: suAnkiSaat,
                  ).then((secilenSaat) {
                    setState(() {
                      kullaniciSecimiSaat = secilenSaat!;
                    });
                    kullaniciSecimiSaat = secilenSaat!;
                  });
                },
                child: Text("Saat seç"),
              ),
            ),
            Text("${kullaniciSecimiSaat.hour} : ${kullaniciSecimiSaat.minute}"),
          ],
        ),
      ),
    );
  }
}
