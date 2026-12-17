class TourismPlace {
  String name;
  String location;
  String description;
  String openDays;
  String openTime;
  String ticketPrice;
  String imageAsset;
  List<String> imageUrls;

  TourismPlace({
    required this.name,
    required this.location,
    required this.description,
    required this.openDays,
    required this.openTime,
    required this.ticketPrice,
    required this.imageAsset,
    required this.imageUrls,
  });
}

var tourismPlaceList = [
  TourismPlace(
    name: 'Gunung Bromo',
    location: 'Probolinggo, Jawa Timur',
    description:
        'Gunung Bromo adalah ikon utama Jawa Timur yang menawarkan pemandangan matahari terbit laksana negeri di atas awan. Petualangan utamanya meliputi perjalanan jip melintasi lautan pasir berbisik dan pendakian anak tangga untuk melihat langsung kawah aktif yang megah. Terletak di kawasan Taman Nasional Bromo Tengger Semeru.',
    openDays: 'Setiap Hari',
    openTime: '03:00 - 18:00',
    ticketPrice: 'Rp 35.000',
    imageAsset: 'images/bromo.jpeg',
    imageUrls: [
      'images/gunungbromo.jpg',
      'https://static.promediateknologi.id/crop/0x0:0x0/0x0/webp/photo/p2/227/2025/07/10/1106153-3581340982.jpg',
      'https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcSjWs9DTIKZqzrnjTZ0f6eEyWKj7bAjxdpOUQ&s',
    ],
  ),
  TourismPlace(
    name: 'Kawah Ijen',
    location: 'Banyuwangi, Jawa Timur',
    description:
        'Kawah Ijen Menawarkan dua keajaiban sekaligus fenomena langka blue fire (api biru) yang hanya terlihat dini hari, dan danau kawah toska yang menakjubkan. Tempat ini juga menjadi saksi bisu perjuangan para penambang belerang tradisional.',
    openDays: 'Setiap Hari',
    openTime: '00:00 - 12:00',
    ticketPrice: 'Rp 20.000',
    imageAsset: 'images/kawahijen.jpeg',
    imageUrls: [
      'images/kawahijen1.jpeg',
      'https://dynamic-media-cdn.tripadvisor.com/media/photo-o/15/4d/f1/67/mredu-from-java-private.jpg',
      'images/kawahijen2.jpeg',
    ],
  ),
  TourismPlace(
    name: 'Pantai Papuma',
    location: 'Jember, Jawa Timur',
    description:
        'Pantai Papuma Surga pasir putih di Jember ini dikenal dengan ikon "Tanjung Papuma". Pengunjung dapat naik ke atas tanjung untuk menikmati pemandangan laut lepas yang dramatis dan jajaran batu karang raksasa yang kokoh diterjang ombak.',
    openDays: 'Setiap Hari',
    openTime: '06:00 - 18:00',
    ticketPrice: 'Rp 15.000',
    imageAsset: 'images/pantaipapuma2.jpg',
    imageUrls: [
      'images/Pantai_Papuma_Jember.jpg',
      'images/papuma.jpg',
      'images/pantaipapuma1.jpg',
    ],
  ),
  TourismPlace(
    name: 'Air Terjun Tumpak Sewu',
    location: 'Lumajang, Jawa Timur',
    description:
        'Air Terjun Tumpak Sewu Dikenal sebagai "Niagara" Indonesia, Tumpak Sewu adalah air terjun formasi tirai yang berasal dari ratusan mata air. Pengunjung dapat menikmati panorama dari atas, atau menuruni lembah untuk merasakan kemegahan dan cipratan airnya dari dekat.',
    openDays: 'Setiap Hari',
    openTime: '07:00 - 17:00',
    ticketPrice: 'Rp 20.000',
    imageAsset: 'images/tumpaksewu.jpeg',
    imageUrls: [
      'images/Tumpak_Sewu_Waterfall_in_Lumajang.jpg',
      'images/tumpak_sewu.jpg',
    ],
  ),
  TourismPlace(
    name: 'Pantai Balekambang',
    location: 'Malang, Jawa Timur',
    description:
        'Pantai Balekambang Memiliki julukan "Tanah Lot" dari Malang. Daya tarik utamanya adalah Pura Amertha Jati yang berdiri gagah di atas Pulau Ismoyo, yang terhubung ke bibir pantai oleh jembatan panjang. Pemandangan sunset di sini sangat magis.',
    openDays: 'Setiap Hari',
    openTime: '07:00 - 19:00',
    ticketPrice: 'Rp 10.000',
    imageAsset: 'images/pantaibalekkambang.jpg',
    imageUrls: [
      'images/Balekambang_Beach.jpg',
      'images/balekkambang1.jpg',
      'images/balekkambang2.jpg',
    ],
  ),
  TourismPlace(
    name: 'Jatim Park 2',
    location: 'Batu, Jawa Timur',
    description:
        'Jatim Park 2 Destinasi edukasi keluarga kelas dunia. Tempat ini menggabungkan Batu Secret Zoo, sebuah kebun binatang modern dengan koleksi satwa impresif, dan Museum Satwa yang menampilkan diorama hewan-hewan dari berbagai era dalam tata pamer yang spektakuler.',
    openDays: 'Setiap Hari',
    openTime: '08:30 - 16:30',
    ticketPrice: 'Rp 120.000',
    imageAsset: 'images/jatimpark2.jpeg',
    imageUrls: [
      'images/Batu_Secret_Zoo_Jatim_Park_2.jpg',
      'images/jatim-park-2.jpg',
      'images/batusecretzoo.jpg',
    ],
  ),
  TourismPlace(
    name: 'Museum Angkut',
    location: 'Kota Batu, Jawa Timur',
    description:
        'Museum transportasi pertama di Asia yang memadukan hiburan. Pengunjung diajak berkeliling dunia melalui zona-zona tematik (seperti Eropa, Batavia, Hollywood) sambil berfoto dengan ratusan koleksi mobil klasik dan kendaraan unik.',
    openDays: 'Setiap Hari',
    openTime: '12:00 - 20:00',
    ticketPrice: 'Rp 100.000',
    imageAsset: 'images/museumangkut.jpeg',
    imageUrls: [
      'images/Museum_Angkut_Batu.jpg',
      'images/museum-angkut-batu.jpg',
      'images/museumangkut1.jpg',
    ],
  ),
  TourismPlace(
    name: 'Pantai Klayar',
    location: 'Pacitan, Jawa Timur',
    description:
        'Permata di Pacitan ini unik karena memiliki "Seruling Samudra", sebuah celah karang yang mengeluarkan suara dan semburan air saat ombak menghantam. Pantai ini juga dihiasi formasi batu karang ikonik yang salah satunya mirip Sphinx.',
    openDays: 'Setiap Hari',
    openTime: '06:00 - 18:00',
    ticketPrice: 'Rp 10.000',
    imageAsset: 'images/klayar.jpeg',
    imageUrls: [
      'images/Klayar_beach.jpg',
      'images/klayar-pacitan.jpg',
      'images/pantaiklayar.jpg',
    ],
  ),
  TourismPlace(
    name: 'Air Terjun Madakaripura',
    location: 'Probolinggo, Jawa Timur',
    description:
        'Air terjuntertinggi di Pulau Jawa dan tempat mistis yang konon menjadi tempat pertapaan Patih Gajah Mada. Untuk mencapainya, pengunjung harus trekking ringan menyusuri sungai, di bawah tebing-tebing tinggi yang meneteskan air seperti "hujan abadi" sebelum tiba di air terjun utama yang megah.',
    openDays: 'Setiap Hari',
    openTime: '07:00 - 17:00',
    ticketPrice: 'Rp 15.000',
    imageAsset: 'images/madakaripura.jpeg',
    imageUrls: [
      'images/Air_Terjun_Madakaripura.jpg',
      'images/air-terjun-madakaripura.jpg',
      'images/airterjunmadakaripura.jpg',
    ],
  ),
  TourismPlace(
    name: 'Pantai Teluk Asmoro',
    location: 'Malang Selatan, Jawa Timur',
    description:
        'Dijuluki "Raja Ampat" dari Malang, pantai ini memukau berkat gugusan pulau-pulau karang kecil (gili) yang tersebar di teluknya. Air lautnya jernih dengan gradasi toska, sempurna untuk bersantai atau berkemah.',
    openDays: 'Setiap Hari',
    openTime: '07:00 - 18:00',
    ticketPrice: 'Rp 10.000',
    imageAsset: 'images/telukasmoro.jpeg',
    imageUrls: [
      'images/pantai-teluk-asmoro.jpg',
      'images/Teluk_Asmoro_Beach.jpg',
      'images/telukasmara.jpg',
    ],
  ),
  TourismPlace(
    name: 'Candi Penataran',
    location: 'Blitar, Jawa Timur',
    description:
        'Kompleks candi Hindu terbesar dan terpenting di Jawa Timur, peninggalan Kerajaan Majapahit. Arsitekturnya megah dan dinding candinya dipenuhi relief yang menceritakan kisah-kisah epik seperti Ramayana.',
    openDays: 'Setiap Hari',
    openTime: '07:00 - 17:00',
    ticketPrice: 'Rp 5.000',
    imageAsset: 'images/penataran.jpeg',
    imageUrls: [
      'images/Candi_Penataran.jpg',
      'images/candi-penataran.jpg',
    ],
  ),
  TourismPlace(
    name: 'Goa Gong',
    location: 'Pacitan, Jawa Timur',
    description:
        'Goa Gong disebut sebagai salah satu goa terindah di Asia Tenggara. Jelajahi keajaiban bawah tanah ini dan saksikan hutan stalaktit dan stalagmit raksasa yang menakjubkan, dipercantik dengan tata cahaya warna-warni yang dramatis.',
    openDays: 'Setiap Hari',
    openTime: '08:00 - 16:00',
    ticketPrice: 'Rp 20.000',
    imageAsset: 'images/goagong.jpeg',
    imageUrls: [
      'images/Goa_Gong_Pacitan.jpg',
      'images/goa-gong.jpg',
      'images/goagongpacitan.jpg',
    ],
  ),
  TourismPlace(
    name: 'Kebun Teh Wonosari',
    location: 'Malang, Jawa Timur',
    description:
        'Kebun Teh Wonosari Tempat pelarian ideal untuk mencari kesejukan di Lawang, Malang. Nikmati hamparan permadani hijau kebun teh yang menyejukkan mata, pelajari proses pengolahan teh, atau sekadar bersantai menikmati udara segar pegunungan.',
    openDays: 'Setiap Hari',
    openTime: '07:00 - 17:00',
    ticketPrice: 'Rp 15.000',
    imageAsset: 'images/wonosari.jpeg',
    imageUrls: [
      'images/kebun-teh-wonosari.jpg',
      'images/Wonosari_Tea_Plantation.jpg',
      'images/Wonosari_Tea.jpg',
    ],
  ),
  TourismPlace(
    name: 'Taman Safari Prigen',
    location: 'Pasuruan, Jawa Timur',
    description:
        'Taman safari terbesar di Asia Tenggara dengan lebih dari 2000 satwa dari seluruh dunia. Rasakan petualangan safari seru di lereng Gunung Arjuno. Pengunjung dapat berkendara mengelilingi habitat satwa liar dari berbagai benua. Selain itu, taman ini juga dilengkapi berbagai atraksi, pertunjukan satwa, dan wahana permainan.',
    openDays: 'Setiap Hari',
    openTime: '08:30 - 16:30',
    ticketPrice: 'Rp 160.000',
    imageAsset: 'images/prigen.jpeg',
    imageUrls: [
      'images/taman-safari-prigen.jpg',
      'images/Taman_Safari_Indonesia_2_Pasuruan.jpg',
      'images/Taman_Safari_Indonesia_2.jpg',
    ],
  ),
  TourismPlace(
    name: 'Pantai Gondo Mayit',
    location: 'Blitar, Jawa Timur',
    description:
        'Pantai dengan pasir putih dan tebing tinggi yang masih alami, cocok untuk wisata tenang dan menikmati ombak. Jangan tertipu namanya. Tersembunyi di balik bukit, pantai ini adalah surga pasir putih yang sangat halus dan bersih. Ombaknya cenderung tenang, menjadikannya tempat ideal untuk bermain air dan bersantai jauh dari keramaian.',
    openDays: 'Setiap Hari',
    openTime: '06:00 - 18:00',
    ticketPrice: 'Rp 10.000',
    imageAsset: 'images/gondomayit.jpeg',
    imageUrls: [
      'images/pantai-gondo-mayit.jpg',
      'images/pantaigondomayit.jpg',
      'images/pantai-gondo-mayit1.jpg',
    ],
  ),
  TourismPlace(
    name: 'Alun-Alun Batu',
    location: 'Kota Batu, Jawa Timur',
    description:
        'Alun-alun kota paling ikonik di Jawa Timur. Jangan tertipu namanya. Tersembunyi di balik bukit, pantai ini adalah surga pasir putih yang sangat halus dan bersih. Ombaknya cenderung tenang, menjadikannya tempat ideal untuk bermain air dan bersantai jauh dari keramaian.',
    openDays: 'Setiap Hari',
    openTime: '24 Jam',
    ticketPrice: 'Gratis',
    imageAsset: 'images/alunbatu.jpeg',
    imageUrls: [
      'images/alun-alun-batu.jpg',
      'images/alunalunbatu.jpg',
      'images/alun-alun-batu-jatim.jpg',
    ],
  ),
  TourismPlace(
    name: 'Museum House of Sampoerna',
    location: 'Surabaya, Jawa Timur',
    description:
        'Museum bersejarah yang menampilkan perjalanan industri rokok Sampoerna dan arsitektur kolonial yang megah. Berlokasi di bangunan kolonial Belanda yang terawat indah, museum ini menceritakan sejarah dinasti Sampoerna. Pengunjung dapat menyaksikan langsung proses pelintingan kretek manual yang sangat cepat dan mengunjungi galeri seni.',
    openDays: 'Setiap Hari',
    openTime: '09:00 - 18:00',
    ticketPrice: 'Gratis',
    imageAsset: 'images/sampoerna.jpeg',
    imageUrls: [
      'images/House_of_Sampoerna.jpg',
      'images/HouseofSampoerna.jpg',
      'images/House_of_Sampoerna_museum.jpg',
    ],
  ),
  TourismPlace(
    name: 'Wisata Bahari Lamongan',
    location: 'Lamongan, Jawa Timur',
    description:
        'Taman bermain bertema laut dengan berbagai wahana seru dan pemandangan pesisir utara Jawa. Taman rekreasi terpadu di tepi pantai utara. WBL menawarkan puluhan wahana seru, mulai dari roller coaster yang menantang, wahana air, hingga wisata edukasi bahari. Pemandangan laut lepas menjadi nilai tambah unik.',
    openDays: 'Setiap Hari',
    openTime: '08:00 - 17:00',
    ticketPrice: 'Rp 80.000',
    imageAsset: 'images/wbl.jpeg',
    imageUrls: [
      'images/wisata-bahari-lamongan.jpg',
      'images/wisatabaharilamongan.jpg',
      'images/wisata-bahari-lamongan1.jpg',
    ],
  ),
  TourismPlace(
    name: 'Kampung Warna-Warni Jodipan',
    location: 'Malang, Jawa Timur',
    description:
        'Kampung unik dengan rumah-rumah warna-warni di tepi Sungai Brantas yang instagramable dan penuh seni. Hasil transformasi luar biasa dari pemukiman padat di bantaran sungai. Kini, tempat ini menjadi salah satu spot foto terpopuler di Malang, dengan rumah-rumah bercat cerah, mural kreatif, dan Jembatan Kaca ikonik.',
    openDays: 'Setiap Hari',
    openTime: '07:00 - 18:00',
    ticketPrice: 'Rp 5.000',
    imageAsset: 'images/jodipan.jpeg',
    imageUrls: [
      'images/kampung-warna-warni-jodipan.jpg',
      'images/warna-warni-jodipan.jpg',
      'images/jodipanmalang.jpg',
    ],
  ),
  TourismPlace(
    name: 'Pantai Tiga Warna',
    location: 'Malang Selatan, Jawa Timur',
    description:
        'Pantai dengan tiga gradasi warna air laut: biru, hijau, dan putih. Terkenal karena keindahan bawah lautnya. Sesuai namanya, pantai ini memiliki gradasi tiga warna air laut (biru, hijau, dan putih) yang menawan. Berada di kawasan konservasi, tempat ini sangat terjaga dan menjadi lokasi snorkeling favorit (wajib melakukan reservasi).',
    openDays: 'Setiap Hari',
    openTime: '07:00 - 17:00',
    ticketPrice: 'Rp 10.000',
    imageAsset: 'images/tigawarna.jpeg',
    imageUrls: [
      'images/pantai-tiga-warna.jpg',
      'images/pantai3warna.jpg',
      'images/pantai-tiga-warna-malang.jpg',
    ],
  ),
  TourismPlace(
    name: 'Taman Bungkul',
    location: 'Surabaya, Jawa Timur',
    description:
        'Ruang publik favorit warga Surabaya untuk bersantai, kulineran, dan menikmati acara musik malam. Oasis hijau modern di jantung kota Surabaya yang meraih penghargaan internasional. Taman ini menjadi favorit warga untuk bersantai, berolahraga (tersedia skate park), berinternet gratis, dan berburu kuliner malam hari.',
    openDays: 'Setiap Hari',
    openTime: '24 Jam',
    ticketPrice: 'Gratis',
    imageAsset: 'images/bungkul.jpeg',
    imageUrls: [
      'images/Taman_Bungkul_Surabaya.jpg',
      'images/TamanBungkulSurabaya.jpg',
      'images/Taman_Bungkul.jpg',
    ],
  ),
];
