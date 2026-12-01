
class CalculatorBrain {
  CalculatorBrain({
    required this.height,
    required this.weight,
  });

  final int height;
  final int weight;

  double? _bmi;

  String calculateBMI() {
    _bmi = weight / ((height / 100) * (height / 100));
    return _bmi!.toStringAsFixed(1);
  }

  String getResult() {
    if (_bmi == null) {
      calculateBMI();
    }

    if (_bmi! >= 25) {
      return 'THỪA CÂN';
    } else if (_bmi! > 18.5) {
      return 'BÌNH THƯỜNG';
    } else {
      return 'THIẾU CÂN';
    }
  }

  String getInterpretation() {
    if (_bmi == null) {
      calculateBMI();
    }

    if (_bmi! >= 25) {
      return 'Bạn đang có cân nặng cao hơn mức bình thường. '
          'Hãy tập thể dục và duy trì chế độ ăn uống hợp lý.';
    } else if (_bmi! > 18.5) {
      return 'Bạn có cân nặng bình thường. Hãy tiếp tục duy trì nhé!';
    } else {
      return 'Bạn đang hơi gầy. Hãy ăn uống đầy đủ và bổ sung dinh dưỡng.';
    }
  }
}
