import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:flutter/material.dart';
import 'package:speech_to_text/speech_to_text.dart' as stt;
import 'package:firebase_auth/firebase_auth.dart';
import 'package:get/get.dart';
import 'package:get_storage/get_storage.dart';
import 'package:resepku/app/data/models/resep.dart';

class BerandaController extends GetxController {
  var selectedCategory = 'All'.obs;
  var searchText = ''.obs;
  var favoriteItems = <String>[].obs;
  final box = GetStorage();
  final searchController = TextEditingController();

  final resepList =
      <Resep>[
        Resep(
          id: 'jawa_1',
          kategori: 'Jawa',
          imagePath: 'assets/jawa_1.jpg',
          name: 'Rawon',
          description:
              'Rawon adalah masakan sup daging khas Indonesia khususnya Jawa Timur, yang terkenal dengan kuahnya yang berwarna hitam pekat.',
          ingredients: [
            '500g Daging Sapi',
            '3 lembar Daun Purut Segar',
            '1 batang Serai',
            '1 sdm Air Asam Jawa',
            '1 sdm Penyebab',
            '1 sdm Garam',
            '3 liter Air',
            '5 sdm Minyak Goreng',
          ],
          bumbu: [
            '4 siung Bawang Putih',
            '8 butir Bawang Merah',
            '5 buah Keluak, geprek dan rendam isinya dengan air panas',
            '4 butir Kemiri, sangrai',
            '1 cm Kunyit, bakar',
          ],
          pelengkap: [
            'Tauge',
            'Telur Asin',
            'Sambal Rawit',
            'Jeruk Nipis',
            'Emping',
          ],
          steps: [
            'Rebus daging sapi hingga setengah lunak, potong daging sesuai selera, sisihkan.',
            'Masukan penyedap dan garam ke dalam air rebusan daging.',
            'Tumis bumbu halus, lengkuas, daun jeruk, dan serai hingga harum dan matang.',
            'Masukkan potongan daging ke dalam tumisan, masak hingga bumbu meresap.',
            'Masukkan tumisan daging ke dalam kuah kaldu. masak dengan api kecil hingga daging empuk.',
            'Sajikan hangat berserta pelengkap.',
          ],
        ),
        Resep(
          id: 'jawa_2',
          kategori: 'Jawa',
          imagePath: 'assets/jawa_2.jpg',
          name: 'Sate Ayam Madura',
          description:
              'Sate Madura adalah sate paling populer di Indonesia dan banyak disukai. Bumbu sate Madura berbahan dasar kacang, memiliki rasa gurih dan manis karena biasanya dipadukan dengan kecap manis.',
          ingredients: [
            'Daging Ayam',
            '200g Kacang Tanah',
            '3 buah Cabai Merah Besar',
            '4 siung Bawang Merah',
            '5 siung Bawang Putih',
            '3 buah Kemiri',
            '2 sdm Kecap Manis',
            '2 lembar Daun Jeruk Purut',
            'Air secukupnya (kekentalan sesuai selera)',
            'Gula Merah',
            'Garam dan Kaldu secukupnya',
            'Minyang Goreng secukupnya',
          ],
          bumbu: [],
          pelengkap: ['Lontong', 'Nasi'],
          steps: [
            'Daging ayam dipotong sesuai selera dan ditusuk.',
            'Bakar daging ayam yang telah ditusuk sampai matang.',
            'Goreng kacang tanah sampai matang, angkat dan dinginkan.',
            'Goreng bumbu yang terdiri dari bawang putih, bawang merah, cabai, dan kemiri.',
            'Haluskan kacang tanah dan bumbu yang sudah digoreng tadi (bisa diblender).',
            'Siapkan wajan, masak bahan bumbu sate yang sudah dihaluskan, tambahkan air secukupnya.',
            'Masukkan daun jeruk, kecap, gula merah, garam, kaldu bubuk, masak hingga harum dan matang.',
            'Bumbu untuk sate Madura siap digunakan.',
          ],
        ),
        Resep(
          id: 'jawa_3',
          kategori: 'Jawa',
          imagePath: 'assets/jawa_3.jpg',
          name: 'Soto Ayam Lamongan',
          description:
              'Soto Ayam Lamongan ini memiliki cita rasa yg gurih karena kaya akan bumbu rempahnya , serta kuahnya berwarna kuning . Soto ini memiliki ke khas an tersendiri karena di lengkapi dgn taburan koya udang.',
          ingredients: [
            '1 kg Daging Ayam, cuci bersih',
            '2 liter Air',
            '4 lembar Daun Jeruk',
            '1 lembar Daun Salam',
            '3 batang Serei',
            '2 tangkai Bawang Prei, iris halus',
          ],
          bumbu: [
            '10 siung Bawang Merah',
            '6 siung Bawang Putih',
            '1 jempol Jahe',
            '1 sdt Kunyit bubuk',
            '4 butir Kemiri',
            '1 sdt Ketumbar bubuk',
            '¼ Jinten',
            'Garam dan Gula secukupnya',
            'Kaldu bubu scukupnya',
          ],
          pelengkap: [
            'Bahan koya:',
            '25g Kerupuk Udang',
            '1 sdm Bawang Putih goreng\n',
            'Bahan sambal:',
            '10 buah Cabe Rawit',
            '2 buah Cabe Merah Besar',
            '1 buah Bawang Putih',
            '2 buah Kemiri sangrai\n',
            'Bahan pelengkap lainnya:',
            '5 buah Telur rebus',
            '3 buha Jeruk nipis',
            '1 mangkuk soun yang sudah direndam air panas',
            '3 sdm Bawang Merah goreng',
            '1 mangkuk kecil Kubis yang sudah di cuci dan di iris halus',
          ],
          steps: [
            'Didihkan air lalu masukkan ayam, tambahkan daun jeruk, daun salam dan sereh.',
            'Haluskan semua bahan bumbu halus, lalu tumis hingga harum. Tuang tumisan bumbu ke dalam rebusan ayam.',
            'Aduk rata, bumbu gula, garam, kaldu bubuk masukkan daun prei dan seledri, koreksi rasa Angkat ayam. Ayam nya bisa di goreng dulu lalu di suwir2 ataupun tanpa di goreng lsg di suwir2, sesuai selera saja.',
            'Siapkan bahan pelengkap, telur rebus, tauge, soun.',
            'Siapkan bahan pelengkap bawang merah goreng dan kubis.\n',
            'Membuat sambal:'
                'rebus semua bahan sambal hingga cabe layu (kecuali kemiri sangrai).'
                'Setelah cabe layu lalu haluskan.sisihkan.\n',
            'Membuat Koya:'
                'haluskan kryluouk udang dan bawang putih goreng. Sisihkan.\n',
            'Penyajian:'
                'ambil mangkuk, beri nasi secukupnya, masukkan soun, tauge, kubis, ayam suwir, telur, bawang merah goreng, sambal, koyah dan jeruk nipis lalu siram kuah soto.'
                'Sajikan soto selagi masih panas.',
          ],
        ),
        Resep(
          id: 'jawa_4',
          kategori: 'Jawa',
          imagePath: 'assets/jawa_4.jpg',
          name: 'Nasi Liwet Sunda Ikan Asin Petai',
          description:
              'Nasi liwet adalah nasi yang dimasak dengan santan, kaldu ayam, daun salam, dan serai, sehingga memberikan nasi rasa yang kaya, aromatik, dan gurih.',
          ingredients: [
            '500g Beras, cuci bersih',
            '900 ml Air',
            '200g Ikan Asin Gabus, potong dadu kecil, goreng',
            '1 papan Petai, kupas',
            '1 sdt Penyedap Kaldu Ayam',
            '1 sdt Garam',
            '5 siung Bawang Putih, iris',
            '6 butir Bawang Merah, iris',
            '4 lembar Daun Jeruk',
            '2 lembar Daun Salam',
            '2 btg Serai, memarkan',
            '5 buah Cabai gendot',
            '5 buah Cabe rawit',
            '1 sdm Minyak, untuk menumis',
          ],
          bumbu: [],
          pelengkap: ['lalapan sayuran'],
          steps: [
            'Panaskan minyak, tumis bawang putih dan bawang merah hingga harum. Angkat dan sisihkan.',
            'Masukkan beras dan air ke dalam panci kastrol atau panci liwet. Tambahkan daun salam, serai, dan daun jeruk. Masak hingga mendidih.',
            'Masukkan garam, Penyedap Kaldu Ayam, dan bawang yang sudah ditumis.',
            'Masak sambil sesekali diaduk hingga airnya menyusut. Kecilkan api, tutup panci liwet. Masak hingga airnya terserap habis dan hampir matang.',
            'Masukkan cabai gendot, cabai rawit, tanamkan ke dalam nasi. Taburi petai ke atasnya. Masak sebentar hingga nasi matang dan cabai layu. Angkat.',
            'Beri ikan asin ke atas nasi liwet. Sajikan hangat bersama lalapan sayuran.',
          ],
        ),
        Resep(
          id: 'sumatra_1',
          kategori: 'Sumatera',
          imagePath: 'assets/sumatra_1.jpg',
          name: 'Rendang',
          description:
              'Rendang adalah masakan yang kaya akan kandungan bumbu rempah.Pada 2011, rendang Indonesia pernah dinobatkan sebagai hidangan yang menduduki peringkat pertama daftar Worlds 50 Most Delicious Foods (50 Hidangan Terlezat Dunia) versi CNN International.',
          ingredients: [
            '1 kg Daging Sapi',
            '1 liter Santan kental dari 3 butir kelapa (perasan pertama tanpa air)',
            '550g Kelapa Parut, disangrai sampai kecoklatan',
            '5 lembar Daun Salam',
            '1 lembar Daun Kunyit',
            '5 batang Serai',
            '½ Batang Kayu Manis',
            '3 butir Cengkeh',
            '2 sdt Garam',
            '1 buah Kembang Lawang',
          ],
          bumbu: [
            '65g Bawang Putih',
            '125g Bawang Merah',
            '15g Kunyit',
            '35g Jahe',
            '75g Lengkuas',
            '35g Kemiri',
            '½ sdt Lada bubuk',
            '1 sdt Ketumbar',
            '1 buah Kapulaga',
            '¼ buah Pala',
          ],
          pelengkap: [],
          steps: [
            'Pertama-tama, tumis bumbu halus dan kelapa parut sangrai. Aduk rata.',
            'Kemudian, masukkan daun salam, daun jeruk, daun kunyit, dan serai. Masak hingga wangi.',
            'Setelah itu, masukkan daging. Aduk rata.',
            'Tuang santan. Aduk rata.',
            'Masak rendang dengan api kecil hingga rendang mengering. Rendang daging sapi siap kamu sajikan.',
          ],
        ),
        Resep(
          id: 'kalimantan_1',
          kategori: 'Kalimantan',
          imagePath: 'assets/kalimantan_1.jpg',
          name: 'Soto Banjar',
          description:
              'Soto Banjar adalah soto ayam berempah yang lahir di tengah masyarakat suku Banjar di Kalimantan Selatan. Berbahan dasar ayam kampung, soto ini memiliki keunikan, yaitu bumbunya diperkaya dengan rempah-rempah biji pala, cengkih, dan kayu manis.',
          ingredients: [
            '450g fillet Dada Ayam tanpa kulit',
            '1½ Air',
            '3 butir Kapulaga',
            '2 butir Pekak',
            '2 butir Cengkeh',
            '2 buah biji Pala, belah',
            '1 batang Kayu Manis ukuran sedang',
            '2 sdt Penyedap',
          ],
          bumbu: [
            '10 butir Bawang Merah',
            '6 siung Bawang Putih',
            '3 butir Kemiri, sangrai',
            '1 cm Kunyit',
            '½ sdt Garam',
            '½ Merica Putih Bubuk',
            '2 sdm Minyak, untuk menumis',
          ],
          pelengkap: [
            '125g Soun, rebus',
            '4 buah Ketupat siap santap, rebus, belah dua',
            '4 buah perkedel kentang siap santap',
            '2 batang Daun Seledri, iris tipis',
            'Bawang Merah Goreng',
            '1 buah Jeruk Nipis, potong',
          ],
          steps: [
            'Rebus dada ayam hingga matang dan empuk. Angkat dada ayam, suwir, sisihkan. Sisihkan air rebusannya.',
            'Tumis bumbu halus, kapulaga, pekak, cengkih, biji pala, dan kayu manis hingga harum.',
            'Masukkan tumisan bumbu halus ke dalam air rebusan dada ayam. Rebus kembali, aduk rata. Tambahkan penyedap, aduk rata.',
            'Di dalam mangkuk, tata ketupat, suun, perkedel kentang, telur ayam rebus, dan suwiran dada ayam.',
            'Tuangkan kuah soto ke dalam mangkuk. Sajikan bersama taburan bawang merah goreng serta jeruk nipis.',
          ],
        ),
        Resep(
          id: 'kalimantan_2',
          kategori: 'Kalimantan',
          imagePath: 'assets/kalimantan_2.jpg',
          name: 'Amplang Ikan Tenggiri',
          description:
              'Amplang adalah camilan khas Kalimantan yang terbuat dari ikan, biasanya ikan tenggiri, yang digiling halus, dicampur dengan tepung tapioka, dan bahan-bahan lainnya seperti telur, bawang putih, dan bumbu-bumbu.',
          ingredients: [
            '500g Ikan Tenggiri giling',
            '750g Tepung Tapioka',
            '3 butir Telur',
            '1 sdt Garam',
            '1 sdm Gula pasir',
            '1 sdt Kaldu bubuk',
            '5 siung Bawang Putih, dihaluskan',
            '½ sdt Baking Powder',
          ],
          bumbu: [],
          pelengkap: [],
          steps: [
            'Siapkan bahan, campur semua bahan sampai kalis tidak lengket.',
            'Ambil sebagian adonan, bentuk pipih memanjang.',
            'Setelah pipih memanjang kemudian di potong-potong kecil, atau sesuai selera.',
            'Rendam dalam minyak dingin, kemudian masukan ke wajan yang sudah dimasukan minyak goreng, masukan adonan ke minyak dingin, kemudian nyalakan kompor dengan api sedang, jika sudah mengembang, kecilkan api.',
            'Masak sampai benar-benar matang, renyah dan tidak kempos.',
            'Angkat dan tiriskan.',
            'Amplang sudah siap untuk di cemil, selamat mencoba.',
          ],
        ),
        Resep(
          id: 'sumatra_2',
          kategori: 'Sumatera',
          imagePath: 'assets/sumatra_2.jpg',
          name: 'Pempek Palembang',
          description:
              'Pempek merupakan jajanan yang memiliki potensi sebagai camilan sehat. Sebab, bahan pembuatannya menggunakan ikan yang merupakan sumber protein baik.',
          ingredients: [
            '200g Tepung Tapioka',
            '4 butir kuning Telur Ayam',
            '500ml Minyak, untuk menggoreng\n',
            'bahan adonan pempek:',
            '500 gram filet ikan tenggiri, haluskan.',
            '400 gram tepung tapioka.',
            '30 gram tepung terigu.',
            '1 sdm bumbu kaldu ayam.',
            '1 sdt bawang putih bubuk.',
            '220 ml air es.\n',
            'bahan cuko:',
            '500 ml air. 250 gram gula merah.',
            '6 sdm kecap manis.',
            '2 sdm cuka masak.',
            '30 gram asam jawa.',
            '1 sdt garam.',
            '7 buah cabai rawit, haluskan.',
            '5 siung bawang putih, haluskan.',
          ],
          bumbu: [],
          pelengkap: [
            '1 buah Mentimun, potong segitiga tipis',
            '100g Mie Telur, rebus, tiriskan',
          ],
          steps: [
            'Untuk adonan pempek, aduk rata ikan yang sudah dihaluskan dan setengah bagian air. Kemudian masukkan terigu, aduk rata, tambahkan tepung tapioka dan sisa air samil terus aduk.',
            'Masukkan bumbu kaldu ayam, garam, dan bawang putih bubuk. Aduk hingga tercampur merata. Sisihkan.',
            'Didihkan air dalam panci. Saat sudah mendidih, kecilkan api kemudian sisihkan. Bagi adonan menjadi 4 bagian, bulatkan. Lalu gulingkan ke tepung tapioka hingga tertutup rata supaya adonan lebih mudah dibentuk.',
            'Ambil satu bagian adonan, bentuk menjadi mangkuk, masukkan telur ke dalamnya. Lalu, tutup perlahan, rapikan bagian pinggirnya hingga membentuk seperti kapal selam.',
            'Masukkan pempek secara perlahan ke dalam air mendidih. Masak hingga pempek mengapung, kemudian angkat. Gulingkan ke atas tepung tapioka. Lalu, ulangi proses serupa pada sisa pempek.',
            'Panaskan minyak, masak pempek hingga kulitnya terasa garing dan berwarna cokelat keemasan. Angkat, lalu tiriskan.',
            'Untuk saus cuko, masak semua bahan hingga mendidih. Angkat, lalu saring.',
            'Sajikan pempek bersama cuko dan pelengkap.',
          ],
        ),
        Resep(
          id: 'sumatra_3',
          kategori: 'Sumatera',
          imagePath: 'assets/sumatra_3.jpg',
          name: 'Itiak Lado Ijau',
          description:
              'Itiak lado ijau atau itik cabai hijau merupakan kuliner khas Sumatera Barat yang berasal dari daerah Kota Gadang.',
          ingredients: ['1 ekor Bebek / Entog'],
          bumbu: [
            '¼ kg Cabai Hijau besar',
            '1 ons Cabai rawit',
            '5 butir Kemiri',
            '7 siung Bawang Putih',
            '10 siung Bawang Merah',
            '2 ruas jari Lengkuas',
            '2 ruas jari Jahe',
            '2 sdm Ketumbar',
            '1 sdt Jintan',
            'sebesar kuku kelingking Pala',
            '1 sdt Merica\n',
            'Bumbu Cemplung:',
            '5 lembar Daun Jeruk',
            '5 btg Sereh, geprek',
            '5 buah Kapulaga',
            '2 buah bunga Lawang',
            '1 btg Kayu Manis',
            '1 buah Asam\n',
            'Lain-lain:',
            '1 sdm Garam',
            '1 sdm Kaldu bubuk',
            '2 sdm Gula pasir',
            '3 buah Tomat hijau',
          ],
          pelengkap: [],
          steps: [
            'Potong² bebek, cuci bersih, iris tomat hijau.',
            'Tumis bumbu halus & bumbu cemplung hingga matang & mengeluarkan minyak.',
            'Setelah bumbu matang, masukkan bebek, tomat hijau, air, gula, garam, dan kaldu bubuk. Masak hingga bebek matang & bumbunya menyerap.',
            'Itiak Lado Mudo siap dinikmati dengan nasi hangat. Rasanya endul sekali, manis, asin, pedas, asam bersatu dalam 1 masakan. Selamat mencoba.',
          ],
        ),
        Resep(
          id: 'sulawesi_1',
          kategori: 'Sulawesi',
          imagePath: 'assets/sulawesi_1.jpg',
          name: 'Coto Makassar',
          description:
              'Coto makassar tidak dikonsumsi untuk sarapan, makan siang atau makan malam, tapi dikonsumsi sebagai makanan perantara, sekitar pukul 09.00 pagi hingga pukul 11.00 siang.',
          ingredients: [
            '400g Daging Sapi',
            '400g Jeroan Sapi',
            'Air untuk merebus',
            '1 sdt Garam',
            '6 sdm Minyak goreng',
            '4 batang Serai bagian putih, memarkan',
            '4 cm Lengkuas, memarkan',
            '2 cm Jahe, memarkan',
            '4 lembar Daun Salam\n',
            'Sambal Tauco:',
            '5 butir Bawang Merah',
            '2 siung Bawang Putih',
            '5 buah Cabai Merah Keriting',
            '5 sdm Taoco',
            '4 sdm Minyak goreng',
            '1 sdm Gula pasir',
          ],
          bumbu: [
            '12 siung Bawang Putih',
            '8 butir Kemiri sangrai',
            '2 sdm Ketumbar sangrai',
            '¾ sdt Jintan sangrai',
            '1½ sdt Merica',
            '50 gr Kacang Tanah sangrai',
          ],
          pelengkap: [
            '2 sdm Bawang goreng',
            '2 sdm Daun Bawang iris',
            '1 sdm Seledri iris',
            'Jeruk nipis',
            'Buras, potong-potong',
          ],
          steps: [
            'Rebus daging dan jeroan secara terpisah dalam air secukupnya, bubuhkan garam. Setelah matang, ukur kaldu daging sebanyak 2 lt. Buang kaldu jeroan.',
            'Potong-potong daging dan jeroan bentuk dadu 1,5 cm, lalu masukkan ke dalam panci kaldu. Masak di atas api sedang.',
            'Panaskan minyak dalam wajan, tumis bumbu halus, masukkan serai, lengkuas, jahe, dan daun salam, aduk hingga berbau harum, angkat.',
            'Masukkan bumbu tumis ke dalam panci kaldu, didihkan, lalu kecilkan apinya. Teruskan memasak hingga bau langunya hilang dan cairannya tinggal ± 1.5 lt.\n',
            'Sambal taoco:',
            'Gerus bawang merah, bawang putih, dan cabai merah hingga halus, masukkan taoco, aduk.',
            'Panaskan minyak dalam wajan, tumis sambal hingga harum, tambahkan gula, aduk hingga matang, angkat.\n',
            'Penyajian:',
            'Taruh coto dalam mangkuk saji, tambahkan bahan pelengkap sesuai selera.',
            'Sajikan selagi panas bersama sambal taoco.',
          ],
        ),
        Resep(
          id: 'papua_1',
          kategori: 'Papua',
          imagePath: 'assets/papua_1.jpg',
          name: 'Papeda dan Ikan kuah kuning',
          description:
              'Papeda adalah makanan khas masyarakat Papua, Maluku, dan beberapa daerah di Sulawesi. Berbentuk pasta atau gel dan berbahan dasar sagu yang rendah gula dan kolesterol, papeda juga kaya akan serat dan bernutrisi tinggi.',
          ingredients: [
            '300g fillet Ikan Kakap, iris dadu 3 cm',
            '1 sdm Air Jeruk nipis',
            '1 sdt Garam, untuk olesan',
            '4 sdm Minyak goreng',
            '2 batang Serai bagian putih, memarkan',
            '6 lembar Daun Jeruk',
            '500 ml Air',
            '½ sdt Gula pasir',
            '2 batang Daun Bawang, potong-potong',
            '2 buah Tomat Merah, belah-belah',
            '1 sdm Air Jeruk nipis\n',
            'Papeda:',
            '100g Tepung Terigu',
            '1.200ml Air',
            '1 sdt Garam',
            '1 sdt Gula Pasir',
          ],
          bumbu: [
            '10 butir Bawang Merah',
            '5 siung Bawang Putih',
            '3 butir Kemiri sangrai',
            '2 cm Kunyit bakar',
            '2 cm Jahe',
            '1¼ sdt Garam',
            '1 sdt Gula pasir',
          ],
          pelengkap: [],
          steps: [
            'Lumuri ikan dengan air jeruk nipis dan garam hingga rata. Sisihkan.',
            'Panaskan minyak dalam wajan, tumis bumbu halus, masukkan serai dan daun jeruk, aduk hingga harum, masukkan air. Tambahkan gula, aduk, dan masak hingga mendidih.',
            'Masukkan potongan ikan, daun bawang, dan tomat, aduk dan masak hingga ikan matang.',
            'Tambahkan air jeruk nipis, aduk, angkat.\n',
            'Papeda:',
            'Cairkan tepung sagu dengan 300 ml air, bubuhkan garam dan gula, aduk hingga licin.',
            'Didihkan sisa air (900 ml) di dalam panci, lalu tuang adonan tepung ke dalam air panas sedikit demi sedikit sambil diaduk hingga mengental, matang, dan berwarna putih bening, angkat.\n',
            'Pindahkan papeda dan kuah ikan kuning ke dalam wadah saji, hidangkan selagi hangat.',
          ],
        ),
        Resep(
          id: 'sulawesi_2',
          kategori: 'Sulawesi',
          imagePath: 'assets/sulawesi_2.jpg',
          name: 'Bubur Manado',
          description:
              'Bubur Manado yang banyak menggunakan sayur-sayuran bisa menjadi pilihan sehat untuk sarapan. Selain enak, makanan ini juga kaya nutrisi, sehingga bisa memberi banyak manfaat kesehatan.',
          ingredients: [
            '200g Beras',
            '2 liter Air',
            '1 lembar Daun Pandan Muda, iris halus',
            '2 lembar Daun Salam',
            '1 batang Serai, memarkan',
            '2 sdt Garam',
            '1 buah Jagung Manis, pipil bijinya',
            '500g Labu Kuning yang tua, potong kecil',
            '100g Daun Kangkung / Bayam',
            '50g Daun Lelem, iris kasar',
            '100g Daun Gedi, iris kasar',
            '30 helai Daun Kemangi\n',
            'Informasi.',
            'Daun Lelem merupakan jenis daun yang berbentuk bulat runcing dengan warna hijau gelap. Daun ini sering digunakan dalam masakan Manado dan berfungsi mengurangi aroma anyir.',
            'Sementara daun gedi atau banyak orang mengenalnya sebagai daun pepaya Jepang, merupakan daun yang bentuknya seperti jari dengan gerigi di pinggirnya. Daun ini bisa mengeluarkan lendir dan membuat bubur menjadi kental.',
          ],
          bumbu: [],
          pelengkap: [
            '200 gram ikan asin jambal roti, potong kecil, goreng',
            'Sambal rawit merah',
          ],
          steps: [
            'Pertama-tama, cuci beras hingga bersih. Kemudian masak air hingga mendidih, lalu masukkan beras. Masak dengan api sedang hingga beras pecah.',
            'Kemudian, tambahkan daun salam, daun pandan dan serai. Masak dengan api kecil hingga mendidih.',
            'Selanjutnya, masukkan labu kuning dan jagung manis serta garam. Masak hingga menjadi beras bubur yang hampir lembut dan labu menjadi empuk.',
            'Lalu, tambahkan daun kangkung, lelem dan gedi. Masak hingga layu dan lunak serta bubur mengental.',
            'Terakhir, masukkan daun kemangi, aduk hingga layu lalu angkat. ',
            'Sebagai lauk pelengkapnya, kamu bisa menambahkan ikan asin teri atau jambal roti yang digoreng kering, sambal cabe rawit merah dan jeruk limau.',
            'Bubur Manado pun siap kamu nikmati selagi hangat.\n',
            'Tips Selama Memasak;',
            'Bubur Manado hanya menggunakan sedikit beras dan lebih banyak sayuran.',
          ],
        ),
        Resep(
          id: 'sulawesi_3',
          kategori: 'Sulawesi',
          imagePath: 'assets/sulawesi_3.jpg',
          name: 'Sop Konro',
          description:
              'Sop Konro adalah masakan khas Makassar, Sulawesi Selatan yang terbuat dari iga sapi atau kerbau, dimasak dengan rempah-rempah dan kuah berwarna coklat kehitaman dari kluwek. Sop konro biasanya disajikan dengan nasi putih atau ketupat.',
          ingredients: [
            '1 Kg Iga Sapi',
            '1 liter Air',
            '1 cm Jahe, parut',
            '3 cm Lengkuas, memarkan',
            '3 cm Kayu Manis',
            '2 sdm Asam Jawa, larutkan dengan 2 sdm air hangat',
            '2 sdm Kecap Manis',
            '1½ sdt Garam',
            '2 sdt bubuk Kaldu Sapi',
            '3 sdm Minyak Sayur',
          ],
          bumbu: [
            '5 butir Bawang Merah',
            '3 siung Bawang Putih',
            '1 sdt Merica Putih bubuk',
            '1 sdm Keluak, ambil daging buahnya dan rendam dengan 2 sdm air panas',
            '½ Kunyit',
            '½ sdm Jintan',
          ],
          pelengkap: [
            'Bawang Merah goreng',
            'Jerun nipis',
            'Bawang Daun, iris',
          ],
          steps: [
            'Rebus iga sapi kira-kira selama 90 menit. Tambahkan jahe, cengkih, lengkuas, air asam jawa, daun salam dan garam. Matikan api dan sisihkan.',
            'Panaskan minyak di atas api sedang. Tumis bumbu halus, tambahkan bubuk kaldu sapi.',
            'Tambahkan bumbu tumis ke dalam panci berisi iga sapi rebus. Rebus hingga daging iga lunak serta bumbu meresap. Tuangkan Kecap Manis, aduk hingga rata.',
            'Angkat dan tuang ke dalam mangkuk.',
            'Sop Konro siap disajikan.',
            'Tambahkan daun bawang, bawang merah goreng dan perasan jeruk nipis sesuai selera.',
          ],
        ),
        Resep(
          id: 'western_1',
          kategori: 'Western',
          imagePath: 'assets/western_1.jpg',
          name: 'Healty Granola Bowl',
          description: 'A healthy granola bowl with fresh fruits and yogurt.',
          ingredients: ['Granola', 'Yogurt', 'Fresh fruits'],
          bumbu: [],
          pelengkap: [],
          steps: [
            'Mix granola and yogurt.',
            'Add fresh fruits on top.',
            'Enjoy!',
          ],
        ),
        Resep(
          id: 'western_2',
          kategori: 'Western',
          imagePath: 'assets/western_2.jpg',
          name: 'Fluffy pancakes served with maple syrup',
          description: 'Fluffy pancakes served with maple syrup.',
          ingredients: ['Flour', 'Milk', 'Eggs', 'Maple syrup'],
          bumbu: [],
          pelengkap: [],
          steps: [
            'Mix batter ingredients.',
            'Cook pancakes on a pan.',
            'Serve with syrup.',
          ],
        ),
        Resep(
          id: 'western_3',
          kategori: 'Western',
          imagePath: 'assets/western_3.jpg',
          name: 'A complete American breakfast with eggs, bacon, and toast',
          description:
              'A complete American breakfast with eggs, bacon, and toast.',
          ingredients: ['Eggs', 'Bacon', 'Toast', 'Butter'],
          bumbu: [],
          pelengkap: [],
          steps: [
            'Fry eggs and bacon.',
            'Toast bread.',
            'Serve everything together.',
          ],
        ),
        Resep(
          id: 'western_4',
          kategori: 'Western',
          imagePath: 'assets/western_4.jpg',
          name: 'Fresh grilled chicken salad with mixed greens',
          description: 'Fresh grilled chicken salad with mixed greens.',
          ingredients: ['Chicken breast', 'Lettuce', 'Tomatoes', 'Dressing'],
          bumbu: [],
          pelengkap: [],
          steps: [
            'Grill chicken.',
            'Mix salad ingredients.',
            'Add dressing and serve.',
          ],
        ),
        Resep(
          id: 'western_5',
          kategori: 'Western',
          imagePath: 'assets/western_5.jpg',
          name: 'Delicious chicken wrap with vegetables and sauce',
          description: 'Delicious chicken wrap with vegetables and sauce.',
          ingredients: ['Tortilla', 'Chicken', 'Lettuce', 'Sauce'],
          bumbu: [],
          pelengkap: [],
          steps: [
            'Prepare chicken and veggies.',
            'Wrap them in tortilla.',
            'Serve with sauce.',
          ],
        ),
        Resep(
          id: 'western_6',
          kategori: 'Western',
          imagePath: 'assets/western_6.jpg',
          name: 'Classic meatballs with tomato sauce',
          description: 'Classic meatballs with tomato sauce.',
          ingredients: ['Ground meat', 'Tomato sauce', 'Seasoning'],
          bumbu: [],
          pelengkap: [],
          steps: [
            'Mix meat and seasoning.',
            'Shape into balls.',
            'Cook in tomato sauce.',
          ],
        ),
        Resep(
          id: 'western_7',
          kategori: 'Western',
          imagePath: 'assets/western_7.jpg',
          name: 'Juicy steak with roasted vegetables',
          description: 'Juicy steak with roasted vegetables.',
          ingredients: ['Steak', 'Vegetables', 'Garlic butter'],
          bumbu: [],
          pelengkap: [],
          steps: [
            'Season and grill steak.',
            'Roast vegetables.',
            'Serve together.',
          ],
        ),
        Resep(
          id: 'western_8',
          kategori: 'Western',
          imagePath: 'assets/western_8.jpg',
          name: 'Creamy mac and cheese, perfect for dinner',
          description: 'Creamy mac and cheese, perfect for dinner.',
          ingredients: ['Macaroni', 'Cheese', 'Milk', 'Butter'],
          bumbu: [],
          pelengkap: [],
          steps: [
            'Boil pasta.',
            'Make cheese sauce.',
            'Mix together and serve.',
          ],
        ),
        Resep(
          id: 'western_9',
          kategori: 'Western',
          imagePath: 'assets/western_9.jpg',
          name: 'Mushroom risotto with parmesan cheese',
          description: 'Mushroom risotto with parmesan cheese.',
          ingredients: ['Mushrooms', 'Rice', 'Parmesan cheese', 'Broth'],
          bumbu: [],
          pelengkap: [],
          steps: [
            'Cook mushrooms and rice.',
            'Add broth gradually.',
            'Stir until creamy.',
          ],
        ),

        // Tambahkan resep lainnya sesuai kebutuhan
      ].obs;

  String? get currentUserId => FirebaseAuth.instance.currentUser?.uid;

  String get favoriteKey => 'favorite-${currentUserId ?? "annoymous"}';

  List<String> get categories {
    final allCategories = ['All', 'Favorit'];
    final distinct = resepList.map((r) => r.kategori).toSet().toList();
    return [...allCategories, ...distinct];
  }

  @override
  void onInit() {
    super.onInit();
    loadFavorites();

    searchController.addListener(() {
      searchText.value = searchController.text;
    });
  }

  void loadFavorites() {
    final storedFavorites = box.read<List>(favoriteKey);
    if (storedFavorites != null) {
      favoriteItems.assignAll(storedFavorites.cast<String>());
    }
  }

  void selectCategory(String category) => selectedCategory.value = category;

  void updateSearchText(String text) => searchText.value = text;

  void saveFavorites() {
    final uid = FirebaseAuth.instance.currentUser?.uid;
    if (uid != null) {
      box.write(favoriteKey, favoriteItems);

      FirebaseFirestore.instance.collection('users').doc(uid).set({
        'favorites': favoriteItems.toList(),
      }, SetOptions(merge: true));
    }
  }

  void toggleFavorite(String imagePath) {
    if (favoriteItems.contains(imagePath)) {
      favoriteItems.remove(imagePath);
    } else {
      favoriteItems.add(imagePath);
    }
    saveFavorites();
  }

  bool isFavorite(String imagePath) => favoriteItems.contains(imagePath);

  List<Resep> get filteredResep {
    List<Resep> filtered;

    if (selectedCategory.value == 'Favorit') {
      filtered = resepList.where((r) => isFavorite(r.imagePath)).toList();
    } else if (selectedCategory.value == 'All') {
      filtered = resepList;
    } else {
      filtered =
          resepList.where((r) => r.kategori == selectedCategory.value).toList();
    }

    if (searchText.value.isNotEmpty) {
      filtered =
          filtered
              .where(
                (r) => r.name.toLowerCase().contains(
                  searchText.value.toLowerCase(),
                ),
              )
              .toList();
    }

    return filtered;
  }

  final speech = stt.SpeechToText();
  final isListening = false.obs;

  Future<void> startListening() async {
    bool available = await speech.initialize(
      onStatus: (val) => print('Status: $val'),
      onError: (val) => print('Error: $val'),
    );

    if (available) {
      isListening.value = true;
      speech.listen(
        onResult: (val) {
          updateSearchText(val.recognizedWords);
          searchController.text = val.recognizedWords;
          searchController.selection = TextSelection.fromPosition(
            TextPosition(offset: searchController.text.length),
          );
        },
      );
    }
  }

  void stopListening() {
    speech.stop();
    isListening.value = false;
  }
}
