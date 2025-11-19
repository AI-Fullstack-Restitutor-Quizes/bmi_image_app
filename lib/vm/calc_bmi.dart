//  VM View and Model
class CalcBmi {
  //  property
  late double doubleWeight;
  late double doubleHeight;

  //  constructor
  CalcBmi(String weight, String height) {
    doubleWeight = double.parse(weight);
    doubleHeight = double.parse(height) / 100;
  }
  //  method
  calcAction() {
    String bmiString = ''; //  BMI 분류
    String imageString = ''; //  BMI Image

    double bmi = double.parse(
      (doubleWeight / (doubleHeight * doubleHeight)).toStringAsFixed(1),
    );
    //  bmi별 분류 if문
    //  return (bmi 정보들 튜플처리)
  }
}
