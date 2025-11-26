import 'dart:io';
import 'package:ejercicios_unidad1/exercises.dart';

void main() {
  while (true) {
    print('=========================');
    print('   MENÚ DE EJERCICIOS   ');
    print('=========================');
    print('1. Positive Power');
    print('2. Double or Triple');
    print('3. Root or Square');
    print('4. Circle Perimeter');
    print('5. Midweek Day');
    print('6. Tax Calculator');
    print('7. Remainder Finder');
    print('8. Sum of Evens');
    print('9. Fraction Difference');
    print('10. String Length');
    print('11. Average of Four');
    print('12. Smallest of Five');
    print('13. Vowel Counter');
    print('14. Factorial Finder');
    print('15. InRange Validator');
    print('0. Salir');
    stdout.write('Elija una opción: ');

    String optionStr = stdin.readLineSync() ?? '';
    int? option = int.tryParse(optionStr);

    if (option == null) {
      print('Opción inválida.\n');
      continue;
    }

    if (option == 0) {
      print('Saliendo...');
      break;
    }

    switch (option) {
      case 1:
        _runPositivePower();
        break;
      case 2:
        _runDoubleOrTriple();
        break;
      case 3:
        _runRootOrSquare();
        break;
      case 4:
        _runCirclePerimeter();
        break;
      case 5:
        _runMidweekDay();
        break;
      case 6:
        _runTaxCalculator();
        break;
      case 7:
        _runRemainderFinder();
        break;
      case 8:
        _runSumOfEvens();
        break;
      case 9:
        _runFractionDifference();
        break;
      case 10:
        _runStringLength();
        break;
      case 11:
        _runAverageOfFour();
        break;
      case 12:
        _runSmallestOfFive();
        break;
      case 13:
        _runVowelCounter();
        break;
      case 14:
        _runFactorialFinder();
        break;
      case 15:
        _runInRangeValidator();
        break;
      default:
        print('Opción no válida.\n');
    }

    print(''); // línea en blanco
  }
}

void _runPositivePower() {
  stdout.write('Ingrese un número entero: ');
  int n = int.parse(stdin.readLineSync() ?? '0');
  String result = Exercises.positivePower(n);
  print('Resultado: $result');
}

void _runDoubleOrTriple() {
  stdout.write('Ingrese el primer número entero: ');
  int a = int.parse(stdin.readLineSync() ?? '0');
  stdout.write('Ingrese el segundo número entero: ');
  int b = int.parse(stdin.readLineSync() ?? '0');
  String result = Exercises.doubleOrTriple(a, b);
  print('Resultado: $result');
}

void _runRootOrSquare() {
  stdout.write('Ingrese un número entero: ');
  int n = int.parse(stdin.readLineSync() ?? '0');
  String result = Exercises.rootOrSquare(n);
  print('Resultado: $result');
}

void _runCirclePerimeter() {
  stdout.write('Ingrese el radio del círculo: ');
  double r = double.parse(stdin.readLineSync() ?? '0');
  String result = Exercises.circlePerimeter(r);
  print('Perímetro: $result');
}

void _runMidweekDay() {
  stdout.write('Ingrese un número entre 1 y 7: ');
  int d = int.parse(stdin.readLineSync() ?? '0');
  String result = Exercises.midweekDay(d);
  print('Resultado: $result');
}

void _runTaxCalculator() {
  stdout.write('Ingrese su salario anual: ');
  double s = double.parse(stdin.readLineSync() ?? '0');
  String result = Exercises.taxCalculator(s);
  print('Resultado: $result');
}

void _runRemainderFinder() {
  stdout.write('Ingrese el primer número entero: ');
  int a = int.parse(stdin.readLineSync() ?? '0');
  stdout.write('Ingrese el segundo número entero: ');
  int b = int.parse(stdin.readLineSync() ?? '1');
  String result = Exercises.remainderFinder(a, b);
  print('Residuo: $result');
}

void _runSumOfEvens() {
  String result = Exercises.sumOfEvens();
  print('La suma de pares entre 1 y 50 es: $result');
}

void _runFractionDifference() {
  stdout.write('Ingrese la primera fracción (ej: 1/2): ');
  String f1 = stdin.readLineSync() ?? '';
  stdout.write('Ingrese la segunda fracción (ej: 1/3): ');
  String f2 = stdin.readLineSync() ?? '';
  String result = Exercises.fractionDifference(f1, f2);
  print('Diferencia: $result');
}

void _runStringLength() {
  stdout.write('Ingrese una palabra: ');
  String word = stdin.readLineSync() ?? '';
  String result = Exercises.stringLength(word);
  print('Longitud: $result');
}

void _runAverageOfFour() {
  stdout.write('Ingrese el primer número: ');
  double a = double.parse(stdin.readLineSync() ?? '0');
  stdout.write('Ingrese el segundo número: ');
  double b = double.parse(stdin.readLineSync() ?? '0');
  stdout.write('Ingrese el tercer número: ');
  double c = double.parse(stdin.readLineSync() ?? '0');
  stdout.write('Ingrese el cuarto número: ');
  double d = double.parse(stdin.readLineSync() ?? '0');

  String result = Exercises.averageOfFour(a, b, c, d);
  print('Promedio: $result');
}

void _runSmallestOfFive() {
  List<double> nums = [];
  for (int i = 1; i <= 5; i++) {
    stdout.write('Ingrese el número $i: ');
    double n = double.parse(stdin.readLineSync() ?? '0');
    nums.add(n);
  }
  String result = Exercises.smallestOfFive(nums);
  print('El más pequeño es: $result');
}

void _runVowelCounter() {
  stdout.write('Ingrese una palabra: ');
  String word = stdin.readLineSync() ?? '';
  String result = Exercises.vowelCounter(word);
  print('Cantidad de vocales: $result');
}

void _runFactorialFinder() {
  stdout.write('Ingrese un número entero: ');
  int n = int.parse(stdin.readLineSync() ?? '0');
  String result = Exercises.factorialFinder(n);
  print('Factorial: $result');
}

void _runInRangeValidator() {
  stdout.write('Ingrese un número entero: ');
  int n = int.parse(stdin.readLineSync() ?? '0');
  String result = Exercises.inRangeValidator(n);
  print('Resultado: $result');
}
