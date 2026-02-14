import 'package:flutter/material.dart';

class DetailScreen extends StatelessWidget {
  const DetailScreen({super.key});

  @override
  Widget build(BuildContext context) {
    const lime = Color(0xFFB7F000);

    return Scaffold(
      backgroundColor: const Color(0xFFF6F7F2),
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.all(16),
          child: Column(
            children: [
              // Top bar
              Row(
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
                    "Detail",
                    style: TextStyle(fontWeight: FontWeight.w800,fontSize: 20.0,color: Colors.black),
                  ),
                  const Spacer(),
                  const SizedBox(width: 40),
                ],
              ),

              const SizedBox(height: 14),

              // Image
              Container(
                height: 330,
                width: double.infinity,
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(34),
                  image: const DecorationImage(
                    image: AssetImage('images/img_3.png'),
                    fit: BoxFit.cover,
                  ),
                ),
              ),

              const SizedBox(height: 16),

              // id + bookmark
              Row(
                children: [
                  const Text(
                    "#14415",
                    style: TextStyle(
                      fontSize: 22.0,
                      color: lime,
                      fontWeight: FontWeight.w900,
                    ),
                  ),
                  const Spacer(),
                  Container(
                    width: 40,
                    height: 40,
                    decoration: BoxDecoration(
                      color: Colors.white,
                      borderRadius: BorderRadius.circular(14),
                    ),
                    child: const Icon(Icons.bookmark_border),
                  ),
                ],
              ),


              // title + info row
              Row(
                children: const [
                  Expanded(
                    child: Text(
                      "Hypebest Apes B",
                      style: TextStyle(fontSize: 20, fontWeight: FontWeight.w500,color: Colors.black),
                    ),
                  ),
                ],
              ),

              const SizedBox(height: 8),

              Row(
                children: const [
                  Text("125 Sold", style: TextStyle(fontSize: 11, color: Color(0xFF8A8A8A))),
                  SizedBox(width: 14),
                  Icon(Icons.access_time, size: 14, color: Color(0xFF8A8A8A)),
                  SizedBox(width: 6),
                  Text("0h 23m 32s", style: TextStyle(fontSize: 11, color: Color(0xFF8A8A8A))),
                ],
              ),

              const SizedBox(height: 12),
              const Divider(height: 1),

              const SizedBox(height: 12),

              // Description
              const Align(
                alignment: Alignment.centerLeft,
                child: Text(
                  "Description",
                  style: TextStyle(fontWeight: FontWeight.w500,color: Colors.black,fontSize: 20.0),
                ),
              ),
              const SizedBox(height: 8),
              const Align(
                alignment: Alignment.centerLeft,
                child: Text(
                  "Each Apes NFT is a unique masterpiece, and\ncrafted by artists around the globe.",
                  style: TextStyle(fontSize: 13, color: Color(0xFF8A8A8A)),
                ),
              ),

              const Spacer(),

              // Bottom price + button
              Row(
                children: [
                  const Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text("Price", style: TextStyle(fontSize: 12, color: Color(0xFF8A8A8A))),
                      SizedBox(height: 6),
                      Text("2.23 ETH", style: TextStyle(fontSize: 18, fontWeight: FontWeight.w900)),
                    ],
                  ),
                  const Spacer(),
                  Container(
                    padding: const EdgeInsets.symmetric(horizontal: 22, vertical: 14),
                    decoration: BoxDecoration(
                      color: Colors.black,
                      borderRadius: BorderRadius.circular(20),
                    ),
                    child: const Row(
                      children: [
                        Icon(Icons.local_offer_outlined, color: Colors.white, size: 16),
                        SizedBox(width: 10),
                        Text(
                          "Place Bid",
                          style: TextStyle(color: Colors.white, fontWeight: FontWeight.w800),
                        ),
                      ],
                    ),
                  ),
                ],
              ),

              const SizedBox(height: 8),
            ],
          ),
        ),
      ),
    );
  }
}
