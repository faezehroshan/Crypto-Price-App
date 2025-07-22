import 'package:flutter/material.dart';
import 'constant/constant.dart';
import 'network.dart';
import 'package:smooth_page_indicator/smooth_page_indicator.dart';
import 'package:crypto_font_icons/crypto_font_icons.dart';

class Crypto extends StatefulWidget {
  const Crypto({super.key});

  @override
  State<Crypto> createState() => _CryptoState();
}

class _CryptoState extends State<Crypto> {
  late final PageController pageController;
  final Network _networkService = const Network();
  @override
  void initState() {
    pageController = PageController();
    super.initState();
  }

  @override
  void dispose() {
    pageController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
        backgroundColor: const Color(0xff252222),
        appBar: AppBar(
            elevation: 5,
            backgroundColor: Colors.grey.shade900,
            centerTitle: true,
            title: const Row(
              crossAxisAlignment: CrossAxisAlignment.baseline,
              mainAxisAlignment: MainAxisAlignment.center,
              textBaseline: TextBaseline.alphabetic,
              children: [
                Text(
                  "Crypto",
                  style: TextStyle(
                      color: Colors.white, fontSize: 30, fontFamily: 'abril'),
                ),
                SizedBox(width: 5),
                Text("Currency",
                    style: TextStyle(
                        color: Colors.white,
                        fontSize: 28,
                        fontFamily: 'Josefin',
                        fontWeight: FontWeight.w900))
              ],
            )),
        body: FutureBuilder(
          future: _networkService.getData(url: priceUrl),
          builder: (context, snapshot) {
            if (!snapshot.hasData) {
              return Center(
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    CircularProgressIndicator(
                      color: Colors.grey.shade700,
                    ),
                    const SizedBox(
                      height: 5,
                    ),
                    Text(
                      "please waite...",
                      style: TextStyle(
                        fontSize: 20,
                        color: Colors.grey.shade700,
                      ),
                    )
                  ],
                ),
              );
            }
            final json = snapshot.data;
            return Column(
              children: [
                const SizedBox(
                  height: 10,
                ),
                SizedBox(
                  width: 400,
                  height: 200,
                  child: PageView(
                    controller: pageController,
                    children: [
                      CryptoCard(
                        title: "BTC",
                        icon: CryptoFontIcons.BTC,
                        openday: json["RAW"]["BTC"]["USD"]["OPENDAY"],
                        hightday: json["RAW"]["BTC"]["USD"]["HIGHDAY"],
                        lowday: json["RAW"]["BTC"]["USD"]["LOWDAY"],
                      ),
                      CryptoCard(
                        title: "USDT",
                        icon: CryptoFontIcons.USDT,
                        openday: json["RAW"]["USDT"]["USD"]["OPENDAY"],
                        hightday: json["RAW"]["USDT"]["USD"]["HIGHDAY"],
                        lowday: json["RAW"]["USDT"]["USD"]["LOWDAY"],
                      ),
                      CryptoCard(
                        title: "ETH",
                        icon: CryptoFontIcons.ETH,
                        openday: json["RAW"]["ETH"]["USD"]["OPENDAY"],
                        hightday: json["RAW"]["ETH"]["USD"]["HIGHDAY"],
                        lowday: json["RAW"]["ETH"]["USD"]["LOWDAY"],
                      ),
                    ],
                  ),
                ),
                const SizedBox(
                  height: 8,
                ),
                SmoothPageIndicator(
                  controller: pageController,
                  count: 3,
                  effect: WormEffect(
                      activeDotColor: Colors.white,
                      dotColor: Colors.grey.shade700),
                ),
                const SizedBox(
                  height: 15,
                ),
                const Text(
                  "Crypto",
                  style: TextStyle(
                      fontSize: 30, fontFamily: 'abril', color: Colors.white),
                ),
                const Divider(
                  color: Colors.white,
                  thickness: 1,
                  indent: 10,
                  endIndent: 10,
                ),
                ListCard(
                  title: "BTC",
                  price: json["RAW"]["BTC"]["USD"]["PRICE"],
                  minprice: json["RAW"]["BTC"]["USD"]["MEDIAN"],
                ),
                ListCard(
                  title: "USDT",
                  price: json["RAW"]["USDT"]["USD"]["PRICE"],
                  minprice: json["RAW"]["USDT"]["USD"]["MEDIAN"],
                ),
                ListCard(
                  title: "ETH",
                  price: json["RAW"]["ETH"]["USD"]["PRICE"],
                  minprice: json["RAW"]["ETH"]["USD"]["MEDIAN"],
                )
              ],
            );
          },
        ));
  }
}

class ListCard extends StatelessWidget {
  final String title;
  final num price;
  final num minprice;

  const ListCard({
    super.key,
    required this.title,
    required this.price,
    required this.minprice,
  });

  @override
  Widget build(BuildContext context) {
    return Card(
      color: const Color(0xff272727),
      child: Padding(
          padding: const EdgeInsets.symmetric(vertical: 5.0),
          child: ListTile(
            leading: const Icon(
              Icons.history,
              size: 30,
              color: Colors.white,
            ),
            title: Text(
              title,
              style: const TextStyle(
                fontSize: 20,
                color: Colors.white,
                fontFamily: 'josefin',
              ),
            ),
            subtitle: Text(
              price.toStringAsFixed(2),
              style: const TextStyle(
                fontFamily: 'abril',
                fontSize: 18,
                color: Colors.white,
              ),
            ),
            trailing: Text(
              minprice.toStringAsFixed(2),
              style: const TextStyle(
                fontFamily: 'abril',
                color: Colors.white,
                fontSize: 23,
              ),
            ),
          )),
    );
  }
}

class CryptoCard extends StatelessWidget {
  final IconData icon;
  final String title;
  final num openday;
  final num lowday;
  final num hightday;
  const CryptoCard({
    super.key,
    required this.icon,
    required this.title,
    required this.openday,
    required this.lowday,
    required this.hightday,
  });

  @override
  Widget build(BuildContext context) {
    return SizedBox(
        height: 220,
        width: 440,
        child: Card(
          elevation: 10,
          color: const Color(0xff272727),
          child: Column(
            children: [
              Icon(
                icon,
                color: Colors.grey.shade200,
                size: 30,
              ),
              const SizedBox(
                height: 5,
              ),
              Text(
                title,
                style: TextStyle(
                    color: Colors.grey.shade200,
                    fontFamily: 'abril',
                    fontSize: 30),
              ),
              const SizedBox(
                height: 5,
              ),
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceAround,
                children: [
                  PriceClmn(
                    title: "High Day",
                    price: hightday,
                  ),
                  PriceClmn(
                    title: "Open Day",
                    price: openday,
                  ),
                  PriceClmn(
                    title: "Low Day",
                    price: lowday,
                  ),
                ],
              )
            ],
          ),
        ));
  }
}

class PriceClmn extends StatelessWidget {
  final String title;
  final num price;
  const PriceClmn({
    required this.price,
    required this.title,
    super.key,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Text(
          title,
          style: TextStyle(
            fontSize: 20,
            color: Colors.grey.shade200,
            fontFamily: 'abril',
          ),
        ),
        const SizedBox(
          height: 5,
        ),
        Text(price.toStringAsFixed(2),
            style: TextStyle(
              fontSize: 20,
              color: Colors.grey.shade200,
              fontFamily: 'Josefin',
            ))
      ],
    );
  }
}
