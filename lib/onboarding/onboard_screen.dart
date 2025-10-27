import 'package:dropme_task/shared/styles/colors.dart';
import 'package:flutter/material.dart';
import 'package:hexcolor/hexcolor.dart';
import 'package:smooth_page_indicator/smooth_page_indicator.dart';
import '../login/login_screen.dart';
import '../shared/components/components.dart';
import '../shared/network/local/cache_helper.dart';

class Model {
  String? image;
  String? title;
  String? body;

  Model({this.image, this.title, this.body});
}

class OnboardScreen extends StatefulWidget {
  const OnboardScreen({super.key});

  @override
  State<OnboardScreen> createState() => _OnboardScreenState();
}

class _OnboardScreenState extends State<OnboardScreen> {
  PageController controller = PageController();
  bool isLast = false;

  List<Model> onboardModel = [
    Model(
      image: 'assets/images/onboarding1.png',
      title: 'Welcome to Drop Me App',
      body:
          'Discover how RVMs promote eco-friendly practices. Together, we can make a positive impact on our environment',
    ),
    Model(
      image: 'assets/images/onboarding2.png',
      title: 'Recycle Smart: Your Guide to RVMs',
      body:
          'Engage with RVMs to reduce waste and conserve resources in our community. Your participation can inspire others and drive meaningful change!',
    ),
    Model(
      image: 'assets/images/onboarding3.png',
      title: 'Join the Recycling Revolution',
      body:
          'Learn how to effectively use RVMs to recycle containers and earn rewards. Making recycling easy and rewarding is just a few steps away',
    ),
  ];

  void storeDataCache() {
    CacheHelper.putData(key: 'onboarding', value: true).then((value) {
      navigateAndFinish(context: context, widget: LoginScreen());
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      resizeToAvoidBottomInset: false,
      appBar: AppBar(
        actions: [
          skipButton(
              name: 'SKIP',
              onPressed: () {
                storeDataCache();
              }),
        ],
      ),
      body: Column(
        children: [
          Flexible(
            child: PageView.builder(
              controller: controller,
              itemBuilder: (context, index) => onboardItem(onboardModel[index]),
              onPageChanged: (int index) {
                if (index == onboardModel.length - 1) {
                  setState(() {
                    isLast = true;
                  });
                } else {
                  setState(() {
                    isLast = false;
                  });
                }
              },
              itemCount: onboardModel.length,
            ),
          ),
          SmoothPageIndicator(
            controller: controller,
            effect: ColorTransitionEffect(
              dotHeight: 10.0,
              dotWidth: 10.0,
              activeDotColor: mainColor,
              dotColor: HexColor('#C2C2C2'),
              spacing: 5.0,
            ),
            count: onboardModel.length,
          ),
          SizedBox(
            height: 20.0,
          ),
          Padding(
            padding: const EdgeInsetsDirectional.only(
              bottom: 40.0,
              start: 18.0,
              end: 18.0,
            ),
            child: isLast
                ? defaultButton(
                    text: 'Done',
                    onPressed: () {
                      storeDataCache();
                    },
                  )
                : defaultButton(
                    text: 'Next',
                    onPressed: () {
                      controller.nextPage(
                        duration: Duration(milliseconds: 750),
                        curve: Curves.fastEaseInToSlowEaseOut,
                      );
                    },
                  ),
          ),
        ],
      ),
    );
  }
}

Widget onboardItem(Model model) => Column(
      children: [
        Image(
          image: AssetImage('${model.image}'),
          height: 400.0,
          width: double.infinity,
        ),
        SizedBox(
          height: 10.0,
        ),
        Padding(
          padding: const EdgeInsets.all(14.0),
          child: Column(
            children: [
              Text(
                '${model.title}',
                textAlign: TextAlign.center,
                style: TextStyle(fontWeight: FontWeight.bold, fontSize: 24.0),
              ),
              SizedBox(
                height: 15.0,
              ),
              Text(
                '${model.body}',
                textAlign: TextAlign.center,
                style: TextStyle(fontSize: 13.5, color: HexColor('#616161')),
              ),
            ],
          ),
        ),
      ],
    );
