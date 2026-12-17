class EdukasiKategori {
  final String id;
  final String judul;
  final String deskripsi;
  final String pengantar;
  final String warna;
  final String ikon;
  final List<EdukasiSubkategori> subkategori;

  const EdukasiKategori({
    required this.id,
    required this.judul,
    required this.deskripsi,
    required this.pengantar,
    required this.warna,
    required this.ikon,
    required this.subkategori,
  });
}

class EdukasiSubkategori {
  final String id;
  final String judul;
  final String deskripsi;
  final List<EdukasiMateri> materi;

  const EdukasiSubkategori({
    required this.id,
    required this.judul,
    required this.deskripsi,
    required this.materi,
  });
}

class EdukasiMateri {
  final String id;
  final String judul;
  final String ringkasan;
  final String pengantar;
  final List<String> pembahasan;
  final List<EdukasiDalil> dalil;
  final List<String> catatan;
  final String referensi;
  final List<String> materiTerkait;

  // Konten fleksibel untuk setiap materi.
  final List<EdukasiBlokKonten> blokKonten;

  const EdukasiMateri({
    required this.id,
    required this.judul,
    required this.ringkasan,
    required this.pengantar,
    required this.pembahasan,
    required this.dalil,
    required this.catatan,
    required this.referensi,
    required this.materiTerkait,
    this.blokKonten = const [],
  });
}

class EdukasiDalil {
  final String sumber;
  final String arab;
  final String latin;
  final String terjemahan;
  final String keterangan;

  const EdukasiDalil({
    required this.sumber,
    required this.arab,
    this.latin = '',
    required this.terjemahan,
    required this.keterangan,
  });
}

class EdukasiBlokKonten {
  final String jenis;

  final String judul;
  final String isi;
  final List<String> items;
  final List<EdukasiDalil> bacaan;

  const EdukasiBlokKonten({
    required this.jenis,
    required this.judul,
    this.isi = '',
    this.items = const [],
    this.bacaan = const [],
  });
}

class EdukasiData {
  static const String ayatHariIni = 'QS. Al-Insyirah: 5';

  static const String ayatArab = 'فَإِنَّ مَعَ الْعُسْرِ يُسْرًا';

  static const String ayatTerjemahan =
      'Maka, sesungguhnya beserta kesulitan ada kemudahan.';

  static const String pengantar =
      'Belajar Islam tidak harus sekaligus. '
      'Mari mengenal ajaran Islam sedikit demi sedikit, '
      'memahami dalilnya, dan mengamalkannya dalam kehidupan.';

  static const List<EdukasiKategori> kategori = [
    EdukasiKategori(
      id: 'quran',
      judul: "Al-Qur'an & Tafsir",
      deskripsi: 'Memahami ayat dan kandungan Al-Qur’an.',
      pengantar:
          'Kenali petunjuk Allah melalui ayat-ayat Al-Qur’an, '
          'pelajari keutamaannya, dan pahami pesan yang terkandung '
          'di dalamnya untuk diterapkan dalam kehidupan.',
      warna: '0xFFE3EDDF',
      ikon: 'book',
      subkategori: [
        // =====================================================
        // SUBKATEGORI 1: MENGENAL AL-QUR'AN
        // =====================================================

        EdukasiSubkategori(
          id: 'quran-pengenalan',
          judul: 'Mengenal Al-Qur’an',
          deskripsi: 'Dasar-dasar memahami kitab suci.',
          materi: [
            EdukasiMateri(
              id: 'pengertian-quran',
              judul: 'Apa Itu Al-Qur’an?',
              ringkasan:
                  'Mengenal Al-Qur’an sebagai wahyu Allah yang '
                  'menjadi petunjuk dan pedoman kehidupan manusia.',
              pengantar:
                  'Al-Qur’an merupakan kitab suci umat Islam yang '
                  'diturunkan Allah kepada Nabi Muhammad ﷺ melalui '
                  'Malaikat Jibril. Al-Qur’an menjadi sumber petunjuk '
                  'bagi manusia dalam menjalani kehidupan.',
              pembahasan: [
                'Al-Qur’an adalah kalam Allah yang diturunkan kepada '
                    'Nabi Muhammad ﷺ sebagai wahyu dan petunjuk bagi '
                    'seluruh manusia. Al-Qur’an disampaikan melalui '
                    'Malaikat Jibril dan diriwayatkan secara mutawatir.',

                'Al-Qur’an diturunkan secara berangsur-angsur selama '
                    'masa kenabian Rasulullah ﷺ. Proses ini berlangsung '
                    'sekitar 23 tahun, sehingga ayat-ayatnya juga '
                    'memberikan bimbingan terhadap berbagai peristiwa '
                    'dan keadaan yang dihadapi umat Islam.',

                'Al-Qur’an terdiri dari 114 surah dan menjadi pedoman '
                    'dalam berbagai aspek kehidupan, seperti keimanan, '
                    'ibadah, akhlak, keluarga, hubungan sosial, dan '
                    'aturan kehidupan.',

                'Al-Qur’an tidak hanya dibaca sebagai ibadah, tetapi '
                    'juga dipelajari, dipahami, dan diamalkan. Seorang '
                    'muslim hendaknya berusaha menjadikan ajaran '
                    'Al-Qur’an sebagai pedoman dalam bersikap dan '
                    'mengambil keputusan.',

                'Memahami Al-Qur’an perlu dilakukan dengan memperhatikan '
                    'bahasa, konteks ayat, penjelasan Rasulullah ﷺ, '
                    'serta keterangan para ulama. Karena itu, tidak '
                    'semua ayat dapat dipahami hanya dari terjemahan '
                    'secara harfiah.',
              ],
              dalil: [
                EdukasiDalil(
                  sumber: 'QS. Al-Baqarah: 2',
                  arab: 'ذَٰلِكَ الْكِتَابُ لَا رَيْبَ ۛ فِيهِ ۛ هُدًى لِلْمُتَّقِينَ',
                  terjemahan:
                      'Kitab (Al-Qur’an) ini tidak ada keraguan di '
                      'dalamnya; (ia merupakan) petunjuk bagi orang-orang '
                      'yang bertakwa.',
                  keterangan:
                      'Ayat ini menjelaskan kedudukan Al-Qur’an sebagai '
                      'petunjuk bagi orang-orang yang bertakwa.',
                ),
                EdukasiDalil(
                  sumber: 'QS. Al-Isra’: 9',
                  arab:
                      'إِنَّ هَٰذَا الْقُرْآنَ يَهْدِي لِلَّتِي هِيَ أَقْوَمُ',
                  terjemahan:
                      'Sesungguhnya Al-Qur’an ini memberi petunjuk '
                      'ke (jalan) yang paling lurus.',
                  keterangan:
                      'Al-Qur’an memberikan bimbingan menuju jalan '
                      'yang benar dan kehidupan yang baik.',
                ),
              ],
              catatan: [
                'Al-Qur’an merupakan wahyu Allah, bukan karya manusia.',
                'Al-Qur’an terdiri dari 114 surah.',
                'Terjemahan membantu memahami makna, tetapi tidak '
                    'menggantikan teks asli Al-Qur’an.',
                'Untuk memahami ayat secara mendalam, gunakan tafsir '
                    'yang disusun oleh ulama dan lembaga tepercaya.',
              ],
              referensi:
                  'Al-Qur’an: QS. Al-Baqarah: 2 dan QS. Al-Isra’: 9. '
                  'Rujukan tafsir: Tafsir Wajiz dan Tafsir Tahlili '
                  'Kementerian Agama Republik Indonesia.',
              materiTerkait: [
                'Wahyu Pertama kepada Nabi Muhammad ﷺ',
                'Mengenal Surah dan Ayat',
                'Adab Membaca Al-Qur’an',
              ],
              blokKonten: [
                EdukasiBlokKonten(
                  jenis: 'paragraf',
                  judul: 'Mengenal Al-Qur’an',
                  isi: 'Al-Qur’an adalah kalam Allah SWT yang diturunkan kepada Nabi Muhammad ﷺ melalui Malaikat Jibril sebagai wahyu dan petunjuk bagi manusia. Al-Qur’an menjadi pedoman utama umat Islam dalam menjalani kehidupan.',
                ),
                EdukasiBlokKonten(
                  jenis: 'paragraf',
                  judul: 'Proses Turunnya Al-Qur’an',
                  isi: 'Al-Qur’an diturunkan secara berangsur-angsur selama kurang lebih 23 tahun. Ayat-ayatnya turun sesuai dengan kehendak Allah dan berbagai keadaan yang dihadapi Rasulullah ﷺ dalam menyampaikan risalah Islam.',
                ),
                EdukasiBlokKonten(
                  jenis: 'daftar',
                  judul: 'Isi Kandungan Al-Qur’an',
                  items: [
                    'Akidah dan keimanan kepada Allah SWT.',
                    'Ibadah dan pedoman menjalankan perintah agama.',
                    'Akhlak dan pembentukan perilaku mulia.',
                    'Kehidupan keluarga dan hubungan sosial.',
                    'Kisah para nabi dan umat terdahulu sebagai pelajaran.',
                  ],
                ),
                EdukasiBlokKonten(
                  jenis: 'paragraf',
                  judul: 'Al-Qur’an sebagai Pedoman Hidup',
                  isi: 'Al-Qur’an tidak hanya dibaca sebagai ibadah, tetapi juga dipelajari, dipahami, dan diamalkan. Untuk memahami kandungannya, seorang Muslim perlu memperhatikan bahasa, konteks ayat, penjelasan Rasulullah ﷺ, serta keterangan para ulama.',
                ),
                EdukasiBlokKonten(
                  jenis: 'dalil',
                  judul: 'Al-Qur’an sebagai Petunjuk',
                  bacaan: [
                    EdukasiDalil(
                      sumber: 'QS. Al-Baqarah: 2',
                      arab: 'ذَٰلِكَ الْكِتَابُ لَا رَيْبَ ۛ فِيهِ ۛ هُدًى لِلْمُتَّقِينَ',
                      latin:
                          'Dzalikal-kitabu la raiba fih, hudal lil-muttaqin.',
                      terjemahan: 'Kitab (Al-Qur’an) ini tidak ada keraguan di dalamnya; (ia merupakan) petunjuk bagi orang-orang yang bertakwa.',
                      keterangan: 'Ayat ini menjelaskan kedudukan Al-Qur’an sebagai petunjuk bagi orang-orang yang bertakwa.',
                    ),
                    EdukasiDalil(
                      sumber: 'QS. Al-Isra’: 9',
                      arab: 'إِنَّ هَٰذَا الْقُرْآنَ يَهْدِي لِلَّتِي هِيَ أَقْوَمُ',
                      latin: 'Inna hadzal-qur’ana yahdi lillati hiya aqwam.',
                      terjemahan: 'Sesungguhnya Al-Qur’an ini memberi petunjuk ke (jalan) yang paling lurus.',
                      keterangan: 'Al-Qur’an memberikan bimbingan menuju jalan yang benar dan kehidupan yang baik.',
                    ),
                  ],
                ),
                EdukasiBlokKonten(
                  jenis: 'tips',
                  judul: 'Cara Mulai Mendekatkan Diri dengan Al-Qur’an',
                  items: [
                    'Luangkan waktu untuk membaca Al-Qur’an setiap hari.',
                    'Pelajari arti ayat yang dibaca secara bertahap.',
                    'Gunakan kitab tafsir yang tepercaya ketika menemukan ayat yang sulit dipahami.',
                    'Berusaha menerapkan nilai-nilai Al-Qur’an dalam kehidupan.',
                  ],
                ),
                EdukasiBlokKonten(
                  jenis: 'kesimpulan',
                  judul: 'Pelajaran yang Bisa Diambil',
                  isi: 'Al-Qur’an merupakan pedoman hidup yang mengarahkan manusia kepada kebaikan. Karena itu, jangan hanya membacanya, tetapi berusahalah memahami dan mengamalkan ajarannya.',
                ),
              ],
            ),

            EdukasiMateri(
              id: 'wahyu-pertama',
              judul: 'Wahyu Pertama kepada Nabi Muhammad ﷺ',
              ringkasan:
                  'Mengenal awal turunnya wahyu Al-Qur’an melalui '
                  'peristiwa di Gua Hira.',
              pengantar:
                  'Turunnya wahyu pertama merupakan awal diangkatnya '
                  'Nabi Muhammad ﷺ sebagai rasul dan dimulainya '
                  'penyampaian risalah Islam.',
              pembahasan: [
                'Sebelum menerima wahyu, Nabi Muhammad ﷺ dikenal '
                    'sering menyendiri dan beribadah di Gua Hira. '
                    'Beliau merenungkan keadaan masyarakat dan '
                    'menjauhkan diri dari kebiasaan buruk saat itu.',

                'Wahyu pertama disampaikan oleh Malaikat Jibril '
                    'kepada Nabi Muhammad ﷺ. Peristiwa ini menjadi '
                    'awal turunnya Al-Qur’an dan permulaan tugas '
                    'kenabian beliau.',

                'Ayat yang pertama kali diterima adalah lima ayat '
                    'pertama dari Surah Al-‘Alaq. Ayat tersebut '
                    'diawali dengan perintah membaca atau iqra’.',

                'Perintah membaca menunjukkan pentingnya ilmu '
                    'pengetahuan dalam Islam. Manusia diajak belajar, '
                    'mengenali ciptaan Allah, dan menggunakan ilmu '
                    'dengan kesadaran bahwa Allah adalah sumber '
                    'segala pengetahuan.',

                'Peristiwa turunnya wahyu pertama mengajarkan bahwa '
                    'perubahan besar dapat dimulai dari ilmu, '
                    'pembelajaran, dan kedekatan kepada Allah.',
              ],
              dalil: [
                EdukasiDalil(
                  sumber: 'QS. Al-‘Alaq: 1–5',
                  arab:
                      'اقْرَأْ بِاسْمِ رَبِّكَ الَّذِي خَلَقَ ۝١ '
                      'خَلَقَ الْإِنْسَانَ مِنْ عَلَقٍ ۝٢ '
                      'اقْرَأْ وَرَبُّكَ الْأَكْرَمُ ۝٣ '
                      'الَّذِي عَلَّمَ بِالْقَلَمِ ۝٤ '
                      'عَلَّمَ الْإِنْسَانَ مَا لَمْ يَعْلَمْ ۝٥',
                  terjemahan:
                      'Bacalah dengan (menyebut) nama Tuhanmu yang '
                      'menciptakan. Dia telah menciptakan manusia '
                      'dari segumpal darah. Bacalah! Tuhanmulah '
                      'Yang Mahamulia, yang mengajar (manusia) '
                      'dengan pena. Dia mengajarkan manusia apa '
                      'yang tidak diketahuinya.',
                  keterangan:
                      'Lima ayat pertama Surah Al-‘Alaq merupakan '
                      'wahyu pertama yang diterima Nabi Muhammad ﷺ '
                      'menurut riwayat yang masyhur.',
                ),
              ],
              catatan: [
                'Wahyu pertama adalah QS. Al-‘Alaq ayat 1–5.',
                'Peristiwa ini terjadi di Gua Hira.',
                'Perintah membaca menjadi salah satu dasar pentingnya '
                    'ilmu pengetahuan dalam Islam.',
              ],
              referensi:
                  'Al-Qur’an: QS. Al-‘Alaq: 1–5. '
                  'Sahih al-Bukhari, Kitab Bad’ al-Wahy, hadis '
                  'tentang permulaan turunnya wahyu.',
              materiTerkait: [
                'Apa Itu Al-Qur’an?',
                'Mengenal Surah dan Ayat',
                'Keutamaan Mempelajari Al-Qur’an',
              ],
              blokKonten: [
                EdukasiBlokKonten(
                  jenis: 'paragraf',
                  judul: 'Awal Turunnya Wahyu',
                  isi: 'Turunnya wahyu pertama merupakan awal diangkatnya Nabi Muhammad ﷺ sebagai rasul. Peristiwa ini menjadi permulaan penyampaian risalah Islam kepada seluruh umat manusia.',
                ),
                EdukasiBlokKonten(
                  jenis: 'kisah',
                  judul: 'Peristiwa di Gua Hira',
                  isi: 'Sebelum menerima wahyu, Nabi Muhammad ﷺ sering menyendiri dan beribadah di Gua Hira. Di tempat tersebut, Malaikat Jibril datang menyampaikan wahyu pertama atas perintah Allah SWT.',
                ),
                EdukasiBlokKonten(
                  jenis: 'daftar',
                  judul: 'Urutan Peristiwa Wahyu Pertama',
                  items: [
                    'Nabi Muhammad ﷺ melakukan perenungan dan beribadah di Gua Hira.',
                    'Malaikat Jibril datang membawa wahyu dari Allah SWT.',
                    'Jibril menyampaikan perintah membaca, yaitu iqra’.',
                    'Lima ayat pertama Surah Al-‘Alaq diturunkan.',
                    'Peristiwa tersebut menjadi awal perjalanan kenabian Rasulullah ﷺ.',
                  ],
                ),
                EdukasiBlokKonten(
                  jenis: 'paragraf',
                  judul: 'Mengapa Perintah Membaca Penting?',
                  isi: 'Wahyu pertama diawali dengan perintah membaca. Hal ini menunjukkan pentingnya ilmu pengetahuan dalam Islam. Manusia diajak untuk belajar, memahami ciptaan Allah, dan menyadari bahwa ilmu berasal dari-Nya.',
                ),
                EdukasiBlokKonten(
                  jenis: 'dalil',
                  judul: 'Wahyu Pertama',
                  bacaan: [
                    EdukasiDalil(
                      sumber: 'QS. Al-‘Alaq: 1–5',
                      arab: 'اقْرَأْ بِاسْمِ رَبِّكَ الَّذِي خَلَقَ ۝١ خَلَقَ الْإِنْسَانَ مِنْ عَلَقٍ ۝٢ اقْرَأْ وَرَبُّكَ الْأَكْرَمُ ۝٣ الَّذِي عَلَّمَ بِالْقَلَمِ ۝٤ عَلَّمَ الْإِنْسَانَ مَا لَمْ يَعْلَمْ ۝٥',
                      latin: 'Iqra’ bismi rabbikalladzi khalaq. Khalaqal-insana min ‘alaq. Iqra’ wa rabbukal-akram. Alladzi ‘allama bil-qalam. ‘Allamal-insana ma lam ya’lam.',
                      terjemahan: 'Bacalah dengan (menyebut) nama Tuhanmu yang menciptakan. Dia telah menciptakan manusia dari segumpal darah. Bacalah! Tuhanmulah Yang Mahamulia, yang mengajar (manusia) dengan pena. Dia mengajarkan manusia apa yang tidak diketahuinya.',
                      keterangan: 'Lima ayat pertama Surah Al-‘Alaq merupakan wahyu pertama yang diterima Nabi Muhammad ﷺ menurut riwayat yang masyhur.',
                    ),
                  ],
                ),
                EdukasiBlokKonten(
                  jenis: 'tips',
                  judul: 'Teladan dari Wahyu Pertama',
                  items: [
                    'Jadikan belajar sebagai kebiasaan dalam kehidupan sehari-hari.',
                    'Mulailah mencari ilmu dengan menyebut nama Allah.',
                    'Gunakan ilmu untuk hal-hal yang bermanfaat.',
                    'Tetap rendah hati meskipun memiliki banyak pengetahuan.',
                  ],
                ),
                EdukasiBlokKonten(
                  jenis: 'kesimpulan',
                  judul: 'Pelajaran yang Bisa Diambil',
                  isi: 'Wahyu pertama mengajarkan bahwa ilmu memiliki kedudukan penting dalam Islam. Semangat membaca, belajar, dan mendekatkan diri kepada Allah merupakan nilai yang perlu dijaga oleh setiap Muslim.',
                ),
              ],
            ),

            EdukasiMateri(
              id: 'adab-membaca-quran',
              judul: 'Adab Membaca Al-Qur’an',
              ringkasan:
                  'Mengenal sikap dan etika ketika membaca serta '
                  'berinteraksi dengan Al-Qur’an.',
              pengantar:
                  'Membaca Al-Qur’an merupakan ibadah. Karena itu, '
                  'seorang muslim dianjurkan menjaga adab, kesopanan, '
                  'dan kesungguhan ketika membacanya.',
              pembahasan: [
                'Meluruskan niat ketika membaca Al-Qur’an. Hendaknya '
                    'membaca Al-Qur’an dilakukan karena Allah, bukan '
                    'semata-mata untuk mendapatkan pujian manusia.',

                'Menjaga kebersihan dan kesopanan. Berwudhu sebelum '
                    'menyentuh mushaf merupakan adab yang dianjurkan. '
                    'Adapun membaca Al-Qur’an dari hafalan tanpa '
                    'menyentuh mushaf memiliki ketentuan yang berbeda.',

                'Membaca dengan tartil, yaitu secara perlahan, jelas, '
                    'dan memperhatikan kaidah tajwid. Tidak dianjurkan '
                    'terburu-buru hingga merusak pelafalan ayat.',

                'Berusaha memahami makna ayat. Membaca Al-Qur’an '
                    'hendaknya disertai usaha merenungkan pesan '
                    'yang terkandung di dalamnya.',

                'Menghormati Al-Qur’an dengan tidak menjadikannya '
                    'sebagai bahan candaan atau memperlakukannya '
                    'secara tidak pantas.',

                'Mengamalkan ajarannya dalam kehidupan. Tujuan '
                    'mempelajari Al-Qur’an bukan hanya memperindah '
                    'bacaan, tetapi juga memperbaiki perilaku.',
              ],
              dalil: [
                EdukasiDalil(
                  sumber: 'QS. Al-Muzzammil: 4',
                  arab: 'وَرَتِّلِ الْقُرْآنَ تَرْتِيلًا',
                  terjemahan:
                      'Dan bacalah Al-Qur’an itu dengan perlahan-lahan.',
                  keterangan:
                      'Ayat ini menjadi landasan anjuran membaca '
                      'Al-Qur’an dengan tartil.',
                ),
              ],
              catatan: [
                'Membaca Al-Qur’an dengan tartil membantu menjaga '
                    'ketepatan pelafalan.',
                'Berwudhu sebelum menyentuh mushaf merupakan adab '
                    'yang dianjurkan dan terdapat pembahasan fiqih '
                    'mengenai ketentuannya.',
                'Jangan memaksakan diri membaca terlalu cepat hingga '
                    'mengabaikan tajwid.',
              ],
              referensi:
                  'Al-Qur’an: QS. Al-Muzzammil: 4. '
                  'Pembahasan adab membaca Al-Qur’an dalam kitab '
                  'Al-Adzkar karya Imam an-Nawawi.',
              materiTerkait: [
                'Apa Itu Al-Qur’an?',
                'Mengenal Tajwid',
                'Keutamaan Membaca Al-Qur’an',
              ],
              blokKonten: [
                EdukasiBlokKonten(
                  jenis: 'paragraf',
                  judul: 'Menghormati Kalam Allah',
                  isi: 'Membaca Al-Qur’an merupakan ibadah yang perlu dilakukan dengan penuh kesungguhan dan penghormatan. Adab membaca Al-Qur’an membantu seorang Muslim menjaga sikap ketika berinteraksi dengan kitab suci.',
                ),
                EdukasiBlokKonten(
                  jenis: 'daftar',
                  judul: 'Adab Sebelum Membaca',
                  items: [
                    'Meluruskan niat karena Allah SWT.',
                    'Menjaga kebersihan diri dan tempat membaca.',
                    'Memilih tempat yang pantas dan tidak mengganggu orang lain.',
                    'Berwudhu sebelum menyentuh mushaf sesuai ketentuan fikih yang diikuti.',
                    'Membaca ta’awudz sebelum memulai bacaan.',
                  ],
                ),
                EdukasiBlokKonten(
                  jenis: 'daftar',
                  judul: 'Adab Ketika Membaca',
                  items: [
                    'Membaca dengan tartil, perlahan, dan jelas.',
                    'Memperhatikan makhraj huruf serta kaidah tajwid.',
                    'Tidak terburu-buru hingga mengabaikan ketepatan bacaan.',
                    'Berusaha memahami arti dan kandungan ayat.',
                    'Menjaga sikap hormat dan tidak menjadikan ayat sebagai bahan candaan.',
                  ],
                ),
                EdukasiBlokKonten(
                  jenis: 'paragraf',
                  judul: 'Mengamalkan Isi Al-Qur’an',
                  isi: 'Tujuan membaca Al-Qur’an bukan hanya memperindah suara atau menyelesaikan jumlah bacaan. Seorang Muslim juga perlu berusaha memahami pesan ayat dan menerapkannya dalam perilaku sehari-hari.',
                ),
                EdukasiBlokKonten(
                  jenis: 'dalil',
                  judul: 'Membaca dengan Tartil',
                  bacaan: [
                    EdukasiDalil(
                      sumber: 'QS. Al-Muzzammil: 4',
                      arab: 'وَرَتِّلِ الْقُرْآنَ تَرْتِيلًا',
                      latin: 'Wa rattilil-qur’ana tartila.',
                      terjemahan:
                          'Dan bacalah Al-Qur’an itu dengan perlahan-lahan.',
                      keterangan: 'Ayat ini menjadi landasan anjuran membaca Al-Qur’an dengan tartil.',
                    ),
                  ],
                ),
                EdukasiBlokKonten(
                  jenis: 'tips',
                  judul: 'Kebiasaan Baik Saat Membaca',
                  items: [
                    'Sediakan waktu khusus untuk membaca Al-Qur’an.',
                    'Gunakan mushaf yang nyaman dibaca.',
                    'Belajar tajwid secara bertahap dengan guru yang kompeten.',
                    'Baca terjemahan untuk membantu memahami makna.',
                    'Evaluasi bacaan agar kesalahan dapat diperbaiki.',
                  ],
                ),
                EdukasiBlokKonten(
                  jenis: 'kesimpulan',
                  judul: 'Pelajaran yang Bisa Diambil',
                  isi: 'Menjaga adab ketika membaca Al-Qur’an merupakan bentuk penghormatan terhadap kitab suci. Bacalah dengan benar, pahami maknanya, dan berusahalah mengamalkan petunjuknya.',
                ),
              ],
            ),
          ],
        ),

        // =====================================================
        // SUBKATEGORI 2: KEUTAMAAN AL-QUR'AN
        // =====================================================
        EdukasiSubkategori(
          id: 'quran-keutamaan',
          judul: 'Keutamaan Al-Qur’an',
          deskripsi: 'Manfaat membaca dan mempelajari Al-Qur’an.',
          materi: [
            EdukasiMateri(
              id: 'keutamaan-membaca-quran',
              judul: 'Keutamaan Membaca Al-Qur’an',
              ringkasan:
                  'Mengenal keutamaan membaca Al-Qur’an sebagai '
                  'ibadah dan sumber petunjuk bagi seorang muslim.',
              pengantar:
                  'Membaca Al-Qur’an merupakan amalan yang memiliki '
                  'keutamaan besar. Setiap muslim dianjurkan '
                  'membiasakan diri membaca dan mempelajarinya.',
              pembahasan: [
                'Membaca Al-Qur’an merupakan bentuk ibadah kepada '
                    'Allah. Seorang muslim dapat menjadikan kegiatan '
                    'membaca Al-Qur’an sebagai rutinitas harian.',

                'Setiap huruf yang dibaca dari Al-Qur’an memiliki '
                    'keutamaan pahala sebagaimana dijelaskan dalam '
                    'hadis Rasulullah ﷺ.',

                'Al-Qur’an juga menjadi syafaat bagi para pembacanya '
                    'pada hari kiamat. Hadis menjelaskan anjuran '
                    'untuk membaca Al-Qur’an karena ia akan datang '
                    'memberi syafaat bagi para pembacanya.',

                'Membaca Al-Qur’an dapat menjadi sarana mendekatkan '
                    'diri kepada Allah, menenangkan hati, dan '
                    'mengingat kembali petunjuk-Nya.',

                'Keutamaan membaca hendaknya disertai usaha memahami '
                    'dan mengamalkan isi Al-Qur’an. Jangan sampai '
                    'seseorang hanya memperhatikan jumlah bacaan '
                    'tanpa berusaha memperbaiki perilakunya.',
              ],
              dalil: [
                EdukasiDalil(
                  sumber: 'HR. Muslim, no. 804',
                  arab:
                      'اقْرَءُوا الْقُرْآنَ فَإِنَّهُ يَأْتِي يَوْمَ '
                      'الْقِيَامَةِ شَفِيعًا لِأَصْحَابِهِ',
                  terjemahan:
                      'Bacalah Al-Qur’an, karena sesungguhnya ia akan '
                      'datang pada hari kiamat sebagai pemberi syafaat '
                      'bagi para pembacanya.',
                  keterangan:
                      'Hadis dari Abu Umamah r.a. tentang keutamaan '
                      'membaca Al-Qur’an.',
                ),
              ],
              catatan: [
                'Keutamaan membaca Al-Qur’an tidak hanya terletak '
                    'pada banyaknya bacaan, tetapi juga pada '
                    'kesungguhan memahami dan mengamalkannya.',
                'Syafaat Al-Qur’an merupakan perkara yang dijelaskan '
                    'dalam hadis sahih.',
                'Jangan menjadikan bacaan Al-Qur’an sebagai sarana '
                    'menyombongkan diri.',
              ],
              referensi:
                  'Sahih Muslim, Kitab Salat al-Musafirin wa Qasriha, '
                  'hadis no. 804 dalam penomoran yang umum digunakan. '
                  'Rujukan: Riyadus Shalihin, hadis tentang keutamaan '
                  'membaca Al-Qur’an.',
              materiTerkait: [
                'Belajar dan Mengajarkan Al-Qur’an',
                'Membaca Al-Qur’an dengan Tartil',
                'Mengamalkan Isi Al-Qur’an',
              ],
              blokKonten: [
                EdukasiBlokKonten(
                  jenis: 'paragraf',
                  judul: 'Membaca Al-Qur’an sebagai Ibadah',
                  isi: 'Membaca Al-Qur’an merupakan salah satu bentuk ibadah kepada Allah SWT. Setiap Muslim dianjurkan membiasakan diri membaca dan mempelajari Al-Qur’an sebagai bagian dari kehidupan sehari-hari.',
                ),
                EdukasiBlokKonten(
                  jenis: 'daftar',
                  judul: 'Keutamaan Membaca Al-Qur’an',
                  items: [
                    'Mendapatkan pahala dari bacaan ayat-ayat Al-Qur’an.',
                    'Mendapatkan syafaat Al-Qur’an pada hari kiamat dengan izin Allah.',
                    'Membantu mengingat dan mendekatkan diri kepada Allah.',
                    'Menjadi sarana mempelajari petunjuk dan nilai-nilai Islam.',
                    'Mendorong seseorang memperbaiki perilaku melalui ajaran Al-Qur’an.',
                  ],
                ),
                EdukasiBlokKonten(
                  jenis: 'dalil',
                  judul: 'Al-Qur’an Memberikan Syafaat',
                  bacaan: [
                    EdukasiDalil(
                      sumber: 'HR. Muslim No. 804',
                      arab: 'اقْرَءُوا الْقُرْآنَ فَإِنَّهُ يَأْتِي يَوْمَ الْقِيَامَةِ شَفِيعًا لِأَصْحَابِهِ',
                      latin: 'Iqra’ul-qur’ana fa innahu ya’ti yaumal-qiyamati syafi’an li ashabih.',
                      terjemahan: 'Bacalah Al-Qur’an, karena sesungguhnya ia akan datang pada hari kiamat sebagai pemberi syafaat bagi para pembacanya.',
                      keterangan: 'Hadis dari Abu Umamah RA yang menjelaskan keutamaan membaca Al-Qur’an.',
                    ),
                  ],
                ),
                EdukasiBlokKonten(
                  jenis: 'paragraf',
                  judul: 'Bukan Sekadar Membaca',
                  isi: 'Keutamaan membaca Al-Qur’an hendaknya disertai usaha memahami dan mengamalkan isinya. Membaca dengan rutin akan lebih bermakna ketika pesan yang dipelajari turut membentuk sikap dan tindakan sehari-hari.',
                ),
                EdukasiBlokKonten(
                  jenis: 'tips',
                  judul: 'Membiasakan Membaca Al-Qur’an',
                  items: [
                    'Mulai dengan jumlah bacaan yang mampu dijaga secara konsisten.',
                    'Tentukan waktu khusus, misalnya setelah shalat.',
                    'Baca dengan tartil dan perhatikan tajwid.',
                    'Pelajari arti ayat yang dibaca.',
                    'Catat satu pelajaran dari bacaan untuk diamalkan.',
                  ],
                ),
                EdukasiBlokKonten(
                  jenis: 'kesimpulan',
                  judul: 'Pelajaran yang Bisa Diambil',
                  isi: 'Membaca Al-Qur’an adalah amalan mulia yang mendekatkan seorang hamba kepada Allah. Jadikan membaca, memahami, dan mengamalkan Al-Qur’an sebagai kebiasaan yang terus dijaga.',
                ),
              ],
            ),

            EdukasiMateri(
              id: 'belajar-mengajarkan-quran',
              judul: 'Belajar dan Mengajarkan Al-Qur’an',
              ringkasan:
                  'Memahami pentingnya mempelajari Al-Qur’an dan '
                  'membagikan ilmu yang telah dipahami kepada orang lain.',
              pengantar:
                  'Belajar Al-Qur’an merupakan kegiatan mulia. '
                  'Islam juga mendorong umatnya untuk mengajarkan '
                  'ilmu yang bermanfaat kepada orang lain.',
              pembahasan: [
                'Belajar Al-Qur’an dapat dimulai dari mengenal huruf '
                    'hijaiyah, memperbaiki makhraj, mempelajari tajwid, '
                    'dan meningkatkan kemampuan membaca.',

                'Proses belajar tidak harus langsung sempurna. '
                    'Seorang pemula dapat belajar secara bertahap '
                    'dengan bimbingan guru yang memiliki kemampuan '
                    'membaca Al-Qur’an dengan baik.',

                'Mengajarkan Al-Qur’an merupakan bentuk berbagi '
                    'ilmu yang bermanfaat. Orang yang telah memahami '
                    'suatu pelajaran dapat membantu orang lain '
                    'mempelajarinya sesuai kemampuannya.',

                'Dalam mengajarkan Al-Qur’an, penting untuk menjaga '
                    'ketepatan bacaan dan tidak menyampaikan informasi '
                    'yang belum dipahami.',

                'Belajar dan mengajarkan Al-Qur’an sebaiknya dilakukan '
                    'dengan rendah hati, sabar, serta menghargai '
                    'kemampuan setiap orang yang sedang belajar.',
              ],
              dalil: [
                EdukasiDalil(
                  sumber: 'HR. Bukhari, no. 5027',
                  arab: 'خَيْرُكُمْ مَنْ تَعَلَّمَ الْقُرْآنَ وَعَلَّمَهُ',
                  terjemahan:
                      'Sebaik-baik kalian adalah orang yang belajar '
                      'Al-Qur’an dan mengajarkannya.',
                  keterangan:
                      'Hadis dari Utsman bin Affan r.a. yang '
                      'menjelaskan keutamaan belajar dan mengajarkan '
                      'Al-Qur’an.',
                ),
              ],
              catatan: [
                'Belajar membaca Al-Qur’an sebaiknya memiliki '
                    'bimbingan guru yang kompeten.',
                'Ajarkan sesuai kemampuan dan jangan menyampaikan '
                    'bacaan atau penjelasan yang belum dipastikan.',
                'Mengajarkan Al-Qur’an harus disertai kesabaran '
                    'dan sikap rendah hati.',
              ],
              referensi:
                  'Sahih al-Bukhari, Kitab Fada’il al-Qur’an, hadis '
                  'no. 5027. Riwayat Utsman bin Affan r.a.',
              materiTerkait: [
                'Keutamaan Membaca Al-Qur’an',
                'Adab Membaca Al-Qur’an',
                'Mengenal Tajwid',
              ],
              blokKonten: [
                EdukasiBlokKonten(
                  jenis: 'paragraf',
                  judul: 'Belajar Al-Qur’an adalah Proses',
                  isi: 'Setiap orang memiliki kemampuan membaca yang berbeda. Karena itu, belajar Al-Qur’an perlu dilakukan secara bertahap, dimulai dari dasar hingga mampu membaca dengan baik dan benar.',
                ),
                EdukasiBlokKonten(
                  jenis: 'langkah',
                  judul: 'Tahapan Belajar Al-Qur’an',
                  items: [
                    'Mengenal huruf hijaiyah dan tanda bacanya.',
                    'Mempelajari makhraj atau tempat keluarnya huruf.',
                    'Mengenal hukum tajwid dasar.',
                    'Berlatih membaca ayat secara tartil.',
                    'Meminta guru memeriksa dan memperbaiki bacaan.',
                    'Melanjutkan latihan secara rutin dan konsisten.',
                  ],
                ),
                EdukasiBlokKonten(
                  jenis: 'paragraf',
                  judul: 'Keutamaan Mengajarkan Al-Qur’an',
                  isi: 'Mengajarkan Al-Qur’an merupakan bentuk berbagi ilmu yang bermanfaat. Seseorang yang telah memiliki kemampuan dapat membantu orang lain belajar sesuai pengetahuan dan kemampuannya.',
                ),
                EdukasiBlokKonten(
                  jenis: 'dalil',
                  judul: 'Sebaik-baik Orang adalah yang Belajar dan Mengajarkan Al-Qur’an',
                  bacaan: [
                    EdukasiDalil(
                      sumber: 'HR. Bukhari No. 5027',
                      arab: 'خَيْرُكُمْ مَنْ تَعَلَّمَ الْقُرْآنَ وَعَلَّمَهُ',
                      latin: 'Khairukum man ta’allamal-qur’ana wa ‘allamahu.',
                      terjemahan: 'Sebaik-baik kalian adalah orang yang belajar Al-Qur’an dan mengajarkannya.',
                      keterangan: 'Hadis dari Utsman bin Affan RA yang menjelaskan keutamaan belajar dan mengajarkan Al-Qur’an.',
                    ),
                  ],
                ),
                EdukasiBlokKonten(
                  jenis: 'daftar',
                  judul: 'Adab dalam Belajar dan Mengajar',
                  items: [
                    'Menghormati guru dan sesama pelajar.',
                    'Bersabar ketika menemui kesulitan.',
                    'Tidak malu bertanya ketika belum memahami pelajaran.',
                    'Mengajarkan sesuai kemampuan dan tidak menyampaikan hal yang belum dipastikan.',
                    'Menghargai proses belajar setiap orang.',
                  ],
                ),
                EdukasiBlokKonten(
                  jenis: 'tips',
                  judul: 'Agar Belajar Lebih Konsisten',
                  items: [
                    'Buat jadwal belajar yang realistis.',
                    'Ulangi bacaan yang masih sulit.',
                    'Belajar bersama guru atau kelompok mengaji.',
                    'Rekam bacaan sendiri untuk mengevaluasi pelafalan.',
                    'Jangan mudah menyerah ketika melakukan kesalahan.',
                  ],
                ),
                EdukasiBlokKonten(
                  jenis: 'kesimpulan',
                  judul: 'Pelajaran yang Bisa Diambil',
                  isi: 'Belajar dan mengajarkan Al-Qur’an merupakan amalan yang mulia. Lakukan dengan kesabaran, kerendahan hati, dan kesungguhan agar ilmu yang diperoleh dapat memberikan manfaat.',
                ),
              ],
            ),
          ],
        ),

        // =====================================================
        // SUBKATEGORI 3: TAFSIR DAN KANDUNGAN AYAT
        // =====================================================
        EdukasiSubkategori(
          id: 'quran-tafsir',
          judul: 'Tafsir dan Kandungan Ayat',
          deskripsi: 'Memahami pesan di balik ayat.',
          materi: [
            EdukasiMateri(
              id: 'pengertian-tafsir',
              judul: 'Apa Itu Tafsir Al-Qur’an?',
              ringkasan:
                  'Mengenal ilmu tafsir sebagai upaya memahami '
                  'makna dan kandungan ayat Al-Qur’an.',
              pengantar:
                  'Membaca terjemahan Al-Qur’an merupakan langkah '
                  'awal untuk mengenal maknanya. Namun, untuk '
                  'memahami kandungan ayat secara lebih mendalam, '
                  'kita memerlukan penjelasan melalui ilmu tafsir.',
              pembahasan: [
                'Tafsir adalah ilmu yang membahas penjelasan makna '
                    'ayat-ayat Al-Qur’an sesuai kaidah dan metode '
                    'yang digunakan oleh para ulama.',

                'Tafsir membantu menjelaskan maksud ayat, hubungan '
                    'antarayat, sebab turunnya ayat jika memiliki '
                    'riwayat yang sahih, serta pelajaran yang dapat '
                    'diambil dari kandungannya.',

                'Dalam memahami Al-Qur’an, para ulama memperhatikan '
                    'bahasa Arab, penjelasan ayat dengan ayat lainnya, '
                    'hadis Rasulullah ﷺ, riwayat para sahabat, dan '
                    'kaidah ilmu yang berkaitan.',

                'Terjemahan Al-Qur’an merupakan upaya menyampaikan '
                    'makna ayat dalam bahasa lain. Terjemahan tidak '
                    'dapat sepenuhnya menggantikan keluasan makna '
                    'teks Al-Qur’an dalam bahasa Arab.',

                'Seorang muslim sebaiknya merujuk kepada kitab tafsir '
                    'yang diakui dan penjelasan ulama yang memiliki '
                    'kompetensi, bukan menafsirkan ayat hanya '
                    'berdasarkan pendapat pribadi.',
              ],
              dalil: [
                EdukasiDalil(
                  sumber: 'QS. An-Nahl: 44',
                  arab:
                      'وَأَنْزَلْنَا إِلَيْكَ الذِّكْرَ لِتُبَيِّنَ '
                      'لِلنَّاسِ مَا نُزِّلَ إِلَيْهِمْ',
                  terjemahan:
                      'Kami turunkan Adz-Dzikr (Al-Qur’an) kepadamu '
                      'agar engkau menerangkan kepada manusia apa '
                      'yang telah diturunkan kepada mereka.',
                  keterangan:
                      'Ayat ini menjelaskan tugas Rasulullah ﷺ '
                      'untuk menerangkan wahyu yang diturunkan '
                      'kepada manusia.',
                ),
              ],
              catatan: [
                'Tafsir berbeda dengan terjemahan. Tafsir memberikan '
                    'penjelasan yang lebih luas terhadap kandungan ayat.',
                'Penafsiran ayat harus mengikuti kaidah keilmuan '
                    'dan tidak dilakukan secara sembarangan.',
                'Perbedaan penafsiran dapat terjadi di antara ulama '
                    'karena perbedaan metode dan pemahaman terhadap '
                    'dalil.',
              ],
              referensi:
                  'Al-Qur’an: QS. An-Nahl: 44. '
                  'Tafsir Wajiz dan Tafsir Tahlili Kementerian Agama RI. '
                  'Pembahasan ulumul Qur’an dalam Mabahits fi Ulum '
                  'al-Qur’an karya Manna’ al-Qaththan.',
              materiTerkait: [
                'Apa Itu Al-Qur’an?',
                'Memahami Kandungan Surah Al-‘Asr',
                'Memahami Ayat tentang Ilmu',
              ],
              blokKonten: [
                EdukasiBlokKonten(
                  jenis: 'paragraf',
                  judul: 'Mengenal Ilmu Tafsir',
                  isi: 'Tafsir adalah ilmu yang membahas penjelasan makna dan kandungan ayat-ayat Al-Qur’an berdasarkan kaidah keilmuan. Tafsir membantu pembaca memahami pesan ayat secara lebih mendalam daripada sekadar membaca terjemahannya.',
                ),
                EdukasiBlokKonten(
                  jenis: 'daftar',
                  judul: 'Apa yang Dibahas dalam Tafsir?',
                  items: [
                    'Makna kata dan susunan bahasa dalam ayat.',
                    'Hubungan antara satu ayat dengan ayat lainnya.',
                    'Sebab turunnya ayat apabila terdapat riwayat yang dapat dipertanggungjawabkan.',
                    'Penjelasan ayat berdasarkan hadis Rasulullah ﷺ.',
                    'Pelajaran dan petunjuk yang dapat diterapkan dalam kehidupan.',
                  ],
                ),
                EdukasiBlokKonten(
                  jenis: 'paragraf',
                  judul: 'Sumber dalam Memahami Al-Qur’an',
                  isi: 'Para ulama menggunakan berbagai sumber dan kaidah dalam menafsirkan Al-Qur’an. Di antaranya adalah penjelasan ayat dengan ayat lainnya, hadis Rasulullah ﷺ, riwayat para sahabat, bahasa Arab, serta kaidah ilmu yang berkaitan.',
                ),
                EdukasiBlokKonten(
                  jenis: 'daftar',
                  judul: 'Perbedaan Terjemahan dan Tafsir',
                  items: [
                    'Terjemahan berusaha menyampaikan makna ayat ke dalam bahasa lain.',
                    'Tafsir memberikan penjelasan yang lebih luas mengenai maksud dan kandungan ayat.',
                    'Terjemahan dapat membantu pemahaman awal, sedangkan tafsir membantu memahami konteks dan penjelasan ulama.',
                    'Keduanya perlu digunakan secara tepat dan tidak menggantikan kebutuhan belajar kepada sumber yang tepercaya.',
                  ],
                ),
                EdukasiBlokKonten(
                  jenis: 'dalil',
                  judul: 'Tugas Rasulullah Menjelaskan Wahyu',
                  bacaan: [
                    EdukasiDalil(
                      sumber: 'QS. An-Nahl: 44',
                      arab: 'وَأَنْزَلْنَا إِلَيْكَ الذِّكْرَ لِتُبَيِّنَ لِلنَّاسِ مَا نُزِّلَ إِلَيْهِمْ',
                      latin: 'Wa anzalna ilaikadz-dzikra litubayyina lin-nasi ma nuzzila ilaihim.',
                      terjemahan: 'Kami turunkan Adz-Dzikr (Al-Qur’an) kepadamu agar engkau menerangkan kepada manusia apa yang telah diturunkan kepada mereka.',
                      keterangan: 'Ayat ini menjelaskan tugas Rasulullah ﷺ untuk menerangkan wahyu yang diturunkan kepada manusia.',
                    ),
                  ],
                ),
                EdukasiBlokKonten(
                  jenis: 'tips',
                  judul: 'Cara Belajar Tafsir dengan Baik',
                  items: [
                    'Mulai dari surah pendek yang sering dibaca.',
                    'Gunakan kitab tafsir atau sumber resmi yang tepercaya.',
                    'Perhatikan konteks ayat dan penjelasan ulama.',
                    'Jangan menafsirkan ayat hanya berdasarkan pendapat pribadi.',
                    'Diskusikan hal yang belum dipahami dengan guru atau ahli ilmu.',
                  ],
                ),
                EdukasiBlokKonten(
                  jenis: 'kesimpulan',
                  judul: 'Pelajaran yang Bisa Diambil',
                  isi: 'Ilmu tafsir membantu kita memahami Al-Qur’an secara lebih tepat dan mendalam. Pelajari kandungan ayat melalui sumber yang tepercaya serta ikuti kaidah yang digunakan para ulama.',
                ),
              ],
            ),

            EdukasiMateri(
              id: 'tafsir-surah-asr',
              judul: 'Memahami Kandungan Surah Al-‘Asr',
              ringkasan:
                  'Mempelajari pesan Surah Al-‘Asr tentang waktu, '
                  'iman, amal saleh, serta saling menasihati.',
              pengantar:
                  'Surah Al-‘Asr merupakan surah pendek yang '
                  'mengandung pesan mendalam mengenai kehidupan '
                  'manusia dan pentingnya menggunakan waktu '
                  'dengan sebaik-baiknya.',
              pembahasan: [
                'Allah bersumpah demi masa dalam awal Surah Al-‘Asr. '
                    'Hal ini mengingatkan manusia bahwa waktu '
                    'merupakan sesuatu yang sangat berharga dan '
                    'terus berjalan.',

                'Ayat kedua menjelaskan bahwa manusia berada dalam '
                    'kerugian. Kerugian ini tidak hanya berkaitan '
                    'dengan harta, tetapi juga keadaan manusia '
                    'yang menyia-nyiakan kehidupannya tanpa iman '
                    'dan amal yang benar.',

                'Ayat ketiga menjelaskan empat sifat yang menjadi '
                    'pengecualian dari kerugian, yaitu beriman, '
                    'mengerjakan amal saleh, saling menasihati '
                    'dalam kebenaran, dan saling menasihati '
                    'dalam kesabaran.',

                'Iman menjadi dasar keyakinan seorang muslim. '
                    'Amal saleh merupakan bentuk nyata dari '
                    'keimanan melalui tindakan yang sesuai '
                    'dengan tuntunan agama.',

                'Saling menasihati dalam kebenaran berarti mengajak '
                    'kepada kebaikan dan menjauhi keburukan. '
                    'Sementara saling menasihati dalam kesabaran '
                    'berarti saling menguatkan ketika menjalankan '
                    'ketaatan dan menghadapi kesulitan.',

                'Surah ini mengajarkan bahwa kehidupan yang baik '
                    'tidak cukup hanya dengan keyakinan pribadi. '
                    'Seorang muslim juga berusaha melakukan amal '
                    'saleh dan membantu orang lain tetap berada '
                    'dalam kebaikan.',
              ],
              dalil: [
                EdukasiDalil(
                  sumber: 'QS. Al-‘Asr: 1–3',
                  arab:
                      'وَالْعَصْرِ ۝١ '
                      'إِنَّ الْإِنْسَانَ لَفِي خُسْرٍ ۝٢ '
                      'إِلَّا الَّذِينَ آمَنُوا وَعَمِلُوا الصَّالِحَاتِ '
                      'وَتَوَاصَوْا بِالْحَقِّ وَتَوَاصَوْا بِالصَّبْرِ ۝٣',
                  terjemahan:
                      'Demi masa. Sesungguhnya manusia benar-benar '
                      'berada dalam kerugian, kecuali orang-orang '
                      'yang beriman dan mengerjakan kebajikan serta '
                      'saling menasihati untuk kebenaran dan saling '
                      'menasihati untuk kesabaran.',
                  keterangan:
                      'Surah ini menjelaskan empat prinsip penting '
                      'agar manusia tidak berada dalam kerugian: '
                      'iman, amal saleh, kebenaran, dan kesabaran.',
                ),
              ],
              catatan: [
                'Surah Al-‘Asr terdiri dari tiga ayat dan termasuk '
                    'surah Makkiyah menurut pendapat yang masyhur.',
                'Iman harus diikuti dengan amal saleh.',
                'Nasihat hendaknya disampaikan dengan cara yang '
                    'baik dan penuh kesabaran.',
                'Waktu perlu digunakan untuk kegiatan yang '
                    'bermanfaat dan diridai Allah.',
              ],
              referensi:
                  'Al-Qur’an: QS. Al-‘Asr: 1–3. '
                  'Tafsir Wajiz dan Tafsir Tahlili Kementerian Agama RI.',
              materiTerkait: [
                'Apa Itu Tafsir Al-Qur’an?',
                'Memahami Ayat tentang Ilmu',
                'Keutamaan Mengamalkan Al-Qur’an',
              ],
              blokKonten: [
                EdukasiBlokKonten(
                  jenis: 'paragraf',
                  judul: 'Mengenal Surah Al-‘Asr',
                  isi: 'Surah Al-‘Asr merupakan surah pendek yang terdiri dari tiga ayat. Di dalamnya terdapat pesan penting mengenai waktu, keadaan manusia, dan empat prinsip agar tidak berada dalam kerugian.',
                ),
                EdukasiBlokKonten(
                  jenis: 'dalil',
                  judul: 'Bacaan Surah Al-‘Asr',
                  bacaan: [
                    EdukasiDalil(
                      sumber: 'QS. Al-‘Asr: 1–3',
                      arab: 'وَالْعَصْرِ ۝١ إِنَّ الْإِنْسَانَ لَفِي خُسْرٍ ۝٢ إِلَّا الَّذِينَ آمَنُوا وَعَمِلُوا الصَّالِحَاتِ وَتَوَاصَوْا بِالْحَقِّ وَتَوَاصَوْا بِالصَّبْرِ ۝٣',
                      latin: 'Wal-‘ashr. Innal-insana lafi khusr. Illalladzina amanu wa ‘amilush-shalihati wa tawashau bil-haqqi wa tawashau bish-shabr.',
                      terjemahan: 'Demi masa. Sesungguhnya manusia benar-benar berada dalam kerugian, kecuali orang-orang yang beriman dan mengerjakan kebajikan serta saling menasihati untuk kebenaran dan saling menasihati untuk kesabaran.',
                      keterangan: 'Surah ini menjelaskan empat prinsip penting agar manusia tidak berada dalam kerugian: iman, amal saleh, saling menasihati dalam kebenaran, dan kesabaran.',
                    ),
                  ],
                ),
                EdukasiBlokKonten(
                  jenis: 'paragraf',
                  judul: 'Mengapa Waktu Begitu Penting?',
                  isi: 'Allah bersumpah demi masa pada awal surah ini. Waktu terus berjalan dan tidak dapat diulang. Karena itu, manusia perlu menggunakan waktunya untuk hal-hal yang bermanfaat dan tidak menyia-nyiakan kesempatan untuk berbuat baik.',
                ),
                EdukasiBlokKonten(
                  jenis: 'daftar',
                  judul: 'Empat Prinsip agar Tidak Merugi',
                  items: [
                    'Beriman: memiliki keyakinan yang benar kepada Allah dan ajaran-Nya.',
                    'Beramal saleh: mewujudkan keimanan melalui perbuatan baik sesuai tuntunan agama.',
                    'Saling menasihati dalam kebenaran: mengajak sesama kepada kebaikan dan menjauhi keburukan.',
                    'Saling menasihati dalam kesabaran: saling menguatkan dalam ketaatan dan menghadapi kesulitan.',
                  ],
                ),
                EdukasiBlokKonten(
                  jenis: 'paragraf',
                  judul: 'Menerapkan Pesan Surah Al-‘Asr',
                  isi: 'Keempat prinsip dalam Surah Al-‘Asr saling berkaitan. Iman perlu diwujudkan melalui amal saleh, sementara kebaikan juga perlu dijaga bersama dengan saling mengingatkan dalam kebenaran dan kesabaran.',
                ),
                EdukasiBlokKonten(
                  jenis: 'tips',
                  judul: 'Cara Mengamalkan Surah Al-‘Asr',
                  items: [
                    'Gunakan waktu untuk belajar, bekerja, dan beribadah.',
                    'Biasakan melakukan kebaikan meskipun sederhana.',
                    'Ingatkan teman atau keluarga dengan cara yang santun.',
                    'Bersabar ketika menjalankan kebaikan.',
                    'Lakukan evaluasi terhadap kegiatan sehari-hari.',
                  ],
                ),
                EdukasiBlokKonten(
                  jenis: 'kesimpulan',
                  judul: 'Pelajaran yang Bisa Diambil',
                  isi: 'Surah Al-‘Asr mengajarkan bahwa kehidupan yang baik membutuhkan iman, amal saleh, kepedulian terhadap kebenaran, dan kesabaran. Gunakan waktu sebaik mungkin untuk menjalankan empat prinsip tersebut.',
                ),
              ],
            ),

            EdukasiMateri(
              id: 'tafsir-ayat-ilmu',
              judul: 'Memahami Ayat tentang Ilmu',
              ringkasan:
                  'Mempelajari kedudukan ilmu pengetahuan dan '
                  'keutamaan orang yang berilmu dalam Islam.',
              pengantar:
                  'Islam memberikan perhatian besar terhadap ilmu '
                  'pengetahuan. Al-Qur’an mengajarkan manusia untuk '
                  'belajar, berpikir, dan memahami tanda-tanda '
                  'kebesaran Allah.',
              pembahasan: [
                'Ilmu merupakan salah satu sarana bagi manusia '
                    'untuk mengenali kebenaran dan memahami '
                    'kehidupan. Melalui ilmu, seseorang dapat '
                    'membedakan hal yang bermanfaat dan yang '
                    'membahayakan.',

                'Islam mendorong umatnya untuk terus belajar. '
                    'Ilmu agama membantu seorang muslim memahami '
                    'akidah dan ibadah, sedangkan ilmu yang '
                    'bermanfaat lainnya dapat membantu manusia '
                    'menjalankan kehidupan dengan lebih baik.',

                'Surah Al-Mujadilah ayat 11 menjelaskan bahwa '
                    'Allah mengangkat derajat orang-orang yang '
                    'beriman dan orang-orang yang diberi ilmu '
                    'beberapa derajat.',

                'Keutamaan ilmu harus disertai sikap rendah hati '
                    'dan tanggung jawab. Ilmu seharusnya digunakan '
                    'untuk kebaikan, bukan untuk merendahkan '
                    'atau merugikan orang lain.',

                'Belajar juga membutuhkan kesungguhan dan adab. '
                    'Seorang penuntut ilmu perlu menghargai guru, '
                    'memeriksa kebenaran informasi, serta '
                    'mengamalkan ilmu yang telah dipelajari.',
              ],
              dalil: [
                EdukasiDalil(
                  sumber: 'QS. Al-Mujadilah: 11',
                  arab:
                      'يَرْفَعِ اللَّهُ الَّذِينَ آمَنُوا مِنْكُمْ '
                      'وَالَّذِينَ أُوتُوا الْعِلْمَ دَرَجَاتٍ',
                  terjemahan:
                      'Niscaya Allah akan mengangkat orang-orang '
                      'yang beriman di antaramu dan orang-orang '
                      'yang diberi ilmu beberapa derajat.',
                  keterangan:
                      'Ayat ini menunjukkan kemuliaan iman dan '
                      'ilmu. Keutamaan tersebut harus disertai '
                      'ketaatan kepada Allah.',
                ),
              ],
              catatan: [
                'Ilmu yang bermanfaat seharusnya membawa seseorang '
                    'kepada kebaikan dan tanggung jawab.',
                'Tidak semua informasi yang beredar dapat langsung '
                    'dianggap benar. Perlu dilakukan pemeriksaan '
                    'terhadap sumbernya.',
                'Keutamaan ilmu bukan alasan untuk bersikap sombong '
                    'atau merendahkan orang lain.',
              ],
              referensi:
                  'Al-Qur’an: QS. Al-Mujadilah: 11. '
                  'Tafsir Wajiz dan Tafsir Tahlili Kementerian Agama RI.',
              materiTerkait: [
                'Apa Itu Al-Qur’an?',
                'Wahyu Pertama kepada Nabi Muhammad ﷺ',
                'Belajar dan Mengajarkan Al-Qur’an',
              ],
              blokKonten: [
                EdukasiBlokKonten(
                  jenis: 'paragraf',
                  judul: 'Ilmu dalam Pandangan Islam',
                  isi: 'Islam memberikan perhatian besar terhadap ilmu pengetahuan. Melalui ilmu, manusia dapat mengenali kebenaran, memahami kehidupan, dan menjalankan tanggung jawabnya dengan lebih baik.',
                ),
                EdukasiBlokKonten(
                  jenis: 'dalil',
                  judul: 'Allah Mengangkat Derajat Orang Berilmu',
                  bacaan: [
                    EdukasiDalil(
                      sumber: 'QS. Al-Mujadilah: 11',
                      arab: 'يَرْفَعِ اللَّهُ الَّذِينَ آمَنُوا مِنْكُمْ وَالَّذِينَ أُوتُوا الْعِلْمَ دَرَجَاتٍ',
                      latin: 'Yarfa‘illahu alladzina amanu minkum walladzina utul-‘ilma darajat.',
                      terjemahan: 'Niscaya Allah akan mengangkat orang-orang yang beriman di antaramu dan orang-orang yang diberi ilmu beberapa derajat.',
                      keterangan: 'Ayat ini menunjukkan kemuliaan iman dan ilmu. Keutamaan tersebut harus disertai ketaatan kepada Allah.',
                    ),
                  ],
                ),
                EdukasiBlokKonten(
                  jenis: 'daftar',
                  judul: 'Peran Ilmu dalam Kehidupan',
                  items: [
                    'Membantu memahami ajaran agama dengan benar.',
                    'Membimbing manusia membedakan hal yang bermanfaat dan membahayakan.',
                    'Mendorong perkembangan pengetahuan dan kehidupan masyarakat.',
                    'Membantu menyelesaikan persoalan melalui pemikiran yang tepat.',
                    'Menjadi sarana memberikan manfaat kepada sesama.',
                  ],
                ),
                EdukasiBlokKonten(
                  jenis: 'paragraf',
                  judul: 'Ilmu Harus Disertai Adab',
                  isi: 'Memiliki ilmu bukan alasan untuk merasa lebih tinggi daripada orang lain. Ilmu perlu disertai sikap rendah hati, tanggung jawab, kejujuran, dan kesediaan untuk terus belajar.',
                ),
                EdukasiBlokKonten(
                  jenis: 'daftar',
                  judul: 'Adab Seorang Penuntut Ilmu',
                  items: [
                    'Meluruskan niat dalam belajar.',
                    'Menghormati guru dan menghargai sesama pelajar.',
                    'Memeriksa kebenaran informasi sebelum mempercayainya.',
                    'Tidak menggunakan ilmu untuk merendahkan orang lain.',
                    'Berusaha mengamalkan ilmu yang telah dipelajari.',
                  ],
                ),
                EdukasiBlokKonten(
                  jenis: 'tips',
                  judul: 'Membangun Kebiasaan Menuntut Ilmu',
                  items: [
                    'Biasakan membaca dan mencari pengetahuan baru.',
                    'Buat catatan dari hal-hal penting yang dipelajari.',
                    'Bertanya ketika menemukan sesuatu yang belum dipahami.',
                    'Pilih sumber belajar yang dapat dipercaya.',
                    'Bagikan ilmu yang bermanfaat dengan cara yang baik.',
                  ],
                ),
                EdukasiBlokKonten(
                  jenis: 'kesimpulan',
                  judul: 'Pelajaran yang Bisa Diambil',
                  isi: 'Ilmu merupakan karunia yang perlu disyukuri dan dimanfaatkan untuk kebaikan. Semakin banyak ilmu yang dipelajari, semakin besar pula tanggung jawab untuk menggunakannya secara bijak dan bermanfaat.',
                ),
              ],
            ),
          ],
        ),
      ],
    ),

    EdukasiKategori(
      id: 'fiqih',
      judul: 'Fiqih Islam',
      deskripsi: 'Memahami aturan dan tata cara ibadah serta kehidupan sehari-hari dalam Islam.',
      pengantar: 'Yuk, pelajari bagaimana Islam membimbing kita dalam beribadah dan menjalani kehidupan sehari-hari. Mulai dari bersuci, shalat, puasa, hingga ibadah haji dan qurban.',
      warna: '0xFF2F80ED',
      ikon: 'menu_book',
      subkategori: [
        // =====================================================
        // 1. THAHARAH
        // =====================================================
        EdukasiSubkategori(
          id: 'fiqih-thaharah',
          judul: 'Thaharah (Bersuci)',
          deskripsi: 'Mengenal kebersihan dan cara bersuci sebelum beribadah.',
          materi: [
            EdukasiMateri(
              id: 'pengertian-thaharah',
              judul: 'Mengenal Thaharah',
              ringkasan: 'Thaharah adalah bersuci dari hadas dan najis sebagai bagian dari persiapan menjalankan ibadah.',
              pengantar: 'Sebelum melaksanakan ibadah tertentu, seorang Muslim perlu memperhatikan kebersihan dan kesucian dirinya. Inilah yang dipelajari dalam pembahasan thaharah.',
              pembahasan: [
                'Secara umum, thaharah berarti bersuci. Dalam pembahasan fikih, thaharah berkaitan dengan menghilangkan hadas dan najis sesuai ketentuan syariat.',
                'Hadas adalah keadaan tidak suci secara hukum yang menghalangi seseorang melakukan ibadah tertentu. Hadas kecil disucikan dengan wudhu, sedangkan hadas besar disucikan dengan mandi wajib.',
                'Najis adalah benda atau sesuatu yang dinilai tidak suci menurut ketentuan fikih. Cara menyucikannya disesuaikan dengan jenis najis dan ketentuan mazhab yang diikuti.',
                'Air merupakan salah satu alat utama untuk bersuci. Islam juga memberikan keringanan berupa tayamum ketika terdapat alasan yang dibenarkan syariat, seperti tidak menemukan air atau tidak dapat menggunakannya karena kondisi tertentu.',
                'Thaharah bukan hanya tentang kebersihan fisik, tetapi juga mengajarkan kedisiplinan dan kesiapan seorang Muslim dalam beribadah.',
              ],
              dalil: [
                EdukasiDalil(
                  sumber: 'QS. Al-Baqarah: 222',
                  arab: 'إِنَّ اللَّهَ يُحِبُّ التَّوَّابِينَ وَيُحِبُّ الْمُتَطَهِّرِينَ',
                  latin:
                      'Innallaha yuhibbut-tawwabina wa yuhibbul-mutathahhirin.',
                  terjemahan: 'Sesungguhnya Allah menyukai orang-orang yang bertobat dan menyukai orang-orang yang menyucikan diri.',
                  keterangan:
                      'Ayat ini menunjukkan keutamaan menjaga kesucian diri.',
                ),
              ],
              catatan: [
                'Hadas dan najis merupakan dua hal yang berbeda dalam pembahasan fikih.',
                'Cara bersuci dapat memiliki perincian berbeda menurut mazhab.',
                'Jangan menyamakan kebersihan biasa dengan seluruh ketentuan suci secara fikih.',
              ],
              referensi: 'Al-Qur’an, QS. Al-Baqarah: 222; kitab-kitab fikih tentang thaharah.',
              materiTerkait: ['tata-cara-wudhu', 'tata-cara-shalat'],
              blokKonten: [
                EdukasiBlokKonten(
                  jenis: 'paragraf',
                  judul: 'Apa Itu Thaharah?',
                  isi: 'Thaharah berarti bersuci. Dalam fikih, thaharah membahas cara menghilangkan hadas dan najis agar seorang Muslim dapat menjalankan ibadah sesuai ketentuan syariat.',
                ),
                EdukasiBlokKonten(
                  jenis: 'daftar',
                  judul: 'Dua Hal yang Dipelajari dalam Thaharah',
                  items: [
                    'Hadas: keadaan tidak suci secara hukum yang disucikan dengan wudhu atau mandi wajib sesuai jenisnya.',
                    'Najis: benda yang dinilai tidak suci menurut ketentuan fikih dan perlu dibersihkan dengan cara yang sesuai.',
                  ],
                ),
                EdukasiBlokKonten(
                  jenis: 'paragraf',
                  judul: 'Sarana untuk Bersuci',
                  isi: 'Air suci dan menyucikan merupakan sarana utama untuk bersuci. Dalam kondisi tertentu yang dibenarkan syariat, tayamum dapat menjadi pengganti wudhu atau mandi wajib.',
                ),
                EdukasiBlokKonten(
                  jenis: 'dalil',
                  judul: 'Allah Menyukai Orang yang Bersuci',
                  bacaan: [
                    EdukasiDalil(
                      sumber: 'QS. Al-Baqarah: 222',
                      arab: 'إِنَّ اللَّهَ يُحِبُّ التَّوَّابِينَ وَيُحِبُّ الْمُتَطَهِّرِينَ',
                      latin: 'Innallaha yuhibbut-tawwabina wa yuhibbul-mutathahhirin.',
                      terjemahan: 'Sesungguhnya Allah menyukai orang-orang yang bertobat dan menyukai orang-orang yang menyucikan diri.',
                      keterangan: 'Ayat ini menunjukkan keutamaan menjaga kesucian diri.',
                    ),
                  ],
                ),
                EdukasiBlokKonten(
                  jenis: 'tips',
                  judul: 'Hal yang Perlu Diingat',
                  items: [
                    'Bedakan antara hadas dan najis karena keduanya memiliki cara penyucian berbeda.',
                    'Pelajari cara bersuci sesuai kondisi dan kebutuhan ibadah.',
                    'Perhatikan perbedaan ketentuan fikih yang mungkin berlaku di antara mazhab.',
                  ],
                ),
                EdukasiBlokKonten(
                  jenis: 'kesimpulan',
                  judul: 'Inti Pembelajaran',
                  isi: 'Thaharah mengajarkan pentingnya menjaga kesucian diri, pakaian, dan tempat agar ibadah dapat dilaksanakan dengan baik.',
                ),
              ],
            ),
            EdukasiMateri(
              id: 'tata-cara-wudhu',
              judul: 'Tata Cara dan Rukun Wudhu',
              ringkasan: 'Wudhu adalah cara bersuci dari hadas kecil dengan membasuh dan mengusap anggota tubuh tertentu.',
              pengantar: 'Wudhu menjadi bagian penting dalam persiapan shalat. Mari kenali urutan dan bagian yang wajib diperhatikan ketika berwudhu.',
              pembahasan: [
                'Wudhu dilakukan menggunakan air yang suci dan menyucikan. Tujuannya adalah menghilangkan hadas kecil sebagai syarat untuk melaksanakan ibadah tertentu.',
                'Dalam mazhab Syafi’i, rukun wudhu terdiri dari enam perkara: niat, membasuh wajah, membasuh kedua tangan sampai siku, mengusap sebagian kepala, membasuh kedua kaki sampai mata kaki, dan tertib.',
                'Selain rukun, terdapat amalan sunnah dalam wudhu, seperti membaca basmalah, berkumur, membersihkan hidung, membasuh anggota wudhu sebanyak tiga kali, dan berdoa setelah selesai.',
                'Wudhu perlu dilakukan dengan memperhatikan bagian tubuh yang wajib terkena air. Pastikan tidak ada penghalang yang mencegah air mencapai kulit pada anggota wudhu.',
                'Jika seseorang mengalami keadaan yang membatalkan wudhu, ia perlu berwudhu kembali sebelum melaksanakan shalat.',
              ],
              dalil: [
                EdukasiDalil(
                  sumber: 'QS. Al-Ma’idah: 6',
                  arab: 'يَا أَيُّهَا الَّذِينَ آمَنُوا إِذَا قُمْتُمْ إِلَى الصَّلَاةِ فَاغْسِلُوا وُجُوهَكُمْ وَأَيْدِيَكُمْ إِلَى الْمَرَافِقِ وَامْسَحُوا بِرُءُوسِكُمْ وَأَرْجُلَكُمْ إِلَى الْكَعْبَيْنِ',
                  latin: 'Ya ayyuhalladzina amanu idza qumtum ilash-shalati faghsilu wujuhakum wa aidiyakum ilal-marafiqi wamsahu biru\'usikum wa arjulakum ilal-ka\'bain.',
                  terjemahan: 'Wahai orang-orang yang beriman, apabila kamu hendak melaksanakan shalat, maka basuhlah wajahmu dan tanganmu sampai siku, usaplah kepalamu, dan basuhlah kedua kakimu sampai kedua mata kaki.',
                  keterangan:
                      'Ayat ini menjadi dasar utama ketentuan anggota wudhu.',
                ),
              ],
              catatan: [
                'Urutan rukun wudhu yang dijelaskan di sini mengikuti mazhab Syafi’i.',
                'Terdapat perbedaan perincian rukun wudhu di antara mazhab fikih.',
                'Pembatal wudhu juga memiliki beberapa perincian yang dapat berbeda menurut mazhab.',
              ],
              referensi:
                  'Al-Qur’an, QS. Al-Ma’idah: 6; pembahasan fikih thaharah.',
              materiTerkait: ['pengertian-thaharah', 'tata-cara-shalat'],
              blokKonten: [
                EdukasiBlokKonten(
                  jenis: 'paragraf',
                  judul: 'Mengenal Wudhu',
                  isi: 'Wudhu adalah cara bersuci dari hadas kecil menggunakan air yang suci dan menyucikan. Wudhu menjadi salah satu persiapan penting sebelum melaksanakan shalat.',
                ),
                EdukasiBlokKonten(
                  jenis: 'langkah',
                  judul: 'Enam Rukun Wudhu',
                  items: [
                    'Niat berwudhu.',
                    'Membasuh seluruh wajah.',
                    'Membasuh kedua tangan hingga siku.',
                    'Mengusap sebagian kepala.',
                    'Membasuh kedua kaki hingga mata kaki.',
                    'Melaksanakan seluruh rukun secara tertib.',
                  ],
                ),
                EdukasiBlokKonten(
                  jenis: 'daftar',
                  judul: 'Amalan Sunnah Wudhu',
                  items: [
                    'Membaca basmalah.',
                    'Mencuci kedua telapak tangan.',
                    'Berkumur dan membersihkan hidung.',
                    'Mendahulukan anggota tubuh bagian kanan.',
                    'Mengulangi basuhan sebanyak tiga kali.',
                    'Membaca doa setelah berwudhu.',
                  ],
                ),
                EdukasiBlokKonten(
                  jenis: 'paragraf',
                  judul: 'Perhatikan Kesempurnaan Wudhu',
                  isi: 'Pastikan air mengenai seluruh bagian anggota wudhu yang wajib dibasuh. Jangan sampai ada penghalang yang mencegah air mencapai kulit, seperti lapisan bahan tertentu yang kedap air.',
                ),
                EdukasiBlokKonten(
                  jenis: 'dalil',
                  judul: 'Perintah Berwudhu',
                  bacaan: [
                    EdukasiDalil(
                      sumber: 'QS. Al-Ma’idah: 6',
                      arab: 'يَا أَيُّهَا الَّذِينَ آمَنُوا إِذَا قُمْتُمْ إِلَى الصَّلَاةِ فَاغْسِلُوا وُجُوهَكُمْ وَأَيْدِيَكُمْ إِلَى الْمَرَافِقِ وَامْسَحُوا بِرُءُوسِكُمْ وَأَرْجُلَكُمْ إِلَى الْكَعْبَيْنِ',
                      latin: 'Ya ayyuhalladzina amanu idza qumtum ilash-shalati faghsilu wujuhakum wa aidiyakum ilal-marafiqi wamsahu biru\'usikum wa arjulakum ilal-ka\'bain.',
                      terjemahan: 'Wahai orang-orang yang beriman, apabila kamu hendak melaksanakan shalat, maka basuhlah wajahmu dan tanganmu sampai siku, usaplah kepalamu, dan basuhlah kedua kakimu sampai kedua mata kaki.',
                      keterangan: 'Ayat ini menjadi dasar utama ketentuan anggota wudhu.',
                    ),
                  ],
                ),
                EdukasiBlokKonten(
                  jenis: 'kesimpulan',
                  judul: 'Inti Pembelajaran',
                  isi: 'Wudhu perlu dilakukan dengan memperhatikan rukun, urutan, dan kesempurnaan basuhan. Dalam materi ini, urutan rukun mengikuti mazhab Syafi’i.',
                ),
              ],
            ),
          ],
        ),

        // =====================================================
        // 2. SHALAT
        // =====================================================
        EdukasiSubkategori(
          id: 'fiqih-shalat',
          judul: 'Shalat',
          deskripsi: 'Memahami kewajiban, ketentuan, dan pelaksanaan shalat.',
          materi: [
            EdukasiMateri(
              id: 'mengenal-shalat',
              judul: 'Mengenal Shalat dan Ketentuannya',
              ringkasan: 'Shalat lima waktu merupakan kewajiban utama bagi setiap Muslim yang telah memenuhi syarat kewajiban.',
              pengantar: 'Shalat bukan sekadar rutinitas harian. Ibadah ini merupakan bentuk hubungan seorang hamba dengan Allah dan menjadi salah satu rukun Islam.',
              pembahasan: [
                'Secara istilah, shalat merupakan ibadah yang terdiri dari perkataan dan perbuatan tertentu, diawali dengan takbiratul ihram dan diakhiri dengan salam.',
                'Shalat lima waktu yang wajib dilaksanakan adalah Subuh, Zuhur, Asar, Magrib, dan Isya. Setiap shalat memiliki jumlah rakaat yang telah ditentukan.',
                'Syarat wajib shalat berkaitan dengan keadaan seseorang, seperti beragama Islam, balig, dan berakal. Adapun syarat sah shalat mencakup kesucian dari hadas dan najis, menutup aurat, masuk waktu, serta menghadap kiblat sesuai kemampuan.',
                'Dalam mazhab Syafi’i, rukun shalat mencakup niat, takbiratul ihram, berdiri bagi yang mampu, membaca Al-Fatihah, rukuk, iktidal, sujud, duduk di antara dua sujud, tuma’ninah, tasyahud akhir, duduk tasyahud akhir, membaca shalawat kepada Nabi, salam pertama, dan tertib.',
                'Shalat perlu dilakukan dengan tenang dan penuh kesadaran. Tuma’ninah berarti memberikan ketenangan pada setiap gerakan sesuai ketentuan shalat.',
              ],
              dalil: [
                EdukasiDalil(
                  sumber: 'QS. Al-Baqarah: 43',
                  arab: 'وَأَقِيمُوا الصَّلَاةَ وَآتُوا الزَّكَاةَ وَارْكَعُوا مَعَ الرَّاكِعِينَ',
                  latin: 'Wa aqimush-shalata wa atuz-zakata warka\'u ma\'ar-raki\'in.',
                  terjemahan: 'Tegakkanlah shalat, tunaikanlah zakat, dan rukuklah beserta orang-orang yang rukuk.',
                  keterangan:
                      'Ayat ini memuat perintah untuk menegakkan shalat.',
                ),
              ],
              catatan: [
                'Perincian rukun shalat yang disebutkan mengikuti mazhab Syafi’i.',
                'Orang yang memiliki keterbatasan fisik tetap melaksanakan shalat sesuai kemampuannya.',
                'Jumlah rakaat shalat wajib adalah Subuh 2, Zuhur 4, Asar 4, Magrib 3, dan Isya 4.',
              ],
              referensi:
                  'Al-Qur’an, QS. Al-Baqarah: 43; pembahasan fikih shalat.',
              materiTerkait: ['tata-cara-wudhu', 'shalat-berjamaah'],
              blokKonten: [
                EdukasiBlokKonten(
                  jenis: 'paragraf',
                  judul: 'Apa Itu Shalat?',
                  isi: 'Shalat adalah ibadah yang terdiri dari perkataan dan gerakan tertentu, diawali dengan takbiratul ihram dan diakhiri dengan salam. Shalat menjadi salah satu rukun Islam dan kewajiban utama seorang Muslim.',
                ),
                EdukasiBlokKonten(
                  jenis: 'daftar',
                  judul: 'Lima Shalat Wajib',
                  items: [
                    'Subuh: 2 rakaat.',
                    'Zuhur: 4 rakaat.',
                    'Asar: 4 rakaat.',
                    'Magrib: 3 rakaat.',
                    'Isya: 4 rakaat.',
                  ],
                ),
                EdukasiBlokKonten(
                  jenis: 'daftar',
                  judul: 'Syarat Sah Shalat',
                  items: [
                    'Suci dari hadas.',
                    'Suci badan, pakaian, dan tempat dari najis.',
                    'Menutup aurat.',
                    'Telah masuk waktu shalat.',
                    'Menghadap kiblat sesuai kemampuan.',
                  ],
                ),
                EdukasiBlokKonten(
                  jenis: 'paragraf',
                  judul: 'Mengenal Rukun Shalat',
                  isi: 'Dalam mazhab Syafi’i, rukun shalat meliputi niat, takbiratul ihram, berdiri bagi yang mampu, membaca Al-Fatihah, rukuk, iktidal, sujud, duduk di antara dua sujud, tuma’ninah, tasyahud akhir, duduk tasyahud akhir, membaca shalawat kepada Nabi, salam pertama, dan tertib.',
                ),
                EdukasiBlokKonten(
                  jenis: 'dalil',
                  judul: 'Perintah Menegakkan Shalat',
                  bacaan: [
                    EdukasiDalil(
                      sumber: 'QS. Al-Baqarah: 43',
                      arab: 'وَأَقِيمُوا الصَّلَاةَ وَآتُوا الزَّكَاةَ وَارْكَعُوا مَعَ الرَّاكِعِينَ',
                      latin: 'Wa aqimush-shalata wa atuz-zakata warka\'u ma\'ar-raki\'in.',
                      terjemahan: 'Tegakkanlah shalat, tunaikanlah zakat, dan rukuklah beserta orang-orang yang rukuk.',
                      keterangan:
                          'Ayat ini memuat perintah untuk menegakkan shalat.',
                    ),
                  ],
                ),
                EdukasiBlokKonten(
                  jenis: 'tips',
                  judul: 'Biasakan Shalat dengan Baik',
                  items: [
                    'Usahakan shalat di awal waktu.',
                    'Pastikan pakaian dan tempat shalat bersih.',
                    'Lakukan setiap gerakan dengan tuma’ninah.',
                    'Pahami bacaan shalat agar ibadah lebih khusyuk.',
                  ],
                ),
                EdukasiBlokKonten(
                  jenis: 'kesimpulan',
                  judul: 'Inti Pembelajaran',
                  isi: 'Shalat bukan sekadar rutinitas, melainkan bentuk ketaatan dan hubungan seorang hamba dengan Allah SWT.',
                ),
              ],
            ),
            EdukasiMateri(
              id: 'shalat-berjamaah',
              judul: 'Keutamaan Shalat Berjamaah',
              ringkasan: 'Shalat berjamaah adalah shalat yang dilakukan bersama-sama dengan seorang imam dan makmum.',
              pengantar: 'Selain melaksanakan shalat sendiri, umat Islam juga dianjurkan untuk menjaga kebersamaan melalui shalat berjamaah.',
              pembahasan: [
                'Shalat berjamaah dilaksanakan dengan mengikuti seorang imam. Orang yang mengikuti imam disebut makmum.',
                'Dalam shalat berjamaah, makmum harus mengikuti gerakan imam dan tidak mendahuluinya. Hal ini mengajarkan kedisiplinan serta keteraturan dalam beribadah.',
                'Shalat berjamaah memiliki keutamaan yang besar. Rasulullah SAW menjelaskan bahwa shalat berjamaah lebih utama daripada shalat sendirian dengan keutamaan dua puluh tujuh derajat.',
                'Shalat berjamaah dapat dilakukan di masjid, musala, maupun tempat lain yang memenuhi ketentuan. Umat Islam juga dianjurkan menjaga kerapian dan kelurusan saf.',
                'Melalui shalat berjamaah, umat Islam dapat mempererat persaudaraan, saling mengenal, dan membangun kebersamaan.',
              ],
              dalil: [
                EdukasiDalil(
                  sumber: 'HR. Bukhari dan Muslim',
                  arab: '',
                  latin: '',
                  terjemahan: 'Shalat berjamaah lebih utama daripada shalat sendirian dengan dua puluh tujuh derajat.',
                  keterangan:
                      'Hadis ini menjelaskan keutamaan shalat berjamaah.',
                ),
              ],
              catatan: [
                'Hukum shalat berjamaah memiliki perincian dan perbedaan pendapat di antara ulama.',
                'Makmum hendaknya mengikuti imam, bukan mendahului gerakannya.',
                'Keutamaan berjamaah tidak mengurangi pentingnya menjaga kekhusyukan shalat.',
              ],
              referensi:
                  'HR. Bukhari dan Muslim tentang keutamaan shalat berjamaah.',
              materiTerkait: ['mengenal-shalat', 'tata-cara-wudhu'],
              blokKonten: [
                EdukasiBlokKonten(
                  jenis: 'paragraf',
                  judul: 'Apa Itu Shalat Berjamaah?',
                  isi: 'Shalat berjamaah adalah shalat yang dilaksanakan bersama-sama dengan seorang imam dan satu atau lebih makmum. Ibadah ini mengajarkan kebersamaan, kedisiplinan, dan persaudaraan.',
                ),
                EdukasiBlokKonten(
                  jenis: 'daftar',
                  judul: 'Mengenal Peran dalam Jamaah',
                  items: [
                    'Imam: orang yang memimpin pelaksanaan shalat.',
                    'Makmum: orang yang mengikuti imam.',
                    'Saf: barisan jamaah yang diatur dengan rapi dan lurus.',
                  ],
                ),
                EdukasiBlokKonten(
                  jenis: 'paragraf',
                  judul: 'Keutamaan Shalat Berjamaah',
                  isi: 'Rasulullah SAW menjelaskan bahwa shalat berjamaah memiliki keutamaan lebih besar dibandingkan shalat sendirian, yaitu dua puluh tujuh derajat dalam hadis yang diriwayatkan oleh Bukhari dan Muslim.',
                ),
                EdukasiBlokKonten(
                  jenis: 'bacaan',
                  judul: 'Hadis Keutamaan Berjamaah',
                  bacaan: [
                    EdukasiDalil(
                      sumber: 'HR. Bukhari dan Muslim',
                      arab: '',
                      latin: '',
                      terjemahan: 'Shalat berjamaah lebih utama daripada shalat sendirian dengan dua puluh tujuh derajat.',
                      keterangan:
                          'Hadis ini menjelaskan keutamaan shalat berjamaah.',
                    ),
                  ],
                ),
                EdukasiBlokKonten(
                  jenis: 'tips',
                  judul: 'Adab Ketika Berjamaah',
                  items: [
                    'Datang ke tempat shalat dengan tertib.',
                    'Meluruskan dan merapatkan saf.',
                    'Mengikuti gerakan imam dan tidak mendahuluinya.',
                    'Menjaga ketenangan selama shalat berlangsung.',
                    'Menghormati jamaah lainnya.',
                  ],
                ),
                EdukasiBlokKonten(
                  jenis: 'kesimpulan',
                  judul: 'Inti Pembelajaran',
                  isi: 'Shalat berjamaah mengajarkan bahwa ibadah tidak hanya mendekatkan diri kepada Allah, tetapi juga mempererat hubungan antarsesama Muslim.',
                ),
              ],
            ),
          ],
        ),

        // =====================================================
        // 3. PUASA
        // =====================================================
        EdukasiSubkategori(
          id: 'fiqih-puasa',
          judul: 'Puasa',
          deskripsi: 'Mempelajari ketentuan puasa wajib dan hal-hal yang berkaitan dengannya.',
          materi: [
            EdukasiMateri(
              id: 'mengenal-puasa',
              judul: 'Mengenal Puasa Ramadan',
              ringkasan: 'Puasa Ramadan adalah ibadah wajib dengan menahan diri dari hal-hal yang membatalkan sejak terbit fajar hingga terbenam matahari.',
              pengantar: 'Ramadan menjadi kesempatan bagi umat Islam untuk meningkatkan ibadah, melatih kesabaran, dan memperbaiki diri.',
              pembahasan: [
                'Puasa secara umum adalah menahan diri dari hal-hal yang membatalkan puasa sejak terbit fajar hingga terbenam matahari, disertai niat dan memenuhi ketentuan syariat.',
                'Puasa Ramadan diwajibkan kepada setiap Muslim yang memenuhi syarat kewajiban puasa. Orang yang memiliki uzur tertentu dapat memperoleh keringanan sesuai ketentuan syariat.',
                'Niat merupakan bagian penting dalam puasa. Dalam mazhab Syafi’i, niat puasa wajib Ramadan dilakukan pada malam hari untuk setiap hari puasa.',
                'Selain menahan lapar dan haus, orang yang berpuasa dianjurkan menjaga lisan, perilaku, serta menjauhi perbuatan yang mengurangi nilai ibadah.',
                'Sahur dan menyegerakan berbuka ketika matahari telah terbenam merupakan amalan yang dianjurkan dalam menjalankan puasa.',
              ],
              dalil: [
                EdukasiDalil(
                  sumber: 'QS. Al-Baqarah: 183',
                  arab: 'يَا أَيُّهَا الَّذِينَ آمَنُوا كُتِبَ عَلَيْكُمُ الصِّيَامُ كَمَا كُتِبَ عَلَى الَّذِينَ مِنْ قَبْلِكُمْ لَعَلَّكُمْ تَتَّقُونَ',
                  latin: 'Ya ayyuhalladzina amanu kutiba \'alaikumush-shiyamu kama kutiba \'alalladzina min qablikum la\'allakum tattaqun.',
                  terjemahan: 'Wahai orang-orang yang beriman, diwajibkan atas kamu berpuasa sebagaimana diwajibkan atas orang-orang sebelum kamu agar kamu bertakwa.',
                  keterangan:
                      'Ayat ini menjadi dasar kewajiban puasa bagi umat Islam.',
                ),
              ],
              catatan: [
                'Puasa Ramadan merupakan salah satu rukun Islam.',
                'Ketentuan niat dan beberapa perincian puasa dapat berbeda menurut mazhab.',
                'Orang sakit, musafir, dan orang dengan kondisi tertentu memiliki ketentuan keringanan tersendiri.',
              ],
              referensi:
                  'Al-Qur’an, QS. Al-Baqarah: 183–185; pembahasan fikih puasa.',
              materiTerkait: ['hal-yang-membatalkan-puasa', 'zakat-fitrah'],
              blokKonten: [
                EdukasiBlokKonten(
                  jenis: 'paragraf',
                  judul: 'Apa Itu Puasa Ramadan?',
                  isi: 'Puasa Ramadan adalah ibadah wajib dengan menahan diri dari hal-hal yang membatalkan puasa sejak terbit fajar hingga terbenam matahari, disertai niat dan memenuhi ketentuan syariat.',
                ),
                EdukasiBlokKonten(
                  jenis: 'daftar',
                  judul: 'Tujuan dan Hikmah Puasa',
                  items: [
                    'Melatih kesabaran dan pengendalian diri.',
                    'Meningkatkan ketakwaan kepada Allah.',
                    'Menumbuhkan kepedulian kepada orang yang membutuhkan.',
                    'Membiasakan diri menjaga perkataan dan perbuatan.',
                  ],
                ),
                EdukasiBlokKonten(
                  jenis: 'daftar',
                  judul: 'Amalan yang Dianjurkan',
                  items: [
                    'Melaksanakan sahur.',
                    'Menyegerakan berbuka ketika matahari telah terbenam.',
                    'Memperbanyak membaca Al-Qur’an.',
                    'Memperbanyak doa dan sedekah.',
                    'Menjaga lisan dan perilaku.',
                  ],
                ),
                EdukasiBlokKonten(
                  jenis: 'paragraf',
                  judul: 'Pentingnya Niat',
                  isi: 'Niat merupakan bagian penting dalam puasa. Dalam mazhab Syafi’i, niat puasa wajib Ramadan dilakukan pada malam hari untuk setiap hari puasa.',
                ),
                EdukasiBlokKonten(
                  jenis: 'dalil',
                  judul: 'Perintah Berpuasa',
                  bacaan: [
                    EdukasiDalil(
                      sumber: 'QS. Al-Baqarah: 183',
                      arab: 'يَا أَيُّهَا الَّذِينَ آمَنُوا كُتِبَ عَلَيْكُمُ الصِّيَامُ كَمَا كُتِبَ عَلَى الَّذِينَ مِنْ قَبْلِكُمْ لَعَلَّكُمْ تَتَّقُونَ',
                      latin: 'Ya ayyuhalladzina amanu kutiba \'alaikumush-shiyamu kama kutiba \'alalladzina min qablikum la\'allakum tattaqun.',
                      terjemahan: 'Wahai orang-orang yang beriman, diwajibkan atas kamu berpuasa sebagaimana diwajibkan atas orang-orang sebelum kamu agar kamu bertakwa.',
                      keterangan: 'Ayat ini menjadi dasar kewajiban puasa bagi umat Islam.',
                    ),
                  ],
                ),
                EdukasiBlokKonten(
                  jenis: 'kesimpulan',
                  judul: 'Inti Pembelajaran',
                  isi: 'Puasa Ramadan bukan hanya menahan lapar dan haus, tetapi juga melatih ketakwaan, kesabaran, dan kepedulian kepada sesama.',
                ),
              ],
            ),
            EdukasiMateri(
              id: 'hal-yang-membatalkan-puasa',
              judul: 'Hal yang Membatalkan Puasa',
              ringkasan: 'Puasa memiliki sejumlah hal yang dapat membatalkannya dan perlu dipahami agar ibadah dijalankan dengan benar.',
              pengantar: 'Memahami pembatal puasa membantu kita lebih berhati-hati selama Ramadan, tanpa perlu merasa khawatir terhadap hal-hal yang sebenarnya tidak membatalkan puasa.',
              pembahasan: [
                'Dalam pembahasan fikih, makan dan minum dengan sengaja pada siang hari Ramadan termasuk hal yang membatalkan puasa.',
                'Hubungan suami istri pada siang hari Ramadan juga membatalkan puasa dan memiliki ketentuan konsekuensi khusus.',
                'Muntah dengan sengaja termasuk pembatal puasa menurut ketentuan fikih. Adapun muntah yang terjadi tanpa disengaja memiliki hukum berbeda.',
                'Haid dan nifas menyebabkan seorang perempuan tidak menjalankan puasa. Puasa Ramadan yang ditinggalkan karena haid atau nifas wajib diqadha setelah Ramadan.',
                'Orang yang membatalkan puasa karena uzur tertentu, seperti sakit atau perjalanan, memiliki ketentuan qadha atau ketentuan lain sesuai keadaan dan penjelasan fikih.',
                'Tidak semua aktivitas yang dilakukan ketika berpuasa membatalkan puasa. Karena itu, penting mempelajari penjelasan fikih secara benar dan tidak mudah menyimpulkan hukum.',
              ],
              dalil: [
                EdukasiDalil(
                  sumber: 'QS. Al-Baqarah: 187',
                  arab: 'وَكُلُوا وَاشْرَبُوا حَتَّىٰ يَتَبَيَّنَ لَكُمُ الْخَيْطُ الْأَبْيَضُ مِنَ الْخَيْطِ الْأَسْوَدِ مِنَ الْفَجْرِ ثُمَّ أَتِمُّوا الصِّيَامَ إِلَى اللَّيْلِ',
                  latin: 'Wa kulu wasyrabu hatta yatabayyana lakumul-khaitul-abyadhu minal-khaitil-aswadi minal-fajr, tsumma atimmush-shiyama ilal-lail.',
                  terjemahan: 'Makan dan minumlah hingga jelas bagimu perbedaan antara benang putih dan benang hitam, yaitu fajar. Kemudian sempurnakanlah puasa sampai malam.',
                  keterangan: 'Ayat ini menjelaskan batas waktu puasa dari terbit fajar hingga malam.',
                ),
              ],
              catatan: [
                'Perincian pembatal puasa memiliki perbedaan pendapat di antara mazhab.',
                'Qadha adalah mengganti puasa wajib yang ditinggalkan pada hari lain.',
                'Fidyah dan kafarat memiliki sebab serta ketentuan yang berbeda; tidak semua orang yang batal puasa wajib membayarnya.',
              ],
              referensi:
                  'Al-Qur’an, QS. Al-Baqarah: 187; pembahasan fikih puasa.',
              materiTerkait: ['mengenal-puasa', 'zakat-fitrah'],
              blokKonten: [
                EdukasiBlokKonten(
                  jenis: 'paragraf',
                  judul: 'Mengapa Perlu Memahaminya?',
                  isi: 'Memahami hal-hal yang membatalkan puasa membantu seorang Muslim menjalankan ibadah dengan lebih tenang dan berhati-hati. Tidak semua aktivitas sehari-hari membatalkan puasa.',
                ),
                EdukasiBlokKonten(
                  jenis: 'daftar',
                  judul: 'Beberapa Hal yang Membatalkan Puasa',
                  items: [
                    'Makan dan minum dengan sengaja pada siang hari.',
                    'Hubungan suami istri pada siang hari Ramadan.',
                    'Muntah dengan sengaja menurut ketentuan fikih.',
                    'Haid dan nifas bagi perempuan.',
                    'Hal lain yang dijelaskan dalam pembahasan fikih sesuai mazhab.',
                  ],
                ),
                EdukasiBlokKonten(
                  jenis: 'paragraf',
                  judul: 'Bagaimana Jika Tidak Sengaja?',
                  isi: 'Muntah yang terjadi tanpa disengaja memiliki ketentuan berbeda dari muntah yang disengaja. Demikian pula makan atau minum karena lupa, yang memiliki penjelasan tersendiri dalam hadis dan fikih.',
                ),
                EdukasiBlokKonten(
                  jenis: 'paragraf',
                  judul: 'Ketentuan Qadha dan Fidyah',
                  isi: 'Orang yang meninggalkan puasa karena uzur tertentu dapat memiliki kewajiban qadha atau fidyah sesuai keadaan. Keduanya tidak berlaku secara otomatis untuk semua orang yang mengalami batal puasa.',
                ),
                EdukasiBlokKonten(
                  jenis: 'dalil',
                  judul: 'Batas Waktu Puasa',
                  bacaan: [
                    EdukasiDalil(
                      sumber: 'QS. Al-Baqarah: 187',
                      arab: 'وَكُلُوا وَاشْرَبُوا حَتَّىٰ يَتَبَيَّنَ لَكُمُ الْخَيْطُ الْأَبْيَضُ مِنَ الْخَيْطِ الْأَسْوَدِ مِنَ الْفَجْرِ ثُمَّ أَتِمُّوا الصِّيَامَ إِلَى اللَّيْلِ',
                      latin: 'Wa kulu wasyrabu hatta yatabayyana lakumul-khaitul-abyadhu minal-khaitil-aswadi minal-fajr, tsumma atimmush-shiyama ilal-lail.',
                      terjemahan: 'Makan dan minumlah hingga jelas bagimu perbedaan antara benang putih dan benang hitam, yaitu fajar. Kemudian sempurnakanlah puasa sampai malam.',
                      keterangan: 'Ayat ini menjelaskan batas waktu puasa.',
                    ),
                  ],
                ),
                EdukasiBlokKonten(
                  jenis: 'tips',
                  judul: 'Sikap yang Perlu Dijaga',
                  items: [
                    'Pelajari ketentuan puasa dari sumber fikih yang terpercaya.',
                    'Jangan mudah menyimpulkan suatu aktivitas membatalkan puasa.',
                    'Jika ragu, tanyakan kepada guru agama atau ahli fikih.',
                  ],
                ),
                EdukasiBlokKonten(
                  jenis: 'kesimpulan',
                  judul: 'Inti Pembelajaran',
                  isi: 'Memahami pembatal puasa membantu kita menjaga ibadah Ramadan dengan benar tanpa terjebak dalam kekhawatiran yang tidak berdasar.',
                ),
              ],
            ),
          ],
        ),

        // =====================================================
        // 4. ZAKAT
        // =====================================================
        EdukasiSubkategori(
          id: 'fiqih-zakat',
          judul: 'Zakat',
          deskripsi: 'Mengenal kewajiban zakat dan ketentuan penyalurannya.',
          materi: [
            EdukasiMateri(
              id: 'zakat-fitrah',
              judul: 'Mengenal Zakat Fitrah',
              ringkasan: 'Zakat fitrah merupakan zakat yang diwajibkan atas setiap Muslim yang memenuhi ketentuannya pada bulan Ramadan.',
              pengantar: 'Menjelang Idulfitri, umat Islam memiliki kewajiban zakat fitrah sebagai bentuk penyucian diri dan kepedulian kepada sesama.',
              pembahasan: [
                'Zakat fitrah merupakan zakat yang berkaitan dengan jiwa setiap Muslim. Kewajiban ini ditunaikan pada bulan Ramadan menjelang Hari Raya Idulfitri.',
                'Zakat fitrah diwajibkan bagi Muslim yang memenuhi syarat, termasuk memiliki kelebihan kebutuhan pokok untuk dirinya dan orang yang menjadi tanggungannya pada malam dan hari raya sesuai ketentuan fikih.',
                'Zakat fitrah ditunaikan dalam bentuk makanan pokok. Di Indonesia, makanan pokok yang umum digunakan adalah beras.',
                'Besaran zakat fitrah yang umum digunakan di Indonesia adalah 2,5 kilogram atau sekitar 3,5 liter beras per jiwa. Ketentuan nilai uang dapat mengikuti ketetapan lembaga zakat resmi di daerah masing-masing.',
                'Zakat fitrah disalurkan kepada golongan yang berhak menerima zakat. Penyaluran sebelum pelaksanaan shalat Idulfitri bertujuan agar penerima dapat merasakan manfaatnya pada hari raya.',
                'Zakat fitrah berbeda dengan zakat mal. Zakat fitrah berkaitan dengan jiwa, sedangkan zakat mal berkaitan dengan harta yang memenuhi persyaratan zakat.',
              ],
              dalil: [
                EdukasiDalil(
                  sumber: 'HR. Bukhari dan Muslim',
                  arab: '',
                  latin: '',
                  terjemahan: 'Rasulullah SAW mewajibkan zakat fitrah satu sha’ kurma atau satu sha’ gandum atas kaum Muslimin, baik laki-laki maupun perempuan, kecil maupun besar.',
                  keterangan:
                      'Hadis Ibnu Umar menjadi dasar kewajiban zakat fitrah.',
                ),
              ],
              catatan: [
                'Ukuran zakat fitrah dapat disesuaikan dengan makanan pokok dan ketetapan otoritas zakat setempat.',
                'Nilai uang zakat fitrah dapat berubah setiap tahun.',
                'Zakat fitrah berbeda dengan zakat mal.',
              ],
              referensi:
                  'HR. Bukhari dan Muslim; BAZNAS RI, penjelasan zakat fitrah.',
              materiTerkait: ['zakat-mal', 'mengenal-puasa'],
              blokKonten: [
                EdukasiBlokKonten(
                  jenis: 'paragraf',
                  judul: 'Apa Itu Zakat Fitrah?',
                  isi: 'Zakat fitrah adalah zakat yang berkaitan dengan jiwa setiap Muslim dan ditunaikan pada bulan Ramadan menjelang Idulfitri. Ibadah ini menjadi bentuk penyucian diri dan kepedulian kepada sesama.',
                ),
                EdukasiBlokKonten(
                  jenis: 'daftar',
                  judul: 'Ketentuan Umum Zakat Fitrah',
                  items: [
                    'Dikenakan kepada Muslim yang memenuhi persyaratan wajib zakat fitrah.',
                    'Ditunaikan dalam bentuk makanan pokok.',
                    'Di Indonesia, makanan pokok yang umum digunakan adalah beras.',
                    'Besaran yang umum digunakan adalah 2,5 kilogram atau sekitar 3,5 liter beras per jiwa.',
                    'Pembayaran dengan uang mengikuti ketetapan lembaga zakat resmi setempat.',
                  ],
                ),
                EdukasiBlokKonten(
                  jenis: 'paragraf',
                  judul: 'Waktu Menunaikan Zakat',
                  isi: 'Zakat fitrah ditunaikan pada bulan Ramadan sebelum pelaksanaan shalat Idulfitri. Penyaluran lebih awal memberi kesempatan kepada penerima untuk mempersiapkan kebutuhan hari raya.',
                ),
                EdukasiBlokKonten(
                  jenis: 'daftar',
                  judul: 'Siapa yang Berhak Menerima?',
                  items: [
                    'Fakir.',
                    'Miskin.',
                    'Amil zakat.',
                    'Mualaf.',
                    'Riqab.',
                    'Gharim.',
                    'Fisabilillah.',
                    'Ibnu sabil.',
                  ],
                ),
                EdukasiBlokKonten(
                  jenis: 'bacaan',
                  judul: 'Dasar Zakat Fitrah',
                  bacaan: [
                    EdukasiDalil(
                      sumber: 'HR. Bukhari dan Muslim',
                      arab: '',
                      latin: '',
                      terjemahan: 'Rasulullah SAW mewajibkan zakat fitrah satu sha’ kurma atau satu sha’ gandum atas kaum Muslimin, baik laki-laki maupun perempuan, kecil maupun besar.',
                      keterangan: 'Hadis Ibnu Umar menjadi dasar kewajiban zakat fitrah.',
                    ),
                  ],
                ),
                EdukasiBlokKonten(
                  jenis: 'kesimpulan',
                  judul: 'Inti Pembelajaran',
                  isi: 'Zakat fitrah mengajarkan kepedulian dan kebersamaan agar kebahagiaan Idulfitri dapat dirasakan oleh lebih banyak orang.',
                ),
              ],
            ),
            EdukasiMateri(
              id: 'zakat-mal',
              judul: 'Mengenal Zakat Mal',
              ringkasan: 'Zakat mal adalah zakat atas harta yang memenuhi persyaratan tertentu sesuai ketentuan syariat.',
              pengantar: 'Islam mengajarkan bahwa harta bukan hanya untuk dinikmati sendiri. Ada hak orang lain yang perlu ditunaikan melalui zakat.',
              pembahasan: [
                'Zakat mal adalah zakat yang dikenakan terhadap harta seorang Muslim apabila telah memenuhi persyaratan yang ditentukan syariat.',
                'Jenis harta yang dapat dikenai zakat mal antara lain emas, perak, uang, surat berharga, hasil perdagangan, hasil pertanian, dan jenis harta lainnya sesuai ketentuan yang berlaku.',
                'Secara umum, syarat zakat mal meliputi kepemilikan penuh, harta diperoleh dengan cara yang halal, mencapai nisab, dan memenuhi ketentuan haul apabila jenis hartanya mensyaratkan haul.',
                'Nisab adalah batas minimal harta yang menyebabkan seseorang memiliki kewajiban zakat. Haul adalah masa kepemilikan selama satu tahun hijriah untuk jenis harta yang mensyaratkannya.',
                'Penerima zakat atau mustahik terdiri dari delapan golongan: fakir, miskin, amil, mualaf, riqab, gharim, fisabilillah, dan ibnu sabil.',
                'Perhitungan zakat tidak selalu sama untuk setiap jenis harta. Karena itu, perhitungan sebaiknya mengikuti ketentuan zakat yang berlaku dan dapat dibantu oleh lembaga amil zakat resmi.',
              ],
              dalil: [
                EdukasiDalil(
                  sumber: 'QS. At-Taubah: 60',
                  arab: 'إِنَّمَا الصَّدَقَاتُ لِلْفُقَرَاءِ وَالْمَسَاكِينِ وَالْعَامِلِينَ عَلَيْهَا وَالْمُؤَلَّفَةِ قُلُوبُهُمْ وَفِي الرِّقَابِ وَالْغَارِمِينَ وَفِي سَبِيلِ اللَّهِ وَابْنِ السَّبِيلِ',
                  latin: 'Innamash-shadaqatu lil-fuqara-i wal-masakini wal-amilina alaiha wal-muallafati qulubuhum wa fir-riqab wal-gharimina wa fi sabilillahi wabnis-sabil.',
                  terjemahan: 'Sesungguhnya zakat itu hanyalah untuk orang-orang fakir, orang-orang miskin, para amil zakat, orang yang dilunakkan hatinya, untuk memerdekakan hamba sahaya, untuk membebaskan orang yang berutang, untuk jalan Allah, dan untuk orang yang sedang dalam perjalanan.',
                  keterangan:
                      'Ayat ini menjelaskan delapan golongan penerima zakat.',
                ),
              ],
              catatan: [
                'Nisab dan kadar zakat berbeda sesuai jenis harta.',
                'Tidak semua jenis zakat mensyaratkan haul.',
                'Perhitungan zakat sebaiknya merujuk pada ketentuan resmi BAZNAS atau lembaga amil zakat yang terpercaya.',
              ],
              referensi: 'Al-Qur’an, QS. At-Taubah: 60; PMA Nomor 52 Tahun 2014 beserta perubahannya; BAZNAS RI.',
              materiTerkait: ['zakat-fitrah', 'mengenal-puasa'],
              blokKonten: [
                EdukasiBlokKonten(
                  jenis: 'paragraf',
                  judul: 'Apa Itu Zakat Mal?',
                  isi: 'Zakat mal adalah zakat yang dikenakan terhadap harta seorang Muslim apabila telah memenuhi persyaratan tertentu menurut syariat. Zakat ini mengajarkan bahwa dalam harta terdapat hak orang lain yang perlu ditunaikan.',
                ),
                EdukasiBlokKonten(
                  jenis: 'daftar',
                  judul: 'Contoh Harta yang Dikenai Zakat',
                  items: [
                    'Emas dan perak.',
                    'Uang dan tabungan.',
                    'Surat berharga.',
                    'Hasil perdagangan.',
                    'Hasil pertanian.',
                    'Jenis harta lain yang memenuhi ketentuan zakat.',
                  ],
                ),
                EdukasiBlokKonten(
                  jenis: 'daftar',
                  judul: 'Istilah Penting dalam Zakat Mal',
                  items: [
                    'Nisab: batas minimal harta yang menyebabkan seseorang wajib mengeluarkan zakat.',
                    'Haul: masa kepemilikan selama satu tahun hijriah untuk jenis harta yang mensyaratkannya.',
                    'Mustahik: golongan orang yang berhak menerima zakat.',
                  ],
                ),
                EdukasiBlokKonten(
                  jenis: 'daftar',
                  judul: 'Delapan Golongan Penerima Zakat',
                  items: [
                    'Fakir dan miskin.',
                    'Amil zakat.',
                    'Mualaf.',
                    'Riqab.',
                    'Gharim atau orang yang memiliki utang sesuai ketentuan.',
                    'Fisabilillah.',
                    'Ibnu sabil.',
                  ],
                ),
                EdukasiBlokKonten(
                  jenis: 'dalil',
                  judul: 'Golongan Penerima Zakat',
                  bacaan: [
                    EdukasiDalil(
                      sumber: 'QS. At-Taubah: 60',
                      arab: 'إِنَّمَا الصَّدَقَاتُ لِلْفُقَرَاءِ وَالْمَسَاكِينِ وَالْعَامِلِينَ عَلَيْهَا وَالْمُؤَلَّفَةِ قُلُوبُهُمْ وَفِي الرِّقَابِ وَالْغَارِمِينَ وَفِي سَبِيلِ اللَّهِ وَابْنِ السَّبِيلِ',
                      latin: 'Innamash-shadaqatu lil-fuqara-i wal-masakini wal-amilina alaiha wal-muallafati qulubuhum wa fir-riqab wal-gharimina wa fi sabilillahi wabnis-sabil.',
                      terjemahan: 'Sesungguhnya zakat itu hanyalah untuk orang-orang fakir, orang-orang miskin, para amil zakat, orang yang dilunakkan hatinya, untuk memerdekakan hamba sahaya, untuk membebaskan orang yang berutang, untuk jalan Allah, dan untuk orang yang sedang dalam perjalanan.',
                      keterangan: 'Ayat ini menjelaskan delapan golongan penerima zakat.',
                    ),
                  ],
                ),
                EdukasiBlokKonten(
                  jenis: 'tips',
                  judul: 'Sebelum Menghitung Zakat',
                  items: [
                    'Kenali jenis harta yang dimiliki.',
                    'Periksa apakah harta telah mencapai nisab.',
                    'Perhatikan ketentuan haul jika berlaku.',
                    'Gunakan kalkulator zakat dari lembaga resmi untuk membantu perhitungan.',
                  ],
                ),
                EdukasiBlokKonten(
                  jenis: 'kesimpulan',
                  judul: 'Inti Pembelajaran',
                  isi: 'Zakat mal merupakan bentuk tanggung jawab seorang Muslim dalam mengelola harta dan membantu masyarakat yang membutuhkan.',
                ),
              ],
            ),
          ],
        ),

        // =====================================================
        // 5. HAJI DAN UMRAH
        // =====================================================
        EdukasiSubkategori(
          id: 'fiqih-haji',
          judul: 'Haji dan Umrah',
          deskripsi:
              'Memahami ibadah ke Tanah Suci dan rangkaian pelaksanaannya.',
          materi: [
            EdukasiMateri(
              id: 'mengenal-haji',
              judul: 'Mengenal Ibadah Haji',
              ringkasan: 'Haji adalah ibadah ke Baitullah pada waktu tertentu dengan melaksanakan rangkaian amalan sesuai ketentuan syariat.',
              pengantar: 'Haji merupakan salah satu rukun Islam yang menjadi cita-cita banyak umat Muslim. Ibadah ini membutuhkan kesiapan fisik, mental, dan kemampuan.',
              pembahasan: [
                'Haji adalah ibadah mengunjungi Baitullah di Makkah pada waktu yang telah ditentukan untuk melaksanakan rangkaian ibadah tertentu.',
                'Haji diwajibkan sekali seumur hidup bagi Muslim yang telah memenuhi syarat istitha’ah, yaitu memiliki kemampuan untuk melaksanakannya.',
                'Kemampuan berhaji mencakup kesiapan biaya, kesehatan, keamanan perjalanan, serta kemampuan memenuhi kebutuhan orang yang menjadi tanggungannya selama ditinggalkan.',
                'Rukun haji dalam pembelajaran fikih mazhab Syafi’i meliputi ihram atau niat haji, wukuf di Arafah, tawaf ifadah, sa’i, tahallul, dan tertib.',
                'Selain rukun, terdapat kewajiban haji seperti ihram dari miqat, mabit di Muzdalifah, mabit di Mina, melontar jumrah, dan tawaf wada’ dengan ketentuan serta pengecualian tertentu.',
                'Rukun haji harus dilaksanakan agar ibadah haji sah. Adapun kewajiban haji yang ditinggalkan memiliki konsekuensi sesuai ketentuan fikih.',
              ],
              dalil: [
                EdukasiDalil(
                  sumber: 'QS. Ali Imran: 97',
                  arab: 'وَلِلَّهِ عَلَى النَّاسِ حِجُّ الْبَيْتِ مَنِ اسْتَطَاعَ إِلَيْهِ سَبِيلًا',
                  latin: 'Wa lillahi \'alan-nasi hijjul-baiti manis-tatha\'a ilaihi sabila.',
                  terjemahan: 'Dan kewajiban manusia terhadap Allah adalah melaksanakan ibadah haji ke Baitullah, yaitu bagi orang-orang yang mampu mengadakan perjalanan ke sana.',
                  keterangan: 'Ayat ini menjadi dasar kewajiban haji bagi Muslim yang mampu.',
                ),
              ],
              catatan: [
                'Haji diwajibkan sekali seumur hidup bagi yang memenuhi syarat kemampuan.',
                'Rincian rukun dan kewajiban haji dapat memiliki perbedaan menurut mazhab.',
                'Ketentuan teknis pelaksanaan haji juga mengikuti aturan penyelenggaraan haji yang berlaku.',
              ],
              referensi: 'Al-Qur’an, QS. Ali Imran: 97; pembahasan fikih manasik haji.',
              materiTerkait: ['perbedaan-haji-umrah', 'mengenal-shalat'],
              blokKonten: [
                EdukasiBlokKonten(
                  jenis: 'paragraf',
                  judul: 'Apa Itu Haji?',
                  isi: 'Haji adalah ibadah mengunjungi Baitullah di Makkah pada waktu yang telah ditentukan dengan melaksanakan rangkaian amalan sesuai ketentuan syariat.',
                ),
                EdukasiBlokKonten(
                  jenis: 'paragraf',
                  judul: 'Siapa yang Wajib Berhaji?',
                  isi: 'Haji diwajibkan sekali seumur hidup bagi Muslim yang memenuhi syarat istitha’ah atau kemampuan. Kemampuan mencakup kesiapan fisik, biaya, keamanan perjalanan, dan tanggungan keluarga yang ditinggalkan.',
                ),
                EdukasiBlokKonten(
                  jenis: 'daftar',
                  judul: 'Rukun Haji Menurut Mazhab Syafi’i',
                  items: [
                    'Ihram atau niat haji.',
                    'Wukuf di Arafah.',
                    'Tawaf ifadah.',
                    'Sa’i.',
                    'Tahallul.',
                    'Tertib.',
                  ],
                ),
                EdukasiBlokKonten(
                  jenis: 'daftar',
                  judul: 'Beberapa Kewajiban Haji',
                  items: [
                    'Ihram dari miqat.',
                    'Mabit di Muzdalifah.',
                    'Mabit di Mina.',
                    'Melontar jumrah.',
                    'Tawaf wada’ dengan ketentuan dan pengecualiannya.',
                  ],
                ),
                EdukasiBlokKonten(
                  jenis: 'dalil',
                  judul: 'Perintah Menunaikan Haji',
                  bacaan: [
                    EdukasiDalil(
                      sumber: 'QS. Ali Imran: 97',
                      arab: 'وَلِلَّهِ عَلَى النَّاسِ حِجُّ الْبَيْتِ مَنِ اسْتَطَاعَ إِلَيْهِ سَبِيلًا',
                      latin: 'Wa lillahi \'alan-nasi hijjul-baiti manis-tatha\'a ilaihi sabila.',
                      terjemahan: 'Dan kewajiban manusia terhadap Allah adalah melaksanakan ibadah haji ke Baitullah, yaitu bagi orang-orang yang mampu mengadakan perjalanan ke sana.',
                      keterangan: 'Ayat ini menjadi dasar kewajiban haji bagi Muslim yang mampu.',
                    ),
                  ],
                ),
                EdukasiBlokKonten(
                  jenis: 'kesimpulan',
                  judul: 'Inti Pembelajaran',
                  isi: 'Ibadah haji mengajarkan ketaatan, pengorbanan, kesabaran, dan persatuan umat Islam dari berbagai penjuru dunia.',
                ),
              ],
            ),
            EdukasiMateri(
              id: 'perbedaan-haji-umrah',
              judul: 'Perbedaan Haji dan Umrah',
              ringkasan: 'Haji dan umrah sama-sama merupakan ibadah ke Baitullah, tetapi memiliki perbedaan waktu, rangkaian, dan ketentuan.',
              pengantar: 'Haji dan umrah sering disebut bersama karena sama-sama dilakukan di Tanah Suci. Namun, keduanya memiliki ketentuan ibadah yang berbeda.',
              pembahasan: [
                'Haji dilaksanakan pada waktu tertentu dalam bulan Zulhijah, sedangkan umrah dapat dilaksanakan sepanjang tahun.',
                'Haji memiliki rangkaian ibadah yang mencakup wukuf di Arafah, mabit, dan melontar jumrah. Umrah tidak memiliki rangkaian wukuf di Arafah.',
                'Rangkaian utama umrah terdiri dari ihram atau niat umrah, tawaf, sa’i, dan tahallul sesuai ketentuan fikih.',
                'Haji memiliki beberapa jenis pelaksanaan, yaitu ifrad, qiran, dan tamattu’. Ketiganya memiliki perbedaan dalam cara menggabungkan atau memisahkan pelaksanaan haji dan umrah.',
                'Haji merupakan kewajiban bagi Muslim yang mampu dan memenuhi syarat, sedangkan hukum umrah memiliki perbedaan pendapat di antara ulama.',
                'Keduanya membutuhkan pemahaman manasik agar jamaah dapat menjalankan ibadah dengan tertib dan sesuai tuntunan.',
              ],
              dalil: [
                EdukasiDalil(
                  sumber: 'QS. Al-Baqarah: 196',
                  arab: 'وَأَتِمُّوا الْحَجَّ وَالْعُمْرَةَ لِلَّهِ',
                  latin: 'Wa atimmul-hajja wal-umrata lillah.',
                  terjemahan:
                      'Dan sempurnakanlah ibadah haji dan umrah karena Allah.',
                  keterangan: 'Ayat ini memerintahkan penyempurnaan ibadah haji dan umrah karena Allah.',
                ),
              ],
              catatan: [
                'Haji memiliki waktu pelaksanaan yang telah ditentukan.',
                'Umrah tidak memiliki rangkaian wukuf di Arafah.',
                'Hukum umrah memiliki perbedaan pendapat di antara ulama.',
              ],
              referensi: 'Al-Qur’an, QS. Al-Baqarah: 196; pembahasan fikih manasik haji dan umrah.',
              materiTerkait: ['mengenal-haji', 'mengenal-shalat'],
              blokKonten: [
                EdukasiBlokKonten(
                  jenis: 'paragraf',
                  judul: 'Haji dan Umrah',
                  isi: 'Haji dan umrah merupakan ibadah yang dilakukan di Tanah Suci. Keduanya memiliki rangkaian ibadah yang berkaitan dengan Baitullah, tetapi berbeda dalam waktu dan beberapa ketentuan pelaksanaannya.',
                ),
                EdukasiBlokKonten(
                  jenis: 'daftar',
                  judul: 'Perbedaan Utama',
                  items: [
                    'Waktu: haji dilaksanakan pada waktu tertentu di bulan Zulhijah, sedangkan umrah dapat dilaksanakan sepanjang tahun.',
                    'Wukuf: haji memiliki rangkaian wukuf di Arafah, sedangkan umrah tidak.',
                    'Rangkaian: haji mencakup wukuf, mabit, dan melontar jumrah; umrah tidak memiliki rangkaian tersebut.',
                    'Hukum: haji wajib sekali seumur hidup bagi yang mampu, sedangkan hukum umrah memiliki perbedaan pendapat di antara ulama.',
                  ],
                ),
                EdukasiBlokKonten(
                  jenis: 'daftar',
                  judul: 'Rangkaian Utama Umrah',
                  items: [
                    'Ihram atau niat umrah.',
                    'Tawaf mengelilingi Ka’bah.',
                    'Sa’i antara Safa dan Marwah.',
                    'Tahallul atau mencukur maupun memendekkan rambut sesuai ketentuan.',
                  ],
                ),
                EdukasiBlokKonten(
                  jenis: 'paragraf',
                  judul: 'Jenis Pelaksanaan Haji',
                  isi: 'Dalam fikih dikenal tiga jenis pelaksanaan haji, yaitu ifrad, qiran, dan tamattu’. Ketiganya memiliki perbedaan dalam cara melaksanakan ibadah haji dan umrah.',
                ),
                EdukasiBlokKonten(
                  jenis: 'dalil',
                  judul: 'Perintah Menyempurnakan Haji dan Umrah',
                  bacaan: [
                    EdukasiDalil(
                      sumber: 'QS. Al-Baqarah: 196',
                      arab: 'وَأَتِمُّوا الْحَجَّ وَالْعُمْرَةَ لِلَّهِ',
                      latin: 'Wa atimmul-hajja wal-umrata lillah.',
                      terjemahan: 'Dan sempurnakanlah ibadah haji dan umrah karena Allah.',
                      keterangan: 'Ayat ini memerintahkan penyempurnaan ibadah haji dan umrah karena Allah.',
                    ),
                  ],
                ),
                EdukasiBlokKonten(
                  jenis: 'kesimpulan',
                  judul: 'Inti Pembelajaran',
                  isi: 'Haji dan umrah sama-sama menjadi ibadah istimewa di Tanah Suci. Memahami perbedaannya membantu jamaah mempersiapkan ibadah dengan lebih baik.',
                ),
              ],
            ),
          ],
        ),

        // =====================================================
        // 6. QURBAN
        // =====================================================
        EdukasiSubkategori(
          id: 'fiqih-qurban',
          judul: 'Qurban',
          deskripsi: 'Mengenal ibadah qurban, hewan yang memenuhi syarat, dan pelaksanaannya.',
          materi: [
            EdukasiMateri(
              id: 'hukum-qurban',
              judul: 'Mengenal Hukum dan Makna Qurban',
              ringkasan: 'Qurban adalah ibadah menyembelih hewan ternak tertentu pada Hari Raya Iduladha dan hari tasyrik sebagai bentuk ketaatan kepada Allah.',
              pengantar: 'Iduladha mengajarkan umat Islam tentang keikhlasan, ketaatan, dan kepedulian kepada sesama melalui ibadah qurban.',
              pembahasan: [
                'Qurban adalah ibadah menyembelih hewan ternak tertentu pada waktu yang telah ditetapkan dengan niat mendekatkan diri kepada Allah SWT.',
                'Ibadah qurban dilaksanakan pada Hari Raya Iduladha dan hari tasyrik, yaitu tanggal 11, 12, dan 13 Zulhijah.',
                'Mayoritas ulama, termasuk mazhab Maliki dan Syafi’i, berpendapat bahwa qurban hukumnya sunnah muakkadah bagi Muslim yang mampu. Mazhab Hanafi memiliki pendapat bahwa qurban wajib bagi orang yang memenuhi persyaratan tertentu.',
                'Ibadah qurban mengingatkan umat Islam pada keteladanan Nabi Ibrahim AS dan Nabi Ismail AS dalam menunjukkan ketaatan kepada Allah.',
                'Qurban juga memiliki nilai sosial karena dagingnya dapat dinikmati oleh orang yang berqurban, kerabat, tetangga, dan masyarakat yang membutuhkan.',
                'Tujuan utama qurban bukan sekadar memperoleh daging, melainkan menjalankan ibadah dengan ikhlas dan meningkatkan kepedulian terhadap sesama.',
              ],
              dalil: [
                EdukasiDalil(
                  sumber: 'QS. Al-Kautsar: 2',
                  arab: 'فَصَلِّ لِرَبِّكَ وَانْحَرْ',
                  latin: 'Fashalli lirabbika wanhar.',
                  terjemahan: 'Maka, laksanakanlah shalat karena Tuhanmu dan berqurbanlah.',
                  keterangan:
                      'Ayat ini menjadi salah satu dasar perintah berqurban.',
                ),
              ],
              catatan: [
                'Hukum qurban memiliki perbedaan pendapat di antara mazhab.',
                'Qurban merupakan ibadah yang dilaksanakan pada waktu tertentu.',
                'Kemampuan dan ketentuan pelaksanaannya perlu diperhatikan sebelum berqurban.',
              ],
              referensi: 'Al-Qur’an, QS. Al-Kautsar: 2; Bimas Islam Kemenag, Fikih Kurban Lengkap.',
              materiTerkait: ['syarat-hewan-qurban', 'mengenal-haji'],
              blokKonten: [
                EdukasiBlokKonten(
                  jenis: 'paragraf',
                  judul: 'Apa Itu Qurban?',
                  isi: 'Qurban adalah ibadah menyembelih hewan ternak tertentu pada waktu yang telah ditetapkan sebagai bentuk ketaatan dan pendekatan diri kepada Allah SWT.',
                ),
                EdukasiBlokKonten(
                  jenis: 'paragraf',
                  judul: 'Waktu Pelaksanaan Qurban',
                  isi: 'Penyembelihan qurban dilaksanakan pada Hari Raya Iduladha dan hari tasyrik, yaitu tanggal 10, 11, 12, dan 13 Zulhijah. Penyembelihan dimulai setelah pelaksanaan shalat Iduladha.',
                ),
                EdukasiBlokKonten(
                  jenis: 'daftar',
                  judul: 'Hukum Qurban Menurut Ulama',
                  items: [
                    'Mayoritas ulama, termasuk mazhab Syafi’i dan Maliki, berpendapat bahwa qurban merupakan sunnah muakkadah bagi Muslim yang mampu.',
                    'Mazhab Hanafi berpendapat bahwa qurban wajib bagi orang yang memenuhi persyaratan tertentu.',
                    'Perbedaan pendapat tersebut merupakan bagian dari khazanah fikih Islam.',
                  ],
                ),
                EdukasiBlokKonten(
                  jenis: 'kisah',
                  judul: 'Keteladanan Nabi Ibrahim AS',
                  isi: 'Ibadah qurban mengingatkan umat Islam pada kisah Nabi Ibrahim AS dan Nabi Ismail AS. Kisah tersebut mengajarkan ketaatan, keikhlasan, dan kesediaan mendahulukan perintah Allah.',
                ),
                EdukasiBlokKonten(
                  jenis: 'dalil',
                  judul: 'Perintah Berqurban',
                  bacaan: [
                    EdukasiDalil(
                      sumber: 'QS. Al-Kautsar: 2',
                      arab: 'فَصَلِّ لِرَبِّكَ وَانْحَرْ',
                      latin: 'Fashalli lirabbika wanhar.',
                      terjemahan: 'Maka, laksanakanlah shalat karena Tuhanmu dan berqurbanlah.',
                      keterangan: 'Ayat ini menjadi salah satu dasar perintah berqurban.',
                    ),
                  ],
                ),
                EdukasiBlokKonten(
                  jenis: 'tips',
                  judul: 'Nilai dalam Ibadah Qurban',
                  items: [
                    'Menumbuhkan keikhlasan dalam beribadah.',
                    'Melatih ketaatan kepada Allah.',
                    'Meningkatkan kepedulian kepada sesama.',
                    'Membangun semangat berbagi dan kebersamaan.',
                  ],
                ),
                EdukasiBlokKonten(
                  jenis: 'kesimpulan',
                  judul: 'Inti Pembelajaran',
                  isi: 'Qurban bukan hanya tentang menyembelih hewan, tetapi juga tentang keikhlasan, ketaatan, dan kepedulian kepada masyarakat.',
                ),
              ],
            ),
            EdukasiMateri(
              id: 'syarat-hewan-qurban',
              judul: 'Syarat Hewan dan Waktu Qurban',
              ringkasan: 'Hewan qurban harus berasal dari jenis ternak yang dibolehkan, cukup umur, sehat, dan tidak memiliki cacat yang menghalangi keabsahannya.',
              pengantar: 'Memilih hewan qurban tidak boleh dilakukan sembarangan. Ada ketentuan mengenai jenis, umur, kondisi kesehatan, dan waktu penyembelihan.',
              pembahasan: [
                'Jenis hewan yang dapat dijadikan qurban adalah hewan ternak yang termasuk bahimatul an’am, yaitu unta, sapi, kerbau, kambing, dan domba.',
                'Ketentuan umur minimal yang umum digunakan adalah unta berusia lima tahun, sapi dan kerbau dua tahun, kambing satu tahun, serta domba enam bulan apabila telah memenuhi ketentuan kelayakan yang dijelaskan ulama.',
                'Hewan qurban harus sehat dan tidak memiliki cacat berat yang menghalangi keabsahannya, seperti buta yang jelas, sakit yang nyata, pincang yang jelas, atau sangat kurus hingga tidak memiliki sumsum tulang.',
                'Seekor kambing atau domba diperuntukkan bagi satu orang. Sapi, kerbau, atau unta dapat diperuntukkan bagi maksimal tujuh orang dengan ketentuan yang berlaku.',
                'Waktu penyembelihan qurban dimulai setelah pelaksanaan shalat Iduladha dan berakhir pada tanggal 13 Zulhijah, yaitu akhir hari tasyrik.',
                'Penyembelihan harus dilakukan dengan memperhatikan ketentuan syariat dan prinsip ihsan terhadap hewan. Hewan perlu diperlakukan dengan baik dan tidak disiksa.',
                'Daging qurban dapat dimanfaatkan untuk konsumsi pekurban, diberikan kepada kerabat dan tetangga, serta disedekahkan kepada orang yang membutuhkan.',
              ],
              dalil: [
                EdukasiDalil(
                  sumber: 'QS. Al-Hajj: 34',
                  arab: 'وَلِكُلِّ أُمَّةٍ جَعَلْنَا مَنْسَكًا لِيَذْكُرُوا اسْمَ اللَّهِ عَلَىٰ مَا رَزَقَهُمْ مِنْ بَهِيمَةِ الْأَنْعَامِ',
                  latin: 'Wa likulli ummatin ja\'alna mansakan liyadzkurusmallahi \'ala ma razaqahum min bahimatil-an\'am.',
                  terjemahan: 'Bagi setiap umat telah Kami syariatkan penyembelihan (qurban) agar mereka menyebut nama Allah atas rezeki yang dikaruniakan Allah kepada mereka berupa hewan ternak.',
                  keterangan: 'Ayat ini menjelaskan syariat penyembelihan hewan ternak sebagai ibadah.',
                ),
              ],
              catatan: [
                'Umur minimal hewan mengikuti ketentuan jenis hewan dan penjelasan fikih yang berlaku.',
                'Kelayakan hewan perlu diperiksa secara langsung, termasuk kondisi kesehatan dan cacat fisiknya.',
                'Ketentuan tujuh orang berlaku untuk sapi, kerbau, dan unta, bukan untuk kambing atau domba.',
                'Waktu penyembelihan harus setelah shalat Iduladha sampai akhir hari tasyrik.',
              ],
              referensi: 'QS. Al-Hajj: 34; HR. Muslim tentang qurban tujuh orang; Bimas Islam Kemenag, Fikih Kurban Lengkap.',
              materiTerkait: ['hukum-qurban', 'mengenal-haji'],
              blokKonten: [
                EdukasiBlokKonten(
                  jenis: 'paragraf',
                  judul: 'Memilih Hewan Qurban',
                  isi: 'Hewan qurban harus berasal dari jenis ternak yang dibolehkan syariat, memenuhi umur minimal, serta memiliki kondisi kesehatan yang layak. Pemilihan hewan perlu dilakukan dengan teliti agar ibadah qurban sesuai ketentuan.',
                ),
                EdukasiBlokKonten(
                  jenis: 'daftar',
                  judul: 'Jenis Hewan yang Diperbolehkan',
                  items: ['Unta.', 'Sapi.', 'Kerbau.', 'Kambing.', 'Domba.'],
                ),
                EdukasiBlokKonten(
                  jenis: 'daftar',
                  judul: 'Umur Minimal Hewan Qurban',
                  items: [
                    'Unta: 5 tahun.',
                    'Sapi dan kerbau: 2 tahun.',
                    'Kambing: 1 tahun.',
                    'Domba: 6 bulan apabila telah memenuhi ketentuan jadza’ yang dijelaskan ulama.',
                  ],
                ),
                EdukasiBlokKonten(
                  jenis: 'daftar',
                  judul: 'Cacat yang Menghalangi Kelayakan Qurban',
                  items: [
                    'Buta sebelah yang jelas.',
                    'Sakit yang nyata.',
                    'Pincang yang jelas.',
                    'Sangat kurus hingga tidak memiliki sumsum tulang.',
                  ],
                ),
                EdukasiBlokKonten(
                  jenis: 'daftar',
                  judul: 'Ketentuan Jumlah Pekurban',
                  items: [
                    'Seekor kambing atau domba untuk satu orang.',
                    'Seekor sapi atau kerbau dapat diperuntukkan bagi maksimal tujuh orang.',
                    'Seekor unta juga dapat diperuntukkan bagi maksimal tujuh orang menurut ketentuan yang berlaku.',
                  ],
                ),
                EdukasiBlokKonten(
                  jenis: 'paragraf',
                  judul: 'Waktu Penyembelihan',
                  isi: 'Penyembelihan qurban dimulai setelah shalat Iduladha dan berlangsung hingga akhir hari tasyrik, yaitu tanggal 13 Zulhijah. Hewan harus diperlakukan dengan baik dan disembelih sesuai ketentuan syariat.',
                ),
                EdukasiBlokKonten(
                  jenis: 'dalil',
                  judul: 'Hewan Ternak sebagai Qurban',
                  bacaan: [
                    EdukasiDalil(
                      sumber: 'QS. Al-Hajj: 34',
                      arab: 'وَلِكُلِّ أُمَّةٍ جَعَلْنَا مَنْسَكًا لِيَذْكُرُوا اسْمَ اللَّهِ عَلَىٰ مَا رَزَقَهُمْ مِنْ بَهِيمَةِ الْأَنْعَامِ',
                      latin: 'Wa likulli ummatin ja\'alna mansakan liyadzkurusmallahi \'ala ma razaqahum min bahimatil-an\'am.',
                      terjemahan: 'Bagi setiap umat telah Kami syariatkan penyembelihan (qurban) agar mereka menyebut nama Allah atas rezeki yang dikaruniakan Allah kepada mereka berupa hewan ternak.',
                      keterangan: 'Ayat ini menjelaskan syariat penyembelihan hewan ternak sebagai ibadah.',
                    ),
                  ],
                ),
                EdukasiBlokKonten(
                  jenis: 'tips',
                  judul: 'Periksa Sebelum Membeli',
                  items: [
                    'Pastikan umur hewan memenuhi ketentuan.',
                    'Periksa kondisi fisik dan kesehatannya.',
                    'Pastikan hewan tidak memiliki cacat yang menghalangi keabsahan qurban.',
                    'Pilih penjual yang dapat memberikan informasi kondisi hewan secara jelas.',
                    'Perhatikan kebersihan dan kesejahteraan hewan.',
                  ],
                ),
                EdukasiBlokKonten(
                  jenis: 'kesimpulan',
                  judul: 'Inti Pembelajaran',
                  isi: 'Memilih hewan qurban yang sesuai syariat merupakan bagian penting dari ibadah. Perhatikan jenis, umur, kesehatan, dan waktu penyembelihannya.',
                ),
              ],
            ),
          ],
        ),
      ],
    ),

    EdukasiKategori(
      id: 'hadis',
      judul: 'Hadis & Sunnah',
      deskripsi: 'Mengenal ajaran Rasulullah SAW melalui hadis dan sunnah sebagai pedoman kehidupan.',
      pengantar: 'Selain Al-Qur’an, Rasulullah SAW memberikan teladan melalui perkataan, perbuatan, dan persetujuannya. Yuk, kenali hadis dan sunnah agar kita semakin memahami ajaran Islam.',
      warna: '0xFF8E6BBF',
      ikon: 'auto_stories',
      subkategori: [
        // =====================================================
        // 1. MENGENAL HADIS
        // =====================================================
        EdukasiSubkategori(
          id: 'hadis-pengertian',
          judul: 'Mengenal Hadis',
          deskripsi:
              'Memahami pengertian, kedudukan, dan fungsi hadis dalam Islam.',
          materi: [
            EdukasiMateri(
              id: 'pengertian-hadis',
              judul: 'Apa Itu Hadis?',
              ringkasan: 'Hadis adalah segala sesuatu yang disandarkan kepada Nabi Muhammad SAW, baik berupa perkataan, perbuatan, persetujuan, maupun sifat beliau.',
              pengantar: 'Untuk memahami ajaran Islam secara lebih menyeluruh, kita perlu mengenal hadis sebagai salah satu sumber ajaran Islam setelah Al-Qur’an.',
              pembahasan: [
                'Hadis merupakan segala sesuatu yang disandarkan kepada Nabi Muhammad SAW, baik berupa perkataan, perbuatan, persetujuan, maupun sifat beliau.',
                'Hadis berupa perkataan disebut qauliyah, yaitu ucapan Rasulullah SAW yang menjadi pedoman bagi umat Islam.',
                'Hadis berupa perbuatan disebut fi’liyah, yaitu tindakan Rasulullah SAW yang diriwayatkan oleh para sahabat, seperti tata cara beliau melaksanakan shalat.',
                'Hadis berupa persetujuan disebut taqririyah, yaitu ketika Rasulullah SAW mengetahui suatu perbuatan atau perkataan sahabat dan tidak mengingkarinya.',
                'Hadis memiliki peran penting dalam menjelaskan ajaran Al-Qur’an. Beberapa ketentuan ibadah dijelaskan lebih terperinci melalui hadis, seperti tata cara shalat, zakat, dan pelaksanaan haji.',
                'Untuk memahami hadis dengan benar, kita perlu memperhatikan sumber periwayatan, isi hadis, serta penjelasan para ulama hadis.',
              ],
              dalil: [
                EdukasiDalil(
                  sumber: 'QS. An-Nisa: 59',
                  arab: 'يَا أَيُّهَا الَّذِينَ آمَنُوا أَطِيعُوا اللَّهَ وَأَطِيعُوا الرَّسُولَ وَأُولِي الْأَمْرِ مِنْكُمْ',
                  latin: 'Ya ayyuhalladzina amanu athi\'ullaha wa athi\'ur-rasula wa ulil-amri minkum.',
                  terjemahan: 'Wahai orang-orang yang beriman, taatilah Allah dan taatilah Rasul serta ulil amri di antara kamu.',
                  keterangan: 'Ayat ini memerintahkan umat Islam untuk menaati Allah dan Rasul-Nya.',
                ),
              ],
              catatan: [
                'Hadis menjadi salah satu sumber ajaran Islam setelah Al-Qur’an.',
                'Tidak semua riwayat yang dinisbatkan kepada Nabi otomatis berstatus sahih.',
                'Penilaian hadis membutuhkan kajian sanad dan matan.',
              ],
              referensi: 'Al-Qur’an, QS. An-Nisa: 59; pengantar ilmu hadis.',
              materiTerkait: ['perbedaan-hadis-sunnah', 'hadis-tentang-niat'],
              blokKonten: [
                EdukasiBlokKonten(
                  jenis: 'paragraf',
                  judul: 'Mengenal Hadis',
                  isi: 'Hadis adalah segala sesuatu yang disandarkan kepada Nabi Muhammad SAW, baik berupa perkataan, perbuatan, persetujuan, maupun sifat beliau. Hadis menjadi salah satu sumber penting dalam memahami ajaran Islam.',
                ),
                EdukasiBlokKonten(
                  jenis: 'daftar',
                  judul: 'Empat Bentuk Hadis',
                  items: [
                    'Qauliyah: perkataan atau ucapan Rasulullah SAW.',
                    'Fi’liyah: perbuatan atau tindakan Rasulullah SAW.',
                    'Taqririyah: persetujuan Rasulullah SAW terhadap perkataan atau perbuatan yang beliau ketahui.',
                    'Sifat: keterangan mengenai sifat fisik maupun akhlak Rasulullah SAW.',
                  ],
                ),
                EdukasiBlokKonten(
                  jenis: 'paragraf',
                  judul: 'Fungsi Hadis dalam Islam',
                  isi: 'Hadis menjelaskan dan merinci ajaran Al-Qur’an. Contohnya, Al-Qur’an memerintahkan shalat, sedangkan hadis menjelaskan tata cara pelaksanaannya melalui tuntunan Rasulullah SAW.',
                ),
                EdukasiBlokKonten(
                  jenis: 'dalil',
                  judul: 'Perintah Menaati Rasul',
                  bacaan: [
                    EdukasiDalil(
                      sumber: 'QS. An-Nisa: 59',
                      arab: 'يَا أَيُّهَا الَّذِينَ آمَنُوا أَطِيعُوا اللَّهَ وَأَطِيعُوا الرَّسُولَ وَأُولِي الْأَمْرِ مِنْكُمْ',
                      latin: 'Ya ayyuhalladzina amanu athi\'ullaha wa athi\'ur-rasula wa ulil-amri minkum.',
                      terjemahan: 'Wahai orang-orang yang beriman, taatilah Allah dan taatilah Rasul serta ulil amri di antara kamu.',
                      keterangan: 'Ayat ini memerintahkan umat Islam untuk menaati Allah dan Rasul-Nya.',
                    ),
                  ],
                ),
                EdukasiBlokKonten(
                  jenis: 'tips',
                  judul: 'Saat Mempelajari Hadis',
                  items: [
                    'Perhatikan sumber hadis yang digunakan.',
                    'Pelajari makna hadis melalui penjelasan ulama.',
                    'Jangan langsung menganggap semua riwayat berstatus sahih.',
                    'Amalkan tuntunan Rasulullah dengan memahami konteksnya.',
                  ],
                ),
                EdukasiBlokKonten(
                  jenis: 'kesimpulan',
                  judul: 'Inti Pembelajaran',
                  isi: 'Hadis membantu umat Islam memahami tuntunan Rasulullah SAW dan menerapkan ajaran Islam dalam kehidupan sehari-hari.',
                ),
              ],
            ),
            EdukasiMateri(
              id: 'perbedaan-hadis-sunnah',
              judul: 'Perbedaan Hadis dan Sunnah',
              ringkasan: 'Hadis dan sunnah merupakan istilah yang saling berkaitan, tetapi dapat memiliki penekanan berbeda dalam pembahasan ilmu Islam.',
              pengantar: 'Istilah hadis dan sunnah sering digunakan secara bergantian. Namun, dalam beberapa bidang ilmu Islam, keduanya memiliki penekanan yang berbeda.',
              pembahasan: [
                'Secara umum, hadis merujuk pada riwayat mengenai perkataan, perbuatan, persetujuan, dan sifat Rasulullah SAW.',
                'Sunnah secara umum merujuk pada jalan, tuntunan, atau teladan Rasulullah SAW yang menjadi pedoman umat Islam.',
                'Dalam ilmu hadis, istilah sunnah terkadang digunakan dengan makna yang hampir sama dengan hadis, yaitu segala sesuatu yang dinisbatkan kepada Nabi Muhammad SAW.',
                'Dalam pembahasan fikih, sunnah juga digunakan untuk menyebut suatu amalan yang dianjurkan dan apabila dikerjakan mendapatkan pahala, sedangkan meninggalkannya tidak berdosa.',
                'Contohnya, shalat rawatib merupakan ibadah sunnah dalam pembahasan fikih. Sementara itu, hadis tentang tata cara shalat menjadi riwayat yang menjelaskan tuntunan Rasulullah SAW.',
                'Karena istilah sunnah memiliki penggunaan yang berbeda sesuai bidang ilmu, penting untuk memahami konteks pembahasannya sebelum mengambil kesimpulan.',
              ],
              dalil: [
                EdukasiDalil(
                  sumber: 'QS. Al-Ahzab: 21',
                  arab: 'لَقَدْ كَانَ لَكُمْ فِي رَسُولِ اللَّهِ أُسْوَةٌ حَسَنَةٌ',
                  latin: 'Laqad kana lakum fi rasulillahi uswatun hasanah.',
                  terjemahan: 'Sungguh, pada diri Rasulullah benar-benar ada suri teladan yang baik bagimu.',
                  keterangan: 'Ayat ini menjelaskan kedudukan Rasulullah SAW sebagai teladan bagi umat Islam.',
                ),
              ],
              catatan: [
                'Dalam penggunaan umum, hadis dan sunnah sering memiliki makna yang berdekatan.',
                'Dalam ilmu hadis, usul fikih, dan fikih, istilah sunnah dapat memiliki penekanan yang berbeda.',
                'Sunnah sebagai istilah hukum fikih tidak selalu sama dengan pengertian sunnah sebagai teladan Nabi.',
              ],
              referensi: 'Al-Qur’an, QS. Al-Ahzab: 21; pengantar ilmu hadis dan usul fikih.',
              materiTerkait: ['pengertian-hadis', 'hadis-tentang-niat'],
              blokKonten: [
                EdukasiBlokKonten(
                  jenis: 'paragraf',
                  judul: 'Hadis dan Sunnah',
                  isi: 'Hadis dan sunnah merupakan dua istilah yang saling berkaitan. Keduanya sering digunakan secara bergantian, tetapi dalam beberapa bidang ilmu Islam memiliki penekanan makna yang berbeda.',
                ),
                EdukasiBlokKonten(
                  jenis: 'daftar',
                  judul: 'Perbedaan Secara Umum',
                  items: [
                    'Hadis: lebih menekankan pada riwayat mengenai perkataan, perbuatan, persetujuan, dan sifat Rasulullah SAW.',
                    'Sunnah: lebih menekankan pada jalan, tuntunan, dan teladan Rasulullah SAW yang menjadi pedoman umat Islam.',
                  ],
                ),
                EdukasiBlokKonten(
                  jenis: 'paragraf',
                  judul: 'Sunnah dalam Pembahasan Fikih',
                  isi: 'Dalam fikih, kata sunnah juga digunakan untuk menyebut amalan yang dianjurkan. Orang yang mengerjakannya mendapatkan pahala, sedangkan meninggalkannya tidak berdosa. Contohnya adalah shalat rawatib.',
                ),
                EdukasiBlokKonten(
                  jenis: 'daftar',
                  judul: 'Contoh dalam Kehidupan',
                  items: [
                    'Mengikuti tata cara shalat yang dicontohkan Rasulullah.',
                    'Meneladani sikap jujur dan amanah Rasulullah.',
                    'Melaksanakan amalan sunnah seperti shalat rawatib.',
                    'Membiasakan adab makan dan minum yang diajarkan Rasulullah.',
                  ],
                ),
                EdukasiBlokKonten(
                  jenis: 'dalil',
                  judul: 'Rasulullah sebagai Teladan',
                  bacaan: [
                    EdukasiDalil(
                      sumber: 'QS. Al-Ahzab: 21',
                      arab: 'لَقَدْ كَانَ لَكُمْ فِي رَسُولِ اللَّهِ أُسْوَةٌ حَسَنَةٌ',
                      latin: 'Laqad kana lakum fi rasulillahi uswatun hasanah.',
                      terjemahan: 'Sungguh, pada diri Rasulullah benar-benar ada suri teladan yang baik bagimu.',
                      keterangan: 'Ayat ini menjelaskan kedudukan Rasulullah SAW sebagai teladan bagi umat Islam.',
                    ),
                  ],
                ),
                EdukasiBlokKonten(
                  jenis: 'kesimpulan',
                  judul: 'Inti Pembelajaran',
                  isi: 'Hadis dan sunnah membantu kita mengenal serta mengikuti tuntunan Rasulullah. Memahami konteks penggunaannya membuat kita lebih tepat dalam mempelajari ajaran Islam.',
                ),
              ],
            ),
          ],
        ),

        // =====================================================
        // 2. HADIS PILIHAN
        // =====================================================
        EdukasiSubkategori(
          id: 'hadis-pilihan',
          judul: 'Hadis Pilihan',
          deskripsi: 'Mempelajari hadis-hadis pilihan dan pesan kehidupan di dalamnya.',
          materi: [
            EdukasiMateri(
              id: 'hadis-tentang-niat',
              judul: 'Segala Amal Bergantung pada Niat',
              ringkasan: 'Niat merupakan bagian penting dalam setiap amal. Nilai suatu perbuatan berkaitan dengan tujuan dan niat orang yang melakukannya.',
              pengantar: 'Pernahkah kita melakukan sesuatu dengan tujuan yang berbeda? Islam mengajarkan bahwa niat memiliki kedudukan penting dalam setiap amal.',
              pembahasan: [
                'Rasulullah SAW mengajarkan bahwa setiap amal dinilai berdasarkan niatnya. Niat menunjukkan tujuan seseorang ketika melakukan suatu perbuatan.',
                'Hadis tentang niat diriwayatkan dari Umar bin Khattab RA dan menjadi hadis pertama dalam kitab Shahih al-Bukhari serta salah satu hadis penting dalam Shahih Muslim.',
                'Niat membantu seseorang membedakan antara kegiatan biasa dan kegiatan yang dilakukan sebagai ibadah. Contohnya, makan dapat diniatkan agar tubuh kuat untuk beribadah.',
                'Niat juga mengajarkan keikhlasan. Seseorang sebaiknya melakukan ibadah karena mengharap ridha Allah, bukan semata-mata ingin mendapatkan pujian manusia.',
                'Dalam ibadah tertentu, niat juga berkaitan dengan keabsahan pelaksanaan ibadah. Ketentuan tempat dan waktu niat dapat berbeda sesuai jenis ibadah dan pembahasan mazhab fikih.',
                'Karena itu, sebelum melakukan kebaikan, biasakan memperbaiki tujuan dan menjaga keikhlasan agar amal yang dilakukan memiliki nilai ibadah.',
              ],
              dalil: [
                EdukasiDalil(
                  sumber: 'HR. Bukhari No. 1 dan Muslim No. 1907',
                  arab: 'إِنَّمَا الْأَعْمَالُ بِالنِّيَّاتِ وَإِنَّمَا لِكُلِّ امْرِئٍ مَا نَوَى',
                  latin: 'Innamal-a\'malu binniyat, wa innama likullimri\'in ma nawa.',
                  terjemahan: 'Sesungguhnya setiap amal bergantung pada niatnya, dan setiap orang akan mendapatkan sesuai dengan apa yang diniatkannya.',
                  keterangan: 'Hadis ini diriwayatkan dari Umar bin Khattab RA dan disepakati kesahihannya oleh Imam Bukhari dan Imam Muslim.',
                ),
              ],
              catatan: [
                'Niat merupakan unsur penting dalam ibadah.',
                'Ikhlas berarti melakukan amal dengan tujuan mengharap ridha Allah.',
                'Ketentuan teknis niat dapat berbeda sesuai jenis ibadah dan mazhab fikih.',
              ],
              referensi: 'Shahih al-Bukhari No. 1; Shahih Muslim No. 1907; Riyadhus Shalihin Bab Ikhlas.',
              materiTerkait: ['pengertian-hadis', 'hadis-tentang-ilmu'],
              blokKonten: [
                EdukasiBlokKonten(
                  jenis: 'paragraf',
                  judul: 'Pentingnya Niat',
                  isi: 'Niat merupakan bagian penting dalam setiap amal. Niat menunjukkan tujuan seseorang ketika melakukan suatu perbuatan dan menjadi salah satu dasar dalam menilai nilai ibadah.',
                ),
                EdukasiBlokKonten(
                  jenis: 'bacaan',
                  judul: 'Hadis tentang Niat',
                  bacaan: [
                    EdukasiDalil(
                      sumber: 'HR. Bukhari No. 1 dan Muslim No. 1907',
                      arab: 'إِنَّمَا الْأَعْمَالُ بِالنِّيَّاتِ وَإِنَّمَا لِكُلِّ امْرِئٍ مَا نَوَى',
                      latin: 'Innamal-a\'malu binniyat, wa innama likullimri\'in ma nawa.',
                      terjemahan: 'Sesungguhnya setiap amal bergantung pada niatnya, dan setiap orang akan mendapatkan sesuai dengan apa yang diniatkannya.',
                      keterangan: 'Hadis ini diriwayatkan dari Umar bin Khattab RA dan disepakati kesahihannya oleh Imam Bukhari dan Imam Muslim.',
                    ),
                  ],
                ),
                EdukasiBlokKonten(
                  jenis: 'paragraf',
                  judul: 'Memahami Makna Hadis',
                  isi: 'Hadis ini mengajarkan bahwa tujuan di balik suatu perbuatan memiliki kedudukan penting. Perbuatan yang tampak sama dapat memiliki nilai berbeda karena tujuan orang yang melakukannya berbeda.',
                ),
                EdukasiBlokKonten(
                  jenis: 'daftar',
                  judul: 'Contoh Niat Baik',
                  items: [
                    'Belajar dengan niat mencari ilmu yang bermanfaat.',
                    'Bekerja untuk memenuhi kebutuhan keluarga dengan cara halal.',
                    'Membantu orang lain karena ingin melakukan kebaikan.',
                    'Menjaga kesehatan agar dapat beribadah dan beraktivitas dengan baik.',
                  ],
                ),
                EdukasiBlokKonten(
                  jenis: 'tips',
                  judul: 'Melatih Keikhlasan',
                  items: [
                    'Luruskan tujuan sebelum memulai kegiatan.',
                    'Hindari melakukan kebaikan hanya demi pujian.',
                    'Tidak perlu selalu menceritakan amal baik kepada orang lain.',
                    'Evaluasi kembali niat ketika melakukan suatu perbuatan.',
                  ],
                ),
                EdukasiBlokKonten(
                  jenis: 'kesimpulan',
                  judul: 'Inti Pembelajaran',
                  isi: 'Niat yang baik membantu mengarahkan perbuatan menuju kebaikan. Karena itu, biasakan memperbaiki niat dan menjaga keikhlasan dalam setiap aktivitas.',
                ),
              ],
            ),
            EdukasiMateri(
              id: 'hadis-tentang-ilmu',
              judul: 'Keutamaan Menuntut Ilmu',
              ringkasan: 'Islam memberikan perhatian besar terhadap ilmu. Menuntut ilmu menjadi jalan untuk memahami agama dan menjalani kehidupan dengan lebih baik.',
              pengantar: 'Belajar bukan hanya kegiatan di sekolah atau kampus. Dalam Islam, mencari ilmu juga merupakan jalan menuju kebaikan.',
              pembahasan: [
                'Ilmu membantu seseorang membedakan hal yang benar dan salah serta memahami bagaimana menjalankan ajaran agama dengan baik.',
                'Rasulullah SAW menjelaskan bahwa orang yang menempuh jalan untuk mencari ilmu akan dimudahkan jalannya menuju surga.',
                'Hadis tersebut diriwayatkan oleh Imam Muslim dari Abu Hurairah RA dalam Shahih Muslim nomor 2699.',
                'Menuntut ilmu tidak hanya terbatas pada pengetahuan agama. Pengetahuan yang bermanfaat untuk kehidupan dan kebaikan manusia juga memiliki nilai positif selama digunakan dengan cara yang benar.',
                'Ilmu sebaiknya disertai adab, seperti menghormati guru, bersikap rendah hati, tidak merendahkan orang lain, dan bersungguh-sungguh dalam belajar.',
                'Ilmu yang baik tidak berhenti pada hafalan atau pengetahuan saja. Ilmu juga diharapkan membimbing seseorang untuk melakukan perbuatan yang bermanfaat.',
              ],
              dalil: [
                EdukasiDalil(
                  sumber: 'HR. Muslim No. 2699',
                  arab: 'وَمَنْ سَلَكَ طَرِيقًا يَلْتَمِسُ فِيهِ عِلْمًا سَهَّلَ اللَّهُ لَهُ بِهِ طَرِيقًا إِلَى الْجَنَّةِ',
                  latin: 'Wa man salaka thariqan yaltamisu fihi ilman sahhalallahu lahu bihi thariqan ilal-jannah.',
                  terjemahan: 'Barang siapa menempuh suatu jalan untuk mencari ilmu, Allah akan memudahkan baginya jalan menuju surga.',
                  keterangan: 'Hadis ini merupakan bagian dari riwayat panjang Abu Hurairah RA dalam Shahih Muslim.',
                ),
              ],
              catatan: [
                'Menuntut ilmu perlu disertai niat yang baik dan adab.',
                'Ilmu sebaiknya diamalkan dan digunakan untuk memberikan manfaat.',
                'Jangan menggunakan pengetahuan untuk merendahkan atau merugikan orang lain.',
              ],
              referensi:
                  'Shahih Muslim No. 2699; pembahasan keutamaan menuntut ilmu.',
              materiTerkait: ['hadis-tentang-niat', 'pengertian-hadis'],
              blokKonten: [
                EdukasiBlokKonten(
                  jenis: 'paragraf',
                  judul: 'Ilmu dalam Kehidupan',
                  isi: 'Ilmu membantu seseorang memahami ajaran agama, membedakan hal yang benar dan salah, serta menjalani kehidupan dengan lebih bijaksana. Islam memberikan perhatian besar terhadap kegiatan menuntut ilmu.',
                ),
                EdukasiBlokKonten(
                  jenis: 'bacaan',
                  judul: 'Hadis Keutamaan Menuntut Ilmu',
                  bacaan: [
                    EdukasiDalil(
                      sumber: 'HR. Muslim No. 2699',
                      arab: 'وَمَنْ سَلَكَ طَرِيقًا يَلْتَمِسُ فِيهِ عِلْمًا سَهَّلَ اللَّهُ لَهُ بِهِ طَرِيقًا إِلَى الْجَنَّةِ',
                      latin: 'Wa man salaka thariqan yaltamisu fihi ilman sahhalallahu lahu bihi thariqan ilal-jannah.',
                      terjemahan: 'Barang siapa menempuh suatu jalan untuk mencari ilmu, Allah akan memudahkan baginya jalan menuju surga.',
                      keterangan: 'Hadis ini merupakan bagian dari riwayat Abu Hurairah RA dalam Shahih Muslim.',
                    ),
                  ],
                ),
                EdukasiBlokKonten(
                  jenis: 'daftar',
                  judul: 'Manfaat Menuntut Ilmu',
                  items: [
                    'Membantu memahami ajaran agama dengan benar.',
                    'Meningkatkan kemampuan berpikir dan mengambil keputusan.',
                    'Membuka kesempatan untuk memberikan manfaat kepada orang lain.',
                    'Membantu seseorang menghindari kesalahpahaman.',
                  ],
                ),
                EdukasiBlokKonten(
                  jenis: 'daftar',
                  judul: 'Adab dalam Menuntut Ilmu',
                  items: [
                    'Meluruskan niat ketika belajar.',
                    'Menghormati guru dan sesama pencari ilmu.',
                    'Bersungguh-sungguh dan tidak mudah menyerah.',
                    'Tidak merasa paling tahu atau merendahkan orang lain.',
                    'Mengamalkan ilmu yang telah dipelajari.',
                  ],
                ),
                EdukasiBlokKonten(
                  jenis: 'paragraf',
                  judul: 'Ilmu dan Amal',
                  isi: 'Ilmu yang bermanfaat tidak berhenti pada pengetahuan saja. Ilmu diharapkan membimbing seseorang untuk melakukan kebaikan dan memberikan manfaat bagi lingkungan sekitarnya.',
                ),
                EdukasiBlokKonten(
                  jenis: 'kesimpulan',
                  judul: 'Inti Pembelajaran',
                  isi: 'Menuntut ilmu merupakan perjalanan yang bernilai. Jalani dengan niat baik, adab, kesungguhan, dan keinginan untuk mengamalkan ilmu.',
                ),
              ],
            ),
          ],
        ),

        // =====================================================
        // 3. KUALITAS HADIS
        // =====================================================
        EdukasiSubkategori(
          id: 'hadis-kualitas',
          judul: 'Kualitas Hadis',
          deskripsi: 'Mengenal tingkatan kualitas hadis dan pentingnya memeriksa sumber riwayat.',
          materi: [
            EdukasiMateri(
              id: 'hadis-sahih-hasan-daif',
              judul: 'Mengenal Hadis Sahih, Hasan, dan Daif',
              ringkasan: 'Hadis memiliki tingkatan kualitas berdasarkan penelitian terhadap sanad dan matannya, di antaranya sahih, hasan, dan daif.',
              pengantar: 'Tidak semua hadis memiliki tingkat kekuatan yang sama. Karena itu, para ulama mengembangkan ilmu untuk meneliti dan menilai kualitas suatu riwayat.',
              pembahasan: [
                'Hadis sahih adalah hadis yang memenuhi persyaratan kesahihan, yaitu sanadnya bersambung, para perawinya memiliki integritas dan ketelitian, serta tidak mengandung syadz dan illat yang merusak kesahihannya.',
                'Hadis hasan memiliki persyaratan yang serupa dengan hadis sahih, tetapi tingkat ketelitian perawinya berada di bawah perawi hadis sahih.',
                'Hadis daif adalah hadis yang tidak memenuhi satu atau lebih persyaratan hadis sahih maupun hasan.',
                'Penilaian kualitas hadis dilakukan melalui penelitian sanad dan matan. Sanad adalah rangkaian orang yang meriwayatkan hadis, sedangkan matan adalah isi atau teks hadis.',
                'Para ulama hadis meneliti identitas perawi, kesinambungan sanad, kualitas hafalan, serta kemungkinan adanya kejanggalan atau cacat tersembunyi dalam riwayat.',
                'Sebuah hadis tidak dapat dinilai sahih atau daif hanya berdasarkan apakah isinya terdengar baik atau sesuai dengan pendapat seseorang. Penilaiannya membutuhkan kajian ilmiah hadis.',
              ],
              dalil: [
                EdukasiDalil(
                  sumber: 'QS. Al-Hujurat: 6',
                  arab: 'يَا أَيُّهَا الَّذِينَ آمَنُوا إِنْ جَاءَكُمْ فَاسِقٌ بِنَبَإٍ فَتَبَيَّنُوا',
                  latin: 'Ya ayyuhalladzina amanu in ja\'akum fasiqun binaba-in fatabayyanu.',
                  terjemahan: 'Wahai orang-orang yang beriman, jika seorang fasik datang kepadamu membawa suatu berita, maka telitilah kebenarannya.',
                  keterangan: 'Ayat ini mengajarkan pentingnya memeriksa berita sebelum menerima atau menyebarkannya. Ayat ini bukan definisi teknis kualitas hadis.',
                ),
              ],
              catatan: [
                'Hadis sahih dan hasan termasuk hadis yang dapat diterima sebagai hujah dengan ketentuan keilmuan yang berlaku.',
                'Hadis daif memiliki tingkatan dan sebab kelemahan yang beragam.',
                'Penilaian hadis sebaiknya merujuk pada penelitian ulama hadis yang kompeten.',
              ],
              referensi: 'Ilmu Musthalah Hadis; kitab pengantar Ulumul Hadis.',
              materiTerkait: ['pengertian-hadis', 'cara-memeriksa-hadis'],
              blokKonten: [
                EdukasiBlokKonten(
                  jenis: 'paragraf',
                  judul: 'Mengapa Kualitas Hadis Perlu Diketahui?',
                  isi: 'Tidak semua riwayat yang dinisbatkan kepada Rasulullah SAW memiliki tingkat kekuatan yang sama. Para ulama hadis mengembangkan metode penelitian untuk menilai kualitas suatu riwayat.',
                ),
                EdukasiBlokKonten(
                  jenis: 'daftar',
                  judul: 'Tiga Kualitas Hadis',
                  items: [
                    'Sahih: hadis yang memenuhi persyaratan kesahihan, termasuk kesinambungan sanad, integritas dan ketelitian perawi, serta tidak memiliki syadz dan illat yang merusak.',
                    'Hasan: hadis yang memenuhi persyaratan penerimaan, tetapi tingkat ketelitian perawinya berada di bawah hadis sahih.',
                    'Daif: hadis yang tidak memenuhi satu atau lebih persyaratan hadis sahih maupun hasan.',
                  ],
                ),
                EdukasiBlokKonten(
                  jenis: 'paragraf',
                  judul: 'Mengenal Sanad dan Matan',
                  isi: 'Sanad adalah rangkaian orang yang meriwayatkan suatu hadis, sedangkan matan adalah isi atau teks hadis. Keduanya menjadi bagian penting dalam penelitian kualitas riwayat.',
                ),
                EdukasiBlokKonten(
                  jenis: 'daftar',
                  judul: 'Hal yang Diteliti Ulama Hadis',
                  items: [
                    'Kesinambungan rangkaian periwayatan.',
                    'Integritas dan ketelitian para perawi.',
                    'Ada atau tidaknya kejanggalan dalam riwayat.',
                    'Ada atau tidaknya cacat tersembunyi yang memengaruhi kualitas hadis.',
                  ],
                ),
                EdukasiBlokKonten(
                  jenis: 'dalil',
                  judul: 'Pentingnya Memeriksa Berita',
                  bacaan: [
                    EdukasiDalil(
                      sumber: 'QS. Al-Hujurat: 6',
                      arab: 'يَا أَيُّهَا الَّذِينَ آمَنُوا إِنْ جَاءَكُمْ فَاسِقٌ بِنَبَإٍ فَتَبَيَّنُوا',
                      latin: 'Ya ayyuhalladzina amanu in ja\'akum fasiqun binaba-in fatabayyanu.',
                      terjemahan: 'Wahai orang-orang yang beriman, jika seorang fasik datang kepadamu membawa suatu berita, maka telitilah kebenarannya.',
                      keterangan: 'Ayat ini mengajarkan pentingnya memeriksa berita. Ayat ini bukan definisi teknis kualitas hadis.',
                    ),
                  ],
                ),
                EdukasiBlokKonten(
                  jenis: 'tips',
                  judul: 'Sikap Saat Menemukan Hadis',
                  items: [
                    'Periksa sumber riwayatnya.',
                    'Cari penilaian ulama hadis yang kompeten.',
                    'Jangan menilai hadis hanya berdasarkan isi yang terdengar baik.',
                    'Perhatikan jika terdapat perbedaan penilaian di antara ahli hadis.',
                  ],
                ),
                EdukasiBlokKonten(
                  jenis: 'kesimpulan',
                  judul: 'Inti Pembelajaran',
                  isi: 'Mengenal kualitas hadis membantu kita lebih berhati-hati dalam memahami dan menyampaikan riwayat yang dinisbatkan kepada Rasulullah SAW.',
                ),
              ],
            ),
            EdukasiMateri(
              id: 'cara-memeriksa-hadis',
              judul: 'Cara Memeriksa Keaslian Hadis',
              ringkasan: 'Memeriksa sumber hadis membantu kita menghindari penyebaran riwayat yang keliru atau tidak jelas asal-usulnya.',
              pengantar: 'Di media sosial, kita sering menemukan kutipan hadis yang dibagikan tanpa sumber. Sebagai Muslim, kita perlu membiasakan diri untuk memeriksa kebenarannya.',
              pembahasan: [
                'Langkah pertama adalah memeriksa teks hadis dan memastikan redaksinya tidak dipotong sehingga mengubah makna aslinya.',
                'Langkah berikutnya adalah mencari sumber periwayatan, seperti Shahih al-Bukhari, Shahih Muslim, Sunan Abu Dawud, Jami’ at-Tirmidzi, Sunan an-Nasa’i, dan Sunan Ibnu Majah.',
                'Setelah menemukan sumbernya, periksa nomor hadis atau nama kitab dan bab agar riwayat tersebut dapat ditelusuri kembali.',
                'Perhatikan juga penilaian ulama terhadap kualitas hadis. Sebagian riwayat memiliki penilaian berbeda dari para ahli hadis karena perbedaan jalur sanad atau metode penelitian.',
                'Gunakan kitab hadis, perpustakaan digital, atau situs keislaman yang mencantumkan sumber dan penilaian ulama secara jelas.',
                'Jika belum dapat memastikan kebenaran suatu hadis, sebaiknya jangan langsung menyebarkannya sebagai sabda Rasulullah SAW. Bertanyalah kepada guru atau ahli ilmu yang dapat dipercaya.',
              ],
              dalil: [
                EdukasiDalil(
                  sumber: 'QS. Al-Isra: 36',
                  arab: 'وَلَا تَقْفُ مَا لَيْسَ لَكَ بِهِ عِلْمٌ إِنَّ السَّمْعَ وَالْبَصَرَ وَالْفُؤَادَ كُلُّ أُولَٰئِكَ كَانَ عَنْهُ مَسْئُولًا',
                  latin: 'Wa la taqfu ma laisa laka bihi ilm, innas-sam\'a wal-bashara wal-fu\'ada kullu ula\'ika kana \'anhu mas\'ula.',
                  terjemahan: 'Janganlah engkau mengikuti sesuatu yang tidak engkau ketahui. Sesungguhnya pendengaran, penglihatan, dan hati nurani, semua itu akan diminta pertanggungjawabannya.',
                  keterangan: 'Ayat ini mengajarkan tanggung jawab untuk tidak mengikuti atau menyampaikan sesuatu tanpa pengetahuan.',
                ),
              ],
              catatan: [
                'Jangan menyebarkan hadis tanpa mengetahui sumbernya.',
                'Nomor hadis dapat berbeda pada edisi atau sistem penomoran kitab.',
                'Jika terdapat perbedaan penilaian ulama, perhatikan penjelasan dan dasar penilaiannya.',
              ],
              referensi: 'Al-Qur’an, QS. Al-Isra: 36; kitab-kitab takhrij dan ilmu hadis.',
              materiTerkait: ['hadis-sahih-hasan-daif', 'pengertian-hadis'],
              blokKonten: [
                EdukasiBlokKonten(
                  jenis: 'paragraf',
                  judul: 'Mengapa Hadis Perlu Diperiksa?',
                  isi: 'Di media sosial, kita sering menemukan kutipan hadis yang dibagikan tanpa sumber. Memeriksa hadis membantu kita menghindari penyebaran riwayat yang keliru atau tidak jelas asal-usulnya.',
                ),
                EdukasiBlokKonten(
                  jenis: 'langkah',
                  judul: 'Langkah Memeriksa Hadis',
                  items: [
                    'Periksa redaksi hadis dan pastikan teksnya tidak dipotong sehingga mengubah makna.',
                    'Cari sumber periwayatan dalam kitab hadis yang dapat dipercaya.',
                    'Periksa nomor hadis, nama kitab, atau bab agar riwayat mudah ditelusuri.',
                    'Cari penilaian kualitas hadis dari ulama atau ahli hadis.',
                    'Bandingkan informasi dari beberapa sumber yang kredibel.',
                    'Jika belum yakin, tanyakan kepada guru agama atau ahli ilmu.',
                  ],
                ),
                EdukasiBlokKonten(
                  jenis: 'daftar',
                  judul: 'Contoh Kitab Hadis',
                  items: [
                    'Shahih al-Bukhari.',
                    'Shahih Muslim.',
                    'Sunan Abu Dawud.',
                    'Jami’ at-Tirmidzi.',
                    'Sunan an-Nasa’i.',
                    'Sunan Ibnu Majah.',
                  ],
                ),
                EdukasiBlokKonten(
                  jenis: 'paragraf',
                  judul: 'Gunakan Sumber Terpercaya',
                  isi: 'Gunakan kitab hadis, perpustakaan digital, atau situs keislaman yang mencantumkan sumber riwayat dan penilaian ulama secara jelas. Perlu diingat bahwa nomor hadis dapat berbeda menurut edisi atau sistem penomoran.',
                ),
                EdukasiBlokKonten(
                  jenis: 'dalil',
                  judul: 'Jangan Mengikuti Sesuatu Tanpa Pengetahuan',
                  bacaan: [
                    EdukasiDalil(
                      sumber: 'QS. Al-Isra: 36',
                      arab: 'وَلَا تَقْفُ مَا لَيْسَ لَكَ بِهِ عِلْمٌ إِنَّ السَّمْعَ وَالْبَصَرَ وَالْفُؤَادَ كُلُّ أُولَٰئِكَ كَانَ عَنْهُ مَسْئُولًا',
                      latin: 'Wa la taqfu ma laisa laka bihi ilm, innas-sam\'a wal-bashara wal-fu\'ada kullu ula\'ika kana \'anhu mas\'ula.',
                      terjemahan: 'Janganlah engkau mengikuti sesuatu yang tidak engkau ketahui. Sesungguhnya pendengaran, penglihatan, dan hati nurani, semua itu akan diminta pertanggungjawabannya.',
                      keterangan: 'Ayat ini mengajarkan tanggung jawab untuk tidak mengikuti atau menyampaikan sesuatu tanpa pengetahuan.',
                    ),
                  ],
                ),
                EdukasiBlokKonten(
                  jenis: 'tips',
                  judul: 'Sebelum Membagikan Hadis',
                  items: [
                    'Pastikan sumber hadis dapat ditemukan.',
                    'Jangan mengubah atau memotong redaksi hingga mengubah makna.',
                    'Sertakan sumber ketika membagikan kutipan.',
                    'Jangan menyampaikan hadis sebagai sabda Nabi jika kebenarannya belum dapat dipastikan.',
                  ],
                ),
                EdukasiBlokKonten(
                  jenis: 'kesimpulan',
                  judul: 'Inti Pembelajaran',
                  isi: 'Memeriksa hadis merupakan bentuk tanggung jawab dalam menjaga ajaran Rasulullah SAW. Biasakan memastikan sumber sebelum memahami atau menyebarkannya.',
                ),
              ],
            ),
          ],
        ),
      ],
    ),

    EdukasiKategori(
      id: 'sunnah',
      judul: 'Sunnah Harian',
      deskripsi: 'Amalan sederhana untuk menghiasi aktivitas sehari-hari.',
      pengantar: 'Setiap hari memiliki kesempatan untuk mendekatkan diri kepada Allah. Yuk, mulai dari amalan sederhana yang bisa dilakukan secara rutin.',
      warna: '0xFF00897B',
      ikon: 'wb_sunny',
      subkategori: [
        // =====================================================
        // 1. AMALAN PAGI
        // =====================================================
        EdukasiSubkategori(
          id: 'sunnah-pagi',
          judul: 'Amalan Pagi',
          deskripsi: 'Awali hari dengan zikir dan kebiasaan baik.',
          materi: [
            EdukasiMateri(
              id: 'keutamaan-dzikir-pagi',
              judul: 'Membiasakan Zikir Pagi',
              ringkasan: 'Zikir pagi merupakan salah satu amalan untuk mengingat Allah dan memohon perlindungan-Nya.',
              pengantar: 'Pagi hari adalah waktu yang baik untuk memulai aktivitas dengan mengingat Allah. Zikir dapat membantu seorang muslim menjaga hubungan dengan Tuhannya.',
              pembahasan: [
                'Zikir pagi adalah rangkaian bacaan untuk mengingat Allah yang dianjurkan dibaca pada waktu pagi.',
                'Bacaan zikir pagi dapat berupa tasbih, tahmid, tahlil, istigfar, serta doa-doa yang diajarkan Rasulullah ﷺ.',
                'Salah satu bacaan yang dapat diamalkan adalah membaca Surah Al-Ikhlas, Al-Falaq, dan An-Nas.',
                'Lakukan zikir dengan memahami maknanya dan berusaha menjaga konsistensi. Tidak perlu terburu-buru dalam membacanya.',
                'Waktu dan susunan zikir pagi dapat mengikuti panduan zikir yang bersumber dari Al-Qur’an dan hadis yang dapat dipertanggungjawabkan.',
              ],
              dalil: [
                EdukasiDalil(
                  sumber: 'QS. Al-Ahzab: 41-42',
                  arab: 'يَا أَيُّهَا الَّذِينَ آمَنُوا اذْكُرُوا اللَّهَ ذِكْرًا كَثِيرًا ۝ وَسَبِّحُوهُ بُكْرَةً وَأَصِيلًا',
                  latin: 'Yā ayyuhallażīna āmanużkurullāha żikran kaṡīrā. Wa sabbiḥūhu bukrataw wa aṣīlā.',
                  terjemahan: 'Wahai orang-orang yang beriman, ingatlah Allah dengan zikir sebanyak-banyaknya dan bertasbihlah kepada-Nya pada waktu pagi dan petang.',
                  keterangan: 'Ayat ini memerintahkan orang beriman untuk memperbanyak zikir kepada Allah.',
                ),
              ],
              catatan: [
                'Jangan menganggap zikir sebagai sekadar rutinitas tanpa memahami maknanya.',
                'Bacaan dan jumlah zikir tertentu sebaiknya mengikuti riwayat yang jelas sumbernya.',
              ],
              referensi: 'Al-Qur’an, Surah Al-Ahzab ayat 41-42; Sunan Abu Dawud no. 5067.',
              materiTerkait: [
                'keutamaan-dzikir-petang',
                'doa-memulai-aktivitas',
              ],
              blokKonten: [
                EdukasiBlokKonten(
                  jenis: 'paragraf',
                  judul: 'Mengawali Pagi dengan Zikir',
                  isi:
                      'Zikir pagi merupakan amalan untuk mengingat Allah, '
                      'memohon perlindungan-Nya, dan mengawali aktivitas '
                      'dengan hati yang lebih tenang.',
                ),
                EdukasiBlokKonten(
                  jenis: 'daftar',
                  judul: 'Bacaan yang Bisa Diamalkan',
                  items: [
                    'Membaca istigfar untuk memohon ampun kepada Allah.',
                    'Membaca tasbih: Subhanallah.',
                    'Membaca tahmid: Alhamdulillah.',
                    'Membaca tahlil: La ilaha illallah.',
                    'Membaca Surah Al-Ikhlas, Al-Falaq, dan An-Nas.',
                    'Membaca Ayat Kursi.',
                  ],
                ),
                EdukasiBlokKonten(
                  jenis: 'bacaan',
                  judul: 'Landasan Zikir Pagi dan Petang',
                  bacaan: [
                    EdukasiDalil(
                      sumber: 'QS. Al-Ahzab: 41–42',
                      arab: 'يَا أَيُّهَا الَّذِينَ آمَنُوا اذْكُرُوا اللَّهَ ذِكْرًا كَثِيرًا ۝ وَسَبِّحُوهُ بُكْرَةً وَأَصِيلًا',
                      latin: 'Yā ayyuhallażīna āmanużkurullāha żikran kaṡīrā. Wa sabbiḥūhu bukrataw wa aṣīlā.',
                      terjemahan: 'Wahai orang-orang yang beriman, ingatlah Allah dengan zikir sebanyak-banyaknya dan bertasbihlah kepada-Nya pada waktu pagi dan petang.',
                      keterangan: 'Ayat ini mengingatkan kita untuk memperbanyak zikir kepada Allah.',
                    ),
                  ],
                ),
                EdukasiBlokKonten(
                  jenis: 'langkah',
                  judul: 'Cara Membiasakan Zikir Pagi',
                  items: [
                    'Selesaikan salat Subuh terlebih dahulu.',
                    'Luangkan waktu untuk membaca zikir secara tenang.',
                    'Baca doa dan surah yang memiliki tuntunan.',
                    'Pahami makna bacaan yang dilafalkan.',
                    'Lanjutkan aktivitas dengan niat yang baik.',
                  ],
                ),
                EdukasiBlokKonten(
                  jenis: 'tips',
                  judul: 'Agar Lebih Konsisten',
                  items: [
                    'Mulai dengan bacaan yang sudah dikenal.',
                    'Gunakan panduan zikir yang memiliki sumber jelas.',
                    'Tidak perlu terburu-buru ketika membaca.',
                    'Utamakan konsistensi dan pemahaman makna.',
                  ],
                ),
              ],
            ),
            EdukasiMateri(
              id: 'kebiasaan-baik-pagi',
              judul: 'Memulai Hari dengan Kebiasaan Baik',
              ringkasan: 'Membangun kebiasaan pagi yang baik dapat membantu menjalani hari dengan lebih teratur dan penuh rasa syukur.',
              pengantar: 'Selain berzikir, seorang muslim juga dapat mengisi pagi dengan kegiatan bermanfaat yang mendukung ibadah dan tanggung jawab sehari-hari.',
              pembahasan: [
                'Awali pagi dengan bersyukur atas kesempatan hidup dan nikmat kesehatan yang diberikan Allah.',
                'Usahakan menjaga salat Subuh tepat waktu dan tidak mengabaikan kewajiban salat.',
                'Gunakan waktu pagi untuk membaca Al-Qur’an, belajar, bekerja, atau melakukan kegiatan bermanfaat.',
                'Jaga kebersihan diri dan lingkungan serta persiapkan kebutuhan sebelum menjalankan aktivitas.',
                'Biasakan berniat melakukan kegiatan yang baik agar aktivitas sehari-hari bernilai ibadah.',
              ],
              dalil: [
                EdukasiDalil(
                  sumber: 'QS. Al-Insyirah: 7-8',
                  arab:
                      'فَإِذَا فَرَغْتَ فَانْصَبْ ۝ وَإِلَىٰ رَبِّكَ فَارْغَبْ',
                  latin: 'Fa iżā faragta fanṣab. Wa ilā rabbika farghab.',
                  terjemahan: 'Apabila engkau telah selesai dari suatu urusan, tetaplah bekerja keras untuk urusan yang lain dan hanya kepada Tuhanmulah engkau berharap.',
                  keterangan: 'Ayat ini mengajarkan semangat dalam menjalani aktivitas dan mengarahkan harapan kepada Allah.',
                ),
              ],
              catatan: [
                'Kebiasaan pagi dapat disesuaikan dengan kondisi dan tanggung jawab masing-masing.',
                'Jangan sampai kegiatan tambahan membuat kewajiban utama terabaikan.',
              ],
              referensi: 'Al-Qur’an, Surah Al-Insyirah ayat 7-8.',
              materiTerkait: ['keutamaan-dzikir-pagi', 'ibadah-sunnah-rawatib'],

              blokKonten: [
                EdukasiBlokKonten(
                  jenis: 'paragraf',
                  judul: 'Memulai Hari dengan Kebaikan',
                  isi:
                      'Pagi hari merupakan waktu yang baik untuk memulai '
                      'aktivitas dengan mengingat Allah, menjaga ibadah, '
                      'dan membiasakan kebiasaan positif.',
                ),
                EdukasiBlokKonten(
                  jenis: 'langkah',
                  judul: 'Rutinitas Pagi yang Bisa Dicoba',
                  items: [
                    'Bangun tidur dan bersyukur atas nikmat kehidupan.',
                    'Membersihkan diri dan mempersiapkan kebutuhan.',
                    'Menunaikan salat Subuh tepat waktu.',
                    'Membaca zikir pagi dan Al-Qur’an.',
                    'Merapikan tempat tidur dan lingkungan sekitar.',
                    'Mempersiapkan kegiatan belajar, bekerja, atau aktivitas lainnya.',
                    'Memulai kegiatan dengan niat yang baik.',
                  ],
                ),
                EdukasiBlokKonten(
                  jenis: 'daftar',
                  judul: 'Amalan yang Bisa Dilakukan',
                  items: [
                    'Menjaga salat Subuh.',
                    'Membaca zikir pagi.',
                    'Membaca Al-Qur’an meskipun beberapa ayat.',
                    'Menjaga kebersihan diri dan lingkungan.',
                    'Membantu keluarga atau orang di sekitar.',
                    'Menggunakan waktu untuk kegiatan yang bermanfaat.',
                  ],
                ),
                EdukasiBlokKonten(
                  jenis: 'tips',
                  judul: 'Tips Membangun Rutinitas',
                  items: [
                    'Mulai dari kebiasaan kecil yang mudah dilakukan.',
                    'Siapkan kebutuhan aktivitas sejak malam sebelumnya.',
                    'Buat jadwal pagi yang realistis.',
                    'Jangan sampai kegiatan tambahan mengabaikan kewajiban utama.',
                  ],
                ),
                EdukasiBlokKonten(
                  jenis: 'kesimpulan',
                  judul: 'Awali Hari dengan Niat Baik',
                  isi:
                      'Tidak harus melakukan banyak hal sekaligus. '
                      'Biasakan satu per satu hingga menjadi rutinitas '
                      'yang membawa manfaat.',
                ),
              ],
            ),
          ],
        ),

        // =====================================================
        // 2. AMALAN PETANG
        // =====================================================
        EdukasiSubkategori(
          id: 'sunnah-petang',
          judul: 'Amalan Petang',
          deskripsi: 'Tutup aktivitas dengan zikir dan rasa syukur.',
          materi: [
            EdukasiMateri(
              id: 'keutamaan-dzikir-petang',
              judul: 'Membiasakan Zikir Petang',
              ringkasan: 'Zikir petang menjadi salah satu cara mengingat Allah dan memohon perlindungan-Nya saat memasuki malam.',
              pengantar: 'Setelah menjalani aktivitas sepanjang hari, luangkan waktu untuk kembali mengingat Allah melalui zikir dan doa.',
              pembahasan: [
                'Zikir petang merupakan bacaan yang dianjurkan untuk diamalkan pada waktu petang.',
                'Bacaan yang dapat diamalkan meliputi istigfar, tasbih, tahmid, tahlil, dan doa perlindungan.',
                'Surah Al-Ikhlas, Al-Falaq, dan An-Nas termasuk bacaan yang memiliki tuntunan untuk diamalkan pada waktu pagi dan petang.',
                'Zikir sebaiknya dibaca dengan tenang, memahami maknanya, dan tidak sekadar mengejar jumlah bacaan.',
                'Jadikan zikir petang sebagai pengingat bahwa segala perlindungan dan pertolongan berasal dari Allah.',
              ],
              dalil: [
                EdukasiDalil(
                  sumber: 'QS. Al-Ahzab: 41-42',
                  arab: 'يَا أَيُّهَا الَّذِينَ آمَنُوا اذْكُرُوا اللَّهَ ذِكْرًا كَثِيرًا ۝ وَسَبِّحُوهُ بُكْرَةً وَأَصِيلًا',
                  latin: 'Yā ayyuhallażīna āmanużkurullāha żikran kaṡīrā. Wa sabbiḥūhu bukrataw wa aṣīlā.',
                  terjemahan: 'Wahai orang-orang yang beriman, ingatlah Allah dengan zikir sebanyak-banyaknya dan bertasbihlah kepada-Nya pada waktu pagi dan petang.',
                  keterangan: 'Ayat ini menjadi dasar anjuran memperbanyak zikir pada pagi dan petang.',
                ),
              ],
              catatan: [
                'Waktu petang memiliki beberapa penjelasan dalam panduan zikir para ulama.',
                'Utamakan bacaan yang memiliki dasar dari Al-Qur’an dan hadis.',
              ],
              referensi: 'Al-Qur’an, Surah Al-Ahzab ayat 41-42; Sunan Abu Dawud no. 5067.',
              materiTerkait: ['keutamaan-dzikir-pagi', 'doa-sebelum-tidur'],

              blokKonten: [
                EdukasiBlokKonten(
                  jenis: 'paragraf',
                  judul: 'Mengakhiri Aktivitas dengan Zikir',
                  isi:
                      'Setelah menjalani aktivitas sepanjang hari, '
                      'luangkan waktu untuk mengingat Allah. Zikir petang '
                      'menjadi salah satu cara memohon perlindungan dan '
                      'menumbuhkan rasa syukur.',
                ),
                EdukasiBlokKonten(
                  jenis: 'daftar',
                  judul: 'Bacaan Zikir Petang',
                  items: [
                    'Membaca istigfar.',
                    'Membaca tasbih: Subhanallah.',
                    'Membaca tahmid: Alhamdulillah.',
                    'Membaca tahlil: La ilaha illallah.',
                    'Membaca Surah Al-Ikhlas, Al-Falaq, dan An-Nas.',
                    'Membaca doa perlindungan kepada Allah.',
                  ],
                ),
                EdukasiBlokKonten(
                  jenis: 'bacaan',
                  judul: 'Landasan Zikir Petang',
                  bacaan: [
                    EdukasiDalil(
                      sumber: 'QS. Al-Ahzab: 41–42',
                      arab: 'يَا أَيُّهَا الَّذِينَ آمَنُوا اذْكُرُوا اللَّهَ ذِكْرًا كَثِيرًا ۝ وَسَبِّحُوهُ بُكْرَةً وَأَصِيلًا',
                      latin: 'Yā ayyuhallażīna āmanużkurullāha żikran kaṡīrā. Wa sabbiḥūhu bukrataw wa aṣīlā.',
                      terjemahan: 'Wahai orang-orang yang beriman, ingatlah Allah dengan zikir sebanyak-banyaknya dan bertasbihlah kepada-Nya pada waktu pagi dan petang.',
                      keterangan: 'Ayat ini menjadi pengingat untuk memperbanyak zikir pada pagi dan petang.',
                    ),
                  ],
                ),
                EdukasiBlokKonten(
                  jenis: 'langkah',
                  judul: 'Membiasakan Zikir Petang',
                  items: [
                    'Luangkan waktu ketika aktivitas harian mulai selesai.',
                    'Pilih tempat yang nyaman dan tidak terlalu ramai.',
                    'Baca zikir dan doa yang memiliki tuntunan.',
                    'Hayati makna setiap bacaan.',
                    'Akhiri dengan doa dan rasa syukur.',
                  ],
                ),
                EdukasiBlokKonten(
                  jenis: 'tips',
                  judul: 'Hal yang Perlu Diperhatikan',
                  items: [
                    'Waktu petang memiliki beberapa penjelasan dalam panduan zikir.',
                    'Ikuti panduan zikir dari sumber yang dapat dipertanggungjawabkan.',
                    'Jangan menetapkan jumlah bacaan tanpa dasar yang jelas.',
                    'Utamakan ketenangan dan pemahaman ketika berzikir.',
                  ],
                ),
              ],
            ),
            EdukasiMateri(
              id: 'muhasabah-harian',
              judul: 'Muhasabah Sebelum Istirahat',
              ringkasan: 'Muhasabah adalah mengevaluasi diri atas perbuatan yang telah dilakukan agar dapat memperbaiki diri.',
              pengantar: 'Sebelum mengakhiri hari, luangkan waktu untuk mengingat kembali tindakan, perkataan, dan keputusan yang telah dilakukan.',
              pembahasan: [
                'Muhasabah berarti melakukan introspeksi terhadap diri sendiri.',
                'Evaluasi apakah kewajiban ibadah telah dilaksanakan dengan baik.',
                'Ingat kembali perkataan dan tindakan yang mungkin menyakiti orang lain.',
                'Perbanyak istigfar atas kesalahan dan bertekad untuk memperbaikinya.',
                'Susun niat dan rencana yang lebih baik untuk hari berikutnya.',
              ],
              dalil: [
                EdukasiDalil(
                  sumber: 'QS. Al-Hasyr: 18',
                  arab: 'يَا أَيُّهَا الَّذِينَ آمَنُوا اتَّقُوا اللَّهَ وَلْتَنْظُرْ نَفْسٌ مَا قَدَّمَتْ لِغَدٍ',
                  latin: 'Yā ayyuhallażīna āmanuttaqullā wal-tanẓur nafsum mā qaddamat lighad.',
                  terjemahan: 'Wahai orang-orang yang beriman, bertakwalah kepada Allah dan hendaklah setiap orang memperhatikan apa yang telah diperbuatnya untuk hari esok.',
                  keterangan: 'Ayat ini mengingatkan manusia untuk memperhatikan amal yang telah dilakukan sebagai bekal kehidupan akhirat.',
                ),
              ],
              catatan: [
                'Muhasabah bukan untuk membuat diri berputus asa, tetapi untuk memperbaiki kesalahan.',
                'Jangan merasa paling baik karena setiap manusia tetap membutuhkan ampunan Allah.',
              ],
              referensi: 'Al-Qur’an, Surah Al-Hasyr ayat 18.',
              materiTerkait: ['keutamaan-dzikir-petang', 'doa-sebelum-tidur'],

              blokKonten: [
                EdukasiBlokKonten(
                  jenis: 'paragraf',
                  judul: 'Mengenal Muhasabah',
                  isi:
                      'Muhasabah adalah kegiatan mengevaluasi diri atas '
                      'perkataan, tindakan, dan keputusan yang telah '
                      'dilakukan. Tujuannya bukan menyalahkan diri, '
                      'melainkan memperbaiki diri menjadi lebih baik.',
                ),
                EdukasiBlokKonten(
                  jenis: 'daftar',
                  judul: 'Hal yang Bisa Dievaluasi',
                  items: [
                    'Apakah salat wajib sudah dilaksanakan tepat waktu?',
                    'Apakah hari ini sudah meluangkan waktu untuk beribadah?',
                    'Apakah ada perkataan yang menyakiti orang lain?',
                    'Apakah tanggung jawab hari ini sudah diselesaikan?',
                    'Apakah ada kebaikan yang bisa ditingkatkan esok hari?',
                  ],
                ),
                EdukasiBlokKonten(
                  jenis: 'langkah',
                  judul: 'Cara Melakukan Muhasabah',
                  items: [
                    'Luangkan waktu sebelum beristirahat.',
                    'Ingat kembali kegiatan yang dilakukan sepanjang hari.',
                    'Akui kesalahan tanpa mencari alasan pembenaran.',
                    'Mohon ampun kepada Allah dan perbaiki jika ada hak orang lain yang terabaikan.',
                    'Susun niat untuk melakukan perbaikan pada hari berikutnya.',
                  ],
                ),
                EdukasiBlokKonten(
                  jenis: 'bacaan',
                  judul: 'Landasan untuk Mengevaluasi Diri',
                  bacaan: [
                    EdukasiDalil(
                      sumber: 'QS. Al-Hasyr: 18',
                      arab: 'يَا أَيُّهَا الَّذِينَ آمَنُوا اتَّقُوا اللَّهَ وَلْتَنْظُرْ نَفْسٌ مَا قَدَّمَتْ لِغَدٍ',
                      latin: 'Yā ayyuhallażīna āmanuttaqullāha wal-tanẓur nafsum mā qaddamat lighad.',
                      terjemahan: 'Wahai orang-orang yang beriman, bertakwalah kepada Allah dan hendaklah setiap orang memperhatikan apa yang telah diperbuatnya untuk hari esok.',
                      keterangan: 'Ayat ini mengingatkan manusia untuk memperhatikan amal yang telah dilakukan sebagai bekal kehidupan akhirat.',
                    ),
                  ],
                ),
                EdukasiBlokKonten(
                  jenis: 'kesimpulan',
                  judul: 'Perbaiki Diri Secara Bertahap',
                  isi:
                      'Jangan jadikan kesalahan sebagai alasan untuk '
                      'berputus asa. Jadikan evaluasi diri sebagai '
                      'langkah untuk memperbaiki ibadah dan perilaku.',
                ),
              ],
            ),
          ],
        ),

        // =====================================================
        // 3. DOA SEHARI-HARI
        // =====================================================
        EdukasiSubkategori(
          id: 'sunnah-doa',
          judul: 'Doa Sehari-hari',
          deskripsi:
              'Mengenal doa yang dapat diamalkan dalam aktivitas harian.',
          materi: [
            EdukasiMateri(
              id: 'doa-masuk-keluar-rumah',
              judul: 'Doa Masuk dan Keluar Rumah',
              ringkasan: 'Membaca doa ketika masuk dan keluar rumah merupakan amalan yang mengajarkan seorang muslim untuk selalu mengingat Allah.',
              pengantar: 'Rumah menjadi tempat beristirahat dan berkumpul bersama keluarga. Biasakan mengawali aktivitas keluar rumah dan kembali ke rumah dengan mengingat Allah.',
              pembahasan: [
                'Ketika keluar rumah, seorang muslim dianjurkan membaca basmalah, bertawakal kepada Allah, dan memohon perlindungan-Nya.',
                'Doa keluar rumah yang diriwayatkan dalam hadis adalah: Bismillāhi, tawakkaltu ‘alallāh, lā ḥaula wa lā quwwata illā billāh.',
                'Artinya: Dengan nama Allah, aku bertawakal kepada Allah. Tidak ada daya dan kekuatan kecuali dengan pertolongan Allah.',
                'Ketika masuk rumah, dianjurkan menyebut nama Allah dan mengucapkan salam kepada penghuni rumah.',
                'Membiasakan doa ini mengingatkan kita bahwa setiap perjalanan dan aktivitas membutuhkan pertolongan Allah.',
              ],
              dalil: [
                EdukasiDalil(
                  sumber: 'Sunan Abu Dawud no. 5095',
                  arab: 'بِسْمِ اللَّهِ، تَوَكَّلْتُ عَلَى اللَّهِ، لَا حَوْلَ وَلَا قُوَّةَ إِلَّا بِاللَّهِ',
                  latin: 'Bismillāhi, tawakkaltu ‘alallāh, lā ḥaula wa lā quwwata illā billāh.',
                  terjemahan: 'Dengan nama Allah, aku bertawakal kepada Allah. Tidak ada daya dan kekuatan kecuali dengan pertolongan Allah.',
                  keterangan: 'Doa ini diriwayatkan dalam hadis tentang zikir ketika seseorang keluar dari rumah.',
                ),
              ],
              catatan: [
                'Biasakan mengucapkan salam ketika memasuki rumah.',
                'Nomor hadis dapat berbeda pada beberapa edisi atau sistem penomoran kitab.',
              ],
              referensi: 'Sunan Abu Dawud no. 5095; Sahih Muslim no. 2018 tentang menyebut nama Allah ketika masuk rumah dan makan.',
              materiTerkait: [
                'doa-sebelum-sesudah-makan',
                'keutamaan-dzikir-pagi',
              ],

              blokKonten: [
                EdukasiBlokKonten(
                  jenis: 'paragraf',
                  judul: 'Mengingat Allah Saat Keluar dan Masuk Rumah',
                  isi:
                      'Setiap perjalanan dan kepulangan merupakan bagian '
                      'dari aktivitas sehari-hari. Islam mengajarkan kita '
                      'untuk mengawali aktivitas dengan mengingat Allah.',
                ),
                EdukasiBlokKonten(
                  jenis: 'bacaan',
                  judul: 'Doa Keluar Rumah',
                  bacaan: [
                    EdukasiDalil(
                      sumber: 'Sunan Abu Dawud no. 5095',
                      arab: 'بِسْمِ اللَّهِ، تَوَكَّلْتُ عَلَى اللَّهِ، لَا حَوْلَ وَلَا قُوَّةَ إِلَّا بِاللَّهِ',
                      latin: 'Bismillāhi, tawakkaltu ‘alallāh, lā ḥaula wa lā quwwata illā billāh.',
                      terjemahan: 'Dengan nama Allah, aku bertawakal kepada Allah. Tidak ada daya dan kekuatan kecuali dengan pertolongan Allah.',
                      keterangan: 'Dibaca ketika hendak keluar rumah.',
                    ),
                  ],
                ),
                EdukasiBlokKonten(
                  jenis: 'langkah',
                  judul: 'Adab Ketika Keluar Rumah',
                  items: [
                    'Persiapkan keperluan sebelum berangkat.',
                    'Baca doa keluar rumah.',
                    'Bertawakal dan berusaha menjaga diri selama perjalanan.',
                    'Jaga perilaku dan keselamatan di perjalanan.',
                  ],
                ),
                EdukasiBlokKonten(
                  jenis: 'daftar',
                  judul: 'Adab Ketika Memasuki Rumah',
                  items: [
                    'Masuk dengan mendahulukan kaki kanan menurut adab yang umum diajarkan.',
                    'Menyebut nama Allah.',
                    'Mengucapkan salam kepada penghuni rumah.',
                    'Menjaga kebersihan dan ketenangan rumah.',
                  ],
                ),
                EdukasiBlokKonten(
                  jenis: 'tips',
                  judul: 'Biasakan dalam Aktivitas Harian',
                  items: [
                    'Letakkan pengingat doa di dekat pintu rumah.',
                    'Ajarkan bacaan doa kepada anggota keluarga.',
                    'Jangan terburu-buru hingga melupakan doa.',
                  ],
                ),
              ],
            ),
            EdukasiMateri(
              id: 'doa-sebelum-sesudah-makan',
              judul: 'Doa Sebelum dan Sesudah Makan',
              ringkasan: 'Membaca basmalah sebelum makan dan memuji Allah setelah makan merupakan bentuk rasa syukur atas rezeki.',
              pengantar: 'Makanan merupakan salah satu nikmat Allah yang perlu disyukuri. Islam mengajarkan adab sederhana sebelum dan sesudah makan.',
              pembahasan: [
                'Sebelum makan, dianjurkan membaca basmalah dengan menyebut nama Allah.',
                'Jika lupa membaca basmalah pada awal makan, terdapat tuntunan untuk mengucapkan: Bismillāhi awwalahu wa ākhirahu.',
                'Gunakan tangan kanan ketika makan dan ambil makanan yang berada di dekat kita.',
                'Setelah selesai makan, ucapkan hamdalah sebagai bentuk syukur kepada Allah.',
                'Makan secukupnya, tidak berlebihan, dan menghargai makanan yang telah diberikan.',
              ],
              dalil: [
                EdukasiDalil(
                  sumber: 'Sahih Al-Bukhari no. 5376 dan Sahih Muslim no. 2022',
                  arab: 'يَا غُلَامُ سَمِّ اللَّهَ، وَكُلْ بِيَمِينِكَ، وَكُلْ مِمَّا يَلِيكَ',
                  latin: 'Yā gulām, sammillāh, wa kul biyamīnika, wa kul mimmā yalīk.',
                  terjemahan: 'Wahai anak, sebutlah nama Allah, makanlah dengan tangan kananmu, dan makanlah makanan yang dekat denganmu.',
                  keterangan: 'Hadis ini menjelaskan beberapa adab makan yang diajarkan Rasulullah ﷺ kepada seorang anak.',
                ),
              ],
              catatan: [
                'Jika lupa membaca basmalah di awal makan, jangan langsung meninggalkan adab makan lainnya.',
                'Nomor hadis dapat berbeda pada beberapa edisi kitab.',
              ],
              referensi: 'Sahih Al-Bukhari no. 5376; Sahih Muslim no. 2022.',
              materiTerkait: ['doa-masuk-keluar-rumah', 'akhlak-menjaga-lisan'],
              blokKonten: [
                EdukasiBlokKonten(
                  jenis: 'paragraf',
                  judul: 'Mensyukuri Nikmat Makanan',
                  isi:
                      'Makanan merupakan nikmat Allah yang patut disyukuri. '
                      'Membaca basmalah sebelum makan dan memuji Allah '
                      'setelah makan merupakan kebiasaan sederhana '
                      'yang mengingatkan kita kepada pemberi rezeki.',
                ),
                EdukasiBlokKonten(
                  jenis: 'bacaan',
                  judul: 'Bacaan Sebelum Makan',
                  bacaan: [
                    EdukasiDalil(
                      sumber: 'Basmalah',
                      arab: 'بِسْمِ اللَّهِ',
                      latin: 'Bismillāh.',
                      terjemahan: 'Dengan nama Allah.',
                      keterangan:
                          'Dianjurkan membaca basmalah sebelum mulai makan.',
                    ),
                  ],
                ),
                EdukasiBlokKonten(
                  jenis: 'bacaan',
                  judul: 'Jika Lupa Membaca Basmalah',
                  bacaan: [
                    EdukasiDalil(
                      sumber: 'Sunan Abu Dawud no. 3767',
                      arab: 'بِسْمِ اللَّهِ أَوَّلَهُ وَآخِرَهُ',
                      latin: 'Bismillāhi awwalahu wa ākhirahu.',
                      terjemahan: 'Dengan nama Allah pada awal dan akhirnya.',
                      keterangan: 'Bacaan ini diajarkan ketika seseorang lupa membaca basmalah pada awal makan.',
                    ),
                  ],
                ),
                EdukasiBlokKonten(
                  jenis: 'bacaan',
                  judul: 'Bacaan Setelah Makan',
                  bacaan: [
                    EdukasiDalil(
                      sumber: 'Hamdalah',
                      arab: 'الْحَمْدُ لِلَّهِ',
                      latin: 'Alhamdulillāh.',
                      terjemahan: 'Segala puji bagi Allah.',
                      keterangan: 'Ungkapan pujian dan rasa syukur setelah menikmati makanan.',
                    ),
                  ],
                ),
                EdukasiBlokKonten(
                  jenis: 'daftar',
                  judul: 'Adab Ketika Makan',
                  items: [
                    'Membaca basmalah sebelum makan.',
                    'Menggunakan tangan kanan.',
                    'Mengambil makanan yang berada di dekat kita.',
                    'Tidak mencela makanan.',
                    'Makan secukupnya dan tidak berlebihan.',
                    'Mengucapkan hamdalah setelah selesai makan.',
                  ],
                ),
                EdukasiBlokKonten(
                  jenis: 'tips',
                  judul: 'Membiasakan Adab Makan',
                  items: [
                    'Biasakan membaca basmalah bersama keluarga.',
                    'Ajarkan adab makan kepada anak sejak dini.',
                    'Hargai makanan dan hindari membuang-buangnya.',
                  ],
                ),
              ],
            ),
          ],
        ),

        // =====================================================
        // 4. IBADAH SUNNAH
        // =====================================================
        EdukasiSubkategori(
          id: 'sunnah-ibadah',
          judul: 'Ibadah Sunnah',
          deskripsi:
              'Mengenal ibadah tambahan untuk mendekatkan diri kepada Allah.',
          materi: [
            EdukasiMateri(
              id: 'ibadah-sunnah-rawatib',
              judul: 'Salat Sunnah Rawatib',
              ringkasan: 'Salat rawatib adalah salat sunnah yang mengiringi salat fardu, baik sebelum maupun sesudahnya.',
              pengantar: 'Selain salat lima waktu, terdapat salat sunnah yang dianjurkan untuk dikerjakan sebagai bentuk usaha meningkatkan kualitas ibadah.',
              pembahasan: [
                'Salat rawatib merupakan salat sunnah yang berkaitan dengan salat wajib lima waktu.',
                'Rawatib terdiri dari salat qabliyah, yaitu sebelum salat fardu, dan ba’diyah, yaitu setelah salat fardu.',
                'Salah satu riwayat menyebutkan keutamaan menjaga dua belas rakaat salat sunnah dalam sehari semalam.',
                'Rincian pelaksanaan dua belas rakaat tersebut dikenal dalam hadis sebagai empat rakaat sebelum Zuhur, dua rakaat sesudah Zuhur, dua rakaat sesudah Magrib, dua rakaat sesudah Isya, dan dua rakaat sebelum Subuh.',
                'Terdapat perbedaan pendapat ulama mengenai rincian dan penekanan beberapa salat rawatib. Pelajari sesuai tuntunan yang diikuti.',
              ],
              dalil: [
                EdukasiDalil(
                  sumber: 'Sahih Muslim no. 728',
                  arab: 'مَنْ صَلَّى اثْنَتَيْ عَشْرَةَ رَكْعَةً فِي يَوْمٍ وَلَيْلَةٍ بُنِيَ لَهُ بِهِنَّ بَيْتٌ فِي الْجَنَّةِ',
                  latin: 'Man ṣallā iṡnatay ‘asyrata rak‘atan fī yaumin wa laylatin bunīya lahū bihinna baitun fil-jannah.',
                  terjemahan: 'Siapa yang mengerjakan dua belas rakaat dalam sehari semalam, akan dibangunkan untuknya sebuah rumah di surga.',
                  keterangan: 'Hadis ini menjelaskan keutamaan menjaga salat sunnah rawatib.',
                ),
              ],
              catatan: [
                'Salat rawatib tidak menggantikan kewajiban salat fardu.',
                'Terdapat perbedaan rincian pelaksanaan rawatib dalam beberapa pendapat ulama.',
              ],
              referensi: 'Sahih Muslim no. 728; kitab-kitab fikih tentang salat sunnah rawatib.',
              materiTerkait: ['ibadah-sunnah-duha', 'mengenal-shalat'],
              blokKonten: [
                EdukasiBlokKonten(
                  jenis: 'paragraf',
                  judul: 'Mengenal Salat Rawatib',
                  isi:
                      'Salat rawatib merupakan salat sunnah yang '
                      'mengiringi salat fardu. Ibadah ini dilakukan '
                      'sebelum atau sesudah salat wajib sebagai '
                      'tambahan amal kebaikan.',
                ),
                EdukasiBlokKonten(
                  jenis: 'daftar',
                  judul: 'Jenis Salat Rawatib',
                  items: [
                    'Qabliyah: salat sunnah yang dilakukan sebelum salat fardu.',
                    'Ba’diyah: salat sunnah yang dilakukan setelah salat fardu.',
                  ],
                ),
                EdukasiBlokKonten(
                  jenis: 'langkah',
                  judul: 'Contoh Susunan 12 Rakaat Rawatib',
                  items: [
                    '2 rakaat sebelum Subuh.',
                    '4 rakaat sebelum Zuhur.',
                    '2 rakaat setelah Zuhur.',
                    '2 rakaat setelah Magrib.',
                    '2 rakaat setelah Isya.',
                  ],
                ),
                EdukasiBlokKonten(
                  jenis: 'bacaan',
                  judul: 'Keutamaan Menjaga Salat Rawatib',
                  bacaan: [
                    EdukasiDalil(
                      sumber: 'Sahih Muslim no. 728',
                      arab: 'مَنْ صَلَّى اثْنَتَيْ عَشْرَةَ رَكْعَةً فِي يَوْمٍ وَلَيْلَةٍ بُنِيَ لَهُ بِهِنَّ بَيْتٌ فِي الْجَنَّةِ',
                      latin: 'Man ṣallā iṡnatay ‘asyrata rak‘atan fī yaumin wa laylatin bunīya lahū bihinna baitun fil-jannah.',
                      terjemahan: 'Siapa yang mengerjakan dua belas rakaat dalam sehari semalam, akan dibangunkan untuknya sebuah rumah di surga.',
                      keterangan: 'Hadis ini menjelaskan keutamaan menjaga salat sunnah rawatib.',
                    ),
                  ],
                ),
                EdukasiBlokKonten(
                  jenis: 'tips',
                  judul: 'Mulai Menjaga Rawatib',
                  items: [
                    'Mulai dengan dua rakaat sebelum Subuh.',
                    'Biasakan menambahkan rawatib secara bertahap.',
                    'Pelajari tata cara salat sesuai tuntunan yang diikuti.',
                    'Jangan sampai salat sunnah mengabaikan kewajiban salat fardu.',
                  ],
                ),
              ],
            ),
            EdukasiMateri(
              id: 'ibadah-sunnah-duha',
              judul: 'Salat Duha dan Tahajud',
              ringkasan: 'Salat Duha dan Tahajud merupakan dua ibadah sunnah yang dapat dilakukan pada waktu yang berbeda.',
              pengantar: 'Ada banyak kesempatan untuk mendekatkan diri kepada Allah melalui salat sunnah. Dua di antaranya adalah salat Duha pada waktu pagi dan Tahajud pada malam hari.',
              pembahasan: [
                'Salat Duha dikerjakan pada waktu Duha, yaitu setelah matahari terbit dan meninggi hingga menjelang waktu Zuhur.',
                'Salat Duha paling sedikit dikerjakan dua rakaat. Jumlah rakaat berikutnya dapat disesuaikan dengan kemampuan dan tuntunan yang diikuti.',
                'Salat Tahajud merupakan salat malam yang dikerjakan setelah tidur. Waktunya berlangsung setelah salat Isya hingga sebelum Subuh.',
                'Salat malam dianjurkan dikerjakan dengan penuh kekhusyukan. Dua rakaat demi dua rakaat merupakan salah satu cara pelaksanaannya.',
                'Jangan memaksakan jumlah rakaat yang banyak. Mulailah dengan kemampuan sendiri dan jaga konsistensi.',
              ],
              dalil: [
                EdukasiDalil(
                  sumber: 'Sahih Muslim no. 720',
                  arab: 'وَيُجْزِئُ مِنْ ذَلِكَ رَكْعَتَانِ يَرْكَعُهُمَا مِنَ الضُّحَى',
                  latin:
                      'Wa yujzi’u min żālika rak‘atāni yarka‘uhumā minaḍ-ḍuḥā.',
                  terjemahan:
                      'Dua rakaat salat Duha sudah mencukupi untuk itu.',
                  keterangan: 'Hadis ini menjelaskan bahwa dua rakaat Duha dapat mencukupi sedekah bagi persendian tubuh.',
                ),
                EdukasiDalil(
                  sumber: 'QS. Al-Isra: 79',
                  arab: 'وَمِنَ اللَّيْلِ فَتَهَجَّدْ بِهِ نَافِلَةً لَكَ',
                  latin: 'Wa minal-laili fatahajjad bihī nāfilatal-lak.',
                  terjemahan: 'Dan pada sebagian malam, lakukanlah salat Tahajud sebagai suatu ibadah tambahan bagimu.',
                  keterangan: 'Ayat ini menjadi salah satu dasar anjuran melaksanakan salat malam.',
                ),
              ],
              catatan: [
                'Salat Duha dan Tahajud merupakan dua salat yang berbeda waktu pelaksanaannya.',
                'Waktu akhir salat Duha adalah sebelum masuk waktu Zuhur.',
                'Tahajud secara khusus dikenal sebagai salat malam setelah tidur.',
              ],
              referensi:
                  'Sahih Muslim no. 720; Al-Qur’an, Surah Al-Isra ayat 79.',
              materiTerkait: [
                'ibadah-sunnah-rawatib',
                'keutamaan-dzikir-petang',
              ],
              blokKonten: [
                EdukasiBlokKonten(
                  jenis: 'paragraf',
                  judul: 'Mengenal Salat Duha dan Tahajud',
                  isi:
                      'Salat Duha dan Tahajud merupakan dua ibadah '
                      'sunnah yang memiliki waktu pelaksanaan berbeda. '
                      'Keduanya dapat menjadi kesempatan untuk '
                      'menambah ibadah dan mendekatkan diri kepada Allah.',
                ),
                EdukasiBlokKonten(
                  jenis: 'langkah',
                  judul: 'Panduan Salat Duha',
                  items: [
                    'Dilaksanakan setelah matahari terbit dan meninggi.',
                    'Waktu pelaksanaannya berakhir sebelum masuk waktu Zuhur.',
                    'Dikerjakan minimal dua rakaat.',
                    'Dapat ditambah sesuai kemampuan dan tuntunan yang dipelajari.',
                    'Akhiri salat dengan salam.',
                  ],
                ),
                EdukasiBlokKonten(
                  jenis: 'langkah',
                  judul: 'Panduan Salat Tahajud',
                  items: [
                    'Dilaksanakan setelah salat Isya dan setelah tidur.',
                    'Waktunya berlangsung hingga sebelum Subuh.',
                    'Kerjakan minimal dua rakaat.',
                    'Salat dapat dilakukan dua rakaat demi dua rakaat.',
                    'Akhiri dengan witir jika belum melaksanakan witir.',
                  ],
                ),
                EdukasiBlokKonten(
                  jenis: 'daftar',
                  judul: 'Perbedaan Keduanya',
                  items: [
                    'Salat Duha dilakukan pada waktu pagi menjelang siang.',
                    'Salat Tahajud dilakukan pada malam hari setelah tidur.',
                    'Keduanya merupakan ibadah sunnah, bukan pengganti salat wajib.',
                  ],
                ),
                EdukasiBlokKonten(
                  jenis: 'tips',
                  judul: 'Membangun Kebiasaan Ibadah',
                  items: [
                    'Mulai dari dua rakaat sesuai kemampuan.',
                    'Gunakan pengingat waktu ibadah.',
                    'Jaga kualitas dan kekhusyukan salat.',
                    'Jangan memaksakan diri hingga mengabaikan kesehatan dan kewajiban.',
                  ],
                ),
                EdukasiBlokKonten(
                  jenis: 'kesimpulan',
                  judul: 'Beribadah Sesuai Kemampuan',
                  isi:
                      'Tidak perlu langsung membiasakan semua ibadah '
                      'sekaligus. Mulailah secara bertahap, pelajari '
                      'tuntunannya, dan jaga konsistensi.',
                ),
              ],
            ),
          ],
        ),
      ],
    ),

    EdukasiKategori(
      id: 'akhlak',
      judul: 'Akhlak & Adab',
      deskripsi: 'Membentuk pribadi yang santun, bertanggung jawab, dan peduli sesama.',
      pengantar: 'Akhlak yang baik bukan hanya terlihat dari perkataan, tetapi juga dari sikap dan tindakan kita setiap hari. Yuk, belajar memperbaiki diri mulai dari hal-hal sederhana.',
      warna: '0xFF8D6E63',
      ikon: 'volunteer_activism',
      subkategori: [
        // =====================================================
        // 1. AKHLAK TERHADAP DIRI SENDIRI
        // =====================================================
        EdukasiSubkategori(
          id: 'akhlak-diri',
          judul: 'Akhlak terhadap Diri Sendiri',
          deskripsi: 'Belajar menghargai, menjaga, dan memperbaiki diri.',
          materi: [
            EdukasiMateri(
              id: 'menjaga-amanah-diri',
              judul: 'Menjaga Diri sebagai Amanah',
              ringkasan: 'Tubuh, waktu, dan kehidupan merupakan nikmat dari Allah yang perlu dijaga dan digunakan untuk kebaikan.',
              pengantar: 'Menjaga diri bukan hanya tentang penampilan. Seorang muslim juga perlu memperhatikan kesehatan, kebersihan, perilaku, dan tanggung jawab terhadap dirinya sendiri.',
              pembahasan: [
                'Menjaga diri merupakan bagian dari rasa syukur atas nikmat kehidupan yang diberikan Allah.',
                'Perhatikan kesehatan tubuh dengan makan secukupnya, menjaga kebersihan, beristirahat, dan menghindari kebiasaan yang membahayakan.',
                'Gunakan waktu untuk kegiatan yang bermanfaat, seperti belajar, bekerja, beribadah, dan membantu orang lain.',
                'Jaga kehormatan diri dengan menghindari perbuatan yang merendahkan martabat dan bertentangan dengan ajaran Islam.',
                'Apabila melakukan kesalahan, jangan menyerah untuk memperbaiki diri dan kembali melakukan kebaikan.',
              ],
              dalil: [
                EdukasiDalil(
                  sumber: 'QS. Al-Baqarah: 195',
                  arab: 'وَلَا تُلْقُوا بِأَيْدِيكُمْ إِلَى التَّهْلُكَةِ وَأَحْسِنُوا إِنَّ اللَّهَ يُحِبُّ الْمُحْسِنِينَ',
                  latin: 'Wa lā tulqū bi-aidīkum ilat-tahlukati wa aḥsinū, innallāha yuḥibbul-muḥsinīn.',
                  terjemahan: 'Janganlah kamu menjatuhkan dirimu sendiri ke dalam kebinasaan dan berbuatbaiklah. Sesungguhnya Allah menyukai orang-orang yang berbuat baik.',
                  keterangan: 'Ayat ini mengingatkan agar manusia tidak melakukan hal yang membawa dirinya kepada kebinasaan dan senantiasa berbuat baik.',
                ),
              ],
              catatan: [
                'Menjaga diri tidak berarti mengutamakan diri sendiri secara berlebihan.',
                'Kesehatan dan waktu adalah nikmat yang perlu digunakan secara bertanggung jawab.',
              ],
              referensi: 'Al-Qur’an, Surah Al-Baqarah ayat 195.',
              materiTerkait: ['muhasabah-diri', 'menjaga-lisan'],
              blokKonten: [
                EdukasiBlokKonten(
                  jenis: 'paragraf',
                  judul: 'Diri Sendiri adalah Amanah',
                  isi:
                      'Tubuh, kesehatan, waktu, dan kehidupan merupakan '
                      'nikmat dari Allah. Menjaganya adalah bentuk rasa '
                      'syukur dan tanggung jawab seorang muslim.',
                ),
                EdukasiBlokKonten(
                  jenis: 'daftar',
                  judul: 'Hal yang Perlu Dijaga',
                  items: [
                    'Menjaga kesehatan dengan makan makanan yang baik dan beristirahat cukup.',
                    'Menjaga kebersihan tubuh dan lingkungan.',
                    'Menggunakan waktu untuk belajar, bekerja, dan beribadah.',
                    'Menjaga kehormatan diri dan menjauhi perbuatan buruk.',
                    'Memperhatikan kesehatan fisik dan kebutuhan istirahat.',
                  ],
                ),
                EdukasiBlokKonten(
                  jenis: 'langkah',
                  judul: 'Cara Menjaga Diri dalam Kehidupan Sehari-hari',
                  items: [
                    'Buat jadwal kegiatan yang seimbang.',
                    'Penuhi kebutuhan tubuh dengan baik.',
                    'Pilih lingkungan pertemanan yang membawa pengaruh positif.',
                    'Gunakan kemampuan untuk kegiatan yang bermanfaat.',
                    'Evaluasi kebiasaan yang perlu diperbaiki.',
                  ],
                ),
                EdukasiBlokKonten(
                  jenis: 'bacaan',
                  judul: 'Landasan Menjaga Diri',
                  bacaan: [
                    EdukasiDalil(
                      sumber: 'QS. Al-Baqarah: 195',
                      arab: 'وَلَا تُلْقُوا بِأَيْدِيكُمْ إِلَى التَّهْلُكَةِ وَأَحْسِنُوا إِنَّ اللَّهَ يُحِبُّ الْمُحْسِنِينَ',
                      latin: 'Wa lā tulqū bi-aidīkum ilat-tahlukati wa aḥsinū, innallāha yuḥibbul-muḥsinīn.',
                      terjemahan: 'Janganlah kamu menjatuhkan dirimu sendiri ke dalam kebinasaan dan berbuatbaiklah. Sesungguhnya Allah menyukai orang-orang yang berbuat baik.',
                      keterangan: 'Ayat ini mengingatkan agar kita tidak melakukan hal yang membahayakan diri dan senantiasa berbuat baik.',
                    ),
                  ],
                ),
                EdukasiBlokKonten(
                  jenis: 'kesimpulan',
                  judul: 'Rawat Amanah yang Diberikan',
                  isi:
                      'Menjaga diri bukan berarti hanya memikirkan diri '
                      'sendiri. Dengan merawat tubuh, waktu, dan perilaku, '
                      'kita dapat menjalankan tanggung jawab dengan lebih baik.',
                ),
              ],
            ),
            EdukasiMateri(
              id: 'muhasabah-diri',
              judul: 'Membiasakan Introspeksi Diri',
              ringkasan: 'Muhasabah membantu seseorang mengenali kekurangan dan memperbaiki perilakunya.',
              pengantar: 'Setiap orang pernah melakukan kesalahan. Hal yang penting adalah memiliki kemauan untuk mengakuinya, belajar darinya, dan berusaha menjadi lebih baik.',
              pembahasan: [
                'Muhasabah adalah proses mengevaluasi diri terhadap perbuatan yang telah dilakukan.',
                'Luangkan waktu untuk menilai apakah tindakan dan perkataan kita sudah sesuai dengan nilai-nilai Islam.',
                'Akui kesalahan tanpa mencari alasan untuk membenarkannya.',
                'Jika melakukan kesalahan kepada orang lain, berusahalah meminta maaf dan memperbaiki dampaknya.',
                'Jadikan evaluasi diri sebagai motivasi untuk memperbaiki ibadah dan hubungan dengan sesama.',
              ],
              dalil: [
                EdukasiDalil(
                  sumber: 'QS. Al-Hasyr: 18',
                  arab: 'يَا أَيُّهَا الَّذِينَ آمَنُوا اتَّقُوا اللَّهَ وَلْتَنْظُرْ نَفْسٌ مَا قَدَّمَتْ لِغَدٍ',
                  latin: 'Yā ayyuhallażīna āmanuttaqullā wal-tanẓur nafsum mā qaddamat lighad.',
                  terjemahan: 'Wahai orang-orang yang beriman, bertakwalah kepada Allah dan hendaklah setiap orang memperhatikan apa yang telah diperbuatnya untuk hari esok.',
                  keterangan: 'Ayat ini mengajarkan pentingnya memperhatikan amal perbuatan sebagai bekal kehidupan akhirat.',
                ),
              ],
              catatan: [
                'Introspeksi diri bukan berarti terus menyalahkan diri sendiri.',
                'Kesalahan dapat menjadi pelajaran selama kita mau bertobat dan memperbaikinya.',
              ],
              referensi: 'Al-Qur’an, Surah Al-Hasyr ayat 18.',
              materiTerkait: ['menjaga-amanah-diri', 'akhlak-menjaga-lisan'],
              blokKonten: [
                EdukasiBlokKonten(
                  jenis: 'paragraf',
                  judul: 'Belajar Mengenali Kekurangan Diri',
                  isi:
                      'Muhasabah adalah proses mengevaluasi diri atas '
                      'perbuatan, perkataan, dan keputusan yang telah '
                      'dilakukan. Tujuannya adalah memperbaiki diri, '
                      'bukan terus-menerus menyalahkan diri sendiri.',
                ),
                EdukasiBlokKonten(
                  jenis: 'daftar',
                  judul: 'Pertanyaan untuk Introspeksi',
                  items: [
                    'Apakah ibadah wajib sudah dilaksanakan dengan baik?',
                    'Apakah perkataan hari ini menyakiti orang lain?',
                    'Apakah tanggung jawab sudah diselesaikan?',
                    'Apakah waktu telah digunakan untuk hal bermanfaat?',
                    'Apa satu hal yang bisa diperbaiki besok?',
                  ],
                ),
                EdukasiBlokKonten(
                  jenis: 'langkah',
                  judul: 'Cara Melakukan Muhasabah',
                  items: [
                    'Luangkan waktu sebelum tidur.',
                    'Ingat kembali aktivitas yang dilakukan sepanjang hari.',
                    'Kenali kesalahan dan kekurangan tanpa mencari pembenaran.',
                    'Mohon ampun kepada Allah atas kesalahan yang dilakukan.',
                    'Jika merugikan orang lain, berusahalah meminta maaf dan memperbaikinya.',
                    'Buat niat untuk memperbaiki satu kebiasaan mulai esok hari.',
                  ],
                ),
                EdukasiBlokKonten(
                  jenis: 'bacaan',
                  judul: 'Landasan Muhasabah',
                  bacaan: [
                    EdukasiDalil(
                      sumber: 'QS. Al-Hasyr: 18',
                      arab: 'يَا أَيُّهَا الَّذِينَ آمَنُوا اتَّقُوا اللَّهَ وَلْتَنْظُرْ نَفْسٌ مَا قَدَّمَتْ لِغَدٍ',
                      latin: 'Yā ayyuhallażīna āmanuttaqullāha wal-tanẓur nafsum mā qaddamat lighad.',
                      terjemahan: 'Wahai orang-orang yang beriman, bertakwalah kepada Allah dan hendaklah setiap orang memperhatikan apa yang telah diperbuatnya untuk hari esok.',
                      keterangan: 'Ayat ini mengingatkan manusia untuk memperhatikan amal yang telah dilakukan sebagai bekal kehidupan akhirat.',
                    ),
                  ],
                ),
                EdukasiBlokKonten(
                  jenis: 'tips',
                  judul: 'Jangan Terlalu Keras pada Diri Sendiri',
                  items: [
                    'Akui kesalahan, tetapi jangan kehilangan harapan.',
                    'Fokus pada perubahan yang bisa dilakukan.',
                    'Hargai kemajuan kecil dalam memperbaiki diri.',
                    'Jadikan kegagalan sebagai pelajaran.',
                  ],
                ),
              ],
            ),
          ],
        ),

        // =====================================================
        // 2. ADAB BERMASYARAKAT
        // =====================================================
        EdukasiSubkategori(
          id: 'akhlak-sosial',
          judul: 'Adab Bermasyarakat',
          deskripsi:
              'Membangun hubungan yang baik dengan keluarga dan lingkungan.',
          materi: [
            EdukasiMateri(
              id: 'menghormati-sesama',
              judul: 'Menghormati dan Menghargai Sesama',
              ringkasan: 'Islam mengajarkan umatnya untuk menghormati orang lain dan memperlakukan sesama dengan baik.',
              pengantar: 'Kita hidup berdampingan dengan orang-orang yang memiliki latar belakang, pendapat, dan kebiasaan yang berbeda. Sikap saling menghormati membantu menciptakan kehidupan yang damai.',
              pembahasan: [
                'Menghormati sesama dapat dimulai dengan bersikap sopan, mendengarkan ketika orang lain berbicara, dan tidak merendahkan mereka.',
                'Hargai perbedaan pendapat selama tidak harus membenarkan sesuatu yang bertentangan dengan prinsip agama.',
                'Gunakan perkataan yang santun ketika menyampaikan pendapat atau memberikan kritik.',
                'Jangan membeda-bedakan orang berdasarkan kekayaan, pekerjaan, penampilan, atau kedudukan sosialnya.',
                'Biasakan membantu orang lain sesuai kemampuan dan menjaga hubungan baik dengan keluarga serta lingkungan.',
              ],
              dalil: [
                EdukasiDalil(
                  sumber: 'QS. Al-Hujurat: 13',
                  arab: 'إِنَّ أَكْرَمَكُمْ عِنْدَ اللَّهِ أَتْقَاكُمْ إِنَّ اللَّهَ عَلِيمٌ خَبِيرٌ',
                  latin: 'Inna akramakum ‘indallāhi atqākum, innallāha ‘alīmun khabīr.',
                  terjemahan: 'Sesungguhnya yang paling mulia di antara kamu di sisi Allah ialah orang yang paling bertakwa. Sesungguhnya Allah Maha Mengetahui lagi Mahateliti.',
                  keterangan: 'Kemuliaan manusia di sisi Allah tidak ditentukan oleh status sosial atau asal-usul, melainkan ketakwaannya.',
                ),
              ],
              catatan: [
                'Menghormati orang lain tidak berarti harus menyetujui semua pendapatnya.',
                'Sampaikan perbedaan pendapat dengan cara yang baik dan tidak merendahkan.',
              ],
              referensi: 'Al-Qur’an, Surah Al-Hujurat ayat 13.',
              materiTerkait: ['adab-terhadap-tetangga', 'menjaga-lisan'],
              blokKonten: [
                EdukasiBlokKonten(
                  jenis: 'paragraf',
                  judul: 'Menghargai Perbedaan',
                  isi:
                      'Kita hidup bersama orang-orang yang memiliki '
                      'pendapat, kebiasaan, dan keadaan yang berbeda. '
                      'Islam mengajarkan kita untuk memperlakukan sesama '
                      'dengan baik dan tidak merendahkan orang lain.',
                ),
                EdukasiBlokKonten(
                  jenis: 'daftar',
                  judul: 'Contoh Sikap Menghormati Sesama',
                  items: [
                    'Mendengarkan ketika orang lain berbicara.',
                    'Tidak mengejek fisik, pekerjaan, atau keadaan seseorang.',
                    'Menghargai perbedaan pendapat.',
                    'Berbicara dengan bahasa yang sopan.',
                    'Membantu orang lain sesuai kemampuan.',
                    'Tidak membeda-bedakan orang berdasarkan kedudukan sosial.',
                  ],
                ),
                EdukasiBlokKonten(
                  jenis: 'langkah',
                  judul: 'Cara Menyampaikan Pendapat dengan Santun',
                  items: [
                    'Dengarkan pendapat orang lain sampai selesai.',
                    'Pahami maksud pembicaraan sebelum menanggapi.',
                    'Sampaikan pendapat dengan bahasa yang baik.',
                    'Hindari hinaan dan perkataan yang merendahkan.',
                    'Terima perbedaan selama tidak mengharuskan kita membenarkan sesuatu yang salah.',
                  ],
                ),
                EdukasiBlokKonten(
                  jenis: 'bacaan',
                  judul: 'Landasan Saling Menghormati',
                  bacaan: [
                    EdukasiDalil(
                      sumber: 'QS. Al-Hujurat: 13',
                      arab: 'إِنَّ أَكْرَمَكُمْ عِنْدَ اللَّهِ أَتْقَاكُمْ',
                      latin: 'Inna akramakum ‘indallāhi atqākum.',
                      terjemahan: 'Sesungguhnya yang paling mulia di antara kamu di sisi Allah ialah orang yang paling bertakwa.',
                      keterangan: 'Kemuliaan manusia tidak ditentukan oleh kekayaan, penampilan, atau kedudukan sosial.',
                    ),
                  ],
                ),
                EdukasiBlokKonten(
                  jenis: 'tips',
                  judul: 'Mulai dari Hal Sederhana',
                  items: [
                    'Biasakan mengucapkan salam.',
                    'Ucapkan terima kasih ketika menerima bantuan.',
                    'Minta maaf ketika melakukan kesalahan.',
                    'Jangan memotong pembicaraan orang lain.',
                  ],
                ),
              ],
            ),
            EdukasiMateri(
              id: 'adab-terhadap-tetangga',
              judul: 'Berbuat Baik kepada Tetangga',
              ringkasan: 'Tetangga memiliki hak untuk diperlakukan dengan baik dan tidak diganggu.',
              pengantar: 'Lingkungan yang nyaman terbentuk dari kepedulian setiap orang. Salah satu bentuk kepedulian yang diajarkan Islam adalah menjaga hubungan baik dengan tetangga.',
              pembahasan: [
                'Berbuat baik kepada tetangga dapat dilakukan dengan menyapa, membantu ketika diperlukan, dan menjaga komunikasi yang baik.',
                'Hindari mengganggu kenyamanan tetangga melalui suara yang berlebihan, sampah, atau tindakan yang merugikan.',
                'Jika tetangga mengalami kesulitan, berusahalah membantu sesuai kemampuan.',
                'Jaga rahasia dan privasi tetangga serta hindari membicarakan keburukannya.',
                'Hormati perbedaan dan tetap berbuat baik kepada tetangga tanpa menjadikan perbedaan sebagai alasan untuk bermusuhan.',
              ],
              dalil: [
                EdukasiDalil(
                  sumber: 'QS. An-Nisa: 36',
                  arab: 'وَاعْبُدُوا اللَّهَ وَلَا تُشْرِكُوا بِهِ شَيْئًا وَبِالْوَالِدَيْنِ إِحْسَانًا وَبِذِي الْقُرْبَىٰ وَالْيَتَامَىٰ وَالْمَسَاكِينِ وَالْجَارِ ذِي الْقُرْبَىٰ وَالْجَارِ الْجُنُبِ',
                  latin: 'Wa‘budullāha wa lā tusyrikū bihī syai’ā, wa bil-wālidayni iḥsānā, wa biżil-qurbā wal-yatāmā wal-masākīni wal-jāril-qurbā wal-jāril-junub.',
                  terjemahan: 'Sembahlah Allah dan janganlah kamu mempersekutukan-Nya dengan sesuatu apa pun. Berbuat baiklah kepada kedua orang tua, kerabat, anak-anak yatim, orang-orang miskin, tetangga dekat, dan tetangga jauh.',
                  keterangan: 'Ayat ini memerintahkan berbuat baik kepada berbagai kelompok, termasuk tetangga dekat maupun jauh.',
                ),
                EdukasiDalil(
                  sumber: 'Sahih Al-Bukhari no. 6018',
                  arab: 'فَلَا يُؤْذِ جَارَهُ',
                  latin: 'Falā yu’żi jārahū.',
                  terjemahan: 'Maka janganlah ia menyakiti tetangganya.',
                  keterangan: 'Bagian dari hadis yang mengajarkan agar seorang muslim tidak mengganggu tetangganya.',
                ),
              ],
              catatan: [
                'Hak tetangga perlu dijaga meskipun tidak memiliki hubungan keluarga.',
                'Bentuk bantuan dapat disesuaikan dengan kemampuan dan kebutuhan tetangga.',
              ],
              referensi: 'Al-Qur’an, Surah An-Nisa ayat 36; Sahih Al-Bukhari no. 6018.',
              materiTerkait: ['menghormati-sesama', 'akhlak-menjaga-lisan'],
              blokKonten: [
                EdukasiBlokKonten(
                  jenis: 'paragraf',
                  judul: 'Tetangga adalah Bagian dari Kehidupan Kita',
                  isi:
                      'Tetangga merupakan orang-orang yang tinggal '
                      'di sekitar tempat tinggal kita. Hubungan yang '
                      'baik dengan tetangga dapat menciptakan lingkungan '
                      'yang aman, nyaman, dan saling peduli.',
                ),
                EdukasiBlokKonten(
                  jenis: 'daftar',
                  judul: 'Adab terhadap Tetangga',
                  items: [
                    'Menyapa dan mengucapkan salam.',
                    'Tidak mengganggu ketenangan tetangga.',
                    'Menjaga kebersihan lingkungan bersama.',
                    'Membantu ketika tetangga mengalami kesulitan.',
                    'Berbagi makanan atau rezeki sesuai kemampuan.',
                    'Menjaga rahasia dan tidak membicarakan keburukan tetangga.',
                  ],
                ),
                EdukasiBlokKonten(
                  jenis: 'langkah',
                  judul: 'Contoh Penerapan dalam Kehidupan',
                  items: [
                    'Mengecilkan volume suara ketika malam hari.',
                    'Tidak membuang sampah sembarangan.',
                    'Menawarkan bantuan ketika tetangga membutuhkan pertolongan.',
                    'Menjenguk tetangga yang sedang sakit jika memungkinkan.',
                    'Menjaga sikap ketika menggunakan fasilitas bersama.',
                  ],
                ),
                EdukasiBlokKonten(
                  jenis: 'bacaan',
                  judul: 'Landasan Berbuat Baik kepada Tetangga',
                  bacaan: [
                    EdukasiDalil(
                      sumber: 'QS. An-Nisa: 36',
                      arab: 'وَالْجَارِ ذِي الْقُرْبَىٰ وَالْجَارِ الْجُنُبِ',
                      latin: 'Wal-jāril-qurbā wal-jāril-junubi.',
                      terjemahan: 'Dan berbuat baiklah kepada tetangga yang dekat dan tetangga yang jauh.',
                      keterangan: 'Ayat ini memerintahkan kita untuk berbuat baik kepada tetangga.',
                    ),
                  ],
                ),
                EdukasiBlokKonten(
                  jenis: 'kesimpulan',
                  judul: 'Ciptakan Lingkungan yang Harmonis',
                  isi:
                      'Kebaikan kepada tetangga tidak harus berupa '
                      'sesuatu yang besar. Sikap ramah, menjaga ketenangan, '
                      'dan kesediaan membantu sudah menjadi bentuk '
                      'kepedulian yang berarti.',
                ),
              ],
            ),
          ],
        ),

        // =====================================================
        // 3. MENJAGA LISAN
        // =====================================================
        EdukasiSubkategori(
          id: 'akhlak-lisan',
          judul: 'Menjaga Lisan',
          deskripsi: 'Belajar berbicara dengan baik dan menghindari perkataan yang menyakiti.',
          materi: [
            EdukasiMateri(
              id: 'akhlak-menjaga-lisan',
              judul: 'Berkata Baik atau Diam',
              ringkasan: 'Seorang muslim dianjurkan menjaga perkataannya dan menghindari ucapan yang menyakiti orang lain.',
              pengantar: 'Perkataan yang sederhana dapat memberikan kebahagiaan, tetapi ucapan yang tidak dijaga juga dapat melukai hati seseorang.',
              pembahasan: [
                'Biasakan berpikir sebelum berbicara agar perkataan tidak menyakiti atau merugikan orang lain.',
                'Gunakan bahasa yang sopan ketika berbicara dengan orang tua, teman, guru, dan masyarakat.',
                'Hindari perkataan kasar, hinaan, fitnah, dan ucapan yang merendahkan orang lain.',
                'Jika tidak memiliki sesuatu yang bermanfaat untuk disampaikan, diam dapat menjadi pilihan yang lebih baik.',
                'Gunakan lisan untuk menyampaikan kebaikan, memberikan nasihat dengan santun, dan mengingatkan dalam hal yang benar.',
              ],
              dalil: [
                EdukasiDalil(
                  sumber: 'Sahih Al-Bukhari no. 6018',
                  arab: 'فَلْيَقُلْ خَيْرًا أَوْ لِيَصْمُتْ',
                  latin: 'Falyaqul khairan au liyaṣmut.',
                  terjemahan: 'Hendaklah ia berkata baik atau diam.',
                  keterangan: 'Rasulullah ﷺ mengajarkan bahwa orang yang beriman kepada Allah dan hari akhir hendaknya menjaga perkataannya.',
                ),
              ],
              catatan: [
                'Diam bukan berarti membiarkan kemungkaran ketika kita mampu menasihati dengan cara yang benar.',
                'Nasihat yang baik disampaikan dengan bijaksana dan tidak mempermalukan orang lain.',
              ],
              referensi: 'Sahih Al-Bukhari no. 6018; Sahih Muslim no. 47.',
              materiTerkait: ['menghindari-ghibah', 'menghormati-sesama'],
              blokKonten: [
                EdukasiBlokKonten(
                  jenis: 'paragraf',
                  judul: 'Perkataan Mencerminkan Akhlak',
                  isi:
                      'Lisan dapat digunakan untuk menyampaikan ilmu, '
                      'nasihat, dan kebaikan. Namun, perkataan yang tidak '
                      'dijaga juga dapat menyakiti hati dan merusak hubungan '
                      'dengan orang lain.',
                ),
                EdukasiBlokKonten(
                  jenis: 'daftar',
                  judul: 'Contoh Menjaga Lisan',
                  items: [
                    'Berbicara dengan sopan kepada siapa pun.',
                    'Menghindari kata-kata kasar dan hinaan.',
                    'Tidak menyebarkan kabar yang belum jelas.',
                    'Tidak mempermalukan orang lain.',
                    'Menggunakan perkataan untuk memberikan manfaat.',
                    'Memilih diam ketika tidak ada hal baik yang perlu disampaikan.',
                  ],
                ),
                EdukasiBlokKonten(
                  jenis: 'bacaan',
                  judul: 'Berkata Baik atau Diam',
                  bacaan: [
                    EdukasiDalil(
                      sumber: 'Sahih Al-Bukhari no. 6018',
                      arab: 'فَلْيَقُلْ خَيْرًا أَوْ لِيَصْمُتْ',
                      latin: 'Falyaqul khairan au liyaṣmut.',
                      terjemahan: 'Hendaklah ia berkata baik atau diam.',
                      keterangan:
                          'Hadis ini mengajarkan pentingnya menjaga perkataan.',
                    ),
                  ],
                ),
                EdukasiBlokKonten(
                  jenis: 'langkah',
                  judul: 'Berpikir Sebelum Berbicara',
                  items: [
                    'Pikirkan apakah perkataan tersebut benar.',
                    'Pertimbangkan apakah perkataan tersebut bermanfaat.',
                    'Perhatikan apakah cara penyampaiannya dapat menyakiti orang lain.',
                    'Jika perlu mengkritik, sampaikan dengan cara yang santun.',
                    'Jika salah berbicara, segera akui dan minta maaf.',
                  ],
                ),
                EdukasiBlokKonten(
                  jenis: 'tips',
                  judul: 'Latihan Menjaga Perkataan',
                  items: [
                    'Biasakan tidak langsung membalas ketika sedang marah.',
                    'Hindari komentar yang merendahkan orang lain.',
                    'Gunakan media sosial secara bertanggung jawab.',
                    'Jangan ikut menyebarkan percakapan yang mempermalukan seseorang.',
                  ],
                ),
              ],
            ),
            EdukasiMateri(
              id: 'menghindari-ghibah',
              judul: 'Menghindari Ghibah dan Fitnah',
              ringkasan: 'Ghibah dan fitnah merupakan perilaku yang dapat merusak kehormatan serta hubungan antarmanusia.',
              pengantar: 'Tidak semua hal yang kita dengar perlu disebarkan. Seorang muslim perlu berhati-hati dalam membicarakan orang lain dan memastikan kebenaran informasi.',
              pembahasan: [
                'Ghibah adalah membicarakan sesuatu tentang saudara kita yang tidak disukainya apabila ia mendengarnya, meskipun hal tersebut benar.',
                'Jika yang dibicarakan tidak benar, perbuatan tersebut termasuk buhtan atau tuduhan dusta.',
                'Hindari menyebarkan kabar yang belum jelas kebenarannya, terutama informasi yang dapat merugikan orang lain.',
                'Jangan menjadikan kekurangan orang lain sebagai bahan candaan atau hiburan.',
                'Jika terlanjur melakukan ghibah atau menyebarkan informasi yang salah, berhentilah, bertobat, dan berusaha memperbaiki kerugian yang ditimbulkan.',
              ],
              dalil: [
                EdukasiDalil(
                  sumber: 'QS. Al-Hujurat: 12',
                  arab: 'وَلَا يَغْتَبْ بَعْضُكُمْ بَعْضًا أَيُحِبُّ أَحَدُكُمْ أَنْ يَأْكُلَ لَحْمَ أَخِيهِ مَيْتًا فَكَرِهْتُمُوهُ',
                  latin: 'Wa lā yaghtab ba‘ḍukum ba‘ḍā, a yuḥibbu aḥadukum ay ya’kula laḥma akhīhi maitan fakarihtumūh.',
                  terjemahan: 'Janganlah sebagian kamu menggunjing sebagian yang lain. Apakah ada di antara kamu yang suka memakan daging saudaranya yang sudah mati? Tentu kamu merasa jijik.',
                  keterangan: 'Ayat ini memberikan peringatan keras terhadap perilaku ghibah.',
                ),
                EdukasiDalil(
                  sumber: 'QS. Al-Hujurat: 6',
                  arab: 'يَا أَيُّهَا الَّذِينَ آمَنُوا إِنْ جَاءَكُمْ فَاسِقٌ بِنَبَإٍ فَتَبَيَّنُوا',
                  latin: 'Yā ayyuhallażīna āmanū in jā’akum fāsiqum binaba’in fatabayyanū.',
                  terjemahan: 'Wahai orang-orang yang beriman, jika seorang fasik datang kepadamu membawa suatu berita, maka telitilah kebenarannya.',
                  keterangan: 'Ayat ini mengajarkan pentingnya memeriksa informasi sebelum menerima atau menyebarkannya.',
                ),
              ],
              catatan: [
                'Ghibah berbeda dengan menyampaikan informasi untuk tujuan yang dibenarkan, seperti meminta perlindungan atau mencari penyelesaian masalah.',
                'Jangan langsung membagikan berita hanya karena sedang ramai dibicarakan.',
              ],
              referensi: 'Al-Qur’an, Surah Al-Hujurat ayat 6 dan 12.',
              materiTerkait: ['akhlak-menjaga-lisan', 'menghormati-sesama'],
              blokKonten: [
                EdukasiBlokKonten(
                  jenis: 'paragraf',
                  judul: 'Mengenal Ghibah dan Fitnah',
                  isi:
                      'Tidak semua hal yang kita ketahui tentang orang '
                      'lain boleh dibicarakan. Islam mengajarkan kita '
                      'untuk menjaga kehormatan sesama dan berhati-hati '
                      'ketika menyampaikan informasi.',
                ),
                EdukasiBlokKonten(
                  jenis: 'daftar',
                  judul: 'Perbedaan Ghibah dan Buhtan',
                  items: [
                    'Ghibah adalah membicarakan sesuatu tentang seseorang yang benar adanya, tetapi ia tidak menyukainya jika hal itu dibicarakan.',
                    'Buhtan adalah menyampaikan tuduhan atau perkataan yang tidak benar tentang seseorang.',
                    'Fitnah dalam penggunaan sehari-hari dapat merujuk pada tuduhan atau informasi palsu yang merugikan orang lain.',
                  ],
                ),
                EdukasiBlokKonten(
                  jenis: 'bacaan',
                  judul: 'Larangan Menggunjing',
                  bacaan: [
                    EdukasiDalil(
                      sumber: 'QS. Al-Hujurat: 12',
                      arab: 'وَلَا يَغْتَبْ بَعْضُكُمْ بَعْضًا',
                      latin: 'Wa lā yaghtab ba‘ḍukum ba‘ḍā.',
                      terjemahan: 'Janganlah sebagian kamu menggunjing sebagian yang lain.',
                      keterangan: 'Ayat ini melarang perbuatan ghibah atau membicarakan keburukan orang lain.',
                    ),
                  ],
                ),
                EdukasiBlokKonten(
                  jenis: 'langkah',
                  judul: 'Cara Menghindari Ghibah',
                  items: [
                    'Hindari pembicaraan yang berisi keburukan orang lain.',
                    'Alihkan pembicaraan menuju hal yang lebih bermanfaat.',
                    'Jangan ikut menertawakan kekurangan seseorang.',
                    'Ingat bahwa setiap manusia memiliki kekurangan.',
                    'Gunakan waktu untuk memperbaiki diri sendiri.',
                  ],
                ),
                EdukasiBlokKonten(
                  jenis: 'tips',
                  judul: 'Berhati-hati di Media Sosial',
                  items: [
                    'Periksa kebenaran informasi sebelum membagikannya.',
                    'Jangan menyebarkan aib orang lain.',
                    'Hindari komentar yang menghina atau mempermalukan.',
                    'Jangan ikut menyebarkan gosip hanya karena sedang ramai.',
                  ],
                ),
                EdukasiBlokKonten(
                  jenis: 'kesimpulan',
                  judul: 'Jaga Kehormatan Sesama',
                  isi:
                      'Sebelum membicarakan orang lain, tanyakan kepada '
                      'diri sendiri apakah perkataan tersebut benar, '
                      'bermanfaat, dan perlu disampaikan. Menjaga lisan '
                      'adalah bagian dari menjaga hubungan antarmanusia.',
                ),
              ],
            ),
          ],
        ),
      ],
    ),

    EdukasiKategori(
      id: 'aqidah',
      judul: 'Aqidah & Keimanan',
      deskripsi:
          'Memahami dasar keyakinan dan memperkuat hubungan dengan Allah.',
      pengantar: 'Keimanan menjadi landasan seorang muslim dalam menjalani kehidupan. Yuk, kenali dasar-dasar aqidah Islam agar ibadah dan perilaku kita semakin terarah.',
      warna: '0xFF5C6BC0',
      ikon: 'auto_awesome',
      subkategori: [
        // =====================================================
        // 1. RUKUN IMAN
        // =====================================================
        EdukasiSubkategori(
          id: 'aqidah-rukun-iman',
          judul: 'Rukun Iman',
          deskripsi: 'Mengenal enam dasar keimanan dalam Islam.',
          materi: [
            EdukasiMateri(
              id: 'mengenal-rukun-iman',
              judul: 'Mengenal Enam Rukun Iman',
              ringkasan: 'Rukun iman merupakan enam pokok keyakinan yang wajib diyakini oleh setiap muslim.',
              pengantar: 'Keimanan bukan hanya diucapkan, tetapi juga diyakini dalam hati dan tercermin melalui perilaku. Rukun iman menjadi dasar keyakinan seorang muslim.',
              pembahasan: [
                'Rukun iman terdiri dari enam perkara yang dijelaskan dalam hadis Jibril.',
                'Pertama, iman kepada Allah, yaitu meyakini bahwa Allah adalah Tuhan yang menciptakan dan mengatur seluruh alam.',
                'Kedua, iman kepada malaikat Allah, yaitu meyakini keberadaan malaikat sebagai makhluk Allah yang menjalankan tugas-tugas-Nya.',
                'Ketiga, iman kepada kitab-kitab Allah yang diturunkan kepada para rasul sebagai petunjuk bagi manusia.',
                'Keempat, iman kepada para rasul yang diutus Allah untuk menyampaikan wahyu dan membimbing umat manusia.',
                'Kelima, iman kepada hari akhir, yaitu meyakini adanya kehidupan setelah kematian, kebangkitan, dan pertanggungjawaban amal.',
                'Keenam, iman kepada qada dan qadar, yaitu meyakini ketetapan Allah atas segala sesuatu.',
                'Keenam rukun iman tersebut saling berkaitan dan menjadi landasan dalam menjalani kehidupan sebagai muslim.',
              ],
              dalil: [
                EdukasiDalil(
                  sumber: 'HR. Muslim no. 8',
                  arab: 'أَنْ تُؤْمِنَ بِاللَّهِ وَمَلَائِكَتِهِ وَكُتُبِهِ وَرُسُلِهِ وَالْيَوْمِ الْآخِرِ وَتُؤْمِنَ بِالْقَدَرِ خَيْرِهِ وَشَرِّهِ',
                  latin: 'An tu’mina billāhi wa malā’ikatihī wa kutubihī wa rusulihī wal-yaumil-ākhiri wa tu’mina bil-qadari khairihī wa syarrihī.',
                  terjemahan: 'Engkau beriman kepada Allah, malaikat-malaikat-Nya, kitab-kitab-Nya, rasul-rasul-Nya, hari akhir, serta beriman kepada takdir yang baik maupun yang buruk.',
                  keterangan: 'Bagian dari hadis Jibril yang menjelaskan pengertian iman.',
                ),
              ],
              catatan: [
                'Rukun iman berjumlah enam, bukan lima.',
                'Iman kepada qada dan qadar merupakan bagian dari rukun iman.',
                'Memahami rukun iman perlu diikuti dengan usaha memperbaiki ibadah dan akhlak.',
              ],
              referensi: 'Sahih Muslim no. 8, hadis Jibril.',
              materiTerkait: ['mengenal-tauhid', 'iman-qada-qadar'],
              blokKonten: [
                EdukasiBlokKonten(
                  jenis: 'paragraf',
                  judul: 'Apa Itu Rukun Iman?',
                  isi:
                      'Rukun iman adalah enam dasar keyakinan yang '
                      'harus diyakini oleh seorang muslim. Keimanan '
                      'tidak hanya diucapkan, tetapi juga diyakini '
                      'dalam hati dan tercermin melalui perilaku.',
                ),
                EdukasiBlokKonten(
                  jenis: 'daftar',
                  judul: 'Enam Rukun Iman',
                  items: [
                    'Iman kepada Allah: meyakini bahwa Allah adalah Tuhan Yang Maha Esa.',
                    'Iman kepada malaikat: meyakini keberadaan malaikat sebagai makhluk Allah.',
                    'Iman kepada kitab-kitab Allah: meyakini kitab yang diturunkan kepada para rasul.',
                    'Iman kepada rasul: meyakini para utusan Allah yang menyampaikan wahyu.',
                    'Iman kepada hari akhir: meyakini kehidupan setelah kematian dan hari pembalasan.',
                    'Iman kepada qada dan qadar: meyakini ketetapan Allah, baik maupun buruk menurut pandangan manusia.',
                  ],
                ),
                EdukasiBlokKonten(
                  jenis: 'bacaan',
                  judul: 'Landasan Enam Rukun Iman',
                  bacaan: [
                    EdukasiDalil(
                      sumber: 'HR. Muslim no. 8',
                      arab: 'أَنْ تُؤْمِنَ بِاللَّهِ وَمَلَائِكَتِهِ وَكُتُبِهِ وَرُسُلِهِ وَالْيَوْمِ الْآخِرِ وَتُؤْمِنَ بِالْقَدَرِ خَيْرِهِ وَشَرِّهِ',
                      latin: 'An tu’mina billāhi wa malāikatihi wa kutubihi wa rusulihi wal-yaumil-ākhiri wa tu’mina bil-qadari khairihi wa syarrihi.',
                      terjemahan: 'Engkau beriman kepada Allah, malaikat-malaikat-Nya, kitab-kitab-Nya, rasul-rasul-Nya, hari akhir, serta beriman kepada takdir yang baik maupun yang buruk.',
                      keterangan: 'Bagian dari hadis Jibril yang menjelaskan pengertian iman.',
                    ),
                  ],
                ),
                EdukasiBlokKonten(
                  jenis: 'langkah',
                  judul: 'Menerapkan Rukun Iman',
                  items: [
                    'Mengenal Allah melalui nama dan sifat-Nya.',
                    'Mempelajari ajaran Al-Qur’an dan tuntunan Rasulullah.',
                    'Meyakini keberadaan malaikat dan tugas-tugasnya.',
                    'Meneladani ajaran para rasul.',
                    'Mengingat bahwa setiap perbuatan akan dipertanggungjawabkan.',
                    'Menerima ketetapan Allah sambil tetap berusaha melakukan kebaikan.',
                  ],
                ),
                EdukasiBlokKonten(
                  jenis: 'kesimpulan',
                  judul: 'Iman sebagai Dasar Kehidupan',
                  isi:
                      'Enam rukun iman menjadi landasan keyakinan seorang '
                      'muslim. Memahaminya membantu kita menjalani '
                      'kehidupan dengan lebih taat, bertanggung jawab, '
                      'dan memiliki tujuan yang baik.',
                ),
              ],
            ),
            EdukasiMateri(
              id: 'iman-kepada-malaikat',
              judul: 'Iman kepada Malaikat Allah',
              ringkasan: 'Malaikat adalah makhluk Allah yang diciptakan untuk menjalankan tugas-tugas tertentu sesuai perintah-Nya.',
              pengantar: 'Tidak semua makhluk Allah dapat dilihat manusia. Malaikat merupakan salah satu makhluk gaib yang wajib diyakini keberadaannya oleh seorang muslim.',
              pembahasan: [
                'Malaikat termasuk makhluk Allah yang wajib diimani, sebagaimana disebutkan dalam Al-Qur’an dan hadis.',
                'Malaikat senantiasa menjalankan tugas yang diberikan Allah dan tidak mendurhakai perintah-Nya.',
                'Di antara malaikat yang dikenal dalam ajaran Islam adalah Jibril, Mikail, Israfil, dan Malaikat Maut.',
                'Jibril dikenal sebagai malaikat yang menyampaikan wahyu kepada para rasul.',
                'Mikail bertugas mengatur hujan dan tumbuh-tumbuhan dengan izin Allah, sedangkan Israfil bertugas meniup sangkakala.',
                'Malaikat Maut bertugas mencabut nyawa makhluk atas perintah Allah.',
                'Meyakini keberadaan malaikat mengingatkan manusia bahwa kehidupan tidak hanya terbatas pada hal-hal yang dapat dilihat.',
              ],
              dalil: [
                EdukasiDalil(
                  sumber: 'QS. Al-Baqarah: 285',
                  arab: 'كُلٌّ آمَنَ بِاللَّهِ وَمَلَائِكَتِهِ وَكُتُبِهِ وَرُسُلِهِ',
                  latin: 'Kullun āmana billāhi wa malā’ikatihī wa kutubihī wa rusulih.',
                  terjemahan: 'Masing-masing beriman kepada Allah, malaikat-malaikat-Nya, kitab-kitab-Nya, dan rasul-rasul-Nya.',
                  keterangan: 'Ayat ini menjelaskan bagian dari keyakinan orang-orang beriman.',
                ),
              ],
              catatan: [
                'Malaikat merupakan makhluk gaib sehingga sifat dan tugasnya harus merujuk kepada wahyu.',
                'Jangan mengarang nama atau tugas malaikat yang tidak memiliki dasar yang jelas.',
              ],
              referensi:
                  'Al-Qur’an, Surah Al-Baqarah ayat 285; QS. At-Tahrim ayat 6.',
              materiTerkait: ['mengenal-rukun-iman', 'mengenal-tauhid'],
              blokKonten: [
                EdukasiBlokKonten(
                  jenis: 'paragraf',
                  judul: 'Mengenal Malaikat',
                  isi:
                      'Malaikat adalah makhluk Allah yang diciptakan '
                      'dari cahaya dan selalu taat kepada perintah-Nya. '
                      'Mereka memiliki tugas masing-masing sebagaimana '
                      'yang dijelaskan dalam Al-Qur’an dan hadis.',
                ),
                EdukasiBlokKonten(
                  jenis: 'daftar',
                  judul: 'Nama Malaikat dan Tugas yang Dikenal',
                  items: [
                    'Jibril: menyampaikan wahyu atas perintah Allah.',
                    'Mikail: bertugas mengatur hujan dan rezeki atas perintah Allah.',
                    'Israfil: bertugas meniup sangkakala.',
                    'Malaikat maut: mencabut nyawa atas perintah Allah.',
                    'Munkar dan Nakir: bertanya kepada manusia di alam kubur.',
                    'Raqib dan Atid: mencatat amal perbuatan manusia.',
                    'Malik: penjaga neraka.',
                    'Ridwan: nama yang dikenal dalam tradisi Islam sebagai penjaga surga.',
                  ],
                ),
                EdukasiBlokKonten(
                  jenis: 'bacaan',
                  judul: 'Perintah Beriman kepada Malaikat',
                  bacaan: [
                    EdukasiDalil(
                      sumber: 'QS. An-Nisa: 136',
                      arab: 'وَمَلَائِكَتِهِ وَكُتُبِهِ وَرُسُلِهِ وَالْيَوْمِ الْآخِرِ',
                      latin: 'Wa malāikatihi wa kutubihi wa rusulihi wal-yaumil-ākhir.',
                      terjemahan: 'Dan (berimanlah) kepada malaikat-malaikat-Nya, kitab-kitab-Nya, rasul-rasul-Nya, dan hari akhir.',
                      keterangan: 'Bagian ayat yang menyebutkan beberapa perkara yang wajib diimani.',
                    ),
                  ],
                ),
                EdukasiBlokKonten(
                  jenis: 'daftar',
                  judul: 'Hikmah Beriman kepada Malaikat',
                  items: [
                    'Menyadari bahwa Allah mengatur alam semesta dengan kehendak-Nya.',
                    'Berusaha menjaga perilaku karena amal manusia dicatat.',
                    'Menumbuhkan ketaatan kepada Allah.',
                    'Tidak meremehkan perbuatan baik maupun buruk.',
                    'Meningkatkan rasa syukur atas ciptaan Allah.',
                  ],
                ),
                EdukasiBlokKonten(
                  jenis: 'kesimpulan',
                  judul: 'Malaikat Selalu Taat kepada Allah',
                  isi:
                      'Beriman kepada malaikat mengajarkan kita untuk '
                      'meyakini perkara gaib yang diberitakan melalui '
                      'wahyu dan berusaha menjalani kehidupan dalam '
                      'ketaatan kepada Allah.',
                ),
              ],
            ),
          ],
        ),

        // =====================================================
        // 2. TAUHID
        // =====================================================
        EdukasiSubkategori(
          id: 'aqidah-tauhid',
          judul: 'Tauhid',
          deskripsi: 'Memahami keesaan Allah sebagai dasar keyakinan Islam.',
          materi: [
            EdukasiMateri(
              id: 'mengenal-tauhid',
              judul: 'Mengenal Tauhid dan Keesaan Allah',
              ringkasan: 'Tauhid adalah mengesakan Allah dalam keyakinan dan ibadah serta tidak menyekutukan-Nya.',
              pengantar: 'Tauhid merupakan inti ajaran Islam. Seluruh ibadah dan penghambaan seorang muslim ditujukan kepada Allah semata.',
              pembahasan: [
                'Secara umum, tauhid berarti mengesakan Allah dan meyakini bahwa hanya Allah yang berhak disembah.',
                'Seorang muslim meyakini bahwa Allah adalah pencipta, pemilik, dan pengatur seluruh alam semesta.',
                'Ibadah seperti salat, doa, tawakal, dan bentuk penghambaan lainnya harus ditujukan kepada Allah.',
                'Tidak menyekutukan Allah merupakan prinsip utama dalam menjaga kemurnian aqidah.',
                'Memahami tauhid juga berarti mengenal nama-nama dan sifat-sifat Allah sebagaimana diterangkan dalam Al-Qur’an dan hadis yang sahih.',
                'Tauhid seharusnya tercermin dalam kehidupan, seperti tidak menggantungkan penghambaan kepada selain Allah dan selalu berusaha menaati perintah-Nya.',
              ],
              dalil: [
                EdukasiDalil(
                  sumber: 'QS. Al-Ikhlas: 1-4',
                  arab: 'قُلْ هُوَ اللَّهُ أَحَدٌ ۝ اللَّهُ الصَّمَدُ ۝ لَمْ يَلِدْ وَلَمْ يُولَدْ ۝ وَلَمْ يَكُنْ لَهُ كُفُوًا أَحَدٌ',
                  latin: 'Qul huwallāhu aḥad. Allāhuṣ-ṣamad. Lam yalid wa lam yūlad. Wa lam yakul-lahū kufuwan aḥad.',
                  terjemahan: 'Katakanlah, Dialah Allah Yang Maha Esa. Allah tempat meminta segala sesuatu. Dia tidak beranak dan tidak pula diperanakkan. Tidak ada sesuatu pun yang setara dengan-Nya.',
                  keterangan: 'Surah Al-Ikhlas menjelaskan keesaan dan kesempurnaan Allah.',
                ),
              ],
              catatan: [
                'Tauhid adalah dasar utama aqidah Islam.',
                'Penjelasan pembagian tauhid dapat berbeda dalam penyusunan materi oleh para ulama, tetapi prinsip mengesakan Allah merupakan ajaran pokok yang disepakati.',
              ],
              referensi: 'Al-Qur’an, Surah Al-Ikhlas ayat 1-4; QS. Al-Baqarah ayat 163.',
              materiTerkait: ['bahaya-syirik', 'mengenal-rukun-iman'],
              blokKonten: [
                EdukasiBlokKonten(
                  jenis: 'paragraf',
                  judul: 'Memahami Makna Tauhid',
                  isi:
                      'Tauhid adalah keyakinan untuk mengesakan Allah '
                      'dalam seluruh aspek ketuhanan dan ibadah. '
                      'Seorang muslim meyakini bahwa hanya Allah '
                      'yang berhak disembah dan tidak ada sekutu bagi-Nya.',
                ),
                EdukasiBlokKonten(
                  jenis: 'daftar',
                  judul: 'Pokok Pembahasan Tauhid',
                  items: [
                    'Tauhid Rububiyah: meyakini bahwa Allah adalah pencipta, pemilik, dan pengatur alam semesta.',
                    'Tauhid Uluhiyah: mengesakan Allah dalam seluruh bentuk ibadah.',
                    'Tauhid Asma wa Sifat: menetapkan nama dan sifat Allah sebagaimana dijelaskan dalam wahyu, tanpa menyerupakan-Nya dengan makhluk.',
                  ],
                ),
                EdukasiBlokKonten(
                  jenis: 'bacaan',
                  judul: 'Surah Al-Ikhlas tentang Keesaan Allah',
                  bacaan: [
                    EdukasiDalil(
                      sumber: 'QS. Al-Ikhlas: 1',
                      arab: 'قُلْ هُوَ اللّٰهُ اَحَدٌ',
                      latin: 'Qul huwallāhu aḥad.',
                      terjemahan: 'Katakanlah (Nabi Muhammad), Dialah Allah Yang Maha Esa.',
                      keterangan: 'Ayat ini menegaskan keesaan Allah.',
                    ),
                    EdukasiDalil(
                      sumber: 'QS. Al-Ikhlas: 2',
                      arab: 'اَللّٰهُ الصَّمَدُ',
                      latin: 'Allāhuṣ-ṣamad.',
                      terjemahan: 'Allah tempat meminta segala sesuatu.',
                      keterangan: 'Seluruh makhluk membutuhkan Allah, sedangkan Allah tidak membutuhkan siapa pun.',
                    ),
                  ],
                ),
                EdukasiBlokKonten(
                  jenis: 'daftar',
                  judul: 'Contoh Penerapan Tauhid',
                  items: [
                    'Beribadah hanya kepada Allah.',
                    'Memohon pertolongan dan berdoa kepada Allah.',
                    'Tidak menyekutukan Allah dengan sesuatu apa pun.',
                    'Meyakini bahwa segala sesuatu terjadi atas kehendak Allah.',
                    'Menjalankan ibadah sesuai tuntunan yang benar.',
                  ],
                ),
                EdukasiBlokKonten(
                  jenis: 'kesimpulan',
                  judul: 'Tauhid sebagai Dasar Ibadah',
                  isi:
                      'Memahami tauhid membantu seorang muslim '
                      'menjaga kemurnian keyakinan dan menjadikan '
                      'seluruh ibadah ditujukan kepada Allah semata.',
                ),
              ],
            ),
            EdukasiMateri(
              id: 'bahaya-syirik',
              judul: 'Mengenal Syirik dan Menjauhinya',
              ringkasan: 'Syirik adalah mempersekutukan Allah dengan sesuatu dalam hal yang menjadi kekhususan-Nya.',
              pengantar: 'Menjaga tauhid berarti berusaha menjauhkan diri dari segala bentuk penyekutuan terhadap Allah. Karena itu, penting untuk memahami apa yang dimaksud dengan syirik.',
              pembahasan: [
                'Syirik merupakan dosa besar ketika seseorang menyekutukan Allah dalam perkara yang menjadi hak khusus-Nya.',
                'Syirik dapat terjadi dalam keyakinan maupun bentuk ibadah, seperti memberikan bentuk penghambaan kepada selain Allah.',
                'Al-Qur’an menjelaskan bahwa syirik merupakan dosa yang sangat besar apabila seseorang meninggal dalam keadaan belum bertobat darinya.',
                'Seorang muslim perlu belajar aqidah dari sumber yang terpercaya agar tidak mudah menuduh orang lain melakukan syirik tanpa pengetahuan yang benar.',
                'Jika memiliki keraguan mengenai suatu praktik keagamaan, tanyakan kepada guru atau ulama yang memiliki pemahaman agama yang baik.',
                'Menjaga tauhid bukan alasan untuk merendahkan atau menghina orang lain, melainkan menjadi dorongan untuk memperbaiki keyakinan diri sendiri.',
              ],
              dalil: [
                EdukasiDalil(
                  sumber: 'QS. Luqman: 13',
                  arab: 'يَا بُنَيَّ لَا تُشْرِكْ بِاللَّهِ إِنَّ الشِّرْكَ لَظُلْمٌ عَظِيمٌ',
                  latin: 'Yā bunayya lā tusyrik billāh, inna asy-syirka laẓulmun ‘aẓīm.',
                  terjemahan: 'Wahai anakku, janganlah mempersekutukan Allah. Sesungguhnya mempersekutukan Allah benar-benar merupakan kezaliman yang besar.',
                  keterangan: 'Nasihat Luqman kepada anaknya agar menjaga kemurnian tauhid.',
                ),
              ],
              catatan: [
                'Jangan sembarangan mengafirkan atau menuduh seseorang melakukan syirik.',
                'Pembahasan hukum suatu praktik tertentu membutuhkan penjelasan dan konteks dari ulama yang kompeten.',
              ],
              referensi:
                  'Al-Qur’an, Surah Luqman ayat 13; QS. An-Nisa ayat 48.',
              materiTerkait: ['mengenal-tauhid', 'mengenal-rukun-iman'],
              blokKonten: [
                EdukasiBlokKonten(
                  jenis: 'paragraf',
                  judul: 'Apa Itu Syirik?',
                  isi:
                      'Syirik adalah mempersekutukan Allah dengan '
                      'sesuatu dalam perkara yang menjadi hak khusus '
                      'Allah. Syirik merupakan dosa yang sangat besar '
                      'dan bertentangan dengan prinsip tauhid.',
                ),
                EdukasiBlokKonten(
                  jenis: 'daftar',
                  judul: 'Mengenal Bentuk Syirik',
                  items: [
                    'Syirik besar: memberikan bentuk ibadah kepada selain Allah, seperti berdoa atau menyembah selain-Nya.',
                    'Syirik kecil: perbuatan yang disebut syirik dalam dalil, tetapi tidak sampai mengeluarkan seseorang dari Islam, seperti riya dalam ibadah.',
                    'Perbuatan yang mengarah kepada syirik perlu dipelajari dengan hati-hati agar tidak mudah menghakimi orang lain.',
                  ],
                ),
                EdukasiBlokKonten(
                  jenis: 'bacaan',
                  judul: 'Nasihat tentang Larangan Syirik',
                  bacaan: [
                    EdukasiDalil(
                      sumber: 'QS. Luqman: 13',
                      arab: 'يَا بُنَيَّ لَا تُشْرِكْ بِاللَّهِ إِنَّ الشِّرْكَ لَظُلْمٌ عَظِيمٌ',
                      latin: 'Yā bunayya lā tusyrik billāh, innasy-syirka laẓulmun ‘aẓīm.',
                      terjemahan: 'Wahai anakku, janganlah mempersekutukan Allah. Sesungguhnya mempersekutukan Allah benar-benar kezaliman yang besar.',
                      keterangan: 'Nasihat Luqman kepada anaknya tentang pentingnya menjaga tauhid.',
                    ),
                  ],
                ),
                EdukasiBlokKonten(
                  jenis: 'langkah',
                  judul: 'Cara Menjaga Kemurnian Tauhid',
                  items: [
                    'Pelajari dasar-dasar akidah dari Al-Qur’an dan hadis.',
                    'Beribadah hanya kepada Allah.',
                    'Hindari praktik ibadah yang tidak memiliki dasar yang benar.',
                    'Periksa niat agar ibadah tidak dilakukan untuk mencari pujian manusia.',
                    'Bertanya kepada guru agama yang kompeten ketika menemukan persoalan akidah.',
                  ],
                ),
                EdukasiBlokKonten(
                  jenis: 'tips',
                  judul: 'Berhati-hati dalam Memahami Syirik',
                  items: [
                    'Jangan mudah menuduh orang lain melakukan syirik.',
                    'Pelajari konteks dalil sebelum mengambil kesimpulan.',
                    'Bedakan antara kesalahan perbuatan dan penilaian terhadap seseorang.',
                    'Utamakan ilmu dan penjelasan ulama yang dapat dipercaya.',
                  ],
                ),
                EdukasiBlokKonten(
                  jenis: 'kesimpulan',
                  judul: 'Jaga Keyakinan dan Ibadah',
                  isi:
                      'Mempelajari bahaya syirik bertujuan agar kita '
                      'menjaga kemurnian tauhid, memperbaiki ibadah, '
                      'dan tidak mudah menghakimi keyakinan orang lain '
                      'tanpa ilmu.',
                ),
              ],
            ),
          ],
        ),

        // =====================================================
        // 3. IMAN KEPADA QADA DAN QADAR
        // =====================================================
        EdukasiSubkategori(
          id: 'aqidah-takdir',
          judul: 'Iman kepada Qada dan Qadar',
          deskripsi: 'Memahami ketetapan Allah dan pentingnya ikhtiar.',
          materi: [
            EdukasiMateri(
              id: 'iman-qada-qadar',
              judul: 'Memahami Qada dan Qadar',
              ringkasan: 'Iman kepada qada dan qadar berarti meyakini bahwa segala sesuatu berada dalam ilmu, kehendak, dan ketetapan Allah.',
              pengantar: 'Dalam kehidupan, manusia mengalami berbagai keadaan yang tidak selalu sesuai dengan harapannya. Keimanan kepada takdir membantu seorang muslim memahami bahwa segala sesuatu berada dalam pengetahuan dan ketetapan Allah.',
              pembahasan: [
                'Qada dan qadar merupakan bagian dari rukun iman yang wajib diyakini oleh seorang muslim.',
                'Allah mengetahui segala sesuatu, baik yang telah terjadi, sedang terjadi, maupun yang akan terjadi.',
                'Segala sesuatu terjadi dalam kehendak dan ketetapan Allah, tetapi manusia tetap memiliki kehendak dan kemampuan untuk memilih serta bertanggung jawab atas perbuatannya.',
                'Para ulama menjelaskan qada dan qadar dengan beberapa perincian istilah. Karena itu, jangan menyederhanakan perbedaan istilah tersebut secara berlebihan.',
                'Beriman kepada takdir bukan berarti manusia harus pasif atau berhenti berusaha.',
                'Seorang muslim tetap diperintahkan untuk berikhtiar, berdoa, dan bertawakal kepada Allah setelah melakukan usaha.',
                'Ketika mendapatkan keberhasilan, bersyukurlah. Ketika menghadapi kesulitan, bersabar dan tetap berusaha mencari jalan keluar.',
              ],
              dalil: [
                EdukasiDalil(
                  sumber: 'QS. Al-Qamar: 49',
                  arab: 'إِنَّا كُلَّ شَيْءٍ خَلَقْنَاهُ بِقَدَرٍ',
                  latin: 'Innā kulla syai’in khalaqnāhu biqadar.',
                  terjemahan: 'Sesungguhnya Kami menciptakan segala sesuatu menurut ukuran.',
                  keterangan: 'Ayat ini menjelaskan bahwa penciptaan segala sesuatu berada dalam ketentuan Allah.',
                ),
                EdukasiDalil(
                  sumber: 'HR. Muslim no. 8',
                  arab: 'وَتُؤْمِنَ بِالْقَدَرِ خَيْرِهِ وَشَرِّهِ',
                  latin: 'Wa tu’mina bil-qadari khairihī wa syarrihī.',
                  terjemahan: 'Dan engkau beriman kepada takdir yang baik maupun yang buruk.',
                  keterangan: 'Bagian dari hadis Jibril yang menjelaskan iman kepada qadar.',
                ),
              ],
              catatan: [
                'Iman kepada takdir tidak menghapus kewajiban berusaha dan bertanggung jawab.',
                'Perincian istilah qada dan qadar memiliki penjelasan yang beragam dalam literatur ulama.',
              ],
              referensi:
                  'Al-Qur’an, Surah Al-Qamar ayat 49; Sahih Muslim no. 8.',
              materiTerkait: ['ikhtiar-dan-tawakal', 'mengenal-rukun-iman'],
              blokKonten: [
                EdukasiBlokKonten(
                  jenis: 'paragraf',
                  judul: 'Memahami Qada dan Qadar',
                  isi:
                      'Qada dan qadar berkaitan dengan ketetapan Allah '
                      'atas seluruh makhluk dan kejadian. Seorang muslim '
                      'meyakini bahwa ilmu dan kehendak Allah meliputi '
                      'segala sesuatu.',
                ),
                EdukasiBlokKonten(
                  jenis: 'daftar',
                  judul: 'Empat Pokok Keimanan kepada Takdir',
                  items: [
                    'Al-Ilmu: meyakini bahwa Allah mengetahui segala sesuatu.',
                    'Al-Kitabah: meyakini bahwa segala sesuatu telah dicatat oleh Allah.',
                    'Al-Masyi’ah: meyakini bahwa segala sesuatu terjadi atas kehendak Allah.',
                    'Al-Khalq: meyakini bahwa Allah adalah pencipta segala sesuatu.',
                  ],
                ),
                EdukasiBlokKonten(
                  jenis: 'bacaan',
                  judul: 'Segala Sesuatu dalam Ketetapan Allah',
                  bacaan: [
                    EdukasiDalil(
                      sumber: 'QS. Al-Qamar: 49',
                      arab: 'إِنَّا كُلَّ شَيْءٍ خَلَقْنَاهُ بِقَدَرٍ',
                      latin: 'Innā kulla syai’in khalaqnāhu biqadar.',
                      terjemahan: 'Sesungguhnya Kami menciptakan segala sesuatu menurut ukuran (takdir).',
                      keterangan: 'Ayat ini menjelaskan bahwa penciptaan Allah berlangsung menurut ketetapan dan ukuran-Nya.',
                    ),
                  ],
                ),
                EdukasiBlokKonten(
                  jenis: 'daftar',
                  judul: 'Contoh Memahami Takdir',
                  items: [
                    'Kelahiran dan kematian berada dalam ketetapan Allah.',
                    'Manusia tidak mengetahui seluruh hal yang akan terjadi.',
                    'Hasil suatu usaha tidak selalu sesuai dengan harapan.',
                    'Musibah dapat menjadi ujian dan kesempatan untuk bersabar.',
                    'Nikmat yang diterima menjadi alasan untuk bersyukur.',
                  ],
                ),
                EdukasiBlokKonten(
                  jenis: 'kesimpulan',
                  judul: 'Menerima Ketetapan Allah',
                  isi:
                      'Beriman kepada qada dan qadar bukan berarti '
                      'berhenti berusaha. Seorang muslim tetap berikhtiar, '
                      'berdoa, dan menerima hasil dengan sikap yang baik.',
                ),
              ],
            ),
            EdukasiMateri(
              id: 'ikhtiar-dan-tawakal',
              judul: 'Menyeimbangkan Ikhtiar dan Tawakal',
              ringkasan: 'Ikhtiar adalah usaha sungguh-sungguh, sedangkan tawakal adalah berserah diri kepada Allah setelah melakukan usaha.',
              pengantar: 'Beriman kepada takdir tidak membuat seseorang berhenti berusaha. Islam mengajarkan keseimbangan antara usaha, doa, dan penyerahan diri kepada Allah.',
              pembahasan: [
                'Ikhtiar berarti melakukan usaha yang baik dan sesuai kemampuan untuk mencapai tujuan.',
                'Tawakal berarti menyerahkan hasil akhir kepada Allah setelah menjalankan usaha yang semestinya.',
                'Seorang pelajar tetap perlu belajar dan mempersiapkan diri ketika menghadapi ujian, bukan hanya berharap mendapatkan nilai baik.',
                'Ketika menghadapi kesulitan, berdoa dan mencari solusi merupakan bagian dari usaha yang dapat dilakukan.',
                'Hasil yang tidak sesuai harapan tidak selalu berarti usaha sia-sia. Evaluasi kekurangan dan teruslah memperbaiki diri.',
                'Tawakal bukan alasan untuk bermalas-malasan, mengabaikan tanggung jawab, atau sengaja tidak melakukan usaha.',
              ],
              dalil: [
                EdukasiDalil(
                  sumber: 'QS. Ali Imran: 159',
                  arab: 'فَإِذَا عَزَمْتَ فَتَوَكَّلْ عَلَى اللَّهِ إِنَّ اللَّهَ يُحِبُّ الْمُتَوَكِّلِينَ',
                  latin: 'Fa iżā ‘azamta fatawakkal ‘alallāh, innallāha yuḥibbul-mutawakkilīn.',
                  terjemahan: 'Apabila engkau telah membulatkan tekad, bertawakallah kepada Allah. Sesungguhnya Allah mencintai orang-orang yang bertawakal.',
                  keterangan: 'Ayat ini mengajarkan untuk memiliki tekad dan kemudian bertawakal kepada Allah.',
                ),
                EdukasiDalil(
                  sumber: 'QS. An-Najm: 39',
                  arab: 'وَأَنْ لَيْسَ لِلْإِنْسَانِ إِلَّا مَا سَعَىٰ',
                  latin: 'Wa al laisa lil-insāni illā mā sa‘ā.',
                  terjemahan: 'Bahwa manusia hanya memperoleh apa yang telah diusahakannya.',
                  keterangan: 'Ayat ini mengingatkan pentingnya usaha dan tanggung jawab manusia.',
                ),
              ],
              catatan: [
                'Ikhtiar dan tawakal harus berjalan beriringan.',
                'Hasil akhir tetap berada dalam ketetapan Allah.',
                'Jangan menyalahgunakan konsep takdir untuk membenarkan kemalasan atau perbuatan salah.',
              ],
              referensi:
                  'Al-Qur’an, Surah Ali Imran ayat 159; QS. An-Najm ayat 39.',
              materiTerkait: ['iman-qada-qadar', 'muhasabah-diri'],
              blokKonten: [
                EdukasiBlokKonten(
                  jenis: 'paragraf',
                  judul: 'Usaha dan Berserah Diri kepada Allah',
                  isi:
                      'Ikhtiar adalah usaha sungguh-sungguh untuk '
                      'mencapai tujuan yang baik. Tawakal adalah '
                      'menyerahkan hasil kepada Allah setelah '
                      'melakukan usaha dan mengambil sebab yang benar.',
                ),
                EdukasiBlokKonten(
                  jenis: 'langkah',
                  judul: 'Cara Menerapkan Ikhtiar dan Tawakal',
                  items: [
                    'Tentukan tujuan yang baik dan tidak bertentangan dengan ajaran Islam.',
                    'Susun rencana dan lakukan usaha yang diperlukan.',
                    'Gunakan kemampuan dan kesempatan dengan sebaik-baiknya.',
                    'Berdoa memohon pertolongan Allah.',
                    'Serahkan hasil kepada Allah setelah berusaha.',
                    'Evaluasi hasil dan perbaiki usaha jika diperlukan.',
                  ],
                ),
                EdukasiBlokKonten(
                  jenis: 'paragraf',
                  judul: 'Tawakal Bukan Berarti Berdiam Diri',
                  isi:
                      'Tawakal tidak berarti meninggalkan usaha. '
                      'Seseorang tetap perlu belajar, bekerja, menjaga '
                      'kesehatan, dan mengambil langkah yang benar. '
                      'Hasil akhirnya diserahkan kepada Allah.',
                ),
                EdukasiBlokKonten(
                  jenis: 'bacaan',
                  judul: 'Bermusyawarah dan Bertawakal',
                  bacaan: [
                    EdukasiDalil(
                      sumber: 'QS. Ali Imran: 159',
                      arab: 'فَإِذَا عَزَمْتَ فَتَوَكَّلْ عَلَى اللَّهِ إِنَّ اللَّهَ يُحِبُّ الْمُتَوَكِّلِينَ',
                      latin: 'Fa iżā ‘azamta fatawakkal ‘alallāh, innallāha yuḥibbul-mutawakkilīn.',
                      terjemahan: 'Apabila engkau telah membulatkan tekad, bertawakallah kepada Allah. Sesungguhnya Allah mencintai orang-orang yang bertawakal.',
                      keterangan: 'Ayat ini mengajarkan untuk mengambil keputusan dan kemudian bertawakal kepada Allah.',
                    ),
                  ],
                ),
                EdukasiBlokKonten(
                  jenis: 'daftar',
                  judul: 'Contoh dalam Kehidupan',
                  items: [
                    'Belajar dengan sungguh-sungguh sebelum menghadapi ujian.',
                    'Bekerja dengan jujur untuk memperoleh rezeki.',
                    'Menjaga kesehatan sekaligus berdoa memohon kesembuhan.',
                    'Mempersiapkan diri sebelum mengambil keputusan penting.',
                  ],
                ),
                EdukasiBlokKonten(
                  jenis: 'tips',
                  judul: 'Menjaga Keseimbangan',
                  items: [
                    'Jangan hanya berdoa tanpa melakukan usaha.',
                    'Jangan mengandalkan kemampuan diri sendiri hingga melupakan Allah.',
                    'Jangan berputus asa ketika hasil belum sesuai harapan.',
                    'Terus belajar dan memperbaiki usaha.',
                  ],
                ),
                EdukasiBlokKonten(
                  jenis: 'kesimpulan',
                  judul: 'Berusaha, Berdoa, dan Bertawakal',
                  isi:
                      'Ikhtiar menunjukkan kesungguhan manusia dalam '
                      'berusaha, sedangkan tawakal menunjukkan '
                      'ketergantungan hati kepada Allah. Keduanya '
                      'perlu berjalan bersama.',
                ),
              ],
            ),
          ],
        ),
      ],
    ),

    EdukasiKategori(
      id: 'sejarah',
      judul: 'Sejarah Islam',
      deskripsi: 'Mengenal perjalanan para nabi, sahabat, dan perkembangan peradaban Islam.',
      pengantar: 'Sejarah bukan hanya cerita masa lalu. Dari perjalanan para nabi dan generasi awal Islam, kita dapat mengambil pelajaran tentang kesabaran, keberanian, ilmu, dan perjuangan.',
      warna: '0xFFAD7A32',
      ikon: 'account_balance',
      subkategori: [
        // =====================================================
        // 1. KISAH PARA NABI
        // =====================================================
        EdukasiSubkategori(
          id: 'sejarah-nabi',
          judul: 'Kisah Para Nabi',
          deskripsi: 'Mengenal perjuangan dan keteladanan para nabi.',
          materi: [
            EdukasiMateri(
              id: 'kisah-nabi-ibrahim',
              judul: 'Nabi Ibrahim dan Keteguhan Tauhid',
              ringkasan: 'Kisah Nabi Ibrahim mengajarkan keteguhan dalam mempertahankan keimanan kepada Allah.',
              pengantar: 'Nabi Ibrahim dikenal sebagai salah satu rasul Ulul Azmi. Perjalanan hidupnya mengajarkan keberanian, kesabaran, dan keteguhan dalam menyampaikan kebenaran.',
              pembahasan: [
                'Nabi Ibrahim menyeru kaumnya agar menyembah Allah dan meninggalkan penyembahan terhadap berhala.',
                'Beliau mengajak kaumnya berpikir tentang hakikat ketuhanan dan menunjukkan bahwa benda-benda yang tidak memiliki kuasa tidak layak disembah.',
                'Dakwah Nabi Ibrahim mendapatkan penentangan dari sebagian kaumnya.',
                'Beliau menghadapi ujian besar ketika kaumnya berusaha mencelakakannya, tetapi Allah menyelamatkannya dari api.',
                'Nabi Ibrahim juga mendapatkan ujian melalui perintah Allah yang berkaitan dengan keluarganya dan ketaatan kepada-Nya.',
                'Keteladanan Nabi Ibrahim terlihat dari keteguhan tauhid, kesabaran menghadapi ujian, serta ketaatan kepada Allah.',
              ],
              dalil: [
                EdukasiDalil(
                  sumber: 'QS. Al-Anbiya: 69',
                  arab: 'قُلْنَا يَا نَارُ كُونِي بَرْدًا وَسَلَامًا عَلَىٰ إِبْرَاهِيمَ',
                  latin: 'Qulnā yā nāru kūnī bardaw wa salāman ‘alā Ibrāhīm.',
                  terjemahan: 'Kami berfirman, “Wahai api, jadilah dingin dan keselamatan bagi Ibrahim.”',
                  keterangan: 'Ayat ini menceritakan pertolongan Allah kepada Nabi Ibrahim ketika kaumnya berusaha membakarnya.',
                ),
              ],
              catatan: [
                'Kisah Nabi Ibrahim dijelaskan dalam beberapa surah Al-Qur’an, di antaranya Al-Anbiya, As-Saffat, dan Al-Baqarah.',
                'Pelajaran utama dari kisah ini adalah keteguhan iman dan ketaatan kepada Allah.',
              ],
              referensi: 'Al-Qur’an, Surah Al-Anbiya ayat 51-70; QS. As-Saffat ayat 99-111.',
              materiTerkait: ['kisah-nabi-musa', 'keteladanan-sahabat'],
              blokKonten: [
                EdukasiBlokKonten(
                  jenis: 'paragraf',
                  judul: 'Mengenal Nabi Ibrahim AS',
                  isi: 'Nabi Ibrahim AS adalah salah satu rasul Allah yang mendapat gelar Khalilullah, yaitu kekasih Allah. Beliau dikenal karena keteguhan tauhid, keberanian menyampaikan kebenaran, dan ketaatannya kepada Allah.',
                ),
                EdukasiBlokKonten(
                  jenis: 'daftar',
                  judul: 'Perjalanan Dakwah Nabi Ibrahim',
                  items: [
                    'Mencari kebenaran dan menyadari bahwa matahari, bulan, serta bintang bukanlah Tuhan yang patut disembah.',
                    'Mengajak kaumnya meninggalkan penyembahan berhala dan hanya menyembah Allah.',
                    'Menghadapi penentangan kaumnya setelah menyampaikan dakwah tauhid.',
                    'Menghancurkan berhala-berhala kaumnya sebagai bentuk penolakan terhadap penyembahan berhala.',
                    'Menghadapi hukuman dibakar, tetapi Allah menyelamatkannya dari api.',
                    'Membangun Ka’bah bersama putranya, Nabi Ismail AS, sebagai tempat ibadah kepada Allah.',
                  ],
                ),
                EdukasiBlokKonten(
                  jenis: 'paragraf',
                  judul: 'Ketaatan dalam Ujian',
                  isi: 'Nabi Ibrahim AS juga dikenal melalui kesediaannya menaati perintah Allah dalam berbagai ujian berat. Bersama keluarganya, beliau menunjukkan kesabaran dan keyakinan yang kuat terhadap ketetapan Allah.',
                ),
                EdukasiBlokKonten(
                  jenis: 'bacaan',
                  judul: 'Dalil Al-Qur’an',
                  bacaan: [
                    EdukasiDalil(
                      sumber: 'QS. Al-Anbiya: 69',
                      arab: 'قُلْنَا يَٰنَارُ كُونِي بَرْدًا وَسَلَٰمًا عَلَىٰٓ إِبْرَٰهِيمَ',
                      latin:
                          'Qulnā yā nāru kūnī bardaw wa salāman ‘alā Ibrāhīm.',
                      terjemahan: 'Kami berfirman, “Wahai api! Jadilah kamu dingin dan penyelamat bagi Ibrahim.”',
                      keterangan: 'Ayat ini menjelaskan pertolongan Allah kepada Nabi Ibrahim ketika kaumnya berusaha mencelakakannya dengan api.',
                    ),
                    EdukasiDalil(
                      sumber: 'QS. Al-Baqarah: 127',
                      arab: 'وَإِذْ يَرْفَعُ إِبْرَٰهِيمُ ٱلْقَوَاعِدَ مِنَ ٱلْبَيْتِ وَإِسْمَٰعِيلُ',
                      latin: 'Wa iż yarfa‘u Ibrāhīmul-qawā‘ida minal-baiti wa Ismā‘īl.',
                      terjemahan: 'Dan (ingatlah) ketika Ibrahim meninggikan fondasi Baitullah bersama Ismail.',
                      keterangan: 'Ayat ini menceritakan pembangunan Ka’bah oleh Nabi Ibrahim dan Nabi Ismail.',
                    ),
                  ],
                ),
                EdukasiBlokKonten(
                  jenis: 'tips',
                  judul: 'Teladan yang Bisa Kita Ambil',
                  items: [
                    'Memegang teguh keimanan meskipun menghadapi tekanan.',
                    'Berani menyampaikan kebenaran dengan bijaksana.',
                    'Bersabar ketika menghadapi ujian.',
                    'Mendahulukan ketaatan kepada Allah.',
                  ],
                ),
                EdukasiBlokKonten(
                  jenis: 'kesimpulan',
                  judul: 'Pelajaran Utama',
                  isi: 'Kisah Nabi Ibrahim mengajarkan bahwa keimanan membutuhkan keteguhan, kesabaran, dan ketaatan. Pertolongan Allah selalu menjadi harapan bagi hamba yang beriman dan berserah diri kepada-Nya.',
                ),
              ],
            ),
            EdukasiMateri(
              id: 'kisah-nabi-musa',
              judul: 'Nabi Musa dan Keberanian Membela Kebenaran',
              ringkasan: 'Kisah Nabi Musa mengajarkan keberanian, kesabaran, dan keyakinan kepada pertolongan Allah.',
              pengantar: 'Nabi Musa diutus Allah untuk menyeru Fir’aun dan kaumnya agar menyembah Allah serta meninggalkan kesombongan dan kezaliman.',
              pembahasan: [
                'Nabi Musa dilahirkan pada masa kekuasaan Fir’aun yang menindas Bani Israil.',
                'Atas kehendak Allah, Nabi Musa diselamatkan ketika masih bayi dan kemudian tumbuh di lingkungan istana Fir’aun.',
                'Setelah menerima wahyu, Nabi Musa diperintahkan untuk mendatangi Fir’aun dan menyampaikan ajaran tauhid.',
                'Nabi Musa diberikan mukjizat sebagai bukti kekuasaan Allah, di antaranya tongkat yang berubah menjadi ular dan tangan yang bercahaya.',
                'Ketika dikejar Fir’aun dan tentaranya, Allah menyelamatkan Nabi Musa dan kaumnya dengan membelah laut.',
                'Kisah Nabi Musa mengajarkan bahwa keberanian dalam membela kebenaran harus disertai kesabaran, doa, dan keyakinan kepada Allah.',
              ],
              dalil: [
                EdukasiDalil(
                  sumber: 'QS. Taha: 25-26',
                  arab:
                      'قَالَ رَبِّ اشْرَحْ لِي صَدْرِي ۝ وَيَسِّرْ لِي أَمْرِي',
                  latin: 'Qāla rabbisyraḥ lī ṣadrī. Wa yassir lī amrī.',
                  terjemahan: 'Dia (Musa) berkata, “Ya Tuhanku, lapangkanlah dadaku dan mudahkanlah urusanku.”',
                  keterangan: 'Doa Nabi Musa ketika memohon pertolongan Allah dalam menjalankan tugas dakwah.',
                ),
              ],
              catatan: [
                'Nabi Musa termasuk lima rasul Ulul Azmi.',
                'Mukjizat para nabi merupakan pertolongan Allah, bukan kemampuan yang dimiliki manusia secara mandiri.',
              ],
              referensi:
                  'Al-Qur’an, Surah Taha ayat 9-98; QS. Al-Qasas ayat 3-46.',
              materiTerkait: ['kisah-nabi-ibrahim', 'iman-qada-qadar'],
              blokKonten: [
                EdukasiBlokKonten(
                  jenis: 'paragraf',
                  judul: 'Mengenal Nabi Musa AS',
                  isi: 'Nabi Musa AS adalah salah satu nabi dan rasul Allah yang kisahnya banyak disebutkan dalam Al-Qur’an. Beliau diutus untuk mengajak Fir’aun dan kaumnya menyembah Allah serta membebaskan Bani Israil dari penindasan.',
                ),
                EdukasiBlokKonten(
                  jenis: 'daftar',
                  judul: 'Perjalanan Hidup Nabi Musa',
                  items: [
                    'Ketika masih bayi, Nabi Musa dihanyutkan ke sungai atas petunjuk Allah untuk menyelamatkannya dari ancaman Fir’aun.',
                    'Beliau kemudian dibesarkan di lingkungan keluarga Fir’aun.',
                    'Setelah dewasa, Nabi Musa meninggalkan Mesir dan tinggal di Madyan.',
                    'Allah mengangkat Nabi Musa sebagai rasul dan memberinya tugas untuk menghadapi Fir’aun.',
                    'Nabi Musa menyampaikan dakwah dengan dukungan mukjizat dari Allah.',
                    'Allah menyelamatkan Nabi Musa dan Bani Israil ketika mereka dikejar Fir’aun dan pasukannya.',
                    'Allah memberikan kitab Taurat sebagai petunjuk bagi Bani Israil.',
                  ],
                ),
                EdukasiBlokKonten(
                  jenis: 'paragraf',
                  judul: 'Keberanian Menghadapi Kezaliman',
                  isi: 'Nabi Musa tidak gentar menyampaikan kebenaran meskipun harus berhadapan dengan penguasa yang zalim. Beliau juga memohon kepada Allah agar diberi kelapangan hati dan kemudahan dalam menyampaikan risalah.',
                ),
                EdukasiBlokKonten(
                  jenis: 'bacaan',
                  judul: 'Dalil Al-Qur’an',
                  bacaan: [
                    EdukasiDalil(
                      sumber: 'QS. Taha: 25–26',
                      arab:
                          'رَبِّ ٱشْرَحْ لِي صَدْرِي ۝ وَيَسِّرْ لِيٓ أَمْرِي',
                      latin: 'Rabbisyraḥ lī ṣadrī. Wa yassir lī amrī.',
                      terjemahan: 'Ya Tuhanku, lapangkanlah dadaku dan mudahkanlah untukku urusanku.',
                      keterangan: 'Doa Nabi Musa ketika memohon pertolongan Allah sebelum menjalankan tugas dakwah.',
                    ),
                    EdukasiDalil(
                      sumber: 'QS. Asy-Syu’ara: 63',
                      arab: 'فَأَوْحَيْنَآ إِلَىٰ مُوسَىٰٓ أَنِ ٱضْرِب بِّعَصَاكَ ٱلْبَحْرَ',
                      latin: 'Fa auḥainā ilā Mūsā an-iḍrib bi‘aṣākal-baḥr.',
                      terjemahan: 'Lalu Kami wahyukan kepada Musa, “Pukullah laut itu dengan tongkatmu.”',
                      keterangan: 'Ayat ini menceritakan pertolongan Allah kepada Nabi Musa dan Bani Israil.',
                    ),
                  ],
                ),
                EdukasiBlokKonten(
                  jenis: 'tips',
                  judul: 'Teladan yang Bisa Kita Ambil',
                  items: [
                    'Berani membela kebenaran dan menolak kezaliman.',
                    'Berdoa dan memohon pertolongan Allah sebelum menghadapi kesulitan.',
                    'Bersabar ketika menghadapi tantangan.',
                    'Tetap berusaha dan bertawakal kepada Allah.',
                  ],
                ),
                EdukasiBlokKonten(
                  jenis: 'kesimpulan',
                  judul: 'Pelajaran Utama',
                  isi: 'Kisah Nabi Musa mengajarkan keberanian, kesabaran, dan keyakinan kepada pertolongan Allah. Kekuasaan manusia tidak ada apa-apanya dibandingkan kekuasaan Allah.',
                ),
              ],
            ),
          ],
        ),

        // =====================================================
        // 2. KISAH PARA SAHABAT
        // =====================================================
        EdukasiSubkategori(
          id: 'sejarah-sahabat',
          judul: 'Kisah Para Sahabat',
          deskripsi:
              'Mengenal generasi yang mendampingi perjuangan Rasulullah ﷺ.',
          materi: [
            EdukasiMateri(
              id: 'keteladanan-sahabat',
              judul: 'Abu Bakar Ash-Shiddiq',
              ringkasan: 'Abu Bakar Ash-Shiddiq dikenal sebagai sahabat dekat Rasulullah ﷺ dan khalifah pertama setelah beliau wafat.',
              pengantar: 'Abu Bakar merupakan salah satu sahabat yang memiliki kedudukan penting dalam sejarah Islam. Kesetiaan, pengorbanan, dan kepemimpinannya menjadi pelajaran bagi umat Islam.',
              pembahasan: [
                'Nama Abu Bakar adalah Abdullah bin Abi Quhafah. Beliau termasuk orang yang pertama menerima dakwah Islam.',
                'Abu Bakar dikenal dengan gelar Ash-Shiddiq karena membenarkan Rasulullah ﷺ, termasuk dalam peristiwa Isra Mikraj.',
                'Beliau mendampingi Rasulullah ﷺ ketika melakukan hijrah dari Makkah menuju Madinah.',
                'Abu Bakar termasuk sahabat yang mengorbankan harta untuk mendukung dakwah dan membantu kaum muslimin.',
                'Setelah Rasulullah ﷺ wafat, Abu Bakar diangkat menjadi khalifah pertama dan memimpin umat Islam pada masa yang penuh tantangan.',
                'Keteladanan Abu Bakar terlihat dari kesetiaan, keberanian, kesederhanaan, dan tanggung jawab dalam memimpin.',
              ],
              dalil: [
                EdukasiDalil(
                  sumber: 'QS. At-Taubah: 40',
                  arab: 'إِذْ يَقُولُ لِصَاحِبِهِ لَا تَحْزَنْ إِنَّ اللَّهَ مَعَنَا',
                  latin: 'Iż yaqūlu liṣāḥibihī lā taḥzan innallāha ma‘anā.',
                  terjemahan: 'Ketika dia berkata kepada sahabatnya, “Janganlah engkau bersedih, sesungguhnya Allah bersama kita.”',
                  keterangan: 'Ayat ini menceritakan peristiwa hijrah ketika Rasulullah ﷺ bersama sahabatnya berada di dalam gua. Sahabat yang dimaksud dalam riwayat tafsir adalah Abu Bakar.',
                ),
              ],
              catatan: [
                'Abu Bakar merupakan khalifah pertama dalam sejarah Khulafaur Rasyidin.',
                'Ayat tersebut menyebutkan sahabat Rasulullah ﷺ dalam peristiwa hijrah; identitas Abu Bakar dijelaskan dalam riwayat tafsir.',
              ],
              referensi: 'Al-Qur’an, Surah At-Taubah ayat 40; Sahih Al-Bukhari, Kitab Fada’il Ashab an-Nabi.',
              materiTerkait: ['keteladanan-umar', 'sejarah-peradaban-islam'],
              blokKonten: [
                EdukasiBlokKonten(
                  jenis: 'paragraf',
                  judul: 'Mengenal Abu Bakar Ash-Shiddiq',
                  isi: 'Abu Bakar Ash-Shiddiq RA adalah sahabat dekat Rasulullah SAW dan khalifah pertama setelah wafatnya beliau. Abu Bakar dikenal karena kejujuran, kesetiaan, kedermawanan, serta keteguhannya dalam menjaga ajaran Islam.',
                ),
                EdukasiBlokKonten(
                  jenis: 'daftar',
                  judul: 'Peran Penting Abu Bakar',
                  items: [
                    'Menjadi sahabat dekat Rasulullah dan mendampingi beliau dalam berbagai keadaan.',
                    'Menemani Rasulullah ketika hijrah dari Makkah menuju Madinah.',
                    'Menjadi khalifah pertama yang memimpin umat Islam setelah wafatnya Rasulullah.',
                    'Mengambil keputusan untuk menjaga persatuan umat ketika menghadapi berbagai tantangan.',
                    'Memerintahkan pengumpulan ayat-ayat Al-Qur’an dalam satu kumpulan setelah banyak penghafal Al-Qur’an gugur dalam peperangan Yamamah.',
                  ],
                ),
                EdukasiBlokKonten(
                  jenis: 'paragraf',
                  judul: 'Kepemimpinan dan Keteguhan Iman',
                  isi: 'Abu Bakar menunjukkan keteguhan dalam menjaga prinsip agama sekaligus memperhatikan keadaan umat. Dalam masa kepemimpinannya, beliau menghadapi tantangan besar, termasuk munculnya kelompok yang menolak kewajiban zakat dan berbagai pergolakan setelah wafatnya Rasulullah.',
                ),
                EdukasiBlokKonten(
                  jenis: 'bacaan',
                  judul: 'Dalil tentang Keutamaan Sahabat',
                  bacaan: [
                    EdukasiDalil(
                      sumber: 'QS. At-Taubah: 40',
                      arab: 'إِذْ يَقُولُ لِصَٰحِبِهِۦ لَا تَحْزَنْ إِنَّ ٱللَّهَ مَعَنَا',
                      latin: 'Iż yaqūlu liṣāḥibihī lā taḥzan innallāha ma‘anā.',
                      terjemahan: 'Ketika dia berkata kepada sahabatnya, “Janganlah engkau bersedih, sesungguhnya Allah bersama kita.”',
                      keterangan: 'Ayat ini menceritakan peristiwa hijrah ketika Rasulullah SAW bersama sahabatnya berada di dalam gua. Sahabat yang dimaksud dalam ayat ini adalah Abu Bakar Ash-Shiddiq.',
                    ),
                  ],
                ),
                EdukasiBlokKonten(
                  jenis: 'tips',
                  judul: 'Teladan yang Bisa Kita Ambil',
                  items: [
                    'Membiasakan diri berkata jujur dan menjaga amanah.',
                    'Setia mendukung kebaikan dan persaudaraan.',
                    'Berani mengambil tanggung jawab.',
                    'Mengutamakan kepentingan umat daripada kepentingan pribadi.',
                  ],
                ),
                EdukasiBlokKonten(
                  jenis: 'kesimpulan',
                  judul: 'Pelajaran Utama',
                  isi: 'Abu Bakar Ash-Shiddiq mengajarkan bahwa keimanan perlu dibuktikan melalui kejujuran, kesetiaan, pengorbanan, dan tanggung jawab.',
                ),
              ],
            ),
            EdukasiMateri(
              id: 'keteladanan-umar',
              judul: 'Umar bin Khattab dan Keadilan',
              ringkasan: 'Umar bin Khattab dikenal sebagai khalifah kedua yang menonjol dalam ketegasan dan keadilan.',
              pengantar: 'Kepemimpinan Umar bin Khattab memberikan banyak pelajaran tentang tanggung jawab, keberanian, dan pentingnya berlaku adil kepada masyarakat.',
              pembahasan: [
                'Umar bin Khattab merupakan salah satu sahabat Rasulullah ﷺ yang kemudian menjadi khalifah kedua setelah Abu Bakar.',
                'Sebelum memeluk Islam, Umar dikenal memiliki karakter yang tegas. Setelah masuk Islam, ketegasannya digunakan untuk membela agama dan menegakkan keadilan.',
                'Pada masa kepemimpinannya, wilayah pemerintahan Islam berkembang dan sistem administrasi semakin tertata.',
                'Umar dikenal memperhatikan kesejahteraan masyarakat dan berusaha memastikan kebutuhan rakyat diperhatikan.',
                'Kepemimpinannya menjadi contoh pentingnya tanggung jawab seorang pemimpin terhadap orang-orang yang dipimpinnya.',
                'Dari kisah Umar, kita dapat belajar bahwa kekuasaan harus digunakan untuk melayani dan melindungi masyarakat, bukan untuk kepentingan pribadi.',
              ],
              dalil: [
                EdukasiDalil(
                  sumber: 'QS. An-Nisa: 58',
                  arab: 'إِنَّ اللَّهَ يَأْمُرُكُمْ أَنْ تُؤَدُّوا الْأَمَانَاتِ إِلَىٰ أَهْلِهَا وَإِذَا حَكَمْتُمْ بَيْنَ النَّاسِ أَنْ تَحْكُمُوا بِالْعَدْلِ',
                  latin: 'Innallāha ya’murukum an tu’addul-amānāti ilā ahlihā wa iżā ḥakamtum bainan-nāsi an taḥkumū bil-‘adl.',
                  terjemahan: 'Sesungguhnya Allah menyuruh kamu menyampaikan amanah kepada yang berhak menerimanya dan apabila kamu menetapkan hukum di antara manusia hendaklah kamu menetapkannya dengan adil.',
                  keterangan: 'Ayat ini menjadi prinsip penting tentang amanah dan keadilan dalam kepemimpinan.',
                ),
              ],
              catatan: [
                'Umar bin Khattab adalah khalifah kedua dari Khulafaur Rasyidin.',
                'Ayat tentang keadilan merupakan prinsip umum Islam, bukan ayat yang secara khusus menceritakan Umar.',
              ],
              referensi: 'Al-Qur’an, Surah An-Nisa ayat 58; sejarah Khulafaur Rasyidin.',
              materiTerkait: ['keteladanan-sahabat', 'sejarah-peradaban-islam'],
              blokKonten: [
                EdukasiBlokKonten(
                  jenis: 'paragraf',
                  judul: 'Mengenal Umar bin Khattab',
                  isi: 'Umar bin Khattab RA adalah salah satu sahabat Rasulullah SAW dan khalifah kedua dalam sejarah kepemimpinan Islam. Beliau dikenal karena ketegasan, keberanian, keadilan, dan kesungguhannya dalam menjalankan tanggung jawab.',
                ),
                EdukasiBlokKonten(
                  jenis: 'daftar',
                  judul: 'Karakter dan Peran Umar',
                  items: [
                    'Dikenal tegas dalam membedakan kebenaran dan kebatilan.',
                    'Menjadi khalifah kedua setelah Abu Bakar Ash-Shiddiq.',
                    'Mengembangkan tata kelola pemerintahan dan administrasi wilayah.',
                    'Memperhatikan kesejahteraan masyarakat dan pengelolaan keuangan umat.',
                    'Mendorong musyawarah dalam mengambil keputusan penting.',
                    'Memperkuat lembaga dan sistem pemerintahan untuk mengurus kebutuhan masyarakat.',
                  ],
                ),
                EdukasiBlokKonten(
                  jenis: 'paragraf',
                  judul: 'Keadilan dalam Kepemimpinan',
                  isi: 'Umar memberikan perhatian besar terhadap keadilan dan tanggung jawab seorang pemimpin. Ketegasan tidak seharusnya digunakan untuk menindas, tetapi untuk menjaga hak dan kepentingan masyarakat.',
                ),
                EdukasiBlokKonten(
                  jenis: 'bacaan',
                  judul: 'Dalil tentang Keadilan',
                  bacaan: [
                    EdukasiDalil(
                      sumber: 'QS. An-Nisa: 58',
                      arab: 'إِنَّ ٱللَّهَ يَأْمُرُكُمْ أَن تُؤَدُّوا۟ ٱلْأَمَٰنَٰتِ إِلَىٰٓ أَهْلِهَا وَإِذَا حَكَمْتُم بَيْنَ ٱلنَّاسِ أَن تَحْكُمُوا۟ بِٱلْعَدْلِ',
                      latin: 'Innallāha ya’murukum an tu’addul-amānāti ilā ahlihā wa iżā ḥakamtum bainan-nāsi an taḥkumū bil-‘adl.',
                      terjemahan: 'Sesungguhnya Allah menyuruh kamu menyampaikan amanah kepada yang berhak menerimanya dan apabila kamu menetapkan hukum di antara manusia hendaknya kamu menetapkannya dengan adil.',
                      keterangan: 'Ayat ini menjadi prinsip penting dalam menjalankan amanah dan kepemimpinan secara adil.',
                    ),
                  ],
                ),
                EdukasiBlokKonten(
                  jenis: 'tips',
                  judul: 'Teladan yang Bisa Kita Ambil',
                  items: [
                    'Bersikap adil kepada siapa pun tanpa pilih kasih.',
                    'Berani bertanggung jawab atas keputusan sendiri.',
                    'Mendengarkan pendapat orang lain sebelum mengambil keputusan.',
                    'Tidak menyalahgunakan kekuasaan atau kepercayaan.',
                  ],
                ),
                EdukasiBlokKonten(
                  jenis: 'kesimpulan',
                  judul: 'Pelajaran Utama',
                  isi: 'Umar bin Khattab mengajarkan bahwa pemimpin yang baik harus berani, adil, amanah, dan mengutamakan kemaslahatan masyarakat.',
                ),
              ],
            ),
          ],
        ),

        // =====================================================
        // 3. PERADABAN ISLAM
        // =====================================================
        EdukasiSubkategori(
          id: 'sejarah-peradaban',
          judul: 'Peradaban Islam',
          deskripsi:
              'Mengenal perkembangan ilmu, budaya, dan masyarakat Islam.',
          materi: [
            EdukasiMateri(
              id: 'sejarah-peradaban-islam',
              judul: 'Perkembangan Peradaban Islam',
              ringkasan: 'Peradaban Islam berkembang melalui kontribusi dalam ilmu pengetahuan, pendidikan, pemerintahan, seni, dan kehidupan masyarakat.',
              pengantar: 'Sejarah peradaban Islam memperlihatkan bagaimana umat Islam membangun tradisi ilmu dan mengembangkan berbagai bidang kehidupan di berbagai wilayah dunia.',
              pembahasan: [
                'Perkembangan masyarakat Islam dimulai sejak masa Rasulullah ﷺ di Makkah dan Madinah.',
                'Setelah masa Rasulullah ﷺ, pemerintahan Islam berkembang pada masa Khulafaur Rasyidin dan dinasti-dinasti berikutnya.',
                'Pada masa Abbasiyah, Baghdad berkembang menjadi salah satu pusat ilmu pengetahuan dan kegiatan intelektual.',
                'Para ilmuwan muslim memberikan kontribusi dalam berbagai bidang, seperti matematika, kedokteran, astronomi, filsafat, dan geografi.',
                'Lembaga pendidikan, perpustakaan, dan kegiatan penerjemahan ikut berperan dalam perkembangan ilmu pengetahuan.',
                'Kemajuan peradaban tidak hanya ditentukan oleh bangunan atau kekuasaan, tetapi juga oleh budaya belajar, keadilan, dan kontribusi bagi masyarakat.',
              ],
              dalil: [
                EdukasiDalil(
                  sumber: 'QS. Al-Mujadilah: 11',
                  arab: 'يَرْفَعِ اللَّهُ الَّذِينَ آمَنُوا مِنْكُمْ وَالَّذِينَ أُوتُوا الْعِلْمَ دَرَجَاتٍ',
                  latin: 'Yarfa‘illāhullażīna āmanū minkum wallażīna ūtul-‘ilma darajāt.',
                  terjemahan: 'Allah akan mengangkat derajat orang-orang yang beriman di antaramu dan orang-orang yang diberi ilmu beberapa derajat.',
                  keterangan: 'Ayat ini menunjukkan kemuliaan iman dan ilmu dalam ajaran Islam.',
                ),
              ],
              catatan: [
                'Perkembangan peradaban Islam berlangsung dalam berbagai masa dan wilayah.',
                'Kontribusi ilmuwan muslim perlu dipelajari dengan memperhatikan konteks sejarah dan sumber yang dapat dipercaya.',
              ],
              referensi: 'Al-Qur’an, Surah Al-Mujadilah ayat 11; kajian sejarah peradaban Islam.',
              materiTerkait: ['ilmuwan-muslim', 'keteladanan-umar'],
              blokKonten: [
                EdukasiBlokKonten(
                  jenis: 'paragraf',
                  judul: 'Mengenal Peradaban Islam',
                  isi: 'Peradaban Islam berkembang melalui perjalanan panjang sejak masa Rasulullah SAW, masa Khulafaur Rasyidin, hingga berbagai dinasti dan kerajaan Islam. Perkembangannya mencakup bidang keagamaan, pendidikan, ilmu pengetahuan, perdagangan, seni, dan pemerintahan.',
                ),
                EdukasiBlokKonten(
                  jenis: 'daftar',
                  judul: 'Perjalanan Peradaban Islam',
                  items: [
                    'Masa Rasulullah SAW: membangun masyarakat Islam di Makkah dan Madinah berdasarkan keimanan, persaudaraan, dan aturan kehidupan bersama.',
                    'Masa Khulafaur Rasyidin: memperkuat pemerintahan dan penyebaran Islam setelah wafatnya Rasulullah.',
                    'Masa Dinasti Umayyah: perkembangan wilayah pemerintahan dan administrasi yang semakin luas.',
                    'Masa Dinasti Abbasiyah: berkembangnya kegiatan penerjemahan, perpustakaan, pendidikan, dan penelitian ilmu pengetahuan.',
                    'Perkembangan berbagai pusat peradaban: kota-kota seperti Baghdad, Kairo, Cordoba, dan wilayah lainnya menjadi pusat kegiatan ilmu, perdagangan, dan kebudayaan.',
                  ],
                ),
                EdukasiBlokKonten(
                  jenis: 'paragraf',
                  judul: 'Kontribusi dalam Ilmu Pengetahuan',
                  isi: 'Dalam berbagai periode sejarah, ilmuwan dan masyarakat Muslim ikut berkontribusi dalam pengembangan matematika, kedokteran, astronomi, optika, geografi, dan bidang lainnya. Perkembangan ini juga dipengaruhi pertukaran ilmu dengan peradaban lain.',
                ),
                EdukasiBlokKonten(
                  jenis: 'bacaan',
                  judul: 'Dalil tentang Pentingnya Ilmu',
                  bacaan: [
                    EdukasiDalil(
                      sumber: 'QS. Al-Mujadilah: 11',
                      arab: 'يَرْفَعِ ٱللَّهُ ٱلَّذِينَ ءَامَنُوا۟ مِنكُمْ وَٱلَّذِينَ أُوتُوا۟ ٱلْعِلْمَ دَرَجَٰتٍ',
                      latin: 'Yarfa‘illāhullażīna āmanū minkum wallażīna ūtul-‘ilma darajāt.',
                      terjemahan: 'Allah akan mengangkat derajat orang-orang yang beriman di antara kamu dan orang-orang yang diberi ilmu beberapa derajat.',
                      keterangan: 'Ayat ini menjelaskan kemuliaan orang beriman dan berilmu.',
                    ),
                  ],
                ),
                EdukasiBlokKonten(
                  jenis: 'tips',
                  judul: 'Hal yang Bisa Kita Pelajari',
                  items: [
                    'Menghargai ilmu dan semangat belajar.',
                    'Terbuka terhadap perkembangan pengetahuan yang bermanfaat.',
                    'Menjaga warisan sejarah dan kebudayaan.',
                    'Menggunakan ilmu untuk membantu kehidupan masyarakat.',
                  ],
                ),
                EdukasiBlokKonten(
                  jenis: 'kesimpulan',
                  judul: 'Pelajaran Utama',
                  isi: 'Sejarah peradaban Islam menunjukkan bahwa ilmu, pendidikan, kerja sama, dan nilai-nilai keimanan memiliki peran penting dalam membangun masyarakat.',
                ),
              ],
            ),
            EdukasiMateri(
              id: 'ilmuwan-muslim',
              judul: 'Tokoh Ilmuwan dalam Peradaban Islam',
              ringkasan: 'Sejumlah ilmuwan dari dunia Islam memberikan kontribusi penting dalam perkembangan ilmu pengetahuan.',
              pengantar: 'Belajar dari sejarah ilmuwan muslim dapat menumbuhkan semangat untuk mencari ilmu, berpikir kritis, dan memberikan manfaat bagi masyarakat.',
              pembahasan: [
                'Al-Khawarizmi dikenal melalui kontribusinya dalam matematika, khususnya perkembangan aljabar dan metode perhitungan.',
                'Ibnu Sina merupakan tokoh penting dalam sejarah kedokteran. Karyanya Al-Qanun fi al-Tibb berpengaruh dalam sejarah pendidikan medis.',
                'Al-Biruni dikenal sebagai ilmuwan yang meneliti berbagai bidang, termasuk astronomi, matematika, dan geografi.',
                'Ibnu al-Haitsam memberikan kontribusi penting dalam kajian optika dan metode penelitian ilmiah.',
                'Perkembangan ilmu pengetahuan pada masa peradaban Islam juga melibatkan penerjemahan, diskusi, penelitian, dan pertukaran gagasan lintas budaya.',
                'Pelajaran yang dapat diambil adalah pentingnya rasa ingin tahu, ketekunan, kejujuran ilmiah, dan penggunaan ilmu untuk kemaslahatan.',
              ],
              dalil: [
                EdukasiDalil(
                  sumber: 'QS. Taha: 114',
                  arab: 'وَقُلْ رَبِّ زِدْنِي عِلْمًا',
                  latin: 'Wa qur rabbi zidnī ‘ilmā.',
                  terjemahan: 'Dan katakanlah, “Ya Tuhanku, tambahkanlah ilmu kepadaku.”',
                  keterangan: 'Doa ini mengajarkan pentingnya terus memohon tambahan ilmu kepada Allah.',
                ),
              ],
              catatan: [
                'Tokoh-tokoh tersebut hidup pada masa dan wilayah yang berbeda.',
                'Kontribusi mereka merupakan bagian dari sejarah ilmu pengetahuan yang berkembang melalui banyak peradaban.',
              ],
              referensi: 'Al-Qur’an, Surah Taha ayat 114; kajian sejarah sains dan peradaban Islam.',
              materiTerkait: ['sejarah-peradaban-islam', 'mengenal-rukun-iman'],
              blokKonten: [
                EdukasiBlokKonten(
                  jenis: 'paragraf',
                  judul: 'Mengenal Ilmuwan Muslim',
                  isi: 'Dalam sejarah Islam, banyak tokoh Muslim yang memberikan sumbangan penting bagi perkembangan ilmu pengetahuan. Mereka mempelajari, mengembangkan, dan menyebarkan ilmu melalui penelitian, penulisan karya, pengamatan, serta kegiatan pendidikan.',
                ),
                EdukasiBlokKonten(
                  jenis: 'daftar',
                  judul: 'Tokoh dan Kontribusinya',
                  items: [
                    'Al-Khwarizmi: dikenal melalui karya dalam matematika, terutama aljabar dan metode perhitungan.',
                    'Ibn al-Haytham: memberikan kontribusi penting dalam kajian cahaya dan penglihatan melalui pengamatan serta eksperimen.',
                    'Al-Biruni: mempelajari berbagai bidang, termasuk astronomi, matematika, geografi, dan kajian kebudayaan.',
                    'Ibn Sina: dikenal melalui karya-karyanya dalam bidang kedokteran dan filsafat.',
                    'Al-Jazari: dikenal karena rancangan mesin dan perangkat mekanis dalam karya tekniknya.',
                  ],
                ),
                EdukasiBlokKonten(
                  jenis: 'paragraf',
                  judul: 'Mengapa Kontribusi Mereka Penting?',
                  isi: 'Karya para ilmuwan tersebut menjadi bagian dari sejarah perkembangan pengetahuan dunia. Mereka tidak bekerja dalam ruang yang terpisah, melainkan turut membangun tradisi keilmuan melalui pembelajaran dari berbagai sumber, pengembangan gagasan, dan pertukaran pengetahuan lintas peradaban.',
                ),
                EdukasiBlokKonten(
                  jenis: 'bacaan',
                  judul: 'Dalil tentang Keutamaan Ilmu',
                  bacaan: [
                    EdukasiDalil(
                      sumber: 'QS. Taha: 114',
                      arab: 'وَقُل رَّبِّ زِدْنِي عِلْمًا',
                      latin: 'Wa qur rabbi zidnī ‘ilmā.',
                      terjemahan: 'Dan katakanlah, “Ya Tuhanku, tambahkanlah ilmu kepadaku.”',
                      keterangan: 'Ayat ini mengajarkan pentingnya memohon tambahan ilmu kepada Allah.',
                    ),
                  ],
                ),
                EdukasiBlokKonten(
                  jenis: 'tips',
                  judul: 'Semangat Ilmuwan Muslim untuk Kita',
                  items: [
                    'Memiliki rasa ingin tahu dan semangat belajar.',
                    'Tidak mudah menyerah ketika menghadapi kesulitan.',
                    'Membiasakan diri mencari informasi dari sumber tepercaya.',
                    'Menggunakan pengetahuan untuk menghasilkan manfaat bagi orang lain.',
                    'Mengembangkan ilmu dengan tetap menjaga etika dan tanggung jawab.',
                  ],
                ),
                EdukasiBlokKonten(
                  jenis: 'kesimpulan',
                  judul: 'Pelajaran Utama',
                  isi: 'Para ilmuwan Muslim mengajarkan bahwa belajar, berpikir kritis, melakukan penelitian, dan berbagi ilmu merupakan bagian penting dari kontribusi bagi kehidupan manusia.',
                ),
              ],
            ),
          ],
        ),
      ],
    ),

    EdukasiKategori(
      id: 'muamalah',
      judul: 'Zakat & Muamalah',
      deskripsi:
          'Belajar berbagi, bertransaksi dengan jujur, dan menjaga hak sesama.',
      pengantar: 'Islam mengajarkan keseimbangan antara hubungan dengan Allah dan hubungan dengan sesama manusia. Yuk, kenali cara mengelola harta dan melakukan transaksi sesuai prinsip Islam.',
      warna: '0xFF4F7C5B',
      ikon: 'handshake',
      subkategori: [
        // =====================================================
        // 1. ZAKAT DAN SEDEKAH
        // =====================================================
        EdukasiSubkategori(
          id: 'muamalah-zakat',
          judul: 'Zakat dan Sedekah',
          deskripsi: 'Memahami kewajiban zakat dan keutamaan berbagi.',
          materi: [
            EdukasiMateri(
              id: 'mengenal-zakat-fitrah',
              judul: 'Mengenal Zakat Fitrah',
              ringkasan: 'Zakat fitrah merupakan zakat yang wajib ditunaikan oleh muslim yang memenuhi ketentuannya pada bulan Ramadan.',
              pengantar: 'Zakat fitrah menjadi salah satu ibadah penting di bulan Ramadan. Selain sebagai bentuk ketaatan kepada Allah, zakat ini juga membantu masyarakat yang membutuhkan agar dapat menyambut Idulfitri dengan lebih baik.',
              pembahasan: [
                'Zakat fitrah adalah zakat jiwa yang diwajibkan atas setiap muslim yang memenuhi persyaratan.',
                'Zakat fitrah ditunaikan pada bulan Ramadan dan diselesaikan sebelum pelaksanaan salat Idulfitri.',
                'Kadar zakat fitrah pada dasarnya adalah satu sha makanan pokok. Di Indonesia, ketentuan yang umum digunakan adalah sekitar 2,5 kg atau 3,5 liter beras per jiwa.',
                'Pembayaran zakat fitrah dapat dilakukan dalam bentuk makanan pokok atau uang senilai makanan pokok sesuai ketentuan yang berlaku dan pendapat fikih yang diikuti.',
                'Zakat fitrah ditujukan kepada golongan yang berhak menerima zakat atau mustahik.',
                'Zakat fitrah mengajarkan kepedulian sosial dan membantu masyarakat yang membutuhkan menjelang hari raya.',
              ],
              dalil: [
                EdukasiDalil(
                  sumber: 'HR. Al-Bukhari no. 1503 dan Muslim no. 984',
                  arab: 'فَرَضَ رَسُولُ اللَّهِ صَلَّى اللَّهُ عَلَيْهِ وَسَلَّمَ زَكَاةَ الْفِطْرِ صَاعًا مِنْ تَمْرٍ أَوْ صَاعًا مِنْ شَعِيرٍ',
                  latin: 'Faraḍa Rasūlullāhi ṣallallāhu ‘alaihi wa sallama zakāatal-fiṭri ṣā‘am min tamrin au ṣā‘am min sya‘īr.',
                  terjemahan: 'Rasulullah ﷺ mewajibkan zakat fitrah sebanyak satu sha kurma atau satu sha gandum.',
                  keterangan: 'Hadis ini menjelaskan kewajiban dan ukuran zakat fitrah pada masa Rasulullah ﷺ.',
                ),
              ],
              catatan: [
                'Besaran pembayaran dalam rupiah dapat berubah mengikuti harga makanan pokok dan ketetapan lembaga zakat setempat.',
                'Perhatikan waktu pembayaran agar zakat fitrah dapat disalurkan sebelum salat Idulfitri.',
                'Rincian pembayaran dengan uang memiliki perbedaan pendapat di kalangan ulama.',
              ],
              referensi: 'Sahih Al-Bukhari no. 1503; Sahih Muslim no. 984; BAZNAS, Panduan Zakat Fitrah.',
              materiTerkait: [
                'mengenal-zakat-mal',
                'delapan-golongan-mustahik',
              ],
              blokKonten: [
                EdukasiBlokKonten(
                  jenis: 'paragraf',
                  judul: 'Apa Itu Zakat Fitrah?',
                  isi: 'Zakat fitrah adalah zakat yang wajib ditunaikan oleh setiap Muslim yang memenuhi ketentuannya pada akhir Ramadan. Zakat ini menjadi bentuk penyucian diri bagi orang yang berpuasa sekaligus sarana membantu fakir miskin agar dapat merasakan kebahagiaan pada hari raya Idul Fitri.',
                ),
                EdukasiBlokKonten(
                  jenis: 'daftar',
                  judul: 'Ketentuan Zakat Fitrah',
                  items: [
                    'Wajib bagi Muslim yang memiliki kelebihan kebutuhan pokok untuk dirinya dan orang yang menjadi tanggungannya pada malam dan hari raya Idul Fitri.',
                    'Besarnya zakat fitrah adalah satu sha’ makanan pokok. Di Indonesia umumnya ditunaikan dengan beras sekitar 2,5 kg atau 3,5 liter per jiwa, mengikuti ketentuan lembaga zakat setempat.',
                    'Zakat fitrah dapat ditunaikan sejak Ramadan dan paling lambat sebelum pelaksanaan salat Idul Fitri.',
                    'Zakat fitrah diberikan kepada golongan yang berhak menerima zakat.',
                  ],
                ),
                EdukasiBlokKonten(
                  jenis: 'langkah',
                  judul: 'Cara Menunaikan Zakat Fitrah',
                  items: [
                    'Hitung jumlah anggota keluarga yang wajib dibayarkan zakat fitrahnya.',
                    'Siapkan makanan pokok sesuai ketentuan yang berlaku di daerah setempat atau nilai uang yang ditetapkan oleh lembaga zakat berwenang.',
                    'Niatkan pembayaran zakat fitrah karena Allah.',
                    'Salurkan melalui amil zakat terpercaya atau langsung kepada penerima yang berhak.',
                  ],
                ),
                EdukasiBlokKonten(
                  jenis: 'bacaan',
                  judul: 'Dalil Al-Qur’an',
                  bacaan: [
                    EdukasiDalil(
                      sumber: 'QS. Al-Baqarah: 43',
                      arab: 'وَأَقِيمُوا۟ ٱلصَّلَوٰةَ وَءَاتُوا۟ ٱلزَّكَوٰةَ',
                      latin: 'Wa aqīmuṣ-ṣalāta wa ātuz-zakāh.',
                      terjemahan: 'Dirikanlah salat dan tunaikanlah zakat.',
                      keterangan: 'Ayat ini menunjukkan perintah menunaikan zakat sebagai bagian dari kewajiban seorang Muslim.',
                    ),
                  ],
                ),
                EdukasiBlokKonten(
                  jenis: 'tips',
                  judul: 'Hal yang Perlu Diperhatikan',
                  items: [
                    'Jangan menunda pembayaran hingga melewati waktu yang ditentukan.',
                    'Pastikan jumlah zakat sesuai ketentuan daerah.',
                    'Pilih penyaluran yang amanah dan tepat sasaran.',
                  ],
                ),
                EdukasiBlokKonten(
                  jenis: 'kesimpulan',
                  judul: 'Pelajaran Utama',
                  isi: 'Zakat fitrah mengajarkan kepedulian, kebersamaan, dan rasa syukur. Melalui zakat, kebahagiaan Idul Fitri diharapkan dapat dirasakan oleh lebih banyak orang.',
                ),
              ],
            ),
            EdukasiMateri(
              id: 'mengenal-zakat-mal',
              judul: 'Mengenal Zakat Mal',
              ringkasan: 'Zakat mal adalah zakat atas harta tertentu yang telah memenuhi persyaratan sesuai ketentuan syariat.',
              pengantar: 'Harta yang dimiliki seorang muslim bukan hanya untuk memenuhi kebutuhan pribadi. Di dalamnya terdapat kewajiban sosial ketika harta tersebut memenuhi ketentuan zakat.',
              pembahasan: [
                'Zakat mal merupakan zakat yang dikenakan atas harta tertentu sesuai ketentuan syariat Islam.',
                'Jenis harta yang dapat dikenai zakat antara lain emas, perak, uang, hasil perdagangan, hasil pertanian, dan jenis harta lainnya yang memenuhi ketentuan.',
                'Dalam banyak jenis zakat mal, terdapat persyaratan seperti kepemilikan penuh, mencapai nisab, dan haul.',
                'Nisab adalah batas minimal harta yang menjadi ukuran kewajiban zakat, sedangkan haul adalah masa kepemilikan selama satu tahun hijriah untuk jenis harta yang mensyaratkannya.',
                'Tidak semua jenis zakat mal mensyaratkan haul. Zakat pertanian, misalnya, memiliki ketentuan waktu pengeluaran yang berkaitan dengan hasil panen.',
                'Kadar zakat berbeda menurut jenis hartanya. Karena itu, perhitungan sebaiknya mengikuti panduan lembaga zakat atau ahli fikih yang kompeten.',
              ],
              dalil: [
                EdukasiDalil(
                  sumber: 'QS. At-Taubah: 103',
                  arab: 'خُذْ مِنْ أَمْوَالِهِمْ صَدَقَةً تُطَهِّرُهُمْ وَتُزَكِّيهِمْ بِهَا',
                  latin: 'Khuż min amwālihim ṣadaqatan tuṭahhiruhum wa tuzakkīhim bihā.',
                  terjemahan: 'Ambillah zakat dari harta mereka guna membersihkan dan menyucikan mereka.',
                  keterangan: 'Ayat ini menjelaskan fungsi zakat sebagai sarana penyucian harta dan jiwa.',
                ),
              ],
              catatan: [
                'Nisab dan kadar zakat tidak sama untuk semua jenis harta.',
                'Perhitungan zakat penghasilan dan beberapa jenis harta memiliki pembahasan fikih tersendiri.',
                'Gunakan panduan resmi BAZNAS atau lembaga zakat terpercaya untuk menghitung kewajiban zakat.',
              ],
              referensi: 'Al-Qur’an, Surah At-Taubah ayat 103; PMA No. 52 Tahun 2014 beserta perubahannya; BAZNAS.',
              materiTerkait: [
                'mengenal-zakat-fitrah',
                'delapan-golongan-mustahik',
              ],
              blokKonten: [
                EdukasiBlokKonten(
                  jenis: 'paragraf',
                  judul: 'Apa Itu Zakat Mal?',
                  isi: 'Zakat mal adalah zakat atas harta tertentu yang dimiliki seorang Muslim apabila telah memenuhi syarat wajib zakat. Harta yang dikenai zakat dapat berupa emas, perak, uang, hasil perdagangan, dan jenis harta lainnya sesuai ketentuan syariat.',
                ),
                EdukasiBlokKonten(
                  jenis: 'daftar',
                  judul: 'Syarat Umum Zakat Mal',
                  items: [
                    'Harta dimiliki secara sah dan berada dalam kepemilikan penuh.',
                    'Harta mencapai nisab atau batas minimum yang diwajibkan zakat.',
                    'Untuk jenis harta tertentu, telah mencapai haul atau masa kepemilikan satu tahun hijriah.',
                    'Jenis dan cara perhitungan zakat mengikuti ketentuan masing-masing kategori harta.',
                  ],
                ),
                EdukasiBlokKonten(
                  jenis: 'paragraf',
                  judul: 'Contoh Perhitungan Zakat',
                  isi: 'Sebagai contoh sederhana, zakat uang simpanan yang memenuhi nisab dan haul umumnya dihitung sebesar 2,5% dari harta yang wajib dizakati. Perhitungan sebenarnya perlu memperhatikan jenis harta, nisab, utang yang diperhitungkan, dan ketentuan lembaga zakat.',
                ),
                EdukasiBlokKonten(
                  jenis: 'langkah',
                  judul: 'Cara Menghitung Zakat Mal',
                  items: [
                    'Identifikasi jenis harta yang dimiliki.',
                    'Periksa apakah harta tersebut termasuk objek zakat.',
                    'Bandingkan nilainya dengan nisab yang berlaku.',
                    'Periksa apakah syarat haul berlaku dan telah terpenuhi.',
                    'Hitung besaran zakat sesuai ketentuan jenis harta tersebut.',
                    'Salurkan zakat kepada penerima yang berhak.',
                  ],
                ),
                EdukasiBlokKonten(
                  jenis: 'bacaan',
                  judul: 'Dalil Al-Qur’an',
                  bacaan: [
                    EdukasiDalil(
                      sumber: 'QS. At-Taubah: 103',
                      arab: 'خُذْ مِنْ أَمْوَٰلِهِمْ صَدَقَةً تُطَهِّرُهُمْ وَتُزَكِّيهِم بِهَا',
                      latin: 'Khuż min amwālihim ṣadaqatan tuṭahhiruhum wa tuzakkīhim bihā.',
                      terjemahan: 'Ambillah zakat dari harta mereka guna membersihkan dan menyucikan mereka.',
                      keterangan: 'Ayat ini menjelaskan fungsi zakat sebagai sarana penyucian harta dan jiwa.',
                    ),
                  ],
                ),
                EdukasiBlokKonten(
                  jenis: 'tips',
                  judul: 'Tips Mengelola Zakat',
                  items: [
                    'Catat aset dan harta yang dimiliki secara teratur.',
                    'Gunakan kalkulator zakat dari lembaga terpercaya sebagai alat bantu.',
                    'Periksa ketentuan nisab terbaru sebelum menghitung.',
                    'Jangan ragu berkonsultasi kepada amil atau ahli fikih zakat.',
                  ],
                ),
                EdukasiBlokKonten(
                  jenis: 'kesimpulan',
                  judul: 'Pelajaran Utama',
                  isi: 'Zakat mal mengajarkan bahwa harta merupakan amanah. Sebagian harta yang kita miliki terdapat hak orang lain yang perlu ditunaikan sesuai ketentuan syariat.',
                ),
              ],
            ),
          ],
        ),

        // =====================================================
        // 2. JUAL BELI
        // =====================================================
        EdukasiSubkategori(
          id: 'muamalah-jual-beli',
          judul: 'Jual Beli',
          deskripsi:
              'Mengenal prinsip transaksi yang jujur dan saling menguntungkan.',
          materi: [
            EdukasiMateri(
              id: 'prinsip-jual-beli-islam',
              judul: 'Prinsip Jual Beli dalam Islam',
              ringkasan: 'Islam membolehkan jual beli selama dilakukan dengan cara yang benar, saling rela, dan tidak melanggar ketentuan syariat.',
              pengantar: 'Jual beli merupakan bagian dari aktivitas sehari-hari. Islam memberikan pedoman agar transaksi tidak merugikan salah satu pihak dan dilakukan dengan kejujuran.',
              pembahasan: [
                'Jual beli merupakan kegiatan pertukaran barang atau manfaat dengan imbalan yang disepakati.',
                'Transaksi harus dilakukan atas dasar kerelaan para pihak, tanpa paksaan atau penipuan.',
                'Barang atau jasa yang diperjualbelikan harus jelas dan tidak termasuk sesuatu yang dilarang syariat.',
                'Harga, kualitas, jumlah, dan kondisi barang perlu dijelaskan agar tidak menimbulkan kesalahpahaman.',
                'Penjual dan pembeli harus memenuhi tanggung jawab masing-masing sesuai kesepakatan.',
                'Dalam transaksi modern, prinsip kejujuran tetap berlaku, termasuk ketika berjualan melalui aplikasi atau platform digital.',
              ],
              dalil: [
                EdukasiDalil(
                  sumber: 'QS. An-Nisa: 29',
                  arab: 'يَا أَيُّهَا الَّذِينَ آمَنُوا لَا تَأْكُلُوا أَمْوَالَكُمْ بَيْنَكُمْ بِالْبَاطِلِ إِلَّا أَنْ تَكُونَ تِجَارَةً عَنْ تَرَاضٍ مِنْكُمْ',
                  latin: 'Yā ayyuhallażīna āmanū lā ta’kulū amwālakum bainakum bil-bāṭili illā an takūna tijāratan ‘an tarāḍim minkum.',
                  terjemahan: 'Wahai orang-orang yang beriman, janganlah kamu memakan harta sesamamu dengan cara yang batil, kecuali berupa perniagaan atas dasar suka sama suka di antara kamu.',
                  keterangan: 'Ayat ini menjadi dasar penting bahwa transaksi harus dilakukan secara benar dan atas dasar kerelaan.',
                ),
              ],
              catatan: [
                'Kerelaan harus disertai informasi yang jelas dan tidak diperoleh melalui penipuan.',
                'Ketentuan jual beli dapat berbeda menurut jenis akad dan objek transaksinya.',
              ],
              referensi:
                  'Al-Qur’an, Surah An-Nisa ayat 29; kajian fikih muamalah.',
              materiTerkait: ['kejujuran-dalam-berdagang', 'mengenal-riba'],
              blokKonten: [
                EdukasiBlokKonten(
                  jenis: 'paragraf',
                  judul: 'Jual Beli dalam Islam',
                  isi: 'Jual beli merupakan kegiatan pertukaran barang atau jasa dengan imbalan yang disepakati. Islam membolehkan jual beli selama dilakukan dengan cara yang halal, saling rela, jelas, dan tidak mengandung unsur yang dilarang.',
                ),
                EdukasiBlokKonten(
                  jenis: 'daftar',
                  judul: 'Prinsip Jual Beli yang Baik',
                  items: [
                    'Dilakukan atas dasar kerelaan antara penjual dan pembeli.',
                    'Barang atau jasa yang diperjualbelikan harus halal dan memiliki manfaat yang dibenarkan.',
                    'Harga, kualitas, jumlah, serta kondisi barang dijelaskan secara transparan.',
                    'Tidak mengandung penipuan, manipulasi, atau penyembunyian cacat barang.',
                    'Tidak mengandung riba dan praktik transaksi yang dilarang.',
                    'Kedua pihak memahami kesepakatan transaksi.',
                  ],
                ),
                EdukasiBlokKonten(
                  jenis: 'daftar',
                  judul: 'Contoh Penerapan Sehari-hari',
                  items: [
                    'Penjual menjelaskan kondisi barang secara jujur.',
                    'Pembeli memeriksa barang sebelum menyepakati transaksi.',
                    'Harga disampaikan dengan jelas sejak awal.',
                    'Penjual tidak menggunakan timbangan atau ukuran yang curang.',
                    'Kedua pihak menyelesaikan transaksi sesuai kesepakatan.',
                  ],
                ),
                EdukasiBlokKonten(
                  jenis: 'bacaan',
                  judul: 'Dalil Al-Qur’an',
                  bacaan: [
                    EdukasiDalil(
                      sumber: 'QS. An-Nisa: 29',
                      arab: 'يَٰٓأَيُّهَا ٱلَّذِينَ ءَامَنُوا۟ لَا تَأْكُلُوٓا۟ أَمْوَٰلَكُم بَيْنَكُم بِٱلْبَٰطِلِ إِلَّآ أَن تَكُونَ تِجَٰرَةً عَن تَرَاضٍ مِّنكُمْ',
                      latin: 'Yā ayyuhallażīna āmanū lā ta’kulū amwālakum bainakum bil-bāṭili illā an takūna tijāratan ‘an tarāḍim minkum.',
                      terjemahan: 'Wahai orang-orang yang beriman, janganlah kamu saling memakan harta sesamamu dengan jalan yang batil, kecuali dalam perdagangan yang berlaku atas dasar suka sama suka di antara kamu.',
                      keterangan: 'Ayat ini menjadi dasar pentingnya kerelaan dan kejujuran dalam transaksi.',
                    ),
                  ],
                ),
                EdukasiBlokKonten(
                  jenis: 'tips',
                  judul: 'Tips Menjadi Penjual dan Pembeli yang Baik',
                  items: [
                    'Utamakan kejujuran dalam setiap transaksi.',
                    'Jangan menyembunyikan kekurangan barang.',
                    'Hindari memaksakan transaksi kepada orang lain.',
                    'Selesaikan pembayaran dan penyerahan barang sesuai kesepakatan.',
                  ],
                ),
                EdukasiBlokKonten(
                  jenis: 'kesimpulan',
                  judul: 'Pelajaran Utama',
                  isi: 'Jual beli dalam Islam bukan hanya tentang keuntungan, tetapi juga tentang kejujuran, keadilan, kerelaan, dan keberkahan dalam mencari rezeki.',
                ),
              ],
            ),
            EdukasiMateri(
              id: 'kejujuran-dalam-berdagang',
              judul: 'Kejujuran dalam Berdagang',
              ringkasan: 'Kejujuran merupakan prinsip penting dalam perdagangan agar hak penjual dan pembeli tetap terjaga.',
              pengantar: 'Keuntungan bukan satu-satunya tujuan berdagang. Seorang muslim juga perlu menjaga kepercayaan dan memberikan informasi yang benar kepada pembeli.',
              pembahasan: [
                'Penjual wajib menjelaskan kondisi barang sesuai kenyataan dan tidak menyembunyikan cacat yang berpengaruh terhadap keputusan pembeli.',
                'Jangan menggunakan takaran atau timbangan yang tidak sesuai untuk mendapatkan keuntungan secara tidak adil.',
                'Hindari membuat janji palsu mengenai kualitas, asal barang, atau waktu pengiriman.',
                'Jika terjadi kesalahan dalam transaksi, selesaikan dengan komunikasi yang baik dan bertanggung jawab.',
                'Kejujuran dapat membangun kepercayaan pelanggan dan menciptakan hubungan perdagangan yang sehat.',
                'Dalam jual beli online, gunakan foto, deskripsi, dan informasi produk yang sesuai dengan kondisi sebenarnya.',
              ],
              dalil: [
                EdukasiDalil(
                  sumber: 'QS. Al-Mutaffifin: 1-3',
                  arab: 'وَيْلٌ لِلْمُطَفِّفِينَ ۝ الَّذِينَ إِذَا اكْتَالُوا عَلَى النَّاسِ يَسْتَوْفُونَ ۝ وَإِذَا كَالُوهُمْ أَوْ وَزَنُوهُمْ يُخْسِرُونَ',
                  latin: 'Wailul lil-muṭaffifīn. Allażīna iżaktālū ‘alan-nāsi yastaufūn. Wa iżā kālūhum au wazanūhum yukhsirūn.',
                  terjemahan: 'Celakalah orang-orang yang curang dalam menakar dan menimbang. Mereka yang apabila menerima takaran dari orang lain, mereka minta dipenuhi. Namun, apabila mereka menakar atau menimbang untuk orang lain, mereka mengurangi.',
                  keterangan: 'Ayat ini mengecam kecurangan dalam takaran dan timbangan.',
                ),
                EdukasiDalil(
                  sumber: 'Sahih Muslim no. 102',
                  arab: 'مَنْ غَشَّنَا فَلَيْسَ مِنَّا',
                  latin: 'Man ghasysyānā fa laisa minnā.',
                  terjemahan: 'Siapa yang menipu kami, maka ia bukan termasuk golongan kami.',
                  keterangan: 'Hadis ini memberikan peringatan keras terhadap praktik penipuan.',
                ),
              ],
              catatan: [
                'Kejujuran berlaku untuk transaksi langsung maupun transaksi digital.',
                'Menyembunyikan kerusakan atau kekurangan barang yang diketahui pembeli dapat termasuk penipuan.',
              ],
              referensi: 'Al-Qur’an, Surah Al-Mutaffifin ayat 1-3; Sahih Muslim no. 102.',
              materiTerkait: ['prinsip-jual-beli-islam', 'mengenal-riba'],
              blokKonten: [
                EdukasiBlokKonten(
                  jenis: 'paragraf',
                  judul: 'Mengapa Kejujuran Penting?',
                  isi: 'Kejujuran merupakan salah satu akhlak utama dalam Islam, termasuk ketika melakukan kegiatan perdagangan. Pedagang yang jujur akan menyampaikan kondisi barang apa adanya, memberikan informasi yang benar, dan memenuhi kesepakatan dengan pembeli.',
                ),
                EdukasiBlokKonten(
                  jenis: 'daftar',
                  judul: 'Bentuk Kejujuran dalam Berdagang',
                  items: [
                    'Menjelaskan kualitas dan kondisi barang sesuai kenyataan.',
                    'Tidak mengurangi timbangan atau ukuran.',
                    'Tidak menggunakan informasi palsu untuk menarik pembeli.',
                    'Menyampaikan harga dan biaya tambahan secara terbuka.',
                    'Menepati janji mengenai kualitas, jumlah, dan waktu pengiriman.',
                    'Bersedia bertanggung jawab apabila terjadi kesalahan dalam transaksi.',
                  ],
                ),
                EdukasiBlokKonten(
                  jenis: 'paragraf',
                  judul: 'Keuntungan Bersikap Jujur',
                  isi: 'Kejujuran membantu membangun kepercayaan antara penjual dan pembeli. Hubungan perdagangan yang dilandasi kepercayaan dapat menciptakan transaksi yang lebih sehat dan menghindarkan kedua pihak dari perselisihan.',
                ),
                EdukasiBlokKonten(
                  jenis: 'bacaan',
                  judul: 'Dalil tentang Kejujuran',
                  bacaan: [
                    EdukasiDalil(
                      sumber: 'QS. Al-Mutaffifin: 1–3',
                      arab: 'وَيْلٌ لِّلْمُطَفِّفِينَ ۝ ٱلَّذِينَ إِذَا ٱكْتَالُوا۟ عَلَى ٱلنَّاسِ يَسْتَوْفُونَ ۝ وَإِذَا كَالُوهُمْ أَو وَّزَنُوهُمْ يُخْسِرُونَ',
                      latin: 'Wailul lil-muṭaffifīn. Allażīna iżaktālū ‘alan-nāsi yastaufūn. Wa iżā kālūhum aw wazanūhum yukhsirūn.',
                      terjemahan: 'Celakalah orang-orang yang curang dalam takaran dan timbangan, yaitu mereka yang apabila menerima takaran dari orang lain mereka minta dicukupkan, tetapi apabila mereka menakar atau menimbang untuk orang lain, mereka mengurangi.',
                      keterangan: 'Ayat ini mengecam kecurangan dalam takaran dan timbangan.',
                    ),
                  ],
                ),
                EdukasiBlokKonten(
                  jenis: 'tips',
                  judul: 'Biasakan Berdagang dengan Amanah',
                  items: [
                    'Jadikan kejujuran sebagai prinsip utama.',
                    'Periksa barang sebelum dijual.',
                    'Berikan informasi produk secara lengkap.',
                    'Jangan mengorbankan kepercayaan demi keuntungan sesaat.',
                  ],
                ),
                EdukasiBlokKonten(
                  jenis: 'kesimpulan',
                  judul: 'Pelajaran Utama',
                  isi: 'Kejujuran dalam berdagang mencerminkan akhlak seorang Muslim. Keuntungan yang diperoleh dengan cara yang benar lebih bernilai daripada keuntungan besar yang diperoleh melalui kecurangan.',
                ),
              ],
            ),
          ],
        ),

        // =====================================================
        // 3. RIBA DAN UTANG PIUTANG
        // =====================================================
        EdukasiSubkategori(
          id: 'muamalah-riba',
          judul: 'Riba dan Utang Piutang',
          deskripsi:
              'Memahami larangan riba dan etika dalam memberikan pinjaman.',
          materi: [
            EdukasiMateri(
              id: 'mengenal-riba',
              judul: 'Mengenal Riba dalam Islam',
              ringkasan: 'Riba merupakan praktik yang dilarang dalam Islam dan harus dihindari dalam transaksi keuangan.',
              pengantar: 'Dalam aktivitas ekonomi, seorang muslim perlu memahami perbedaan antara keuntungan jual beli dan riba. Keduanya tidak dapat disamakan begitu saja.',
              pembahasan: [
                'Riba secara umum berkaitan dengan tambahan tertentu dalam transaksi yang dilarang oleh syariat.',
                'Al-Qur’an secara tegas membedakan jual beli yang dihalalkan dengan riba yang diharamkan.',
                'Dalam kajian fikih, pembahasan riba mencakup beberapa bentuk, termasuk riba dalam pinjaman dan pertukaran barang ribawi.',
                'Keuntungan dari jual beli yang sah tidak otomatis termasuk riba. Keabsahannya bergantung pada akad, objek transaksi, dan ketentuan syariat.',
                'Seorang muslim perlu berhati-hati dalam memahami produk keuangan seperti pinjaman, cicilan, tabungan, dan investasi.',
                'Jika menghadapi transaksi yang meragukan, pelajari akadnya dan mintalah penjelasan dari ahli fikih muamalah yang kompeten.',
              ],
              dalil: [
                EdukasiDalil(
                  sumber: 'QS. Al-Baqarah: 275',
                  arab: 'وَأَحَلَّ اللَّهُ الْبَيْعَ وَحَرَّمَ الرِّبَا',
                  latin: 'Wa aḥallallāhul-bai‘a wa ḥarramar-ribā.',
                  terjemahan: 'Padahal, Allah telah menghalalkan jual beli dan mengharamkan riba.',
                  keterangan: 'Ayat ini menegaskan perbedaan hukum antara jual beli dan riba.',
                ),
              ],
              catatan: [
                'Tidak semua tambahan harga dalam transaksi otomatis termasuk riba; perlu dilihat akad dan ketentuan yang berlaku.',
                'Produk keuangan modern memerlukan pemeriksaan akad secara rinci.',
                'Hindari menetapkan hukum suatu produk hanya berdasarkan nama atau istilah pemasarannya.',
              ],
              referensi: 'Al-Qur’an, Surah Al-Baqarah ayat 275-279; kajian fikih muamalah.',
              materiTerkait: [
                'utang-piutang-dalam-islam',
                'prinsip-jual-beli-islam',
              ],
              blokKonten: [
                EdukasiBlokKonten(
                  jenis: 'paragraf',
                  judul: 'Apa Itu Riba?',
                  isi: 'Riba secara umum berkaitan dengan tambahan yang disyaratkan dalam transaksi tertentu dan dilarang oleh syariat Islam. Pembahasan riba memiliki beberapa kategori dan ketentuan fikih, sehingga tidak semua tambahan dalam transaksi otomatis termasuk riba.',
                ),
                EdukasiBlokKonten(
                  jenis: 'daftar',
                  judul: 'Jenis Riba yang Dikenal dalam Fikih',
                  items: [
                    'Riba qardh: tambahan yang disyaratkan atas pinjaman.',
                    'Riba jahiliyah: tambahan akibat penundaan pembayaran utang yang telah jatuh tempo.',
                    'Riba fadhl: pertukaran barang ribawi sejenis dengan kadar yang tidak sama.',
                    'Riba nasi’ah: penangguhan dalam pertukaran barang ribawi yang mensyaratkan serah terima secara tunai.',
                  ],
                ),
                EdukasiBlokKonten(
                  jenis: 'daftar',
                  judul: 'Contoh yang Perlu Diwaspadai',
                  items: [
                    'Pinjaman uang dengan kewajiban membayar tambahan yang disyaratkan sebagai imbalan pinjaman.',
                    'Menunda pembayaran utang dengan tambahan utang yang disyaratkan.',
                    'Pertukaran barang ribawi sejenis dengan takaran yang tidak sama tanpa memenuhi ketentuan syariat.',
                  ],
                ),
                EdukasiBlokKonten(
                  jenis: 'bacaan',
                  judul: 'Dalil Al-Qur’an',
                  bacaan: [
                    EdukasiDalil(
                      sumber: 'QS. Al-Baqarah: 275',
                      arab: 'وَأَحَلَّ ٱللَّهُ ٱلْبَيْعَ وَحَرَّمَ ٱلرِّبَوٰا۟',
                      latin: 'Wa aḥallallāhul-bai‘a wa ḥarramar-ribā.',
                      terjemahan: 'Padahal Allah telah menghalalkan jual beli dan mengharamkan riba.',
                      keterangan: 'Ayat ini menjelaskan perbedaan antara jual beli yang dihalalkan dan riba yang diharamkan.',
                    ),
                  ],
                ),
                EdukasiBlokKonten(
                  jenis: 'tips',
                  judul: 'Sikap Bijak Menghindari Riba',
                  items: [
                    'Pelajari akad sebelum menyetujui transaksi.',
                    'Pahami rincian biaya, kewajiban, dan konsekuensi pembayaran.',
                    'Jangan terburu-buru mengambil pinjaman tanpa memahami ketentuannya.',
                    'Konsultasikan transaksi yang meragukan kepada ahli fikih muamalah.',
                  ],
                ),
                EdukasiBlokKonten(
                  jenis: 'kesimpulan',
                  judul: 'Pelajaran Utama',
                  isi: 'Islam mengajarkan umatnya untuk mencari rezeki melalui transaksi yang adil dan halal. Memahami riba membantu kita lebih berhati-hati dalam mengelola keuangan.',
                ),
              ],
            ),
            EdukasiMateri(
              id: 'utang-piutang-dalam-islam',
              judul: 'Adab Utang Piutang dalam Islam',
              ringkasan: 'Islam mengajarkan agar utang piutang dilakukan dengan jelas, amanah, dan tidak merugikan pihak yang terlibat.',
              pengantar: 'Utang dapat menjadi solusi ketika seseorang membutuhkan bantuan. Namun, hubungan utang piutang juga membawa tanggung jawab yang harus dijaga oleh pemberi maupun penerima pinjaman.',
              pembahasan: [
                'Utang piutang merupakan bentuk transaksi yang melibatkan kewajiban mengembalikan sesuatu sesuai kesepakatan.',
                'Pihak yang memberikan pinjaman hendaknya membantu tanpa mengambil keuntungan yang disyaratkan dari pinjaman tersebut.',
                'Pihak yang berutang wajib memiliki niat baik untuk mengembalikan pinjaman sesuai waktu dan kesepakatan.',
                'Jumlah utang, waktu pembayaran, dan ketentuan pengembalian sebaiknya dicatat agar tidak menimbulkan perselisihan.',
                'Al-Qur’an menganjurkan agar transaksi utang piutang dengan jangka waktu tertentu dicatat secara jelas.',
                'Jika orang yang berutang benar-benar mengalami kesulitan, pemberi pinjaman dianjurkan memberikan kelonggaran waktu.',
                'Utang tidak boleh dijadikan alasan untuk menzalimi pihak lain atau mengambil keuntungan secara tidak adil.',
              ],
              dalil: [
                EdukasiDalil(
                  sumber: 'QS. Al-Baqarah: 282',
                  arab: 'يَا أَيُّهَا الَّذِينَ آمَنُوا إِذَا تَدَايَنْتُمْ بِدَيْنٍ إِلَىٰ أَجَلٍ مُسَمًّى فَاكْتُبُوهُ',
                  latin: 'Yā ayyuhallażīna āmanū iżā tadāyantum bidainin ilā ajalim musamman faktubūh.',
                  terjemahan: 'Wahai orang-orang yang beriman, apabila kamu melakukan utang piutang untuk waktu yang ditentukan, hendaklah kamu menuliskannya.',
                  keterangan: 'Ayat ini mengajarkan pencatatan transaksi utang piutang agar hak para pihak terlindungi.',
                ),
                EdukasiDalil(
                  sumber: 'QS. Al-Baqarah: 280',
                  arab:
                      'وَإِنْ كَانَ ذُو عُسْرَةٍ فَنَظِرَةٌ إِلَىٰ مَيْسَرَةٍ',
                  latin: 'Wa in kāna żū ‘usratin fanaẓiratun ilā maisarah.',
                  terjemahan: 'Jika dia (orang yang berutang itu) dalam kesulitan, berilah tenggang waktu sampai dia memperoleh kelapangan.',
                  keterangan: 'Ayat ini menganjurkan pemberian kelonggaran kepada orang yang benar-benar mengalami kesulitan membayar utang.',
                ),
              ],
              catatan: [
                'Catat kesepakatan utang dengan jelas, termasuk jumlah dan waktu pembayaran.',
                'Kelonggaran kepada orang yang kesulitan merupakan bentuk kepedulian yang dianjurkan.',
                'Pembahasan utang dengan jaminan, denda, dan biaya tambahan membutuhkan penilaian akad secara khusus.',
              ],
              referensi: 'Al-Qur’an, Surah Al-Baqarah ayat 280 dan 282.',
              materiTerkait: ['mengenal-riba', 'kejujuran-dalam-berdagang'],
              blokKonten: [
                EdukasiBlokKonten(
                  jenis: 'paragraf',
                  judul: 'Utang Piutang sebagai Bentuk Tolong-Menolong',
                  isi: 'Utang piutang atau qardh merupakan transaksi pemberian pinjaman yang bertujuan membantu orang lain. Dalam Islam, utang piutang diperbolehkan selama dilakukan dengan cara yang benar, tidak mengandung riba, dan disertai tanggung jawab untuk mengembalikannya.',
                ),
                EdukasiBlokKonten(
                  jenis: 'daftar',
                  judul: 'Adab Utang Piutang',
                  items: [
                    'Meminjam sesuai kebutuhan dan kemampuan untuk mengembalikan.',
                    'Menyepakati jumlah pinjaman dan waktu pengembalian.',
                    'Mencatat transaksi untuk menghindari kesalahpahaman.',
                    'Tidak mensyaratkan tambahan sebagai keuntungan dari pinjaman.',
                    'Peminjam berusaha melunasi utang sesuai kesepakatan.',
                    'Pemberi pinjaman memberikan kelonggaran kepada orang yang benar-benar kesulitan.',
                  ],
                ),
                EdukasiBlokKonten(
                  jenis: 'langkah',
                  judul: 'Cara Melakukan Utang Piutang dengan Baik',
                  items: [
                    'Bicarakan kebutuhan dan kemampuan secara terbuka.',
                    'Tentukan jumlah pinjaman dan waktu pengembalian.',
                    'Buat catatan atau bukti kesepakatan.',
                    'Hindari persyaratan yang bertentangan dengan prinsip syariat.',
                    'Lakukan pembayaran sesuai kesepakatan dan simpan bukti pelunasan.',
                  ],
                ),
                EdukasiBlokKonten(
                  jenis: 'bacaan',
                  judul: 'Dalil Al-Qur’an',
                  bacaan: [
                    EdukasiDalil(
                      sumber: 'QS. Al-Baqarah: 282',
                      arab: 'يَٰٓأَيُّهَا ٱلَّذِينَ ءَامَنُوٓا۟ إِذَا تَدَايَنتُم بِدَيْنٍ إِلَىٰٓ أَجَلٍ مُّسَمًّى فَٱكْتُبُوهُ',
                      latin: 'Yā ayyuhallażīna āmanū iżā tadāyantum bidainin ilā ajalim musamman faktubūh.',
                      terjemahan: 'Wahai orang-orang yang beriman, apabila kamu melakukan utang piutang untuk waktu yang ditentukan, hendaklah kamu menuliskannya.',
                      keterangan: 'Ayat ini mengajarkan pentingnya pencatatan transaksi utang piutang untuk menjaga hak kedua pihak.',
                    ),
                    EdukasiDalil(
                      sumber: 'QS. Al-Baqarah: 280',
                      arab: 'وَإِن كَانَ ذُو عُسْرَةٍ فَنَظِرَةٌ إِلَىٰ مَيْسَرَةٍ',
                      latin: 'Wa in kāna żū ‘usratin fanaẓiratun ilā maisarah.',
                      terjemahan: 'Jika dia (orang yang berutang itu) dalam kesulitan, berilah tenggang waktu sampai dia memperoleh kelapangan.',
                      keterangan: 'Ayat ini mengajarkan sikap lapang dada kepada peminjam yang benar-benar mengalami kesulitan.',
                    ),
                  ],
                ),
                EdukasiBlokKonten(
                  jenis: 'tips',
                  judul: 'Ingat Sebelum Berutang',
                  items: [
                    'Utamakan kebutuhan daripada keinginan.',
                    'Pastikan memiliki rencana pengembalian.',
                    'Jangan mengabaikan kewajiban kepada pemberi pinjaman.',
                    'Jika mengalami kesulitan, komunikasikan dengan baik.',
                  ],
                ),
                EdukasiBlokKonten(
                  jenis: 'kesimpulan',
                  judul: 'Pelajaran Utama',
                  isi: 'Utang piutang dalam Islam mengajarkan kepedulian sekaligus tanggung jawab. Membantu orang lain dan menjaga amanah harus berjalan beriringan.',
                ),
              ],
            ),
          ],
        ),
      ],
    ),

    EdukasiKategori(
      id: 'hari-besar',
      judul: 'Hari Besar Islam',
      deskripsi: 'Mengenal bulan-bulan penting dan peristiwa besar dalam kalender Islam.',
      pengantar: 'Setiap momen dalam kalender Islam memiliki makna dan pelajaran tersendiri. Yuk, kenali keistimewaan hari-hari besar Islam dan amalan yang dianjurkan di dalamnya.',
      warna: '0xFFB7791F',
      ikon: 'celebration',
      subkategori: [
        // =====================================================
        // 1. RAMADAN
        // =====================================================
        EdukasiSubkategori(
          id: 'hari-ramadan',
          judul: 'Ramadan',
          deskripsi: 'Memahami keutamaan Ramadan dan amalan di dalamnya.',
          materi: [
            EdukasiMateri(
              id: 'mengenal-bulan-ramadan',
              judul: 'Mengenal Bulan Ramadan',
              ringkasan: 'Ramadan merupakan bulan kesembilan dalam kalender Hijriah dan menjadi bulan diwajibkannya puasa bagi umat Islam.',
              pengantar: 'Ramadan bukan sekadar bulan menahan lapar dan haus. Bulan ini menjadi kesempatan untuk memperbaiki diri, meningkatkan ketakwaan, serta mendekatkan diri kepada Allah.',
              pembahasan: [
                'Ramadan adalah bulan kesembilan dalam kalender Hijriah. Bulan ini memiliki kedudukan istimewa karena Al-Qur’an diturunkan sebagai petunjuk bagi manusia.',
                'Allah mewajibkan puasa Ramadan kepada orang-orang beriman agar mereka mencapai ketakwaan. Hal ini dijelaskan dalam QS. Al-Baqarah ayat 183.',
                'Puasa Ramadan dilaksanakan dengan menahan diri dari hal-hal yang membatalkan puasa sejak terbit fajar hingga terbenam matahari, disertai niat dan memenuhi ketentuan syariat.',
                'Orang yang sakit atau sedang dalam perjalanan memiliki keringanan untuk tidak berpuasa dan menggantinya pada hari lain sesuai ketentuan dalam QS. Al-Baqarah ayat 184–185.',
                'Ramadan juga menjadi waktu untuk memperbanyak membaca Al-Qur’an, bersedekah, berdoa, menjaga lisan, dan memperbaiki hubungan dengan sesama.',
              ],
              dalil: [
                EdukasiDalil(
                  sumber: 'QS. Al-Baqarah: 183',
                  arab: 'يٰٓاَيُّهَا الَّذِيْنَ اٰمَنُوْا كُتِبَ عَلَيْكُمُ الصِّيَامُ كَمَا كُتِبَ عَلَى الَّذِيْنَ مِنْ قَبْلِكُمْ لَعَلَّكُمْ تَتَّقُوْنَ',
                  latin: 'Yā ayyuhal-lażīna āmanū kutiba ‘alaikumuṣ-ṣiyāmu kamā kutiba ‘alal-lażīna min qablikum la‘allakum tattaqūn.',
                  terjemahan: 'Wahai orang-orang yang beriman, diwajibkan atas kamu berpuasa sebagaimana diwajibkan atas orang-orang sebelum kamu agar kamu bertakwa.',
                  keterangan:
                      'Ayat ini menjadi dasar kewajiban puasa bagi umat Islam.',
                ),
                EdukasiDalil(
                  sumber: 'QS. Al-Baqarah: 185',
                  arab: 'شَهْرُ رَمَضَانَ الَّذِيْٓ اُنْزِلَ فِيْهِ الْقُرْاٰنُ هُدًى لِّلنَّاسِ',
                  latin: 'Syahru ramaḍānal-lażī unzila fīhil-qur’ānu hudal lin-nās.',
                  terjemahan: 'Bulan Ramadan adalah (bulan) yang di dalamnya diturunkan Al-Qur’an sebagai petunjuk bagi manusia.',
                  keterangan: 'Ayat ini menjelaskan keistimewaan Ramadan sebagai bulan diturunkannya Al-Qur’an.',
                ),
              ],
              catatan: [
                'Awal Ramadan ditentukan berdasarkan metode penetapan awal bulan Hijriah yang berlaku.',
                'Orang yang memiliki uzur syar’i mendapatkan keringanan puasa sesuai ketentuan agama.',
                'Puasa tidak hanya melatih kesabaran fisik, tetapi juga menjaga perilaku dan hati.',
              ],
              referensi: 'Al-Qur’an, QS. Al-Baqarah: 183–185; Sahih al-Bukhari No. 1901.',
              materiTerkait: [
                'mengenal-puasa',
                'keutamaan-dzikir-pagi',
                'keutamaan-membaca-quran',
              ],
              blokKonten: [
                EdukasiBlokKonten(
                  jenis: 'paragraf',
                  judul: 'Bulan Penuh Keberkahan',
                  isi: 'Ramadan adalah bulan kesembilan dalam kalender Hijriah. Bulan ini memiliki keistimewaan karena umat Islam diwajibkan berpuasa dan dianjurkan memperbanyak ibadah serta amal kebaikan.',
                ),
                EdukasiBlokKonten(
                  jenis: 'paragraf',
                  judul: 'Kesempatan Memperbaiki Diri',
                  isi: 'Ramadan menjadi kesempatan untuk melatih kesabaran, mengendalikan hawa nafsu, memperbaiki kebiasaan, serta meningkatkan kepedulian kepada sesama.',
                ),
                EdukasiBlokKonten(
                  jenis: 'daftar',
                  judul: 'Keutamaan Bulan Ramadan',
                  items: [
                    'Al-Qur’an diturunkan sebagai petunjuk bagi manusia.',
                    'Umat Islam menjalankan ibadah puasa selama bulan Ramadan.',
                    'Terdapat malam Lailatul Qadar yang lebih baik daripada seribu bulan.',
                    'Menjadi kesempatan memperbanyak doa, sedekah, dan amal saleh.',
                    'Melatih kesabaran, kedisiplinan, dan kepedulian sosial.',
                  ],
                ),
                EdukasiBlokKonten(
                  jenis: 'dalil',
                  judul: 'Dalil tentang Ramadan',
                  bacaan: [
                    EdukasiDalil(
                      sumber: 'QS. Al-Baqarah: 183',
                      arab: 'يَا أَيُّهَا الَّذِينَ آمَنُوا كُتِبَ عَلَيْكُمُ الصِّيَامُ كَمَا كُتِبَ عَلَى الَّذِينَ مِنْ قَبْلِكُمْ لَعَلَّكُمْ تَتَّقُونَ',
                      latin: 'Yā ayyuhallażīna āmanū kutiba ‘alaikumuṣ-ṣiyāmu kamā kutiba ‘alallażīna min qablikum la‘allakum tattaqūn.',
                      terjemahan: 'Wahai orang-orang yang beriman, diwajibkan atas kamu berpuasa sebagaimana diwajibkan atas orang-orang sebelum kamu agar kamu bertakwa.',
                      keterangan: 'Ayat ini menjelaskan kewajiban puasa dan salah satu tujuannya, yaitu membentuk ketakwaan.',
                    ),
                  ],
                ),
                EdukasiBlokKonten(
                  jenis: 'langkah',
                  judul: 'Cara Mengisi Ramadan dengan Baik',
                  items: [
                    'Menjaga puasa dengan menghindari hal-hal yang membatalkannya.',
                    'Menjaga salat lima waktu dan berusaha melaksanakannya tepat waktu.',
                    'Membaca serta mempelajari Al-Qur’an.',
                    'Memperbanyak doa, zikir, dan istigfar.',
                    'Berbagi kepada orang yang membutuhkan.',
                    'Menjaga ucapan dan perilaku dari hal-hal yang buruk.',
                  ],
                ),
                EdukasiBlokKonten(
                  jenis: 'tips',
                  judul: 'Kebiasaan Baik Selama Ramadan',
                  items: [
                    'Buat target ibadah harian yang realistis.',
                    'Usahakan sahur dan berbuka dengan makanan bergizi.',
                    'Sisihkan waktu untuk membaca Al-Qur’an setiap hari.',
                    'Jaga waktu istirahat agar tetap sehat dan bersemangat.',
                  ],
                ),
                EdukasiBlokKonten(
                  jenis: 'kesimpulan',
                  judul: 'Ramadan sebagai Momentum Perubahan',
                  isi: 'Ramadan bukan hanya tentang menahan lapar dan haus, tetapi juga kesempatan untuk memperbaiki hubungan dengan Allah, sesama manusia, dan diri sendiri. Kebiasaan baik yang dibangun selama Ramadan sebaiknya tetap dijaga setelah bulan tersebut berakhir.',
                ),
              ],
            ),
            EdukasiMateri(
              id: 'lailatul-qadar',
              judul: 'Malam Lailatul Qadar',
              ringkasan: 'Lailatul Qadar adalah malam yang sangat mulia dan memiliki keutamaan lebih baik daripada seribu bulan.',
              pengantar: 'Di antara keistimewaan Ramadan terdapat satu malam yang sangat dinantikan umat Islam, yaitu Lailatul Qadar.',
              pembahasan: [
                'Lailatul Qadar disebutkan dalam Surah Al-Qadr sebagai malam yang lebih baik daripada seribu bulan.',
                'Pada malam tersebut, para malaikat dan Ruh turun dengan izin Allah untuk mengatur segala urusan. Malam itu dipenuhi keselamatan hingga terbit fajar.',
                'Rasulullah menganjurkan umat Islam untuk mencari Lailatul Qadar pada sepuluh malam terakhir Ramadan.',
                'Salah satu amalan yang dapat dilakukan adalah memperbanyak salat malam, membaca Al-Qur’an, berzikir, berdoa, dan memohon ampunan kepada Allah.',
                'Tidak ada kepastian yang dapat dijadikan alasan untuk menetapkan satu tanggal tertentu sebagai Lailatul Qadar setiap tahun. Karena itu, umat Islam dianjurkan bersungguh-sungguh pada seluruh sepuluh malam terakhir.',
              ],
              dalil: [
                EdukasiDalil(
                  sumber: 'QS. Al-Qadr: 3',
                  arab: 'لَيْلَةُ الْقَدْرِ ەۙ خَيْرٌ مِّنْ اَلْفِ شَهْرٍۗ',
                  latin: 'Lailatul-qadri khairum min alfi syahr.',
                  terjemahan:
                      'Malam kemuliaan itu lebih baik daripada seribu bulan.',
                  keterangan:
                      'Menjelaskan besarnya keutamaan malam Lailatul Qadar.',
                ),
                EdukasiDalil(
                  sumber: 'Sahih al-Bukhari No. 2024',
                  arab: 'تَحَرَّوْا لَيْلَةَ الْقَدْرِ فِي الْوِتْرِ مِنَ الْعَشْرِ الْأَوَاخِرِ مِنْ رَمَضَانَ',
                  latin: 'Taḥarraw lailatal-qadri fil-witri minal-‘asyril-awākhiri min Ramaḍān.',
                  terjemahan: 'Carilah Lailatul Qadar pada malam-malam ganjil dari sepuluh malam terakhir Ramadan.',
                  keterangan: 'Hadis tentang anjuran mencari Lailatul Qadar pada sepuluh malam terakhir.',
                ),
              ],
              catatan: [
                'Lailatul Qadar dicari pada sepuluh malam terakhir Ramadan.',
                'Malam ganjil lebih ditekankan dalam hadis, tetapi jangan meninggalkan malam lainnya.',
                'Tidak perlu menunggu tanda-tanda tertentu untuk mulai beribadah.',
              ],
              referensi: 'Al-Qur’an, Surah Al-Qadr; Sahih al-Bukhari No. 2024.',
              materiTerkait: [
                'mengenal-bulan-ramadan',
                'ibadah-sunnah-rawatib',
                'doa-sebelum-sesudah-makan',
              ],
              blokKonten: [
                EdukasiBlokKonten(
                  jenis: 'paragraf',
                  judul: 'Malam yang Istimewa',
                  isi: 'Lailatul Qadar adalah malam yang memiliki keutamaan sangat besar dalam Islam. Malam ini disebut sebagai malam yang lebih baik daripada seribu bulan, sehingga umat Islam dianjurkan untuk memperbanyak ibadah dan amal kebaikan.',
                ),
                EdukasiBlokKonten(
                  jenis: 'dalil',
                  judul: 'Keutamaan Lailatul Qadar',
                  bacaan: [
                    EdukasiDalil(
                      sumber: 'QS. Al-Qadr: 1–3',
                      arab: 'إِنَّا أَنْزَلْنَاهُ فِي لَيْلَةِ الْقَدْرِ ۝ وَمَا أَدْرَاكَ مَا لَيْلَةُ الْقَدْرِ ۝ لَيْلَةُ الْقَدْرِ خَيْرٌ مِنْ أَلْفِ شَهْرٍ',
                      latin: 'Innā anzalnāhu fī lailatil-qadr. Wa mā adrāka mā lailatul-qadr. Lailatul-qadri khairum min alfi syahr.',
                      terjemahan: 'Sesungguhnya Kami telah menurunkannya (Al-Qur’an) pada malam kemuliaan. Tahukah kamu apakah malam kemuliaan itu? Malam kemuliaan itu lebih baik daripada seribu bulan.',
                      keterangan: 'Ayat ini menjelaskan kemuliaan Lailatul Qadar dan besarnya keutamaan malam tersebut.',
                    ),
                  ],
                ),
                EdukasiBlokKonten(
                  jenis: 'paragraf',
                  judul: 'Kapan Lailatul Qadar Terjadi?',
                  isi: 'Lailatul Qadar terdapat pada sepuluh malam terakhir bulan Ramadan. Rasulullah ﷺ menganjurkan umat Islam untuk bersungguh-sungguh beribadah, terutama pada malam-malam ganjil.',
                ),
                EdukasiBlokKonten(
                  jenis: 'daftar',
                  judul: 'Amalan yang Dianjurkan',
                  items: [
                    'Melaksanakan salat malam atau qiyamul lail.',
                    'Memperbanyak membaca Al-Qur’an.',
                    'Berdoa dan memohon ampun kepada Allah.',
                    'Memperbanyak zikir dan istigfar.',
                    'Melakukan iktikaf bagi yang mampu.',
                    'Memperbanyak sedekah dan amal kebaikan.',
                  ],
                ),
                EdukasiBlokKonten(
                  jenis: 'bacaan',
                  judul: 'Doa Memohon Ampunan',
                  bacaan: [
                    EdukasiDalil(
                      sumber: 'HR. Tirmidzi',
                      arab: 'اللَّهُمَّ إِنَّكَ عَفُوٌّ تُحِبُّ الْعَفْوَ فَاعْفُ عَنِّي',
                      latin: 'Allāhumma innaka ‘afuwwun tuḥibbul-‘afwa fa‘fu ‘annī.',
                      terjemahan: 'Ya Allah, sesungguhnya Engkau Maha Pemaaf dan menyukai pemberian maaf, maka maafkanlah aku.',
                      keterangan: 'Doa yang diajarkan Rasulullah ﷺ kepada Aisyah r.a. untuk dibaca ketika mencari Lailatul Qadar.',
                    ),
                  ],
                ),
                EdukasiBlokKonten(
                  jenis: 'tips',
                  judul: 'Persiapkan Diri Menyambut Lailatul Qadar',
                  items: [
                    'Jangan hanya beribadah pada satu malam, tetapi manfaatkan sepuluh malam terakhir.',
                    'Kurangi aktivitas yang tidak bermanfaat.',
                    'Atur waktu istirahat agar dapat beribadah pada malam hari.',
                    'Berdoa dengan sungguh-sungguh dan penuh harapan.',
                  ],
                ),
                EdukasiBlokKonten(
                  jenis: 'kesimpulan',
                  judul: 'Jangan Lewatkan Kesempatan',
                  isi: 'Lailatul Qadar merupakan kesempatan istimewa untuk mendekatkan diri kepada Allah. Karena waktu pastinya tidak diketahui, umat Islam dianjurkan menghidupkan sepuluh malam terakhir Ramadan dengan ibadah dan amal saleh.',
                ),
              ],
            ),
          ],
        ),

        // =====================================================
        // 2. IDUL FITRI
        // =====================================================
        EdukasiSubkategori(
          id: 'hari-idul-fitri',
          judul: 'Idul Fitri',
          deskripsi:
              'Mengenal makna kemenangan dan amalan hari raya Idul Fitri.',
          materi: [
            EdukasiMateri(
              id: 'makna-idul-fitri',
              judul: 'Makna Hari Raya Idul Fitri',
              ringkasan: 'Idul Fitri merupakan hari raya umat Islam yang dirayakan setelah menyelesaikan ibadah puasa Ramadan.',
              pengantar: 'Setelah menjalani Ramadan, umat Islam menyambut Idul Fitri dengan rasa syukur dan kegembiraan. Hari raya ini menjadi momen untuk mempererat silaturahmi dan saling memaafkan.',
              pembahasan: [
                'Idul Fitri jatuh pada tanggal 1 Syawal dalam kalender Hijriah. Hari ini menandai berakhirnya bulan Ramadan.',
                'Idul Fitri menjadi kesempatan untuk bersyukur atas nikmat Allah dan menyelesaikan ibadah puasa yang telah dijalani selama Ramadan.',
                'Umat Islam dianjurkan memperbanyak takbir sebagai bentuk pengagungan kepada Allah, terutama sejak malam Idul Fitri hingga pelaksanaan salat Id.',
                'Zakat fitrah ditunaikan sebelum salat Idul Fitri sebagai penyempurna ibadah puasa dan bentuk kepedulian kepada orang yang membutuhkan.',
                'Silaturahmi, saling memaafkan, dan berbagi kebahagiaan merupakan bentuk kebaikan yang dapat dilakukan saat hari raya.',
              ],
              dalil: [
                EdukasiDalil(
                  sumber: 'QS. Al-Baqarah: 185',
                  arab: 'وَلِتُكْمِلُوا الْعِدَّةَ وَلِتُكَبِّرُوا اللّٰهَ عَلٰى مَا هَدٰىكُمْ وَلَعَلَّكُمْ تَشْكُرُوْنَ',
                  latin: 'Wa litukmilul-‘iddata wa litukabbirullāha ‘alā mā hadākum wa la‘allakum tasykurūn.',
                  terjemahan: 'Hendaklah kamu mencukupkan bilangannya, mengagungkan Allah atas petunjuk-Nya yang diberikan kepadamu, dan agar kamu bersyukur.',
                  keterangan: 'Ayat ini berkaitan dengan penyempurnaan puasa Ramadan, takbir, dan rasa syukur.',
                ),
              ],
              catatan: [
                'Idul Fitri dirayakan pada tanggal 1 Syawal.',
                'Berpuasa pada hari Idul Fitri dilarang.',
                'Jangan sampai kegembiraan hari raya membuat kita melupakan kewajiban ibadah.',
              ],
              referensi: 'Al-Qur’an, QS. Al-Baqarah: 185; Sahih al-Bukhari, Kitab al-‘Idain.',
              materiTerkait: [
                'mengenal-bulan-ramadan',
                'mengenal-zakat-fitrah',
                'menghormati-sesama',
              ],
              blokKonten: [
                EdukasiBlokKonten(
                  jenis: 'paragraf',
                  judul: 'Hari Raya Setelah Ramadan',
                  isi: 'Idul Fitri jatuh pada tanggal 1 Syawal dalam kalender Hijriah. Hari ini menandai berakhirnya bulan Ramadan dan menjadi momen bagi umat Islam untuk bersyukur setelah menjalankan ibadah puasa.',
                ),
                EdukasiBlokKonten(
                  jenis: 'paragraf',
                  judul: 'Makna Kemenangan dan Rasa Syukur',
                  isi: 'Idul Fitri bukan sekadar perayaan setelah menahan lapar dan haus. Hari raya ini menjadi kesempatan untuk mensyukuri petunjuk Allah, memperbaiki diri, serta mempertahankan ketakwaan yang telah dilatih selama Ramadan.',
                ),
                EdukasiBlokKonten(
                  jenis: 'dalil',
                  judul: 'Perintah Bertakbir dan Bersyukur',
                  bacaan: [
                    EdukasiDalil(
                      sumber: 'QS. Al-Baqarah: 185',
                      arab: 'وَلِتُكْمِلُوا الْعِدَّةَ وَلِتُكَبِّرُوا اللَّهَ عَلَىٰ مَا هَدَاكُمْ وَلَعَلَّكُمْ تَشْكُرُونَ',
                      latin: 'Wa litukmilul-‘iddata wa litukabbirullāha ‘alā mā hadākum wa la‘allakum tasykurūn.',
                      terjemahan: 'Hendaklah kamu mencukupkan bilangannya, mengagungkan Allah atas petunjuk-Nya yang diberikan kepadamu, dan agar kamu bersyukur.',
                      keterangan: 'Ayat ini berkaitan dengan penyempurnaan puasa Ramadan, anjuran bertakbir, dan rasa syukur kepada Allah.',
                    ),
                  ],
                ),
                EdukasiBlokKonten(
                  jenis: 'daftar',
                  judul: 'Nilai-Nilai dalam Idul Fitri',
                  items: [
                    'Bersyukur atas kesempatan menyelesaikan ibadah Ramadan.',
                    'Meningkatkan ketakwaan kepada Allah.',
                    'Mempererat hubungan keluarga dan masyarakat.',
                    'Saling memaafkan dan menghilangkan permusuhan.',
                    'Menjaga kebiasaan baik setelah Ramadan.',
                  ],
                ),
                EdukasiBlokKonten(
                  jenis: 'paragraf',
                  judul: 'Zakat Fitrah dan Kepedulian Sosial',
                  isi: 'Salah satu bagian penting menjelang Idul Fitri adalah menunaikan zakat fitrah. Ibadah ini menjadi bentuk penyucian bagi orang yang berpuasa sekaligus membantu orang-orang yang membutuhkan agar dapat merasakan kebahagiaan hari raya.',
                ),
                EdukasiBlokKonten(
                  jenis: 'tips',
                  judul: 'Jadikan Idul Fitri Lebih Bermakna',
                  items: [
                    'Perbanyak takbir sebagai bentuk mengagungkan Allah.',
                    'Tunaikan zakat fitrah sesuai ketentuan.',
                    'Jaga silaturahmi dengan keluarga dan kerabat.',
                    'Saling memaafkan dengan tulus.',
                    'Tetap menjaga salat dan kebiasaan baik setelah Ramadan.',
                  ],
                ),
                EdukasiBlokKonten(
                  jenis: 'kesimpulan',
                  judul: 'Kemenangan yang Perlu Dijaga',
                  isi: 'Idul Fitri menjadi momentum untuk mensyukuri nikmat Allah dan memperbaiki hubungan dengan sesama. Makna kemenangan sesungguhnya terlihat ketika kebaikan dan ketakwaan yang dibangun selama Ramadan tetap dijaga dalam kehidupan sehari-hari.',
                ),
              ],
            ),
            EdukasiMateri(
              id: 'amalan-idul-fitri',
              judul: 'Amalan Sunnah Idul Fitri',
              ringkasan: 'Terdapat beberapa amalan yang dianjurkan untuk menyambut dan merayakan Idul Fitri.',
              pengantar: 'Hari raya bukan hanya tentang perayaan, tetapi juga kesempatan untuk menjalankan sunnah dan mempererat hubungan dengan keluarga serta masyarakat.',
              pembahasan: [
                'Memperbanyak takbir sebagai bentuk mengagungkan Allah atas petunjuk dan nikmat yang diberikan selama Ramadan.',
                'Menunaikan zakat fitrah sebelum salat Idul Fitri agar manfaatnya dapat dirasakan oleh orang-orang yang membutuhkan.',
                'Mandi dan mengenakan pakaian terbaik yang dimiliki merupakan amalan yang dikenal dalam pembahasan sunnah hari raya.',
                'Makan terlebih dahulu sebelum berangkat salat Idul Fitri merupakan sunnah yang diriwayatkan dalam hadis.',
                'Melaksanakan salat Idul Fitri secara berjamaah dan mendengarkan khutbah setelah salat.',
                'Menjaga silaturahmi, saling mendoakan, dan berbagi kebahagiaan dengan keluarga serta tetangga.',
              ],
              dalil: [
                EdukasiDalil(
                  sumber: 'Sahih al-Bukhari No. 953',
                  arab: 'كَانَ رَسُولُ اللَّهِ صَلَّى اللَّهُ عَلَيْهِ وَسَلَّمَ لَا يَغْدُو يَوْمَ الْفِطْرِ حَتَّى يَأْكُلَ تَمَرَاتٍ',
                  latin: 'Kāna Rasūlullāhi ṣallallāhu ‘alaihi wa sallam lā yaghdū yaumal-fiṭri ḥattā ya’kula tamarāt.',
                  terjemahan: 'Rasulullah tidak berangkat pada hari Idul Fitri sampai beliau memakan beberapa butir kurma.',
                  keterangan: 'Hadis ini menjadi dasar anjuran makan sebelum berangkat salat Idul Fitri.',
                ),
                EdukasiDalil(
                  sumber: 'Sahih al-Bukhari No. 986',
                  arab: 'كَانَ النَّبِيُّ صَلَّى اللَّهُ عَلَيْهِ وَسَلَّمَ إِذَا كَانَ يَوْمُ عِيدٍ خَالَفَ الطَّرِيقَ',
                  latin: 'Kānan-nabiyyu ṣallallāhu ‘alaihi wa sallama iżā kāna yaumu ‘īdin khālafat-ṭarīq.',
                  terjemahan: 'Nabi ﷺ apabila berada pada hari raya, beliau mengambil jalan yang berbeda (saat pergi dan pulang).',
                  keterangan: 'Hadis tentang kebiasaan Rasulullah mengambil jalan berbeda ketika berangkat dan pulang dari salat Id.',
                ),
              ],
              catatan: [
                'Zakat fitrah memiliki ketentuan waktu penunaian tersendiri.',
                'Tata cara salat Id memiliki pembahasan fikih yang dapat berbeda dalam beberapa rincian.',
                'Amalan sunnah hari raya hendaknya dilakukan tanpa mengabaikan kewajiban.',
              ],
              referensi:
                  'Sahih al-Bukhari No. 953 dan 986; QS. Al-Baqarah: 185.',
              materiTerkait: [
                'makna-idul-fitri',
                'mengenal-zakat-fitrah',
                'adab-terhadap-tetangga',
              ],
              blokKonten: [
                EdukasiBlokKonten(
                  jenis: 'paragraf',
                  judul: 'Menyambut Hari Raya dengan Ibadah',
                  isi: 'Idul Fitri merupakan kesempatan untuk menghidupkan sunnah Rasulullah ﷺ dan memperbanyak rasa syukur. Umat Islam dianjurkan menyambut hari raya dengan menjaga kebersihan diri, bertakbir, melaksanakan salat Id, serta mempererat silaturahmi.',
                ),
                EdukasiBlokKonten(
                  jenis: 'langkah',
                  judul: 'Amalan Sebelum Salat Id',
                  items: [
                    'Mandi dan membersihkan diri sebelum berangkat.',
                    'Mengenakan pakaian yang bersih dan baik.',
                    'Memperbanyak takbir pada malam dan pagi Idul Fitri.',
                    'Makan terlebih dahulu sebelum berangkat salat Id.',
                    'Menunaikan zakat fitrah sebelum pelaksanaan salat Id.',
                  ],
                ),
                EdukasiBlokKonten(
                  jenis: 'dalil',
                  judul: 'Sunnah Makan Sebelum Salat Id',
                  bacaan: [
                    EdukasiDalil(
                      sumber: 'Sahih al-Bukhari No. 953',
                      arab: 'كَانَ رَسُولُ اللَّهِ صَلَّى اللَّهُ عَلَيْهِ وَسَلَّمَ لَا يَغْدُو يَوْمَ الْفِطْرِ حَتَّى يَأْكُلَ تَمَرَاتٍ',
                      latin: 'Kāna Rasūlullāhi ṣallallāhu ‘alaihi wa sallama lā yaghdū yaumal-fiṭri ḥattā ya’kula tamarāt.',
                      terjemahan: 'Rasulullah ﷺ tidak berangkat pada hari Idul Fitri sampai beliau memakan beberapa butir kurma.',
                      keterangan: 'Hadis ini menjadi dasar anjuran makan sebelum berangkat melaksanakan salat Idul Fitri.',
                    ),
                  ],
                ),
                EdukasiBlokKonten(
                  jenis: 'paragraf',
                  judul: 'Melaksanakan Salat Idul Fitri',
                  isi: 'Salat Idul Fitri dilaksanakan pada pagi hari tanggal 1 Syawal. Umat Islam dianjurkan menghadirinya secara berjamaah dan mendengarkan khutbah setelah salat selesai. Terdapat beberapa perbedaan rincian tata cara salat Id dalam pembahasan fikih.',
                ),
                EdukasiBlokKonten(
                  jenis: 'daftar',
                  judul: 'Amalan Setelah Salat Id',
                  items: [
                    'Mendengarkan khutbah dengan baik.',
                    'Menjaga hubungan baik dengan keluarga dan tetangga.',
                    'Mengunjungi kerabat untuk mempererat silaturahmi.',
                    'Saling mendoakan dan memaafkan.',
                    'Berbagi kebahagiaan dengan orang yang membutuhkan.',
                  ],
                ),
                EdukasiBlokKonten(
                  jenis: 'tips',
                  judul: 'Jaga Adab Saat Hari Raya',
                  items: [
                    'Hindari berlebihan dalam berbelanja dan merayakan hari raya.',
                    'Jaga ucapan agar tidak menyakiti orang lain.',
                    'Utamakan kebersamaan dan kepedulian.',
                    'Jangan melupakan kewajiban ibadah karena kesibukan bersilaturahmi.',
                    'Pertahankan kebiasaan baik yang telah dibangun selama Ramadan.',
                  ],
                ),
                EdukasiBlokKonten(
                  jenis: 'kesimpulan',
                  judul: 'Hari Raya Penuh Keberkahan',
                  isi: 'Amalan Idul Fitri mengajarkan umat Islam untuk menggabungkan ibadah, rasa syukur, dan kepedulian sosial. Dengan menjalankan sunnah dan menjaga adab, hari raya dapat menjadi momen yang lebih bermakna.',
                ),
              ],
            ),
          ],
        ),

        // =====================================================
        // 3. IDUL ADHA
        // =====================================================
        EdukasiSubkategori(
          id: 'hari-idul-adha',
          judul: 'Idul Adha',
          deskripsi:
              'Mengenal ibadah haji, qurban, dan keutamaan bulan Zulhijah.',
          materi: [
            EdukasiMateri(
              id: 'makna-idul-adha',
              judul: 'Makna Hari Raya Idul Adha',
              ringkasan: 'Idul Adha merupakan hari raya umat Islam pada tanggal 10 Zulhijah yang berkaitan erat dengan ibadah haji dan qurban.',
              pengantar: 'Idul Adha mengingatkan umat Islam pada keteladanan Nabi Ibrahim dan Nabi Ismail dalam menunjukkan ketaatan kepada Allah.',
              pembahasan: [
                'Idul Adha jatuh pada tanggal 10 Zulhijah. Hari raya ini menjadi salah satu momen penting dalam kalender Islam.',
                'Idul Adha berkaitan dengan pelaksanaan ibadah haji di Tanah Suci dan penyembelihan hewan qurban bagi umat Islam yang melaksanakannya.',
                'Kisah Nabi Ibrahim dan Nabi Ismail mengajarkan tentang ketaatan, keikhlasan, serta kesediaan menjalankan perintah Allah.',
                'Ibadah qurban merupakan bentuk pendekatan diri kepada Allah dan kepedulian sosial melalui pembagian daging kepada masyarakat.',
                'Hari Tasyrik berlangsung pada tanggal 11, 12, dan 13 Zulhijah. Pada hari-hari tersebut umat Islam dianjurkan memperbanyak zikir dan dilarang berpuasa.',
                'Idul Adha mengajarkan bahwa nilai ibadah tidak hanya terletak pada bentuk pengorbanan, tetapi juga ketakwaan dan keikhlasan.',
              ],
              dalil: [
                EdukasiDalil(
                  sumber: 'QS. Al-Kautsar: 2',
                  arab: 'فَصَلِّ لِرَبِّكَ وَانْحَرْۗ',
                  latin: 'Fa ṣalli lirabbika wanḥar.',
                  terjemahan: 'Maka, laksanakanlah salat karena Tuhanmu dan berkurbanlah.',
                  keterangan: 'Ayat ini memuat perintah salat dan berkurban sebagai bentuk ibadah kepada Allah.',
                ),
                EdukasiDalil(
                  sumber: 'QS. Al-Hajj: 37',
                  arab: 'لَنْ يَّنَالَ اللّٰهَ لُحُوْمُهَا وَلَا دِمَاۤؤُهَا وَلٰكِنْ يَّنَالُهُ التَّقْوٰى مِنْكُمْ',
                  latin: 'Lan yanālallāha luḥūmuhā wa lā dimā’uhā wa lākin yanāluhut-taqwā minkum.',
                  terjemahan: 'Daging-daging unta dan darahnya itu sekali-kali tidak akan sampai kepada Allah, tetapi yang sampai kepada-Nya adalah ketakwaan kamu.',
                  keterangan: 'Ayat ini menjelaskan bahwa inti ibadah qurban adalah ketakwaan, bukan semata-mata daging atau darah hewan.',
                ),
              ],
              catatan: [
                'Idul Adha jatuh pada tanggal 10 Zulhijah.',
                'Hari Tasyrik berlangsung pada tanggal 11–13 Zulhijah.',
                'Berpuasa pada tanggal 10 Zulhijah dan hari-hari Tasyrik dilarang.',
                'Hukum qurban memiliki perbedaan pendapat di kalangan ulama.',
              ],
              referensi: 'Al-Qur’an, QS. Al-Kautsar: 2 dan QS. Al-Hajj: 37; Sahih Muslim No. 1141.',
              materiTerkait: [
                'hukum-qurban',
                'syarat-hewan-qurban',
                'mengenal-haji',
              ],
              blokKonten: [
                EdukasiBlokKonten(
                  jenis: 'paragraf',
                  judul: 'Mengenal Idul Adha',
                  isi: 'Idul Adha merupakan hari raya umat Islam yang diperingati setiap tanggal 10 Zulhijah. Hari raya ini berkaitan erat dengan pelaksanaan ibadah haji dan ibadah qurban. Idul Adha mengajarkan tentang ketaatan, keikhlasan, pengorbanan, serta kepedulian terhadap sesama.',
                ),
                EdukasiBlokKonten(
                  jenis: 'paragraf',
                  judul: 'Kisah Nabi Ibrahim dan Nabi Ismail',
                  isi: 'Peristiwa Idul Adha mengingatkan umat Islam pada keteladanan Nabi Ibrahim AS dan putranya, Nabi Ismail AS. Nabi Ibrahim menunjukkan ketaatan kepada perintah Allah, sementara Nabi Ismail menerima perintah tersebut dengan penuh kesabaran. Allah kemudian menggantikan Nabi Ismail dengan seekor sembelihan.',
                ),
                EdukasiBlokKonten(
                  jenis: 'dalil',
                  judul: 'Perintah Berqurban',
                  bacaan: [
                    EdukasiDalil(
                      sumber: 'QS. Al-Kautsar: 2',
                      arab: 'فَصَلِّ لِرَبِّكَ وَانْحَرْ',
                      latin: 'Fa shalli li rabbika wanhar.',
                      terjemahan: 'Maka, laksanakanlah salat karena Tuhanmu dan berqurbanlah.',
                      keterangan: 'Ayat ini menjadi salah satu dasar perintah berqurban sebagai bentuk ibadah kepada Allah.',
                    ),
                  ],
                ),
                EdukasiBlokKonten(
                  jenis: 'paragraf',
                  judul: 'Makna Ibadah Qurban',
                  isi: 'Qurban bukan sekadar menyembelih hewan, tetapi merupakan bentuk penghambaan dan pendekatan diri kepada Allah. Daging qurban juga menjadi sarana berbagi kebahagiaan dengan keluarga, tetangga, dan masyarakat yang membutuhkan.',
                ),
                EdukasiBlokKonten(
                  jenis: 'paragraf',
                  judul: 'Hari Tasyrik',
                  isi: 'Setelah Idul Adha, terdapat tiga hari yang disebut hari Tasyrik, yaitu tanggal 11, 12, dan 13 Zulhijah. Pada hari-hari tersebut umat Islam dianjurkan memperbanyak dzikir dan tetap berada dalam suasana ibadah. Hari Tasyrik juga termasuk waktu pelaksanaan penyembelihan hewan qurban.',
                ),
                EdukasiBlokKonten(
                  jenis: 'dalil',
                  judul: 'Hakikat Qurban',
                  bacaan: [
                    EdukasiDalil(
                      sumber: 'QS. Al-Hajj: 37',
                      arab: 'لَنْ يَّنَالَ اللّٰهَ لُحُوْمُهَا وَلَا دِمَاۤؤُهَا وَلٰكِنْ يَّنَالُهُ التَّقْوٰى مِنْكُمْ',
                      latin: 'Lan yanaalallaaha luhuumuhaa wa laa dimaa-uhaa wa laakin yanaaluhut-taqwaa minkum.',
                      terjemahan: 'Daging dan darahnya itu sekali-kali tidak akan sampai kepada Allah, tetapi yang sampai kepada-Nya adalah ketakwaan kamu.',
                      keterangan: 'Ayat ini menjelaskan bahwa nilai utama qurban terletak pada ketakwaan dan keikhlasan orang yang melaksanakannya.',
                    ),
                  ],
                ),
                EdukasiBlokKonten(
                  jenis: 'tips',
                  judul: 'Hal yang Perlu Diingat',
                  items: [
                    'Idul Adha diperingati setiap tanggal 10 Zulhijah.',
                    'Ibadah qurban merupakan bentuk ketaatan kepada Allah.',
                    'Hari Tasyrik berlangsung pada tanggal 11–13 Zulhijah.',
                    'Umat Islam dilarang berpuasa pada hari Idul Adha dan hari Tasyrik.',
                    'Terdapat perbedaan pandangan ulama mengenai hukum qurban, sehingga pelaksanaannya perlu mengikuti tuntunan yang dipahami.',
                  ],
                ),
                EdukasiBlokKonten(
                  jenis: 'kesimpulan',
                  judul: 'Pelajaran dari Idul Adha',
                  isi: 'Idul Adha mengajarkan bahwa keimanan perlu diwujudkan melalui ketaatan, keikhlasan, dan kepedulian. Semangat berqurban hendaknya tidak berhenti pada penyembelihan hewan, tetapi juga tercermin dalam kebiasaan berbagi dan membantu sesama.',
                ),
              ],
            ),
            EdukasiMateri(
              id: 'keutamaan-sepuluh-zulhijah',
              judul: 'Keutamaan Sepuluh Hari Pertama Zulhijah',
              ringkasan: 'Sepuluh hari pertama bulan Zulhijah merupakan waktu yang memiliki keutamaan untuk memperbanyak amal saleh.',
              pengantar: 'Selain Ramadan, terdapat waktu lain yang sangat baik untuk meningkatkan ibadah, yaitu sepuluh hari pertama bulan Zulhijah.',
              pembahasan: [
                'Sepuluh hari pertama Zulhijah memiliki keutamaan berdasarkan hadis Rasulullah. Umat Islam dianjurkan memanfaatkan waktu ini untuk meningkatkan amal saleh.',
                'Amalan yang dapat dilakukan antara lain memperbanyak zikir, membaca Al-Qur’an, berdoa, bersedekah, dan menjaga hubungan baik dengan sesama.',
                'Puasa Arafah pada tanggal 9 Zulhijah dianjurkan bagi umat Islam yang tidak sedang melaksanakan wukuf di Arafah.',
                'Bagi jamaah haji, tanggal 9 Zulhijah merupakan waktu pelaksanaan wukuf di Arafah, salah satu rukun haji.',
                'Pada tanggal 10 Zulhijah umat Islam merayakan Idul Adha, kemudian dilanjutkan dengan hari Tasyrik pada tanggal 11–13 Zulhijah.',
                'Keutamaan waktu ini hendaknya menjadi dorongan untuk memperbanyak kebaikan, bukan alasan untuk menganggap suatu amalan tertentu wajib tanpa dasar.',
              ],
              dalil: [
                EdukasiDalil(
                  sumber: 'Sahih al-Bukhari No. 969',
                  arab: 'مَا الْعَمَلُ فِي أَيَّامٍ أَفْضَلَ مِنْهَا فِي هَذِهِ الْأَيَّامِ',
                  latin: 'Mal-‘amalu fī ayyāmin afḍala minhā fī hāżihil-ayyām.',
                  terjemahan: 'Tidak ada amalan pada hari-hari lain yang lebih utama daripada amalan pada hari-hari ini.',
                  keterangan: 'Hadis ini menjelaskan keutamaan amal saleh pada sepuluh hari pertama Zulhijah.',
                ),
                EdukasiDalil(
                  sumber: 'Sahih Muslim No. 1162',
                  arab: 'صِيَامُ يَوْمِ عَرَفَةَ أَحْتَسِبُ عَلَى اللَّهِ أَنْ يُكَفِّرَ السَّنَةَ الَّتِي قَبْلَهُ وَالسَّنَةَ الَّتِي بَعْدَهُ',
                  latin: 'Ṣiyāmu yaumi ‘Arafata aḥtasibu ‘alallāhi an yukaffiras-sanatal-latī qablahū was-sanatal-latī ba‘dahū.',
                  terjemahan: 'Puasa hari Arafah, aku berharap kepada Allah agar menghapus dosa setahun sebelumnya dan setahun sesudahnya.',
                  keterangan: 'Hadis tentang keutamaan puasa Arafah bagi orang yang tidak sedang berhaji.',
                ),
              ],
              catatan: [
                'Puasa Arafah dianjurkan bagi yang tidak sedang melaksanakan wukuf di Arafah.',
                'Jamaah haji yang sedang wukuf memiliki ketentuan tersendiri terkait puasa Arafah.',
                'Hari Tasyrik bukan waktu untuk berpuasa.',
              ],
              referensi: 'Sahih al-Bukhari No. 969; Sahih Muslim No. 1162; Al-Qur’an, QS. Al-Fajr: 1–2.',
              materiTerkait: [
                'makna-idul-adha',
                'hukum-qurban',
                'mengenal-haji',
              ],
              blokKonten: [
                EdukasiBlokKonten(
                  jenis: 'paragraf',
                  judul: 'Sepuluh Hari yang Istimewa',
                  isi: 'Sepuluh hari pertama bulan Zulhijah merupakan waktu yang memiliki keutamaan besar dalam Islam. Pada masa ini, umat Islam dianjurkan memperbanyak amal saleh sebagai bentuk mendekatkan diri kepada Allah.',
                ),
                EdukasiBlokKonten(
                  jenis: 'dalil',
                  judul: 'Keutamaan Amal Saleh',
                  bacaan: [
                    EdukasiDalil(
                      sumber: 'HR. Bukhari No. 969',
                      arab: 'مَا مِنْ أَيَّامٍ الْعَمَلُ الصَّالِحُ فِيهَا أَحَبُّ إِلَى اللَّهِ مِنْ هَذِهِ الْأَيَّامِ',
                      latin: 'Maa min ayyaamin al-‘amalu ash-shaalihu fiihaa ahabbu ilallaahi min haadzihil ayyaam.',
                      terjemahan: 'Tidak ada hari-hari yang amal saleh di dalamnya lebih dicintai Allah daripada hari-hari ini.',
                      keterangan: 'Hadis ini menjelaskan keutamaan memperbanyak amal saleh pada sepuluh hari pertama Zulhijah.',
                    ),
                  ],
                ),
                EdukasiBlokKonten(
                  jenis: 'daftar',
                  judul: 'Amalan yang Dianjurkan',
                  items: [
                    'Memperbanyak dzikir, takbir, tahmid, dan tahlil.',
                    'Menjaga salat wajib dan memperbanyak salat sunnah.',
                    'Membaca Al-Qur’an dan memperbanyak doa.',
                    'Bersedekah serta membantu orang yang membutuhkan.',
                    'Berpuasa pada hari-hari yang dianjurkan sesuai kemampuan.',
                    'Melaksanakan ibadah haji dan qurban bagi yang memenuhi ketentuannya.',
                  ],
                ),
                EdukasiBlokKonten(
                  jenis: 'paragraf',
                  judul: 'Keutamaan Puasa Arafah',
                  isi: 'Puasa Arafah dilaksanakan pada tanggal 9 Zulhijah. Puasa ini sangat dianjurkan bagi umat Islam yang tidak sedang melaksanakan ibadah haji. Adapun jamaah haji yang sedang melakukan wukuf di Arafah tidak dianjurkan berpuasa agar memiliki kekuatan untuk menjalankan rangkaian ibadahnya.',
                ),
                EdukasiBlokKonten(
                  jenis: 'dalil',
                  judul: 'Puasa Hari Arafah',
                  bacaan: [
                    EdukasiDalil(
                      sumber: 'HR. Muslim No. 1162',
                      arab: 'صِيَامُ يَوْمِ عَرَفَةَ أَحْتَسِبُ عَلَى اللَّهِ أَنْ يُكَفِّرَ السَّنَةَ الَّتِي قَبْلَهُ وَالسَّنَةَ الَّتِي بَعْدَهُ',
                      latin: 'Shiyaamu yaumi ‘arafata ahtasibu ‘alallaahi an yukaffira as-sanatal-latii qablahu was-sanatal-latii ba‘dahu.',
                      terjemahan: 'Puasa hari Arafah, aku berharap kepada Allah agar menghapus dosa setahun sebelumnya dan setahun sesudahnya.',
                      keterangan: 'Hadis ini menerangkan keutamaan puasa Arafah bagi umat Islam yang tidak sedang berhaji.',
                    ),
                  ],
                ),
                EdukasiBlokKonten(
                  jenis: 'paragraf',
                  judul: 'Hubungannya dengan Idul Adha',
                  isi: 'Sepuluh hari pertama Zulhijah juga menjadi rangkaian penting menuju Idul Adha. Pada tanggal 9 Zulhijah, jamaah haji melaksanakan wukuf di Arafah. Kemudian tanggal 10 Zulhijah diperingati sebagai Idul Adha, dilanjutkan dengan hari Tasyrik pada tanggal 11, 12, dan 13 Zulhijah.',
                ),
                EdukasiBlokKonten(
                  jenis: 'tips',
                  judul: 'Cara Mengisi Sepuluh Hari Pertama Zulhijah',
                  items: [
                    'Buat target ibadah sederhana setiap hari.',
                    'Biasakan berdzikir setelah salat.',
                    'Sisihkan sebagian rezeki untuk bersedekah.',
                    'Persiapkan diri untuk puasa Arafah jika tidak sedang berhaji.',
                    'Jaga hubungan baik dengan keluarga dan sesama.',
                  ],
                ),
                EdukasiBlokKonten(
                  jenis: 'kesimpulan',
                  judul: 'Manfaatkan Waktu Istimewa',
                  isi: 'Sepuluh hari pertama Zulhijah merupakan kesempatan untuk meningkatkan kualitas ibadah. Tidak harus melakukan amalan yang berat, mulailah dari kebiasaan baik yang dapat dilakukan secara konsisten dan ikhlas.',
                ),
              ],
            ),
          ],
        ),

        // =====================================================
        // 4. BULAN-BULAN HIJRIAH
        // =====================================================
        EdukasiSubkategori(
          id: 'hari-bulan-hijriah',
          judul: 'Bulan-bulan Hijriah',
          deskripsi:
              'Mengenal susunan bulan Islam dan bulan-bulan yang dimuliakan.',
          materi: [
            EdukasiMateri(
              id: 'mengenal-kalender-hijriah',
              judul: 'Mengenal Kalender Hijriah',
              ringkasan: 'Kalender Hijriah merupakan sistem penanggalan Islam yang menggunakan peredaran bulan sebagai dasar perhitungannya.',
              pengantar: 'Dalam kehidupan sehari-hari, umat Islam mengenal penanggalan Hijriah yang digunakan untuk menentukan waktu berbagai ibadah dan hari besar Islam.',
              pembahasan: [
                'Kalender Hijriah merupakan sistem penanggalan yang menggunakan siklus peredaran bulan. Satu tahun Hijriah terdiri dari dua belas bulan.',
                'Urutan bulan Hijriah adalah Muharam, Safar, Rabiulawal, Rabiulakhir, Jumadilawal, Jumadilakhir, Rajab, Syakban, Ramadan, Syawal, Zulkaidah, dan Zulhijah.',
                'Penanggalan Hijriah memiliki peran penting dalam menentukan waktu ibadah seperti puasa Ramadan, Idul Fitri, Idul Adha, dan ibadah haji.',
                'Awal bulan Hijriah dapat ditentukan melalui metode rukyatulhilal atau hisab sesuai ketentuan dan otoritas yang berlaku.',
                'Karena kalender Hijriah menggunakan peredaran bulan, jumlah hari dalam satu bulannya dapat berjumlah 29 atau 30 hari.',
                'Memahami kalender Hijriah membantu umat Islam mengenali waktu-waktu ibadah dan peristiwa penting dalam sejarah Islam.',
              ],
              dalil: [
                EdukasiDalil(
                  sumber: 'QS. At-Taubah: 36',
                  arab: 'اِنَّ عِدَّةَ الشُّهُوْرِ عِنْدَ اللّٰهِ اثْنَا عَشَرَ شَهْرًا فِيْ كِتٰبِ اللّٰهِ يَوْمَ خَلَقَ السَّمٰوٰتِ وَالْاَرْضَ',
                  latin: 'Inna ‘iddatasy-syuhūri ‘indallāhiṡnā ‘asyara syahran fī kitābillāhi yauma khalaqas-samāwāti wal-arḍ.',
                  terjemahan: 'Sesungguhnya jumlah bulan menurut Allah ialah dua belas bulan, dalam ketetapan Allah pada waktu Dia menciptakan langit dan bumi.',
                  keterangan: 'Ayat ini menjelaskan bahwa jumlah bulan dalam satu tahun adalah dua belas.',
                ),
              ],
              catatan: [
                'Tahun Hijriah memiliki dua belas bulan.',
                'Satu bulan Hijriah terdiri dari 29 atau 30 hari.',
                'Penetapan awal bulan dapat berbeda mengikuti metode dan otoritas yang digunakan.',
              ],
              referensi: 'Al-Qur’an, QS. At-Taubah: 36 dan QS. Yunus: 5.',
              materiTerkait: [
                'mengenal-bulan-ramadan',
                'makna-idul-fitri',
                'makna-idul-adha',
              ],
              blokKonten: [
                EdukasiBlokKonten(
                  jenis: 'paragraf',
                  judul: 'Apa Itu Kalender Hijriah?',
                  isi: 'Kalender Hijriah adalah sistem penanggalan Islam yang menggunakan peredaran bulan sebagai dasar perhitungan. Kalender ini digunakan untuk menentukan waktu berbagai ibadah dan peristiwa penting dalam Islam, seperti Ramadan, Idul Fitri, Idul Adha, dan ibadah haji.',
                ),
                EdukasiBlokKonten(
                  jenis: 'paragraf',
                  judul: 'Dasar Penanggalan Hijriah',
                  isi: 'Satu tahun Hijriah terdiri dari 12 bulan. Setiap bulan berlangsung sekitar 29 atau 30 hari, mengikuti peredaran bulan. Karena itu, jumlah hari dalam satu tahun Hijriah lebih sedikit dibandingkan tahun Masehi.',
                ),
                EdukasiBlokKonten(
                  jenis: 'daftar',
                  judul: 'Urutan 12 Bulan Hijriah',
                  items: [
                    'Muharram',
                    'Safar',
                    'Rabiul Awal',
                    'Rabiul Akhir',
                    'Jumadil Awal',
                    'Jumadil Akhir',
                    'Rajab',
                    'Syakban',
                    'Ramadan',
                    'Syawal',
                    'Zulkaidah',
                    'Zulhijah',
                  ],
                ),
                EdukasiBlokKonten(
                  jenis: 'paragraf',
                  judul: 'Cara Menentukan Awal Bulan',
                  isi: 'Penentuan awal bulan Hijriah dapat dilakukan melalui metode rukyat dan hisab. Rukyat merupakan pengamatan hilal atau bulan sabit muda setelah matahari terbenam. Sementara itu, hisab merupakan perhitungan astronomis untuk memperkirakan posisi bulan. Penerapan dan keputusan penetapan awal bulan dapat berbeda mengikuti otoritas serta metode yang digunakan.',
                ),
                EdukasiBlokKonten(
                  jenis: 'dalil',
                  judul: 'Penetapan Bulan dalam Islam',
                  bacaan: [
                    EdukasiDalil(
                      sumber: 'QS. At-Taubah: 36',
                      arab: 'إِنَّ عِدَّةَ الشُّهُورِ عِنْدَ اللَّهِ اثْنَا عَشَرَ شَهْرًا',
                      latin: 'Inna ‘iddata asy-syuhuuri ‘indallaahi itsnaa ‘asyara syahran.',
                      terjemahan: 'Sesungguhnya jumlah bulan menurut Allah ialah dua belas bulan.',
                      keterangan: 'Ayat ini menjelaskan bahwa dalam ketetapan Allah terdapat dua belas bulan dalam satu tahun.',
                    ),
                  ],
                ),
                EdukasiBlokKonten(
                  jenis: 'tips',
                  judul: 'Mengenal Kalender Hijriah dalam Keseharian',
                  items: [
                    'Biasakan memeriksa tanggal Hijriah selain tanggal Masehi.',
                    'Kenali bulan-bulan yang memiliki keutamaan dalam Islam.',
                    'Gunakan kalender Hijriah untuk membantu mengingat jadwal ibadah.',
                    'Perhatikan pengumuman resmi penetapan awal Ramadan dan hari raya.',
                  ],
                ),
                EdukasiBlokKonten(
                  jenis: 'kesimpulan',
                  judul: 'Pentingnya Kalender Hijriah',
                  isi: 'Kalender Hijriah membantu umat Islam memahami waktu ibadah dan peristiwa penting dalam agama. Dengan mengenal urutan bulan serta cara penetapannya, kita dapat menjalankan ibadah sesuai waktunya.',
                ),
              ],
            ),
            EdukasiMateri(
              id: 'empat-bulan-haram',
              judul: 'Empat Bulan yang Dimuliakan',
              ringkasan: 'Dalam kalender Hijriah terdapat empat bulan yang disebut sebagai bulan haram atau bulan yang dimuliakan.',
              pengantar: 'Tidak semua bulan dalam kalender Hijriah memiliki kedudukan yang sama. Ada empat bulan yang secara khusus disebut sebagai bulan haram.',
              pembahasan: [
                'Empat bulan haram adalah Muharam, Rajab, Zulkaidah, dan Zulhijah. Keempatnya disebutkan dalam QS. At-Taubah ayat 36.',
                'Muharam merupakan bulan pertama dalam kalender Hijriah. Bulan ini memiliki keutamaan, salah satunya berkaitan dengan anjuran berpuasa pada hari Asyura.',
                'Rajab merupakan salah satu bulan haram yang berada di antara Jumadilakhir dan Syakban.',
                'Zulkaidah merupakan bulan haram yang mendahului Zulhijah. Bulan ini termasuk bagian dari bulan-bulan yang berkaitan dengan pelaksanaan ibadah haji.',
                'Zulhijah merupakan bulan terakhir dalam kalender Hijriah. Pada bulan ini terdapat pelaksanaan ibadah haji, Idul Adha, dan hari Tasyrik.',
                'Umat Islam dianjurkan menjaga diri dari perbuatan zalim dan meningkatkan amal saleh. Namun, tidak boleh menetapkan amalan khusus untuk setiap bulan tanpa landasan dalil yang benar.',
              ],
              dalil: [
                EdukasiDalil(
                  sumber: 'QS. At-Taubah: 36',
                  arab: 'مِنْهَآ اَرْبَعَةٌ حُرُمٌ',
                  latin: 'Minhā arba‘atun ḥurum.',
                  terjemahan: 'Di antaranya ada empat bulan yang dimuliakan.',
                  keterangan: 'Bagian ayat ini menjelaskan keberadaan empat bulan haram dalam kalender Islam.',
                ),
                EdukasiDalil(
                  sumber: 'Sahih Muslim No. 1163',
                  arab: 'أَفْضَلُ الصِّيَامِ بَعْدَ رَمَضَانَ شَهْرُ اللَّهِ الْمُحَرَّمُ',
                  latin: 'Afḍaluṣ-ṣiyāmi ba‘da Ramaḍāna syahrullāhil-Muḥarram.',
                  terjemahan: 'Puasa yang paling utama setelah puasa Ramadan adalah puasa pada bulan Allah, Muharam.',
                  keterangan: 'Hadis ini menjelaskan keutamaan puasa pada bulan Muharam.',
                ),
              ],
              catatan: [
                'Empat bulan haram adalah Muharam, Rajab, Zulkaidah, dan Zulhijah.',
                'Bulan haram bukan berarti umat Islam hanya boleh beribadah pada bulan tersebut.',
                'Jangan mengaitkan amalan khusus dengan bulan tertentu tanpa dalil yang dapat dipertanggungjawabkan.',
              ],
              referensi: 'Al-Qur’an, QS. At-Taubah: 36; Sahih Muslim No. 1163.',
              materiTerkait: [
                'mengenal-kalender-hijriah',
                'keutamaan-sepuluh-zulhijah',
                'makna-idul-adha',
              ],
              blokKonten: [
                EdukasiBlokKonten(
                  jenis: 'paragraf',
                  judul: 'Apa Itu Bulan Haram?',
                  isi: 'Bulan haram adalah empat bulan dalam kalender Hijriah yang memiliki kehormatan khusus dalam Islam. Pada bulan-bulan ini, umat Islam diingatkan untuk lebih menjaga diri dari perbuatan dosa, permusuhan, dan tindakan zalim.',
                ),
                EdukasiBlokKonten(
                  jenis: 'dalil',
                  judul: 'Empat Bulan yang Dimuliakan',
                  bacaan: [
                    EdukasiDalil(
                      sumber: 'QS. At-Taubah: 36',
                      arab: 'مِنْهَآ اَرْبَعَةٌ حُرُمٌ',
                      latin: 'Minha arba‘atun hurum.',
                      terjemahan:
                          'Di antaranya ada empat bulan yang dimuliakan.',
                      keterangan: 'Ayat ini menerangkan adanya empat bulan yang memiliki kehormatan khusus dalam ketetapan Allah.',
                    ),
                  ],
                ),
                EdukasiBlokKonten(
                  jenis: 'daftar',
                  judul: 'Empat Bulan Haram',
                  items: [
                    'Muharram: bulan pertama dalam kalender Hijriah.',
                    'Rajab: bulan ketujuh dalam kalender Hijriah.',
                    'Zulkaidah: bulan kesebelas dalam kalender Hijriah.',
                    'Zulhijah: bulan kedua belas dalam kalender Hijriah.',
                  ],
                ),
                EdukasiBlokKonten(
                  jenis: 'paragraf',
                  judul: 'Keutamaan Menjaga Diri',
                  isi: 'Bulan-bulan haram menjadi pengingat agar umat Islam semakin berhati-hati dalam bertindak. Menjaga lisan, menghindari pertengkaran, menjauhi kezaliman, dan memperbanyak amal saleh merupakan bentuk usaha menghormati waktu yang dimuliakan Allah.',
                ),
                EdukasiBlokKonten(
                  jenis: 'paragraf',
                  judul: 'Amalan pada Bulan Muharram',
                  isi: 'Muharram merupakan salah satu bulan yang dianjurkan untuk memperbanyak ibadah. Salah satu amalan yang memiliki keutamaan khusus adalah puasa sunnah, termasuk puasa Asyura pada tanggal 10 Muharram. Puasa ini juga dianjurkan untuk disertai puasa tanggal 9 Muharram apabila memungkinkan.',
                ),
                EdukasiBlokKonten(
                  jenis: 'dalil',
                  judul: 'Keutamaan Puasa Muharram',
                  bacaan: [
                    EdukasiDalil(
                      sumber: 'HR. Muslim No. 1163',
                      arab: 'أَفْضَلُ الصِّيَامِ بَعْدَ رَمَضَانَ شَهْرُ اللَّهِ الْمُحَرَّمُ',
                      latin: 'Afdhalush-shiyaami ba‘da Ramadhaana syahrullaahil-Muharram.',
                      terjemahan: 'Puasa yang paling utama setelah puasa Ramadan adalah puasa pada bulan Allah, Muharram.',
                      keterangan: 'Hadis ini menjelaskan keutamaan memperbanyak puasa sunnah pada bulan Muharram.',
                    ),
                  ],
                ),
                EdukasiBlokKonten(
                  jenis: 'tips',
                  judul: 'Sikap yang Perlu Dijaga',
                  items: [
                    'Menjauhi perbuatan zalim terhadap diri sendiri maupun orang lain.',
                    'Memperbanyak amal saleh dan ibadah.',
                    'Menjaga hubungan baik dengan keluarga dan masyarakat.',
                    'Tidak membuat amalan khusus tanpa dasar yang jelas.',
                    'Memanfaatkan waktu untuk memperbaiki diri.',
                  ],
                ),
                EdukasiBlokKonten(
                  jenis: 'kesimpulan',
                  judul: 'Menghormati Bulan yang Dimuliakan',
                  isi: 'Empat bulan haram mengajarkan umat Islam untuk lebih menjaga perilaku dan meningkatkan ketakwaan. Kemuliaan bulan-bulan tersebut hendaknya menjadi pengingat untuk menjauhi dosa dan memperbanyak kebaikan.',
                ),
              ],
            ),
          ],
        ),
      ],
    ),

    EdukasiKategori(
      id: 'keluarga',
      judul: 'Keluarga & Kehidupan',
      deskripsi: 'Membangun keluarga harmonis dan kehidupan sosial yang berlandaskan nilai Islam.',
      pengantar: 'Kebaikan dalam Islam dimulai dari diri sendiri, kemudian tumbuh dalam keluarga dan lingkungan sekitar. Yuk, pelajari bagaimana Islam mengajarkan kasih sayang, tanggung jawab, dan kepedulian dalam kehidupan sehari-hari.',
      warna: '0xFFAD718D',
      ikon: 'family_restroom',
      subkategori: [
        // =====================================================
        // 1. PERNIKAHAN
        // =====================================================
        EdukasiSubkategori(
          id: 'keluarga-pernikahan',
          judul: 'Pernikahan',
          deskripsi:
              'Mengenal tujuan pernikahan dan tanggung jawab dalam keluarga.',
          materi: [
            EdukasiMateri(
              id: 'tujuan-pernikahan',
              judul: 'Tujuan Pernikahan dalam Islam',
              ringkasan: 'Pernikahan merupakan ikatan yang mulia untuk membangun kehidupan bersama berdasarkan kasih sayang, ketenangan, dan tanggung jawab.',
              pengantar: 'Dalam Islam, pernikahan bukan hanya tentang menyatukan dua orang, tetapi juga membangun hubungan yang saling mendukung dalam kebaikan.',
              pembahasan: [
                'Pernikahan merupakan salah satu bentuk ibadah dan jalan untuk membangun keluarga yang baik sesuai tuntunan agama.',
                'Salah satu tujuan pernikahan adalah membentuk keluarga yang sakinah, mawaddah, dan rahmah. Sakinah berarti ketenangan, mawaddah berarti kasih sayang, sedangkan rahmah berarti rasa kasih dan kepedulian.',
                'Pernikahan mengajarkan pasangan untuk saling menghormati, memahami kekurangan, menjaga kepercayaan, dan menyelesaikan permasalahan dengan cara yang baik.',
                'Suami dan istri memiliki tanggung jawab masing-masing dalam keluarga. Keduanya perlu membangun komunikasi, bekerja sama, dan saling membantu dalam menjalankan kehidupan rumah tangga.',
                'Islam mengajarkan agar hubungan pernikahan dijalani dengan cara yang baik, bukan dengan kekerasan, penghinaan, atau tindakan yang merugikan pasangan.',
                'Membangun keluarga yang harmonis membutuhkan kesabaran, kejujuran, tanggung jawab, dan kesediaan untuk terus belajar bersama.',
              ],
              dalil: [
                EdukasiDalil(
                  sumber: 'QS. Ar-Rum: 21',
                  arab: 'وَمِنْ اٰيٰتِهٖٓ اَنْ خَلَقَ لَكُمْ مِّنْ اَنْفُسِكُمْ اَزْوَاجًا لِّتَسْكُنُوْٓا اِلَيْهَا وَجَعَلَ بَيْنَكُمْ مَّوَدَّةً وَّرَحْمَةً',
                  latin: 'Wa min āyātihī an khalaqa lakum min anfusikum azwājal litaskunū ilaihā wa ja‘ala bainakum mawaddataw wa raḥmah.',
                  terjemahan: 'Di antara tanda-tanda (kebesaran)-Nya ialah bahwa Dia menciptakan pasangan-pasangan untukmu dari jenismu sendiri agar kamu merasa tenteram kepadanya. Dia menjadikan di antaramu rasa cinta dan kasih sayang.',
                  keterangan: 'Ayat ini menjelaskan tujuan pernikahan sebagai jalan membangun ketenangan dan kasih sayang.',
                ),
                EdukasiDalil(
                  sumber: 'QS. An-Nisa: 19',
                  arab: 'وَعَاشِرُوْهُنَّ بِالْمَعْرُوْفِ',
                  latin: 'Wa ‘āsyirūhunna bil-ma‘rūf.',
                  terjemahan: 'Pergaulilah mereka dengan cara yang patut.',
                  keterangan: 'Ayat ini mengajarkan pentingnya memperlakukan pasangan dengan baik.',
                ),
              ],
              catatan: [
                'Pernikahan memiliki ketentuan dan rukun yang harus dipenuhi menurut syariat.',
                'Hak dan kewajiban suami istri perlu dipahami secara seimbang.',
                'Hubungan rumah tangga harus dibangun dengan saling menghormati dan tidak melakukan kekerasan.',
                'Rincian hukum pernikahan dapat memiliki pembahasan fikih yang berbeda.',
              ],
              referensi: 'Al-Qur’an, QS. Ar-Rum: 21 dan QS. An-Nisa: 19; Kompilasi Hukum Islam.',
              materiTerkait: [
                'menghormati-sesama',
                'menjaga-amanah-diri',
                'akhlak-menjaga-lisan',
              ],
              blokKonten: [
                EdukasiBlokKonten(
                  jenis: 'paragraf',
                  judul: 'Pernikahan dalam Islam',
                  isi: 'Pernikahan merupakan ikatan yang mulia antara laki-laki dan perempuan untuk membangun kehidupan bersama sesuai tuntunan agama. Dalam Islam, pernikahan bukan hanya tentang menyatukan dua orang, tetapi juga menjadi jalan untuk membangun keluarga yang dipenuhi tanggung jawab, kasih sayang, dan kebaikan.',
                ),
                EdukasiBlokKonten(
                  jenis: 'paragraf',
                  judul: 'Membangun Keluarga Sakinah, Mawaddah, wa Rahmah',
                  isi: 'Salah satu tujuan pernikahan adalah membentuk keluarga yang sakinah, mawaddah, dan rahmah. Sakinah berarti ketenangan, mawaddah berarti cinta dan kasih sayang, sedangkan rahmah berarti rasa kasih, kepedulian, dan kelembutan. Ketiganya menjadi nilai penting dalam membangun hubungan rumah tangga.',
                ),
                EdukasiBlokKonten(
                  jenis: 'dalil',
                  judul: 'Tujuan Pernikahan',
                  bacaan: [
                    EdukasiDalil(
                      sumber: 'QS. Ar-Rum: 21',
                      arab: 'وَمِنْ اٰيٰتِهٖٓ اَنْ خَلَقَ لَكُمْ مِّنْ اَنْفُسِكُمْ اَزْوَاجًا لِّتَسْكُنُوْٓا اِلَيْهَا وَجَعَلَ بَيْنَكُمْ مَّوَدَّةً وَّرَحْمَةً',
                      latin: 'Wa min aayaatihii an khalaqa lakum min anfusikum azwaajal litaskunuu ilaihaa wa ja‘ala bainakum mawaddataw wa rahmah.',
                      terjemahan: 'Di antara tanda-tanda (kebesaran)-Nya ialah bahwa Dia menciptakan pasangan-pasangan untukmu dari jenismu sendiri agar kamu merasa tenteram kepadanya. Dia menjadikan di antaramu rasa cinta dan kasih sayang.',
                      keterangan: 'Ayat ini menjelaskan tujuan pernikahan sebagai jalan membangun ketenangan, cinta, dan kasih sayang.',
                    ),
                  ],
                ),
                EdukasiBlokKonten(
                  jenis: 'paragraf',
                  judul: 'Saling Menghormati dan Memahami',
                  isi: 'Kehidupan rumah tangga mempertemukan dua orang dengan karakter, kebiasaan, dan latar belakang yang mungkin berbeda. Karena itu, pasangan perlu belajar memahami kekurangan masing-masing, menjaga kepercayaan, berkomunikasi dengan baik, dan menyelesaikan permasalahan tanpa saling merendahkan.',
                ),
                EdukasiBlokKonten(
                  jenis: 'dalil',
                  judul: 'Memperlakukan Pasangan dengan Baik',
                  bacaan: [
                    EdukasiDalil(
                      sumber: 'QS. An-Nisa: 19',
                      arab: 'وَعَاشِرُوْهُنَّ بِالْمَعْرُوْفِ',
                      latin: 'Wa ‘aasyiruuhunna bil-ma‘ruuf.',
                      terjemahan: 'Pergaulilah mereka dengan cara yang patut.',
                      keterangan: 'Ayat ini mengajarkan pentingnya memperlakukan pasangan dengan baik dan penuh penghormatan.',
                    ),
                  ],
                ),
                EdukasiBlokKonten(
                  jenis: 'daftar',
                  judul: 'Nilai yang Perlu Dibangun dalam Pernikahan',
                  items: [
                    'Kejujuran dalam perkataan dan tindakan.',
                    'Kesetiaan serta menjaga kepercayaan pasangan.',
                    'Komunikasi terbuka ketika menghadapi masalah.',
                    'Saling membantu dalam tanggung jawab rumah tangga.',
                    'Kesabaran dalam menghadapi perbedaan.',
                    'Menghindari kekerasan, penghinaan, dan tindakan yang merugikan pasangan.',
                  ],
                ),
                EdukasiBlokKonten(
                  jenis: 'tips',
                  judul: 'Membangun Hubungan yang Sehat',
                  items: [
                    'Biasakan membicarakan masalah dengan tenang.',
                    'Hargai pendapat dan perasaan pasangan.',
                    'Jangan membiasakan menyimpan masalah hingga menjadi konflik besar.',
                    'Saling memberikan dukungan dalam kebaikan.',
                    'Jadikan agama sebagai pedoman dalam menjalani kehidupan keluarga.',
                  ],
                ),
                EdukasiBlokKonten(
                  jenis: 'kesimpulan',
                  judul: 'Pernikahan adalah Amanah',
                  isi: 'Pernikahan merupakan amanah yang perlu dijaga bersama. Keluarga yang baik tidak terbentuk secara instan, melainkan melalui kesabaran, kejujuran, kasih sayang, dan kesediaan untuk terus belajar serta memperbaiki diri.',
                ),
              ],
            ),
            EdukasiMateri(
              id: 'hak-dan-kewajiban-keluarga',
              judul: 'Hak dan Kewajiban dalam Keluarga',
              ringkasan: 'Keluarga yang harmonis dibangun melalui pemahaman hak, kewajiban, dan tanggung jawab setiap anggotanya.',
              pengantar: 'Setiap anggota keluarga memiliki peran penting. Dengan memahami tanggung jawab masing-masing, kehidupan keluarga dapat berjalan lebih baik.',
              pembahasan: [
                'Dalam keluarga, suami dan istri memiliki hak serta kewajiban yang perlu dijalankan dengan penuh tanggung jawab.',
                'Suami memiliki tanggung jawab memberikan nafkah dan perlindungan kepada keluarga sesuai kemampuan dan ketentuan agama.',
                'Istri dan suami sama-sama memiliki tanggung jawab menjaga kehormatan, kepercayaan, dan kebaikan rumah tangga.',
                'Islam mengajarkan musyawarah dalam menyelesaikan urusan keluarga, termasuk dalam hal pengasuhan dan pendidikan anak.',
                'Anak juga memiliki kewajiban untuk menghormati dan berbuat baik kepada orang tua selama tidak diperintahkan melakukan kemaksiatan.',
                'Pembagian peran dalam keluarga perlu dijalankan dengan saling membantu, menghargai kondisi masing-masing, dan tidak saling merendahkan.',
              ],
              dalil: [
                EdukasiDalil(
                  sumber: 'QS. Al-Baqarah: 233',
                  arab: 'وَعَلَى الْمَوْلُوْدِ لَهٗ رِزْقُهُنَّ وَكِسْوَتُهُنَّ بِالْمَعْرُوْفِ',
                  latin: 'Wa ‘alal-maulūdi lahū rizquhunna wa kiswatuhunna bil-ma‘rūf.',
                  terjemahan: 'Kewajiban ayah menanggung makan dan pakaian mereka dengan cara yang patut.',
                  keterangan: 'Ayat ini menjelaskan tanggung jawab pemberian nafkah dalam keluarga.',
                ),
                EdukasiDalil(
                  sumber: 'QS. An-Nisa: 36',
                  arab: 'وَاعْبُدُوا اللّٰهَ وَلَا تُشْرِكُوْا بِهٖ شَيْـًٔا وَّبِالْوَالِدَيْنِ اِحْسَانًا',
                  latin: 'Wa‘budullāha wa lā tusyrikū bihī syai’aw wa bil-wālidayni iḥsānā.',
                  terjemahan: 'Sembahlah Allah dan janganlah kamu mempersekutukan-Nya dengan sesuatu apa pun. Berbuat baiklah kepada kedua orang tua.',
                  keterangan: 'Ayat ini mengajarkan kewajiban berbuat baik kepada orang tua.',
                ),
              ],
              catatan: [
                'Tanggung jawab keluarga tidak hanya berupa materi, tetapi juga perhatian dan pendidikan.',
                'Kewajiban suami istri memiliki rincian dalam pembahasan fikih dan hukum keluarga.',
                'Berbuat baik kepada orang tua tetap harus berada dalam batas ketaatan kepada Allah.',
              ],
              referensi: 'Al-Qur’an, QS. Al-Baqarah: 233 dan QS. An-Nisa: 36; Sahih al-Bukhari No. 893.',
              materiTerkait: [
                'tujuan-pernikahan',
                'pendidikan-anak-dalam-islam',
                'menghormati-sesama',
              ],
              blokKonten: [
                EdukasiBlokKonten(
                  jenis: 'paragraf',
                  judul: 'Setiap Anggota Memiliki Peran',
                  isi: 'Keluarga yang harmonis dibangun melalui pemahaman terhadap hak, kewajiban, dan tanggung jawab setiap anggotanya. Suami, istri, dan anak memiliki peran masing-masing yang perlu dijalankan dengan saling menghormati dan membantu.',
                ),
                EdukasiBlokKonten(
                  jenis: 'paragraf',
                  judul: 'Tanggung Jawab Suami dan Istri',
                  isi: 'Dalam kehidupan rumah tangga, suami memiliki tanggung jawab memberikan nafkah dan perlindungan kepada keluarga sesuai kemampuan serta ketentuan agama. Suami dan istri juga sama-sama bertanggung jawab menjaga kehormatan, kepercayaan, dan kebaikan rumah tangga.',
                ),
                EdukasiBlokKonten(
                  jenis: 'daftar',
                  judul: 'Tanggung Jawab dalam Keluarga',
                  items: [
                    'Menjalankan peran masing-masing dengan penuh tanggung jawab.',
                    'Saling menghormati dan menjaga kehormatan anggota keluarga.',
                    'Memberikan perhatian dan dukungan satu sama lain.',
                    'Membangun komunikasi yang baik ketika mengambil keputusan.',
                    'Bekerja sama dalam pengasuhan dan pendidikan anak.',
                    'Menciptakan lingkungan rumah yang aman dan penuh kasih sayang.',
                  ],
                ),
                EdukasiBlokKonten(
                  jenis: 'paragraf',
                  judul: 'Kewajiban Anak kepada Orang Tua',
                  isi: 'Anak diperintahkan untuk menghormati dan berbuat baik kepada orang tua. Sikap tersebut dapat diwujudkan melalui tutur kata yang santun, membantu sesuai kemampuan, mendengarkan nasihat yang baik, serta mendoakan kedua orang tua. Ketaatan kepada orang tua tetap tidak berlaku apabila diperintahkan melakukan kemaksiatan.',
                ),
                EdukasiBlokKonten(
                  jenis: 'paragraf',
                  judul: 'Musyawarah dalam Keluarga',
                  isi: 'Setiap keluarga dapat menghadapi perbedaan pendapat atau persoalan. Islam mengajarkan pentingnya musyawarah agar keputusan dapat dibicarakan bersama. Urusan keluarga, termasuk pengasuhan dan pendidikan anak, sebaiknya dibangun melalui komunikasi dan kerja sama.',
                ),
                EdukasiBlokKonten(
                  jenis: 'dalil',
                  judul: 'Tanggung Jawab Menjaga Keluarga',
                  bacaan: [
                    EdukasiDalil(
                      sumber: 'QS. At-Tahrim: 6',
                      arab: 'يٰٓاَيُّهَا الَّذِيْنَ اٰمَنُوْا قُوْٓا اَنْفُسَكُمْ وَاَهْلِيْكُمْ نَارًا',
                      latin: 'Yaa ayyuhalladziina aamanuu quu anfusakum wa ahliikum naaran.',
                      terjemahan: 'Wahai orang-orang yang beriman, jagalah dirimu dan keluargamu dari api neraka.',
                      keterangan: 'Ayat ini menjadi pengingat tentang tanggung jawab menjaga dan membimbing keluarga.',
                    ),
                  ],
                ),
                EdukasiBlokKonten(
                  jenis: 'tips',
                  judul: 'Menjaga Keharmonisan Keluarga',
                  items: [
                    'Biasakan saling membantu tanpa merendahkan peran anggota keluarga.',
                    'Luangkan waktu untuk berbicara dan mendengarkan satu sama lain.',
                    'Selesaikan masalah melalui musyawarah.',
                    'Berikan perhatian terhadap kebutuhan setiap anggota keluarga.',
                    'Hindari kekerasan dan perlakukan anggota keluarga dengan hormat.',
                  ],
                ),
                EdukasiBlokKonten(
                  jenis: 'kesimpulan',
                  judul: 'Keluarga Dibangun dengan Kerja Sama',
                  isi: 'Keluarga yang baik bukan berarti tidak pernah menghadapi masalah. Keharmonisan tumbuh ketika setiap anggota memahami tanggung jawabnya, saling menghormati, dan bekerja sama dalam menjalankan kehidupan keluarga.',
                ),
              ],
            ),
          ],
        ),

        // =====================================================
        // 2. PENDIDIKAN ANAK
        // =====================================================
        EdukasiSubkategori(
          id: 'keluarga-anak',
          judul: 'Pendidikan Anak',
          deskripsi: 'Mengenal tanggung jawab orang tua dalam membimbing anak.',
          materi: [
            EdukasiMateri(
              id: 'pendidikan-anak-dalam-islam',
              judul: 'Pendidikan Anak dalam Islam',
              ringkasan: 'Pendidikan anak dalam Islam bertujuan membentuk generasi yang beriman, berakhlak baik, dan memiliki ilmu yang bermanfaat.',
              pengantar: 'Anak merupakan amanah yang perlu dijaga dan dibimbing. Pendidikan yang baik tidak hanya mengajarkan pengetahuan, tetapi juga menanamkan nilai keimanan dan akhlak.',
              pembahasan: [
                'Orang tua memiliki tanggung jawab untuk mendidik dan membimbing anak agar mengenal Allah, memahami ajaran agama, serta memiliki perilaku yang baik.',
                'Pendidikan agama dapat dimulai dari kebiasaan sederhana, seperti mengajarkan doa, mengenalkan Al-Qur’an, membiasakan salat, dan memberikan contoh perilaku terpuji.',
                'Kisah Luqman dalam Al-Qur’an memberikan contoh nasihat kepada anak, mulai dari pentingnya tauhid, berbakti kepada orang tua, mendirikan salat, hingga menjaga akhlak.',
                'Orang tua sebaiknya memberikan teladan melalui tindakan sehari-hari. Anak tidak hanya belajar dari nasihat, tetapi juga dari perilaku orang-orang di sekitarnya.',
                'Pendidikan anak perlu dilakukan dengan kesabaran, kelembutan, komunikasi yang baik, dan memperhatikan tahap perkembangan anak.',
                'Selain pendidikan agama, anak juga perlu memperoleh pendidikan umum, keterampilan, dan pengetahuan yang bermanfaat bagi kehidupan.',
              ],
              dalil: [
                EdukasiDalil(
                  sumber: 'QS. At-Tahrim: 6',
                  arab: 'يٰٓاَيُّهَا الَّذِيْنَ اٰمَنُوْا قُوْٓا اَنْفُسَكُمْ وَاَهْلِيْكُمْ نَارًا',
                  latin:
                      'Yā ayyuhal-lażīna āmanū qū anfusakum wa ahlīkum nārā.',
                  terjemahan: 'Wahai orang-orang yang beriman, jagalah dirimu dan keluargamu dari api neraka.',
                  keterangan: 'Ayat ini menjadi pengingat tentang tanggung jawab menjaga dan membimbing keluarga.',
                ),
                EdukasiDalil(
                  sumber: 'QS. Luqman: 13',
                  arab: 'يٰبُنَيَّ لَا تُشْرِكْ بِاللّٰهِۗ اِنَّ الشِّرْكَ لَظُلْمٌ عَظِيْمٌ',
                  latin: 'Yā bunayya lā tusyrik billāh, innasy-syirka laẓulmun ‘aẓīm.',
                  terjemahan: 'Wahai anakku, janganlah mempersekutukan Allah! Sesungguhnya mempersekutukan Allah benar-benar merupakan kezaliman yang besar.',
                  keterangan: 'Nasihat Luqman kepada anaknya tentang pentingnya menjaga tauhid.',
                ),
              ],
              catatan: [
                'Pendidikan anak merupakan tanggung jawab orang tua dan lingkungan yang mendukung.',
                'Berikan pendidikan sesuai usia dan kemampuan anak.',
                'Keteladanan dan kasih sayang merupakan bagian penting dari proses pendidikan.',
                'Hindari kekerasan dan penghinaan dalam mendidik anak.',
              ],
              referensi: 'Al-Qur’an, QS. At-Tahrim: 6 dan QS. Luqman: 13–19; Sahih al-Bukhari No. 893.',
              materiTerkait: [
                'hak-dan-kewajiban-keluarga',
                'muhasabah-diri',
                'akhlak-menjaga-lisan',
              ],
              blokKonten: [
                EdukasiBlokKonten(
                  jenis: 'paragraf',
                  judul: 'Pendidikan Anak adalah Amanah',
                  isi: 'Dalam Islam, anak merupakan amanah yang perlu dijaga dan dibimbing oleh orang tua. Pendidikan anak tidak hanya berfokus pada pengetahuan, tetapi juga mencakup pembentukan iman, akhlak, kebiasaan baik, dan tanggung jawab dalam kehidupan sehari-hari.',
                ),
                EdukasiBlokKonten(
                  jenis: 'paragraf',
                  judul: 'Mengenalkan Keimanan Sejak Dini',
                  isi: 'Anak perlu dikenalkan kepada Allah, ajaran agama, dan nilai kebaikan secara bertahap sesuai usia serta kemampuan mereka. Orang tua dapat memulai dengan mengajarkan doa sederhana, membiasakan ibadah, dan memberikan penjelasan yang mudah dipahami.',
                ),
                EdukasiBlokKonten(
                  jenis: 'dalil',
                  judul: 'Perintah Menjaga Keluarga',
                  bacaan: [
                    EdukasiDalil(
                      sumber: 'QS. At-Tahrim: 6',
                      arab: 'يٰٓاَيُّهَا الَّذِيْنَ اٰمَنُوْا قُوْٓا اَنْفُسَكُمْ وَاَهْلِيْكُمْ نَارًا',
                      latin: 'Yaa ayyuhalladziina aamanuu quu anfusakum wa ahliikum naaran.',
                      terjemahan: 'Wahai orang-orang yang beriman, jagalah dirimu dan keluargamu dari api neraka.',
                      keterangan: 'Ayat ini menjadi pengingat tentang tanggung jawab orang tua dalam membimbing keluarga.',
                    ),
                  ],
                ),
                EdukasiBlokKonten(
                  jenis: 'paragraf',
                  judul: 'Mengajarkan Tauhid dan Akhlak',
                  isi: 'Pendidikan agama perlu disertai pembentukan akhlak. Anak dapat diajarkan untuk berkata jujur, menghormati orang lain, bersikap sabar, dan bertanggung jawab. Nasihat yang disampaikan dengan lembut serta contoh nyata akan membantu anak memahami nilai-nilai tersebut.',
                ),
                EdukasiBlokKonten(
                  jenis: 'dalil',
                  judul: 'Nasihat Luqman kepada Anaknya',
                  bacaan: [
                    EdukasiDalil(
                      sumber: 'QS. Luqman: 13',
                      arab: 'يٰبُنَيَّ لَا تُشْرِكْ بِاللّٰهِۗ اِنَّ الشِّرْكَ لَظُلْمٌ عَظِيْمٌ',
                      latin: 'Yaa bunayya laa tusyrik billaah, innasy-syirka lazulmun ‘azhiim.',
                      terjemahan: 'Wahai anakku, janganlah mempersekutukan Allah! Sesungguhnya mempersekutukan Allah benar-benar merupakan kezaliman yang besar.',
                      keterangan: 'Nasihat Luqman kepada anaknya tentang pentingnya menjaga tauhid.',
                    ),
                  ],
                ),
                EdukasiBlokKonten(
                  jenis: 'daftar',
                  judul: 'Hal yang Perlu Diajarkan kepada Anak',
                  items: [
                    'Mengenal Allah dan dasar-dasar keimanan.',
                    'Membiasakan salat dan ibadah sesuai tahap perkembangannya.',
                    'Berbicara jujur dan menjaga perkataan.',
                    'Menghormati orang tua, guru, dan orang lain.',
                    'Menjaga kebersihan dan kerapian diri.',
                    'Belajar bertanggung jawab atas tindakan sendiri.',
                    'Memiliki kepedulian terhadap lingkungan dan sesama.',
                  ],
                ),
                EdukasiBlokKonten(
                  jenis: 'paragraf',
                  judul: 'Pentingnya Keteladanan Orang Tua',
                  isi: 'Anak banyak belajar melalui apa yang dilihat dalam kehidupan sehari-hari. Karena itu, orang tua perlu berusaha menjadi contoh dalam beribadah, berbicara, bersikap, dan memperlakukan orang lain. Nasihat akan lebih mudah dipahami ketika disertai perilaku yang sesuai.',
                ),
                EdukasiBlokKonten(
                  jenis: 'tips',
                  judul: 'Mendidik Anak dengan Bijaksana',
                  items: [
                    'Sesuaikan penjelasan dengan usia dan kemampuan anak.',
                    'Berikan contoh nyata dalam kehidupan sehari-hari.',
                    'Dengarkan pertanyaan dan perasaan anak.',
                    'Berikan apresiasi terhadap usaha dan perilaku baiknya.',
                    'Tegur kesalahan dengan cara yang mendidik.',
                    'Hindari kekerasan, penghinaan, dan membanding-bandingkan anak.',
                  ],
                ),
                EdukasiBlokKonten(
                  jenis: 'kesimpulan',
                  judul: 'Membimbing dengan Ilmu dan Kasih Sayang',
                  isi: 'Pendidikan anak merupakan proses panjang yang membutuhkan kesabaran, ilmu, dan keteladanan. Dengan bimbingan yang baik, anak diharapkan tumbuh menjadi pribadi yang beriman, berakhlak, dan mampu membawa manfaat bagi orang lain.',
                ),
              ],
            ),
            EdukasiMateri(
              id: 'kasih-sayang-kepada-anak',
              judul: 'Kasih Sayang dan Keteladanan kepada Anak',
              ringkasan: 'Kasih sayang, perhatian, dan keteladanan merupakan bagian penting dalam membentuk karakter anak.',
              pengantar: 'Anak membutuhkan bimbingan sekaligus rasa aman. Sikap orang tua yang lembut dan penuh perhatian dapat membantu anak tumbuh dengan lebih baik.',
              pembahasan: [
                'Islam mengajarkan pentingnya memperlakukan anak dengan kasih sayang dan tidak meremehkan kebutuhan emosional mereka.',
                'Rasulullah memberikan teladan dalam menunjukkan kasih sayang kepada anak-anak, termasuk melalui sikap lembut dan perhatian.',
                'Orang tua dapat menunjukkan kasih sayang melalui komunikasi yang baik, mendengarkan cerita anak, memberikan perhatian, dan meluangkan waktu bersama.',
                'Ketika anak melakukan kesalahan, orang tua sebaiknya membimbing dengan cara yang mendidik, bukan langsung memberikan penghinaan atau kekerasan.',
                'Memberikan apresiasi atas usaha anak dapat membantu membangun kepercayaan diri dan semangat belajar.',
                'Kasih sayang tidak berarti membiarkan semua perilaku anak. Orang tua tetap perlu memberikan batasan dan arahan secara konsisten.',
              ],
              dalil: [
                EdukasiDalil(
                  sumber: 'Sahih Muslim No. 2318',
                  arab: 'مَنْ لَا يَرْحَمُ لَا يُرْحَمُ',
                  latin: 'Man lā yarḥam lā yurḥam.',
                  terjemahan: 'Siapa yang tidak menyayangi, maka ia tidak akan disayangi.',
                  keterangan: 'Hadis ini mengajarkan pentingnya memiliki sifat kasih sayang.',
                ),
                EdukasiDalil(
                  sumber: 'QS. Ali Imran: 159',
                  arab: 'فَبِمَا رَحْمَةٍ مِّنَ اللّٰهِ لِنْتَ لَهُمْ',
                  latin: 'Fabimā raḥmatim minallāhi linta lahum.',
                  terjemahan: 'Maka, berkat rahmat Allah engkau (Nabi Muhammad) berlaku lemah lembut terhadap mereka.',
                  keterangan: 'Ayat ini mengajarkan nilai kelembutan dalam membimbing dan berinteraksi dengan orang lain.',
                ),
              ],
              catatan: [
                'Kasih sayang perlu disertai tanggung jawab dan batasan yang jelas.',
                'Setiap anak memiliki karakter dan kebutuhan perkembangan yang berbeda.',
                'Jangan menjadikan kekerasan sebagai metode utama dalam mendidik anak.',
              ],
              referensi:
                  'Sahih Muslim No. 2318; Al-Qur’an, QS. Ali Imran: 159.',
              materiTerkait: [
                'pendidikan-anak-dalam-islam',
                'menghormati-sesama',
                'akhlak-menjaga-lisan',
              ],
              blokKonten: [
                EdukasiBlokKonten(
                  jenis: 'paragraf',
                  judul: 'Anak Membutuhkan Kasih Sayang',
                  isi: 'Kasih sayang merupakan bagian penting dalam kehidupan anak. Selain kebutuhan fisik dan pendidikan, anak juga membutuhkan perhatian, rasa aman, dan dukungan emosional dari orang tua. Sikap penuh kasih membantu anak merasa dihargai dan diterima.',
                ),
                EdukasiBlokKonten(
                  jenis: 'paragraf',
                  judul: 'Teladan Rasulullah dalam Menyayangi Anak',
                  isi: 'Rasulullah memberikan teladan dalam memperlakukan anak-anak dengan lembut dan penuh perhatian. Beliau menunjukkan kasih sayang melalui sikap, perkataan, dan kedekatan dengan anak-anak. Teladan ini mengajarkan bahwa kelembutan bukan tanda kelemahan, melainkan bagian dari akhlak yang baik.',
                ),
                EdukasiBlokKonten(
                  jenis: 'dalil',
                  judul: 'Pentingnya Kasih Sayang',
                  bacaan: [
                    EdukasiDalil(
                      sumber: 'Sahih Muslim No. 2318',
                      arab: 'مَنْ لَا يَرْحَمُ لَا يُرْحَمُ',
                      latin: 'Man laa yarham laa yurham.',
                      terjemahan: 'Siapa yang tidak menyayangi, maka ia tidak akan disayangi.',
                      keterangan: 'Hadis ini mengajarkan pentingnya memiliki sifat kasih sayang.',
                    ),
                  ],
                ),
                EdukasiBlokKonten(
                  jenis: 'daftar',
                  judul: 'Cara Menunjukkan Kasih Sayang kepada Anak',
                  items: [
                    'Mendengarkan cerita dan pendapat anak.',
                    'Meluangkan waktu untuk bermain dan belajar bersama.',
                    'Memberikan perhatian ketika anak membutuhkan bantuan.',
                    'Mengucapkan kata-kata yang baik dan membangun semangat.',
                    'Mengapresiasi usaha serta perkembangan anak.',
                    'Memberikan pelukan atau ungkapan kasih sayang yang membuat anak merasa aman.',
                  ],
                ),
                EdukasiBlokKonten(
                  jenis: 'paragraf',
                  judul: 'Membimbing tanpa Kekerasan',
                  isi: 'Ketika anak melakukan kesalahan, orang tua sebaiknya memberikan arahan dengan cara yang mendidik. Hindari penghinaan, ancaman, atau kekerasan. Jelaskan kesalahan yang dilakukan dan bantu anak memahami tindakan yang lebih baik untuk dilakukan.',
                ),
                EdukasiBlokKonten(
                  jenis: 'paragraf',
                  judul: 'Kasih Sayang Tetap Membutuhkan Batasan',
                  isi: 'Menyayangi anak bukan berarti membiarkan semua perilakunya. Orang tua tetap perlu memberikan aturan dan batasan yang jelas. Batasan yang disampaikan secara konsisten dan penuh pengertian membantu anak belajar disiplin serta memahami tanggung jawab.',
                ),
                EdukasiBlokKonten(
                  jenis: 'dalil',
                  judul: 'Bersikap Lemah Lembut',
                  bacaan: [
                    EdukasiDalil(
                      sumber: 'QS. Ali Imran: 159',
                      arab: 'فَبِمَا رَحْمَةٍ مِّنَ اللّٰهِ لِنْتَ لَهُمْ',
                      latin: 'Fabimaa rahmatim minallaahi linta lahum.',
                      terjemahan: 'Maka, berkat rahmat Allah engkau (Nabi Muhammad) berlaku lemah lembut terhadap mereka.',
                      keterangan: 'Ayat ini mengajarkan nilai kelembutan dalam membimbing dan berinteraksi dengan orang lain.',
                    ),
                  ],
                ),
                EdukasiBlokKonten(
                  jenis: 'tips',
                  judul: 'Membangun Kedekatan dengan Anak',
                  items: [
                    'Berikan perhatian tanpa harus menunggu anak meminta.',
                    'Jangan meremehkan perasaan atau ketakutan anak.',
                    'Hargai proses belajar dan perkembangan setiap anak.',
                    'Terapkan aturan secara konsisten dan masuk akal.',
                    'Jadilah tempat yang aman bagi anak untuk bercerita.',
                  ],
                ),
                EdukasiBlokKonten(
                  jenis: 'kesimpulan',
                  judul: 'Kasih Sayang Membentuk Karakter',
                  isi: 'Kasih sayang, perhatian, dan keteladanan merupakan bekal penting dalam pertumbuhan anak. Dengan bimbingan yang lembut tetapi tetap bertanggung jawab, orang tua dapat membantu anak tumbuh menjadi pribadi yang percaya diri, peduli, dan berakhlak baik.',
                ),
              ],
            ),
          ],
        ),

        // =====================================================
        // 3. KEHIDUPAN SOSIAL
        // =====================================================
        EdukasiSubkategori(
          id: 'keluarga-sosial',
          judul: 'Kehidupan Sosial',
          deskripsi: 'Menerapkan nilai Islam dalam hubungan dengan masyarakat.',
          materi: [
            EdukasiMateri(
              id: 'silaturahmi-dalam-islam',
              judul: 'Pentingnya Silaturahmi',
              ringkasan: 'Silaturahmi merupakan bentuk menjaga hubungan baik dengan keluarga, kerabat, dan orang-orang di sekitar.',
              pengantar: 'Manusia tidak hidup sendirian. Islam mengajarkan pentingnya menjaga hubungan baik agar kehidupan masyarakat dipenuhi kepedulian dan kebersamaan.',
              pembahasan: [
                'Silaturahmi merupakan salah satu bentuk kebaikan yang dianjurkan dalam Islam, terutama dalam menjaga hubungan dengan keluarga dan kerabat.',
                'Menjaga silaturahmi dapat dilakukan melalui kunjungan, komunikasi, saling membantu, memberikan perhatian, dan memaafkan kesalahan.',
                'Silaturahmi tidak hanya dilakukan ketika hari raya, tetapi dapat dijaga secara rutin dalam kehidupan sehari-hari.',
                'Perbedaan pendapat atau kesalahpahaman sebaiknya diselesaikan dengan komunikasi yang baik dan tidak langsung memutus hubungan.',
                'Membantu kerabat yang membutuhkan merupakan salah satu bentuk kepedulian sosial yang dapat mempererat hubungan kekeluargaan.',
                'Menjaga silaturahmi bukan berarti membiarkan tindakan yang membahayakan diri sendiri. Hubungan tetap dapat dijaga dengan batasan yang sehat dan cara yang bijaksana.',
              ],
              dalil: [
                EdukasiDalil(
                  sumber: 'QS. An-Nisa: 1',
                  arab: 'وَاتَّقُوا اللّٰهَ الَّذِيْ تَسَاۤءَلُوْنَ بِهٖ وَالْاَرْحَامَ',
                  latin: 'Wattaqullāhal-lażī tasā’alūna bihī wal-arḥām.',
                  terjemahan: 'Bertakwalah kepada Allah yang dengan nama-Nya kamu saling meminta, dan (peliharalah) hubungan kekeluargaan.',
                  keterangan: 'Ayat ini mengingatkan umat Islam untuk menjaga hubungan kekeluargaan.',
                ),
                EdukasiDalil(
                  sumber: 'Sahih al-Bukhari No. 5986',
                  arab: 'مَنْ كَانَ يُؤْمِنُ بِاللَّهِ وَالْيَوْمِ الْآخِرِ فَلْيَصِلْ رَحِمَهُ',
                  latin: 'Man kāna yu’minu billāhi wal-yaumil-ākhiri falyaṣil raḥimah.',
                  terjemahan: 'Barang siapa beriman kepada Allah dan hari akhir, hendaklah ia menyambung silaturahmi.',
                  keterangan: 'Hadis ini menjelaskan anjuran menjaga hubungan kekeluargaan.',
                ),
              ],
              catatan: [
                'Silaturahmi dapat dilakukan melalui berbagai cara selama membawa kebaikan.',
                'Jangan menunggu hari raya untuk menjaga hubungan dengan keluarga.',
                'Selesaikan perselisihan dengan cara yang baik dan bijaksana.',
              ],
              referensi:
                  'Al-Qur’an, QS. An-Nisa: 1; Sahih al-Bukhari No. 5986.',
              materiTerkait: [
                'menghormati-sesama',
                'adab-terhadap-tetangga',
                'tujuan-pernikahan',
              ],
              blokKonten: [
                EdukasiBlokKonten(
                  jenis: 'paragraf',
                  judul: 'Apa Itu Silaturahmi?',
                  isi: 'Silaturahmi merupakan usaha menjaga hubungan baik dengan keluarga, kerabat, dan orang-orang yang memiliki hubungan kekeluargaan. Dalam Islam, silaturahmi termasuk perbuatan baik yang dianjurkan karena dapat mempererat persaudaraan dan menumbuhkan kepedulian.',
                ),
                EdukasiBlokKonten(
                  jenis: 'paragraf',
                  judul: 'Silaturahmi Tidak Hanya saat Hari Raya',
                  isi: 'Menjaga silaturahmi tidak harus menunggu datangnya Idul Fitri atau acara keluarga. Hubungan baik dapat dijaga setiap waktu melalui komunikasi, kunjungan, perhatian, saling membantu, dan memaafkan kesalahan. Hal sederhana seperti menanyakan kabar keluarga juga dapat menjadi bentuk perhatian.',
                ),
                EdukasiBlokKonten(
                  jenis: 'dalil',
                  judul: 'Perintah Menjaga Hubungan Kekeluargaan',
                  bacaan: [
                    EdukasiDalil(
                      sumber: 'QS. An-Nisa: 1',
                      arab: 'وَاتَّقُوا اللّٰهَ الَّذِيْ تَسَاۤءَلُوْنَ بِهٖ وَالْاَرْحَامَ',
                      latin:
                          'Wattaqullahalladzii tasaa-aluuna bihii wal-arhaam.',
                      terjemahan: 'Bertakwalah kepada Allah yang dengan nama-Nya kamu saling meminta, dan (peliharalah) hubungan kekeluargaan.',
                      keterangan: 'Ayat ini mengingatkan umat Islam untuk menjaga hubungan kekeluargaan.',
                    ),
                  ],
                ),
                EdukasiBlokKonten(
                  jenis: 'dalil',
                  judul: 'Anjuran Menyambung Silaturahmi',
                  bacaan: [
                    EdukasiDalil(
                      sumber: 'Sahih al-Bukhari No. 5986',
                      arab: 'مَنْ كَانَ يُؤْمِنُ بِاللَّهِ وَالْيَوْمِ الْآخِرِ فَلْيَصِلْ رَحِمَهُ',
                      latin: 'Man kaana yu’minu billaahi wal-yaumil-aakhiri falyashil rahimah.',
                      terjemahan: 'Barang siapa beriman kepada Allah dan hari akhir, hendaklah ia menyambung silaturahmi.',
                      keterangan: 'Hadis ini menjelaskan anjuran menjaga hubungan kekeluargaan.',
                    ),
                  ],
                ),
                EdukasiBlokKonten(
                  jenis: 'daftar',
                  judul: 'Cara Menjaga Silaturahmi',
                  items: [
                    'Mengunjungi keluarga dan kerabat ketika memungkinkan.',
                    'Menghubungi keluarga untuk menanyakan kabar.',
                    'Membantu kerabat yang sedang mengalami kesulitan.',
                    'Memberikan perhatian kepada anggota keluarga yang membutuhkan.',
                    'Memaafkan kesalahan dan berusaha memperbaiki hubungan.',
                    'Menjaga komunikasi meskipun tinggal berjauhan.',
                  ],
                ),
                EdukasiBlokKonten(
                  jenis: 'paragraf',
                  judul: 'Menghadapi Perselisihan',
                  isi: 'Dalam hubungan keluarga, perbedaan pendapat dan kesalahpahaman dapat terjadi. Islam mengajarkan agar persoalan diselesaikan dengan cara yang baik, komunikasi yang santun, dan sikap saling menghargai. Menjaga silaturahmi juga dapat dilakukan dengan tetap memiliki batasan yang sehat apabila hubungan sedang menghadapi masalah.',
                ),
                EdukasiBlokKonten(
                  jenis: 'tips',
                  judul: 'Mulai dari Hal Sederhana',
                  items: [
                    'Luangkan waktu untuk menghubungi keluarga.',
                    'Jangan hanya datang ketika membutuhkan bantuan.',
                    'Biasakan mengucapkan salam dan menanyakan kabar.',
                    'Berikan bantuan sesuai kemampuan.',
                    'Jangan mudah memutus hubungan karena perbedaan pendapat.',
                  ],
                ),
                EdukasiBlokKonten(
                  jenis: 'kesimpulan',
                  judul: 'Silaturahmi Mempererat Persaudaraan',
                  isi: 'Silaturahmi mengajarkan pentingnya menjaga hubungan dengan keluarga dan kerabat. Melalui perhatian, komunikasi, kepedulian, dan sikap saling memaafkan, hubungan kekeluargaan dapat terjaga dengan lebih baik.',
                ),
              ],
            ),
            EdukasiMateri(
              id: 'hidup-bermasyarakat',
              judul: 'Adab Hidup Bermasyarakat',
              ringkasan: 'Islam mengajarkan umatnya untuk menjaga hubungan sosial, menghormati orang lain, dan saling membantu dalam kebaikan.',
              pengantar: 'Lingkungan yang baik terbentuk dari masyarakat yang saling menghargai. Setiap orang dapat berkontribusi melalui perilaku sederhana yang membawa manfaat.',
              pembahasan: [
                'Islam mengajarkan umat manusia untuk saling mengenal dan menghargai perbedaan. Perbedaan suku, bangsa, dan latar belakang bukan alasan untuk saling merendahkan.',
                'Menjaga lisan, tidak menyebarkan fitnah, dan tidak menyakiti orang lain merupakan bagian penting dari adab bermasyarakat.',
                'Umat Islam dianjurkan untuk saling membantu dalam kebaikan, seperti membantu tetangga, menjenguk orang sakit, dan memberikan bantuan kepada orang yang membutuhkan.',
                'Menjaga kebersihan lingkungan, tidak mengganggu ketenteraman, dan menghormati hak orang lain juga termasuk perilaku baik dalam kehidupan sosial.',
                'Ketika terjadi perbedaan pendapat, hendaknya setiap orang mengutamakan komunikasi yang santun dan tidak memaksakan kehendak.',
                'Masyarakat yang baik dibangun melalui kejujuran, kepedulian, keadilan, dan kesediaan untuk bekerja sama.',
              ],
              dalil: [
                EdukasiDalil(
                  sumber: 'QS. Al-Hujurat: 13',
                  arab: 'يٰٓاَيُّهَا النَّاسُ اِنَّا خَلَقْنٰكُمْ مِّنْ ذَكَرٍ وَّاُنْثٰى وَجَعَلْنٰكُمْ شُعُوْبًا وَّقَبَاۤىِٕلَ لِتَعَارَفُوْا',
                  latin: 'Yā ayyuhan-nāsu innā khalaqnākum min żakariw wa unṡā wa ja‘alnākum syu‘ūbaw wa qabā’ila lita‘ārafū.',
                  terjemahan: 'Wahai manusia, sesungguhnya Kami telah menciptakan kamu dari seorang laki-laki dan seorang perempuan. Kemudian, Kami menjadikan kamu berbangsa-bangsa dan bersuku-suku agar kamu saling mengenal.',
                  keterangan: 'Ayat ini mengajarkan bahwa perbedaan merupakan sarana untuk saling mengenal, bukan saling merendahkan.',
                ),
                EdukasiDalil(
                  sumber: 'QS. Al-Maidah: 2',
                  arab: 'وَتَعَاوَنُوْا عَلَى الْبِرِّ وَالتَّقْوٰى',
                  latin: 'Wa ta‘āwanū ‘alal-birri wat-taqwā.',
                  terjemahan: 'Tolong-menolonglah kamu dalam (mengerjakan) kebajikan dan takwa.',
                  keterangan: 'Ayat ini menjadi dasar pentingnya bekerja sama dalam kebaikan.',
                ),
                EdukasiDalil(
                  sumber: 'Sahih al-Bukhari No. 6018',
                  arab: 'فَلْيَقُلْ خَيْرًا أَوْ لِيَصْمُتْ',
                  latin: 'Fal-yaqul khairan au liyaṣmut.',
                  terjemahan: 'Hendaklah ia berkata baik atau diam.',
                  keterangan: 'Hadis ini mengajarkan pentingnya menjaga perkataan dalam hubungan sosial.',
                ),
              ],
              catatan: [
                'Menghormati orang lain tidak berarti harus menyetujui semua pendapatnya.',
                'Tolong-menolong dilakukan dalam hal yang baik dan tidak bertentangan dengan syariat.',
                'Menjaga lingkungan dan ketenteraman masyarakat merupakan tanggung jawab bersama.',
              ],
              referensi: 'Al-Qur’an, QS. Al-Hujurat: 13 dan QS. Al-Maidah: 2; Sahih al-Bukhari No. 6018.',
              materiTerkait: [
                'silaturahmi-dalam-islam',
                'menghormati-sesama',
                'adab-terhadap-tetangga',
              ],
              blokKonten: [
                EdukasiBlokKonten(
                  jenis: 'paragraf',
                  judul: 'Manusia Hidup Berdampingan',
                  isi: 'Manusia tidak dapat menjalani kehidupan sendirian. Setiap orang hidup berdampingan dengan keluarga, tetangga, dan masyarakat yang memiliki latar belakang berbeda. Islam mengajarkan umatnya untuk saling mengenal, menghormati, dan bekerja sama dalam kebaikan.',
                ),
                EdukasiBlokKonten(
                  jenis: 'dalil',
                  judul: 'Saling Mengenal dan Menghargai',
                  bacaan: [
                    EdukasiDalil(
                      sumber: 'QS. Al-Hujurat: 13',
                      arab: 'يٰٓاَيُّهَا النَّاسُ اِنَّا خَلَقْنٰكُمْ مِّنْ ذَكَرٍ وَّاُنْثٰى وَجَعَلْنٰكُمْ شُعُوْبًا وَّقَبَاۤىِٕلَ لِتَعَارَفُوْا',
                      latin: 'Yaa ayyuhan-naasu innaa khalaqnaakum min dzakariw wa untsaa wa ja‘alnaakum syu‘uubaw wa qabaa-ila lita‘aarafuu.',
                      terjemahan: 'Wahai manusia, sesungguhnya Kami telah menciptakan kamu dari seorang laki-laki dan seorang perempuan. Kemudian, Kami menjadikan kamu berbangsa-bangsa dan bersuku-suku agar kamu saling mengenal.',
                      keterangan: 'Ayat ini mengajarkan bahwa perbedaan latar belakang bukan alasan untuk saling merendahkan.',
                    ),
                  ],
                ),
                EdukasiBlokKonten(
                  jenis: 'paragraf',
                  judul: 'Menghormati Hak Orang Lain',
                  isi: 'Adab bermasyarakat dapat diwujudkan dengan menghormati hak orang lain, menjaga ketertiban, tidak mengganggu ketenteraman, serta menjaga kebersihan lingkungan. Setiap orang perlu memahami bahwa tindakan pribadi dapat memberikan pengaruh terhadap kenyamanan orang di sekitarnya.',
                ),
                EdukasiBlokKonten(
                  jenis: 'daftar',
                  judul: 'Adab dalam Kehidupan Bermasyarakat',
                  items: [
                    'Menghormati perbedaan suku, budaya, dan pendapat.',
                    'Menjaga lisan serta tidak menyebarkan fitnah.',
                    'Tidak merendahkan atau menghina orang lain.',
                    'Membantu tetangga dan masyarakat yang membutuhkan.',
                    'Menjaga kebersihan serta fasilitas umum.',
                    'Menghormati hak dan kenyamanan orang lain.',
                    'Menyelesaikan perbedaan pendapat dengan komunikasi yang santun.',
                  ],
                ),
                EdukasiBlokKonten(
                  jenis: 'paragraf',
                  judul: 'Saling Membantu dalam Kebaikan',
                  isi: 'Kepedulian sosial merupakan bagian penting dalam kehidupan bermasyarakat. Membantu tetangga, menjenguk orang sakit, memberikan bantuan kepada yang membutuhkan, dan ikut menjaga lingkungan merupakan contoh tindakan sederhana yang membawa manfaat bagi banyak orang.',
                ),
                EdukasiBlokKonten(
                  jenis: 'paragraf',
                  judul: 'Menjaga Lisan dan Sikap',
                  isi: 'Hubungan sosial dapat terganggu apabila seseorang terbiasa menyebarkan kabar yang belum jelas, memfitnah, atau berbicara dengan menyakiti perasaan orang lain. Karena itu, menjaga lisan dan mempertimbangkan dampak perkataan merupakan bagian penting dari adab bermasyarakat.',
                ),
                EdukasiBlokKonten(
                  jenis: 'tips',
                  judul: 'Menjadi Bagian dari Masyarakat yang Baik',
                  items: [
                    'Mulai dengan bersikap ramah kepada tetangga.',
                    'Ikut menjaga kebersihan lingkungan sekitar.',
                    'Berikan bantuan sesuai kemampuan.',
                    'Hormati pendapat orang lain meskipun berbeda.',
                    'Jangan menyebarkan informasi yang belum dipastikan kebenarannya.',
                    'Utamakan musyawarah ketika menghadapi persoalan bersama.',
                  ],
                ),
                EdukasiBlokKonten(
                  jenis: 'kesimpulan',
                  judul: 'Membangun Lingkungan yang Harmonis',
                  isi: 'Kehidupan masyarakat yang baik terbentuk melalui kejujuran, kepedulian, keadilan, dan kerja sama. Setiap orang dapat berkontribusi menciptakan lingkungan yang aman dan nyaman melalui perilaku sederhana yang dilakukan secara konsisten.',
                ),
              ],
            ),
          ],
        ),
      ],
    ),
  ];

  static EdukasiKategori? cariKategori(String id) {
    for (final item in kategori) {
      if (item.id == id) return item;
    }
    return null;
  }

  static EdukasiMateri? cariMateri(String id) {
    for (final kategoriItem in kategori) {
      for (final sub in kategoriItem.subkategori) {
        for (final materiItem in sub.materi) {
          if (materiItem.id == id) return materiItem;
        }
      }
    }
    return null;
  }
}
