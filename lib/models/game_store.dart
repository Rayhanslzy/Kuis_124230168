class GameStore {
  String name;
  String releaseDate;
  List<String> tags;
  String price;
  String about;
  List<String> imageUrls;
  String reviewAverage;
  String reviewCount;
  String linkStore;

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
  // Data game yang Anda berikan (sama persis)
  GameStore(
    name: 'Dying Light 2 Stay Human',
    releaseDate: '4 Feb, 2022',
    tags: ['Open World', 'Zombies', 'Parkour', 'Multiplayer'],
    price: 'Rp 849.000',
    about: 'Over twenty years ago in Harran, we fought the virus—and lost. Now, we are losing again. The City, one of the last large human settlements, is torn by conflict. Civilization has fallen back into the Dark Ages. And yet, we still have hope.',
    imageUrls: [
      'https://cdn.akamai.steamstatic.com/steam/apps/534380/header.jpg',
      'https://cdn.akamai.steamstatic.com/steam/apps/534380/ss_0ecb51b7f46b67ea48d0615124d9e134d7098cf8.jpg',
      'https://cdn.akamai.steamstatic.com/steam/apps/534380/ss_7721c3ab326828a313893bceae8a044678af18c0.jpg',
    ],
    reviewAverage: '78%',
    reviewCount: '81744',
    linkStore: 'https://store.steampowered.com/app/534380/Dying_Light_2_Stay_Human/',
  ),
  // ... data game lainnya (copy semua dari SC Anda)
];