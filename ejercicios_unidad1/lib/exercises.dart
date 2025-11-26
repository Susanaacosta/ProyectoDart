import 'dart:math';

class Exercises {
  // Punto 1- Positive Power
  static String positivePower(int n) {
    if (n > 0) {
      return (n * n).toString();
    } else if (n == 0) {
      return '0';
    } else {
      return 'Número negativo.';
    }
  }

  // Punto 2- Double or Triple
  static String doubleOrTriple(int a, int b) {
    if (a > b) {
      return (a * 2).toString();
    } else if (a < b) {
      return (b * 3).toString();
    } else {
      return (a * 2).toString();
    }
  }

  // Punto 3- Root or Square
  static String rootOrSquare(int n) {
    if (n > 0) {
      return sqrt(n).toStringAsFixed(2);
    } else if (n == 0) {
      return '0';
    } else {
      return (n * n).toString();
    }
  }

  // Punto 4- Circle Perimeter
  static String circlePerimeter(double radius) {
    double p = 2 * pi * radius;
    return p.toStringAsFixed(2);
  }

  // Punto 5- Midweek Day
  static String midweekDay(int day) {
    switch (day) {
      case 1:
        return 'Lunes';
      case 2:
        return 'Martes';
      case 3:
        return 'Miércoles';
      case 4:
        return 'Jueves';
      case 5:
        return 'Viernes';
      default:
        return 'Número fuera del rango laboral.';
    }
  }

  // Punto 6- Tax Calculator
  static String taxCalculator(double salary) {
    if (salary > 12000) {
      double excedente = salary - 12000;
      double impuesto = excedente * 0.15;
      return impuesto.toStringAsFixed(2);
    } else {
      return 'No debe impuestos.';
    }
  }

  // Punto 7- Remainder Finder
  static String remainderFinder(int a, int b) {
    if (b == 0) {
      return 'No se puede dividir por cero.';
    }
    int r = a % b;
    return r.toString();
  }

  // Punto 8- Sum of Evens
  static String sumOfEvens() {
    int sum = 0;
    for (int i = 1; i <= 50; i++) {
      if (i % 2 == 0) {
        sum += i;
      }
    }
    return sum.toString();
  }

  // Punto 9- Fraction Difference (a/b - c/d)
  static String fractionDifference(String frac1, String frac2) {
    List<String> parts1 = frac1.split('/');
    List<String> parts2 = frac2.split('/');

    if (parts1.length != 2 || parts2.length != 2) {
      return 'Formato inválido. Use a/b.';
    }

    int? a = int.tryParse(parts1[0]);
    int? b = int.tryParse(parts1[1]);
    int? c = int.tryParse(parts2[0]);
    int? d = int.tryParse(parts2[1]);

    if (a == null || b == null || c == null || d == null || b == 0 || d == 0) {
      return 'Valores inválidos en las fracciones.';
    }

    int numerador = a * d - c * b;
    int denominador = b * d;

    if (numerador == 0) {
      return '0';
    }

    int g = _gcd(numerador.abs(), denominador.abs());
    numerador ~/= g;
    denominador ~/= g;

    if (denominador < 0) {
      numerador = -numerador;
      denominador = -denominador;
    }

    return '$numerador/$denominador';
  }

  static int _gcd(int a, int b) {
    while (b != 0) {
      int t = b;
      b = a % b;
      a = t;
    }
    return a;
  }

  // Punto 10-  String Length
  static String stringLength(String word) {
    return word.length.toString();
  }

  // Punto 11- Average of Four
  static String averageOfFour(double a, double b, double c, double d) {
    double avg = (a + b + c + d) / 4;
    return avg.toStringAsFixed(2);
  }

  // Punto 12- Smallest of Five
  static String smallestOfFive(List<double> numbers) {
    if (numbers.isEmpty) return 'Lista vacía.';
    double minVal = numbers[0];
    for (double n in numbers) {
      if (n < minVal) {
        minVal = n;
      }
    }
    return minVal.toString();
  }

  // Punto 13- Vowel Counter
  static String vowelCounter(String word) {
    String w = word.toLowerCase();
    int count = 0;
    for (int i = 0; i < w.length; i++) {
      String ch = w[i];
      if ('aeiouáéíóú'.contains(ch)) {
        count++;
      }
    }
    return count.toString();
  }

  // Punto 14- Factorial Finder
  static String factorialFinder(int n) {
    if (n < 0) {
      return 'No existe factorial para negativos.';
    }
    int result = 1;
    for (int i = 1; i <= n; i++) {
      result *= i;
    }
    return result.toString();
  }

  // Punto 15 InRange Validator
  static String inRangeValidator(int n) {
    if (n >= 10 && n <= 20) {
      return 'Está en el rango.';
    } else {
      return 'Fuera del rango.';
    }
  }
}
