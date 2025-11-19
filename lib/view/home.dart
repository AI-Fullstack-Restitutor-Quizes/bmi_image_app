import 'package:bmi_image_app/resticustoms.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'dart:math';

class Home extends StatefulWidget {
  const Home({super.key});

  @override
  State<Home> createState() => _HomeState();
}

class _HomeState extends State<Home> {
  //  Property
  late FixedExtentScrollController controller1;
  late FixedExtentScrollController controller2;
  late int inputHeight;
  late int inputWeight;
  late double finalBMIresult;
  late String finalBMIText;
  late String finalBMIImageAddress;
  late List<String> bmiResult;
  late List<String> bmiImages;
  late int randomOne;
  late int randomTwo;
  late int randomThree;

  @override
  void initState() {
    super.initState();
    finalBMIText = '입력전';
    inputHeight = 160;
    inputWeight = 60;
    controller1 = FixedExtentScrollController(initialItem: inputHeight - 150);
    controller2 = FixedExtentScrollController(initialItem: inputWeight - 30);
    bmiResult = ['고도 비만', '비만', '과체중', '정상 체중', '저체중'];
    bmiImages = [
      'images/obese.png',
      'images/overweight.png',
      'images/risk.png',
      'images/normal.png',
      'images/underweight.png',
    ];
    bmiCalcuation(inputHeight, inputWeight);
    randomOne = 0;
    randomTwo = 0;
  }

  @override
  void dispose() {
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: restiApB(appBarText: 'BMI 계산기'),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            restiButtons(
              onPressed: () {
                randomOne = Random().nextInt(50);
                randomTwo = Random().nextInt(100);
                inputHeight = randomOne;
                inputWeight = randomTwo;
                controller1.animateToItem(
                  randomOne,
                  duration: Duration(milliseconds: 500),
                  curve: Curves.easeOut,
                );

                controller2.animateToItem(
                  randomTwo,
                  duration: Duration(milliseconds: 500),
                  curve: Curves.easeOut,
                );
                bmiCalcuation(inputHeight, inputWeight);
                setState(() {});
              },
              buttonText: '신장, 몸무게 랜덤으로 설정',
            ),
            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    textBS(text: '신장 (cm)'),
                    SizedBox(
                      width: 200,
                      height: 200,
                      child: CupertinoPicker(
                        scrollController: controller1,
                        itemExtent: 50,
                        onSelectedItemChanged: (value) {
                          inputHeight = value + 150;
                          bmiCalcuation(inputHeight, inputWeight);
                        },
                        children: List.generate(50, (index) {
                          return Center(child: textBS(text: '${index + 150}'));
                        }),
                      ),
                    ),
                  ],
                ),
                Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    textBS(text: '체중 (kg)'),
                    SizedBox(
                      width: 200,
                      height: 200,
                      child: CupertinoPicker(
                        scrollController: controller2,
                        itemExtent: 50,
                        onSelectedItemChanged: (value) {
                          inputWeight = value + 30;
                          bmiCalcuation(inputHeight, inputWeight);
                        },
                        children: List.generate(100, (index) {
                          return Center(child: textBS(text: '${index + 30}'));
                        }),
                      ),
                    ),
                  ],
                ),
              ],
            ),
            Padding(
              padding: const EdgeInsets.fromLTRB(0, 50, 0, 0),
              child: Text(
                '귀하의 BMI지수는 ${finalBMIresult.toStringAsFixed(1)}이고 $finalBMIText입니다.',
                style: TextStyle(
                  color: Colors.red,
                  fontWeight: FontWeight.w500,
                  fontSize: 20,
                ),
              ),
            ),
            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Padding(
                  padding: const EdgeInsets.fromLTRB(0, 50, 0, 0),
                  child: Image.asset(finalBMIImageAddress, width: 350),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  } //  build

  //  class
  //  functions
  bmiCalcuation(int rawData1, int rawData2) {
    double height = rawData1 / 10;
    double weight = rawData2.toDouble();
    finalBMIresult =
        (((weight / (height * height)) * 1000).floorToDouble() / 10);
    bmiText();
    setState(() {});
  }

  bmiText() {
    if (finalBMIresult > 30) {
      finalBMIText = bmiResult[0];
      finalBMIImageAddress = bmiImages[0];
    } else if (finalBMIresult >= 25) {
      finalBMIText = bmiResult[1];
      finalBMIImageAddress = bmiImages[1];
    } else if (finalBMIresult >= 23) {
      finalBMIText = bmiResult[2];
      finalBMIImageAddress = bmiImages[2];
    } else if (finalBMIresult >= 18.5) {
      finalBMIText = bmiResult[3];
      finalBMIImageAddress = bmiImages[3];
    } else if (finalBMIresult >= 0) {
      finalBMIText = bmiResult[4];
      finalBMIImageAddress = bmiImages[4];
    } else {
      finalBMIText = '입력한 정보가 비정상';
    }
    setState(() {});
  }

  //  class_name new_variable_name1 = Class_name(variables if needed)
  //  (String, String, String) new_variable_name2 = new_variable_name1.Class_method
  //  ${newvariable_name2.$1}이런 식으로 사용
  //  (String, String, String) a,b,c = new_variable_name1.Class_method
} //  class
