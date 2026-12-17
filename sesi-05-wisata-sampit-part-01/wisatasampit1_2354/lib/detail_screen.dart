import 'package:flutter/material.dart';

const informationTextStyle = TextStyle(fontFamily: 'Oxygen');

class DetailScreen extends StatelessWidget {
  const DetailScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: SingleChildScrollView(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: <Widget>[
            Image.asset('images/museum_kayu.jpg'),
            Container(
              margin: const EdgeInsets.only(top: 16.0),
              child: const Text(
                'Museum Kayu Sampit',
                textAlign: TextAlign.center,
                style: TextStyle(
                  fontSize: 30.0,
                  fontFamily: 'Staatliches',
                  fontWeight: FontWeight.bold,
                ),
              ),
            ),
            Container(
              margin: const EdgeInsets.symmetric(vertical: 16.0),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                children: const <Widget>[
                  Column(
                    children: <Widget>[
                      Icon(Icons.calendar_today),
                      SizedBox(height: 8.0),
                      Text(
                        'Open Everyday', 
                        style: informationTextStyle,
                        )
                    ],
                  ),
                  Column(
                    children: <Widget>[
                      Icon(Icons.access_time),
                      SizedBox(height: 8.0),
                      Text(
                        '09:00 - 20:00', 
                      style: informationTextStyle,
                      )
                    ],
                  ),
                  Column(
                    children: <Widget>[
                      Icon(Icons.attach_money),
                      SizedBox(height: 8.0),
                      Text(
                        'RP 25.000', 
                        style: informationTextStyle,
                        )
                    ],
                  ),
                ],
              ),
            ),
            Container(
              padding: const EdgeInsets.all(16.0),
              child: const Text(
                'Museum Negeri Kayu Sampit merupakan museum yang didirikan untuk mengumpulkan informasi tentang sumber daya Kabupaten Kotawaringin Timur dan berbagai hasil peninggalan sejarah. Museum Negeri Kayu Sampit dibangun pada tahun 2003 dan diresmikan pada tanggal 6 Oktober 2004 oleh Bupati Kotawaringin Timur, Wahyudi K. Anwar. Nama museum diambil dari salah satu jenis sumber daya alam yang pernah berjaya di Kalimantan Tengah.',
                textAlign: TextAlign.center,
                style: TextStyle(fontSize: 16.0),
              ),
            ),
            SizedBox(
              height: 150,
            child: ListView(
              scrollDirection: Axis.horizontal,
              children: <Widget>[
                Padding(
                  padding: const EdgeInsets.all(4.0),
                  child:Image.network('https://cdn.antaranews.com/cache/800x533/2022/10/05/IMG_20221005_083235_copy_800x533.jpg '), 
                  ),
                  Padding(
                  padding: const EdgeInsets.all(4.0),
                  child:Image.network('https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcR4qJbmajjW-Ve1abc6ogWlttWg04A_9IWYMw&s '),
                  ),
                  Padding(
                  padding: const EdgeInsets.all(4.0),
                  child:Image.network('https://assets.promediateknologi.id/crop/0x0:0x0/750x500/photo/kaltengpos/2025/05/IMG_20250530_091804.jpg '),
                  ),
            ],
            )
            )
          ],
        ),
      ),
      ),
    );
  }
}