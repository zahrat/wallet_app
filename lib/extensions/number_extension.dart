extension NumberExtension on double {
  String separateByComma() {
    try {
      final List<String> numArray = toString().split(".");
      String separatedValue = numArray[0].replaceAllMapped(
        RegExp(r'(\d{1,3})(?=(\d{3})+(?!\d))'),
        (Match m) => '${m[1]},',
      );
      if (numArray.length == 2) {
        return "$separatedValue${int.parse(numArray[1]) > 0 ? '.${numArray[1]}' : ''}";
      } else {
        return separatedValue;
      }
    } on Exception catch (e) {
      return "toString()";
    }
  }
}
