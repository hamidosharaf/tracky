// ignore_for_file: non_constant_identifier_names, deprecated_member_use, no_leading_underscores_for_local_identifiers

import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:state_management/Providers/account_provider.dart';
import 'package:state_management/Views/add_transaction_page_view.dart';
import 'package:state_management/Views/all_accounts_page_view.dart';
import '../Utils/svg_icon_strings.dart';
import 'add_account_page_view.dart';
import 'expenses_list.dart';

class HomePage extends ConsumerStatefulWidget {
  const HomePage({super.key});

  @override
  ConsumerState<HomePage> createState() => _HomePageState();
}

String right_arrow_svg =
    '<svg width="17" height="16" viewBox="0 0 17 16" fill="none" xmlns="http://www.w3.org/2000/svg"><path d="M16.373 8C16.373 10.1217 15.5302 12.1566 14.0299 13.6569C12.5296 15.1571 10.4948 16 8.37305 16C7.32247 16 6.28218 15.7931 5.31158 15.391C4.34097 14.989 3.45906 14.3997 2.71619 13.6569C1.2159 12.1566 0.373047 10.1217 0.373047 8C0.373047 5.87827 1.2159 3.84344 2.71619 2.34315C4.21648 0.842855 6.25132 0 8.37305 0C9.42362 0 10.4639 0.206926 11.4345 0.608964C12.4051 1.011 13.287 1.60028 14.0299 2.34315C14.7728 3.08601 15.362 3.96793 15.7641 4.93853C16.1661 5.90914 16.373 6.94943 16.373 8ZM14.773 8C14.773 6.30261 14.0988 4.67475 12.8985 3.47452C11.6983 2.27428 10.0704 1.6 8.37305 1.6C6.67566 1.6 5.0478 2.27428 3.84756 3.47452C2.64733 4.67475 1.97305 6.30261 1.97305 8C1.97305 9.69739 2.64733 11.3253 3.84756 12.5255C5.0478 13.7257 6.67566 14.4 8.37305 14.4C10.0704 14.4 11.6983 13.7257 12.8985 12.5255C14.0988 11.3253 14.773 9.69739 14.773 8ZM5.65305 11.68L9.33305 8L5.65305 4.32L6.77305 3.2L11.573 8L6.77305 12.8L5.65305 11.68Z" fill="white" fill-opacity="0.6"/></svg>';

class _HomePageState extends ConsumerState<HomePage> {
  @override
  Widget build(BuildContext context) {
    final double _balance = ref.watch(accountProvider).gatTotalBalance;

    return Scaffold(
      resizeToAvoidBottomInset: false,
      backgroundColor: const Color(0xff00696c),
      floatingActionButton: FloatingActionButton(
        shape: const CircleBorder(),
        onPressed: () {
          if (ref.watch(accountProvider).atLeastOneAccount()) {
            Navigator.push(
                context,
                MaterialPageRoute(
                  builder: (context) => const AddTransactionPage(),
                ));
          } else {
            showDialog(
              context: context,
              builder: (context) {
                return AlertDialog(
                  shape: ContinuousRectangleBorder(
                      borderRadius: BorderRadius.circular(8)),
                  content: const Text(
                      'Sorry ! , Can\'t place an interaction when there is no at least one account '),
                  actions: [
                    TextButton(
                        onPressed: () {
                          Navigator.of(context).pop();
                        },
                        child: const Text(
                          "Close",
                          style: TextStyle(
                            color: Color(0xFF00696C),
                            fontSize: 12,
                            fontWeight: FontWeight.w400,
                          ),
                        )),
                    Container(
                      decoration: const BoxDecoration(
                          borderRadius: BorderRadius.all(Radius.circular(16)),
                          color: Color(0xFF00696c)),
                      child: TextButton(
                        onPressed: () {
                          Navigator.of(context).pop();
                          Navigator.of(context).push(MaterialPageRoute(
                            builder: (context) => const AddAccountPage(),
                          ));
                        },
                        child: const Padding(
                          padding:
                              EdgeInsets.symmetric(vertical: 6, horizontal: 8),
                          child: Text(
                            "Add an account",
                            style: TextStyle(
                                fontSize: 12,
                                fontWeight: FontWeight.w400,
                                color: Color.fromARGB(255, 250, 249, 246)),
                          ),
                        ),
                      ),
                    ),
                  ],
                );
              },
            );
          }
        },
        backgroundColor: const Color.fromARGB(255, 0, 105, 108),
        child: const Icon(
          Icons.add,
          size: 36,
          color: Colors.white,
        ),
      ),
      body: Column(
        children: [
          SizedBox(
            height: 220,
            child: Stack(
              children: [
                SizedBox(
                    height: 220,
                    child: CustomPaint(
                      size: const Size(373.4, 249.05),
                      painter: RPSCustomPainter(),
                    )),
                Padding(
                  padding: const EdgeInsets.symmetric(
                    horizontal: 16,
                  ),
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.center,
                    crossAxisAlignment: CrossAxisAlignment.center,
                    children: [
                      const SizedBox(
                        height: 30,
                      ),
                      Row(
                        children: [
                          const CircleAvatar(
                            radius: 22,
                            backgroundImage: AssetImage(
                              "assets/Images/Ellipse 1.png",
                            ),
                          ),
                          const Padding(
                            padding: EdgeInsets.only(left: 8),
                            child: Text(
                              "Hi , Alexa",
                              style: TextStyle(
                                  fontSize: 20,
                                  fontWeight: FontWeight.w700,
                                  color: Color.fromARGB(255, 250, 249, 246)),
                            ),
                          ),
                          Expanded(child: Container()),
                          InkWell(
                            onTap: () {},
                            child: SvgPicture.string(notifications_icon_string),
                          )
                        ],
                      ),
                      Expanded(child: Container()),
                      Padding(
                        padding: const EdgeInsets.only(bottom: 4),
                        child: Text(
                          'Available balance',
                          style: TextStyle(
                              color: const Color.fromARGB(255, 250, 249, 246)
                                  .withOpacity(.6),
                              fontSize: 16,
                              fontWeight: FontWeight.w600,
                              letterSpacing: .1),
                        ),
                      ),
                      Padding(
                        padding: const EdgeInsets.only(bottom: 4),
                        child: Text(
                          'E£ $_balance',
                          style: const TextStyle(
                              color: Color.fromARGB(255, 250, 249, 246),
                              fontSize: 36,
                              fontWeight: FontWeight.w600,
                              letterSpacing: .1),
                        ),
                      ),
                      InkWell(
                        onTap: () {
                          Navigator.push(
                              context,
                              MaterialPageRoute(
                                builder: (context) => const AllAccountsPage(),
                              ));
                        },
                        child: Row(
                          crossAxisAlignment: CrossAxisAlignment.center,
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            Center(
                              child: Text(
                                "See More",
                                style: TextStyle(
                                    color:
                                        const Color.fromARGB(255, 250, 249, 246)
                                            .withOpacity(.6),
                                    fontSize: 16,
                                    fontWeight: FontWeight.w600,
                                    letterSpacing: .1),
                              ),
                            ),
                            Padding(
                              padding: const EdgeInsets.only(left: 8.0),
                              child: SvgPicture.string(
                                right_arrow_svg,
                                width: 16,
                                height: 16,
                              ),
                            )
                          ],
                        ),
                      ),
                      const SizedBox(
                        height: 16,
                      )
                    ],
                  ),
                ),
              ],
            ),
          ),
          Expanded(
            child: Container(
                decoration: const BoxDecoration(
                    color: Color.fromARGB(255, 250, 249, 246),
                    borderRadius: BorderRadius.only(
                      topLeft: Radius.circular(36),
                      topRight: Radius.circular(36),
                    )),
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.start,
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Center(
                      child: Padding(
                        padding: const EdgeInsets.only(top: 16),
                        child: Row(
                          mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                          children: [
                            InkWell(
                              onTap: () {},
                              child: FuncionIcon(
                                  color:
                                      const Color(0xAA3CB5E5).withOpacity(.25),
                                  imgurl:
                                      'assets/icons/PNG/bill payment icon.png',
                                  title: "Bill Payment"),
                            ),
                            InkWell(
                              onTap: () {},
                              child: FuncionIcon(
                                  color:
                                      const Color(0xAAD4AF37).withOpacity(.25),
                                  imgurl:
                                      'assets/icons/PNG/send money icon.png',
                                  title: "Send Money"),
                            ),
                            InkWell(
                              onTap: () {},
                              child: FuncionIcon(
                                  color:
                                      const Color(0xAA0D969D).withOpacity(.25),
                                  imgurl: 'assets/icons/PNG/more icon.png',
                                  title: "More"),
                            )
                          ],
                        ),
                      ),
                    ),
                    Padding(
                      padding: const EdgeInsets.fromLTRB(16, 16, 16, 0),
                      child: Row(
                        children: [
                          const Text(
                            'Recent Transactions',
                            style: TextStyle(
                                color: Color.fromARGB(255, 41, 45, 50),
                                fontSize: 20,
                                fontWeight: FontWeight.w700,
                                letterSpacing: .1),
                          ),
                          Expanded(child: Container()),
                          TextButton(
                            onPressed: () {},
                            child: Text(
                              'See All',
                              style: TextStyle(
                                  color:
                                      const Color(0xff00696c).withOpacity(.6),
                                  fontSize: 14,
                                  fontWeight: FontWeight.w600,
                                  letterSpacing: .1),
                            ),
                          )
                        ],
                      ),
                    ),
                    const Expanded(child: ExpensesList()),
                  ],
                )),
          ),
        ],
      ),
    );
  }
}

class RPSCustomPainter extends CustomPainter {
  @override
  void paint(Canvas canvas, Size size) {
    Paint paint_0_fill = Paint()..style = PaintingStyle.fill;
    paint_0_fill.color = const Color(0xff00696c).withOpacity(1.0);
    canvas.drawRect(Rect.fromLTWH(0, 0, size.width, size.height), paint_0_fill);

    Path path_1 = Path();
    path_1.moveTo(373.4, 0.01);
    path_1.lineTo(373.4, 143.76999999999998);
    path_1.cubicTo(
        342.09, 150.60999999999999, 319.02, 167.67, 301.71, 186.10999999999999);
    path_1.cubicTo(273.84999999999997, 215.79, 260.94, 249.04999999999998,
        252.70999999999998, 249.04999999999998);
    path_1.cubicTo(252.64, 249.04999999999998, 252.57999999999998, 249.04,
        252.49999999999997, 249.04);
    path_1.cubicTo(248.10999999999999, 248.73999999999998, 226.80999999999997,
        248.6, 197.29999999999995, 248.54999999999998);
    path_1.cubicTo(141.30999999999995, 248.46999999999997, 55.75999999999996,
        248.74999999999997, -0.010000000000047748, 248.99999999999997);
    path_1.lineTo(-0.010000000000047748, 112.89);
    path_1.cubicTo(19.43999999999995, 109.44, 41.95999999999995, 109.76,
        58.119999999999955, 81.51);
    path_1.cubicTo(58.19999999999995, 81.37, 58.27999999999995, 81.23,
        58.37999999999995, 81.09);
    path_1.cubicTo(71.66, 59.3, 110.95, 4.5, 141.09, 0.01);
    path_1.lineTo(373.4, 0.01);
    path_1.close();

    Paint paint_1_fill = Paint()..style = PaintingStyle.fill;
    paint_1_fill.color = const Color(0xff000000).withOpacity(.1);
    canvas.drawPath(path_1, paint_1_fill);

    Path path_2 = Path();
    path_2.moveTo(184.35, 0);
    path_2.cubicTo(184.35, 0, 184.35, 0.01, 184.35, 0.01);
    path_2.cubicTo(174.1, 47.839999999999996, 131.45, 83.71000000000001, 80.38,
        83.71000000000001);
    path_2.cubicTo(72.27, 83.71000000000001, 64.36999999999999,
        82.80000000000001, 56.769999999999996, 81.09);
    path_2.cubicTo(34.32, 76.01, 14.56, 63.86, 0, 47.1);
    path_2.lineTo(0, 0);
    path_2.lineTo(184.35, 0);
    path_2.close();

    Paint paint_2_fill = Paint()..style = PaintingStyle.fill;
    paint_2_fill.color =
        const Color.fromRGBO(255, 255, 255, .05).withOpacity(.1);
    canvas.drawPath(path_2, paint_2_fill);

    Path path_3 = Path();
    path_3.moveTo(373.4, 227.71);
    path_3.lineTo(373.4, 249.05);
    path_3.lineTo(191.62999999999997, 249.05);
    path_3.cubicTo(191.69999999999996, 248.88000000000002, 191.77999999999997,
        248.71, 191.84999999999997, 248.55);
    path_3.cubicTo(208.48999999999995, 211.68, 245.66999999999996,
        186.01000000000002, 288.85999999999996, 186.01000000000002);
    path_3.cubicTo(290.36999999999995, 186.01000000000002, 291.86999999999995,
        186.04000000000002, 293.35999999999996, 186.11);
    path_3.cubicTo(325.99999999999994, 187.46, 354.8299999999999,
        203.47000000000003, 373.4, 227.71);
    path_3.close();

    Paint paint_3_fill = Paint()..style = PaintingStyle.fill;
    paint_3_fill.color =
        const Color.fromRGBO(255, 255, 255, .05).withOpacity(.1);
    canvas.drawPath(path_3, paint_3_fill);
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) {
    return true;
  }
}

// ignore: must_be_immutable
class FuncionIcon extends StatelessWidget {
  Color color;
  String title;
  String imgurl;
  FuncionIcon({
    Key? key,
    required this.color,
    required this.title,
    required this.imgurl,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Container(
            height: 60,
            width: 50,
            decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(15),
                color: color.withOpacity(.25)),
            child: Image.asset(imgurl)),
        Padding(
          padding: const EdgeInsets.only(top: 8.0),
          child: Text(
            title,
            style: const TextStyle(
                color: Color.fromARGB(255, 41, 45, 50),
                fontSize: 14,
                fontWeight: FontWeight.w400,
                letterSpacing: .1),
          ),
        )
      ],
    );
  }
}
