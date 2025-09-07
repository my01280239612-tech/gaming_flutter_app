import 'dart:convert';
import 'package:flutter/material.dart';
import 'package:gaming_flutter/gaming/helpers/gModel.dart';
import 'package:gaming_flutter/gaming/widget/gWidget_horizonal.dart';
import 'package:gaming_flutter/gaming/widget/gWidget_vertical.dart';
import 'package:gaming_flutter/login_page.dart';
import 'package:gaming_flutter/pages/cart_page.dart';
import 'package:provider/provider.dart';
import 'package:gaming_flutter/models/cart_model.dart';
import 'package:http/http.dart' as http;

class Gamingapp extends StatefulWidget {
  const Gamingapp({super.key});

  @override
  State<Gamingapp> createState() => _GamingappState();
}

class _GamingappState extends State<Gamingapp> {
  List<GamingModel> articls = [];

  @override
  void initState() {
    super.initState();
    _fetchData();
  }

  @override
  Widget build(BuildContext context) {
    final cart = Provider.of<CartModel>(context);
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Colors.black,
        centerTitle: true,
        title: const Center(
          child: Text(
            "Games Store",
            style: TextStyle(fontSize: 20, fontWeight: FontWeight.w900, color: Colors.white),
          ),
        ),
        leading: IconButton(
          onPressed: () {},
          icon: const Icon(Icons.menu, color: Colors.white),
        ),
        actions: [
          IconButton(
            onPressed: () {
              Navigator.pushReplacement(context, MaterialPageRoute(builder: (context) => const LoginScreen()));
            },
            icon: const Icon(Icons.login, color: Colors.white),
          ),
          const SizedBox(width: 10),
          IconButton(
            onPressed: () {},
            icon: const Icon(Icons.notifications, color: Colors.white),
          ),
          const SizedBox(width: 5),
          Stack(
            children: [
              IconButton(
                onPressed: () {
                  Navigator.push(context, MaterialPageRoute(builder: (context) => CartPage() ));
                },
                icon: const Icon(Icons.shopping_cart, color: Colors.white),
              ),
              if (cart.items.isNotEmpty)
                Positioned(
                  right: 8,
                  top: 8,
                  child: Container(
                    padding: const EdgeInsets.all(2),
                    decoration: BoxDecoration(
                      color: Colors.red,
                      borderRadius: BorderRadius.circular(10),
                    ),
                    constraints: const BoxConstraints(
                      minWidth: 16,
                      minHeight: 16,
                    ),
                    child: Text(
                      '${cart.items.length}',
                      style: const TextStyle(
                        color: Colors.white,
                        fontSize: 10,
                        fontWeight: FontWeight.bold,
                      ),
                      textAlign: TextAlign.center,
                    ),
                  ),
                ),
            ],
          ),
          const SizedBox(width: 5),
          const SizedBox(
            width: 45,
            height: 45,
            child: CircleAvatar(
              radius: 25,
              backgroundImage: NetworkImage(
                "https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcRp3oDKUKzfgX6tHRBmZmJtYfreRpTpyDnPWQ&s",
              ),
            ),
          ),
          const SizedBox(width: 5),
        ],
      ),
      body: articls.isEmpty
          ? const Center(child: CircularProgressIndicator())
          : SingleChildScrollView(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const SizedBox(height: 15),
                  Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 15),
                    child: Row(
                      children: [
                        const Icon(
                          Icons.trending_up,
                          color: Colors.orange,
                          size: 24,
                        ),
                        const SizedBox(width: 8),
                        Text(
                          "Most Popular Games",
                          style: TextStyle(
                            fontSize: 18,
                            fontWeight: FontWeight.bold,
                            color: Colors.grey[400],
                          ),
                        ),
                      ],
                    ),
                  ),
                  const SizedBox(height: 10),
                  SizedBox(
                    height: 250,
                    child: ListView.builder(
                      scrollDirection: Axis.horizontal,
                      padding: const EdgeInsets.symmetric(horizontal: 15),
                      itemCount: articls.length,
                      itemBuilder: (context, index) {
                        return Row(
                          children: [
                            GamingWidget(gamingModel: articls[index]),
                            const SizedBox(width: 15),
                          ],
                        );
                      },
                    ),
                  ),
                  const SizedBox(height: 25),
                  Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 15),
                    child: Row(
                      children: [
                        Icon(
                          Icons.videogame_asset,
                          color: Colors.blue[600],
                          size: 24,
                        ),
                        const SizedBox(width: 8),
                        Text(
                          "All Games",
                          style: TextStyle(
                            fontSize: 18,
                            fontWeight: FontWeight.bold,
                            color: Colors.grey[400],
                          ),
                        ),
                      ],
                    ),
                  ),
                  const SizedBox(height: 10),
                  ListView.builder(
                    shrinkWrap: true,
                    physics: const NeverScrollableScrollPhysics(),
                    itemCount: (articls.length / 2).ceil(),
                    itemBuilder: (context, index) {
                      GamingModel? leftGame = articls[index * 2];
                      GamingModel? rightGame = (index * 2 + 1 < articls.length) ? articls[index * 2 + 1] : null;
                      return Column(
                        children: [
                          GamingWidget2(
                            leftGame: leftGame,
                            rightGame: rightGame,
                          ),
                          const SizedBox(height: 20),
                        ],
                      );
                    },
                  ),
                ],
              ),
            ),
    );
  }

  _fetchData() async {
    var response = await http.get(
      Uri.parse("https://www.freetogame.com/api/games"),
    );

    if (response.statusCode == 200) {
      var rawJson = response.body;
      var dataList = jsonDecode(rawJson) as List;
      List<GamingModel> loadedGames = dataList.map((e) => GamingModel.fromJson(e)).toList();
      setState(() {
        articls = loadedGames;
      });
    } else {
      print("Error: ${response.statusCode}");
    }
  }
}