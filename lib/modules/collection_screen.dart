import 'package:flutter/material.dart';

class CollectionScreen extends StatelessWidget {
  const CollectionScreen({super.key});

  @override
  Widget build(BuildContext context) {
    const lime = Color(0xFFB7F000);
    const bg = Color(0xFFF6F7F2);
    List <String>images = [
      'images/img_1.png',
      'images/img_6.png',
      'images/img_3.png',
      'images/img_1.png',
      'images/img_6.png',
      'images/img_3.png',
    ];
    return Scaffold(
      backgroundColor: bg,
      body: SafeArea(
        child: Column(
          children: [
            // App Bar
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 10),
              child: Row(
                children: [
                  InkWell(
                    onTap: () => Navigator.pop(context),
                    child: Container(
                      width: 40,
                      height: 40,
                      decoration: BoxDecoration(
                        color: Colors.white,
                        borderRadius: BorderRadius.circular(14),
                      ),
                      child: const Icon(Icons.arrow_back_ios_new, size: 18),
                    ),
                  ),
                  const Spacer(),
                  const Text(
                    "Collection",
                    style: TextStyle(fontWeight: FontWeight.w800,
                        fontSize: 20.0,
                        color: Colors.black),
                  ),
                  const Spacer(),
                  const SizedBox(width: 40),
                ],
              ),
            ),

            // Content
            Expanded(
              child: ListView(
                padding: const EdgeInsets.symmetric(horizontal: 16),
                children: [
                  const SizedBox(height: 6),
                  // Banner + Avatar stack
                  Stack(
                    clipBehavior: Clip.none,
                    alignment: Alignment.center,
                    children: [
                      // Banner
                      Container(
                        height: 140,
                        width: double.infinity,
                        decoration: BoxDecoration(
                            color: const Color(0xFF1F1F1F),
                            borderRadius: BorderRadius.circular(26),
                            image: DecorationImage(image: AssetImage(
                                'images/img_4.png'))
                        ),
                      ),

                      // Avatar (over banner)
                      Positioned(
                        bottom: -34,
                        child: Container(
                          width: 86,
                          height: 86,
                          decoration: const BoxDecoration(
                            shape: BoxShape.circle,
                            color: Colors.white,
                          ),
                          child: Container(
                            decoration: const BoxDecoration(
                                shape: BoxShape.circle,
                                image: DecorationImage(
                                    image: AssetImage('images/img_5.png'))

                            ),

                          ),
                        ),
                      ),
                    ],
                  ),

                  const SizedBox(height: 46),

                  // Name + verified
                  Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: const [
                      Text(
                        "Darlene Robertson",
                        style: TextStyle(
                            fontSize: 16, fontWeight: FontWeight.w900),
                      ),
                      SizedBox(width: 6),
                      Icon(Icons.verified, size: 16, color: Color(0xFF2F7BFF)),
                    ],
                  ),

                  const SizedBox(height: 8),

                  // Bio
                  const Padding(
                    padding: EdgeInsets.symmetric(horizontal: 22),
                    child: Text(
                      "Each Apes NFT is a unique masterpiece, and\ncrafted by artists around the globe.",
                      textAlign: TextAlign.center,
                      style: TextStyle(
                          fontSize: 12, color: Color(0xFF8A8A8A), height: 1.35),
                    ),
                  ),

                  const SizedBox(height: 16),

                  // Stats
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                    children: const [
                      _Stat(title: "10.0K", sub: "Items"),
                      _Stat(title: "689.10K", sub: "Volume"),
                      _Stat(title: "13.99", sub: "Floor Price"),
                    ],
                  ),

                  const SizedBox(height: 16),

                  // Watchlist + more
                  Row(
                    children: [
                      Expanded(
                        child: Container(
                          padding: const EdgeInsets.symmetric(vertical: 14),
                          decoration: BoxDecoration(
                            color: lime,
                            borderRadius: BorderRadius.circular(18),
                          ),
                          child: const Row(
                            mainAxisAlignment: MainAxisAlignment.center,
                            children: [
                              Icon(Icons.add, size: 18),
                              SizedBox(width: 10),
                              Text("Watchlist", style: TextStyle(
                                  fontWeight: FontWeight.w900)),
                            ],
                          ),
                        ),
                      ),
                      const SizedBox(width: 12),
                      Container(
                        width: 46,
                        height: 46,
                        decoration: BoxDecoration(
                          color: Colors.white,
                          borderRadius: BorderRadius.circular(16),
                        ),
                        child: const Icon(Icons.more_horiz),
                      ),
                    ],
                  ),

                  const SizedBox(height: 18),

                  // Tabs
                  Row(
                    children: const [
                      Expanded(child: _Tab(active: true, text: "Item’s")),
                      Expanded(child: _Tab(active: false, text: "Activity")),
                    ],
                  ),

                  const SizedBox(height: 14),

                  // Grid
                  GridView.builder(
                    shrinkWrap: true,
                    physics: const NeverScrollableScrollPhysics(),
                    itemCount: 6,
                    gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                      crossAxisCount: 2,
                      crossAxisSpacing: 12,
                      mainAxisSpacing: 12,
                      childAspectRatio: 0.86,
                    ),
                    itemBuilder: (_, i) {
                      final id = 14415 + i;
                      return _NftGridCard(
                        id: id,
                        title: i.isEven ? "Hypebest Apes B" : "Hypebest Apes D",
                        // imagePath: "assets/images/img_${i+1}.png",
                        imagePath: images[i],
                      );
                    },
                  ),

                  const SizedBox(height: 18),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _Stat extends StatelessWidget {
  final String title;
  final String sub;

  const _Stat({required this.title, required this.sub});

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Text(title, style: const TextStyle(fontWeight: FontWeight.w900)),
        const SizedBox(height: 4),
        Text(sub,
            style: const TextStyle(fontSize: 12, color: Color(0xFF8A8A8A))),
      ],
    );
  }
}

class _Tab extends StatelessWidget {
  final bool active;
  final String text;

  const _Tab({required this.active, required this.text});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(vertical: 10),
      decoration: BoxDecoration(
        border: Border(
          bottom: BorderSide(
            color: active ? Colors.black : const Color(0xFFE0E0E0),
            width: 2,
          ),
        ),
      ),
      child: Text(
        text,
        textAlign: TextAlign.center,
        style: TextStyle(
          fontWeight: FontWeight.w900,
          color: active ? Colors.black : const Color(0xFF8A8A8A),
        ),
      ),
    );
  }
}

class _NftGridCard extends StatelessWidget {
  final int id;
  final String title;
  final String? imagePath; // لو null هيعمل placeholder

  const _NftGridCard({
    required this.id,
    required this.title,
    required this.imagePath,
  });

  @override
  Widget build(BuildContext context) {
    const lime = Color(0xFFB7F000);

    return Container(
      padding: const EdgeInsets.all(10),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(22),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Image area
          ClipRRect(
            borderRadius: BorderRadius.circular(18),
            child: SizedBox(
              height: 120,
              width: double.infinity,
              child: imagePath == null
                  ? Container(
                color: const Color(0xFFE6E7E1),
                child: const Center(
                  child: Icon(Icons.image_outlined, color: Color(0xFF9A9A9A)),
                ),
              )
                  : Image.asset(imagePath!, fit: BoxFit.cover),
            ),
          ),
          const SizedBox(height: 10),

          Text(
            "#$id",
            style: const TextStyle(fontSize: 11, color: Color(0xFF8A8A8A)),
          ),
          const SizedBox(height: 4),

          Row(
            children: [
              Expanded(
                child: Text(
                  title,
                  style: const TextStyle(fontWeight: FontWeight.w900),
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                ),
              ),
              const SizedBox(width: 6),
              Container(
                width: 8,
                height: 8,
                decoration: const BoxDecoration(
                  shape: BoxShape.circle,
                  color: lime,
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}
