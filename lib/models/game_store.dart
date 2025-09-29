// Class model untuk merepresentasikan data game
// Setiap instance dari class ini menyimpan informasi lengkap tentang satu game
class GameStore {
  // Properti untuk menyimpan nama game
  String name;
  // Properti untuk menyimpan tanggal rilis game dalam format string
  String releaseDate;
  // List untuk menyimpan tag atau kategori game, bisa berisi multiple values
  List<String> tags;
  // Properti untuk menyimpan harga game dalam format string
  String price;
  // Properti untuk menyimpan deskripsi lengkap tentang game
  String about;
  // List URL gambar game, bisa berisi multiple image URLs
  List<String> imageUrls;
  // Properti untuk menyimpan rating rata-rata dalam format persentase
  String reviewAverage;
  // Properti untuk menyimpan jumlah total review
  String reviewCount;
  // Properti untuk menyimpan link ke store game (Steam)
  String linkStore;

  // Constructor dengan required parameters
  // Memastikan semua data harus diisi saat membuat instance
  GameStore({
    required this.name,
    required this.releaseDate,
    required this.tags,
    required this.price,
    required this.about,
    required this.imageUrls,
    required this.reviewAverage,
    required this.reviewCount,
    required this.linkStore,
  });
}

List<GameStore> gameList = [
  GameStore(
    name: 'Alice In Borderland',
    releaseDate: '10 Desember 2020',
    tags: ['Laga', 'Thriller', 'Fiksi Ilmiah', 'Psychological'],
    price: 'Rp 40.000,00',
    about: 'Seorang gamer tanpa tujuan dan dua temannya terdampar di Tokyo paralel. Di sana, mereka dipaksa bertanding dalam serangkaian permainan sadis agar bisa bertahan hidup.',
    imageUrls: [
      'https://wallpapers.com/images/featured/alice-in-borderland-background-79olr58iub9u7zbl.webp',
    ],
    reviewAverage: '78%',
    reviewCount: '81744',
    linkStore: 'https://id.wikipedia.org/wiki/Alice_in_Borderland_(seri_televisi)',
  ),

  GameStore(
    name: 'Avenger: End Game',
    releaseDate: '22 April 2019',
    tags: ['Superhero', 'Action', 'Sci-Fi', 'Time Travel'],
    price: 'Rp 35.000,00',
    about: 'Melanjutkan Avengers Infinity War, dimana kejadian setelah Thanos berhasil mendapatkan semua infinity stones dan memusnahkan 50% semua mahluk hidup di alam semesta. Akankah para Avengers berhasil mengalahkan Thanos?',
    imageUrls: [
      'https://wallpapers.com/images/featured/avengers-endgame-mghdp4gaqzu4q4us.webp',
    ],
    reviewAverage: '84%',
    reviewCount: '120321',
    linkStore: 'https://id.wikipedia.org/wiki/Avengers:_Endgame',
  ),

GameStore(
    name: 'Avenger: End Game',
    releaseDate: '22 April 2019',
    tags: ['Superhero', 'Action', 'Sci-Fi', 'Time Travel'],
    price: 'Rp 35.000,00',
    about: 'Melanjutkan Avengers Infinity War, dimana kejadian setelah Thanos berhasil mendapatkan semua infinity stones dan memusnahkan 50% semua mahluk hidup di alam semesta. Akankah para Avengers berhasil mengalahkan Thanos?',
    imageUrls: [
      'https://wallpapers.com/images/featured/avengers-endgame-mghdp4gaqzu4q4us.webp',
    ],
    reviewAverage: '84%',
    reviewCount: '120321',
    linkStore: 'https://id.wikipedia.org/wiki/Avengers:_Endgame',
  ),
];