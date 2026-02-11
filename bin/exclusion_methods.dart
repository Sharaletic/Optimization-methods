import 'dart:math';

// void main() {
//   // print((log((1 - (-5)) / 0.001) / log((1 + sqrt(5)) / 2)).ceil());

//   double a = -5;
//   double b = 1;
//   var result = algorithm(a, b, 0.001);
//   print('Минимум функции на [-5,1] равен ${result['x']}');
//   print('Количество итераций ${result['iters']}');
// }

// double f(double x) {
//   return x;
// }

// double getValueOfFunction(double x) {
//   double valueOfFunction = -(2 * (pow(x, 2) + 3)) / (pow(x, 2) + 2 * x + 5);
//   return valueOfFunction;
// }

// Map<String, dynamic> algorithm(double a, double b, double esp) {
//   double y = a + ((3 - sqrt(5)) / 2) * (b - a);
//   double z = a + b - y;
//   double del = (a - b).abs();

//   int iters = 0;

//   double functionOfY = getValueOfFunction(y);
//   double functionOfZ = getValueOfFunction(z);
//   while (del > esp) {
//     iters++;
//     if (functionOfY <= functionOfZ) {
//       b = z;
//       z = y;
//       functionOfZ = functionOfY;
//       y = a + b - y;
//       functionOfY = getValueOfFunction(y);
//     } else {
//       a = y;
//       y = z;
//       functionOfY = functionOfZ;
//       z = a + b - z;
//       functionOfZ = getValueOfFunction(z);
//     }
//     del = (a - b).abs();
//   }
//   double result = (a + b) / 2;
//   return {'x': result, 'f': getValueOfFunction(result), 'iters': iters};
// }

// void main() {
//   double a = -2;
//   double b = 4;
//   double esp = 0.001;
//   double h = (b - a) / 4;
//   var result = algorithm(a, b, esp, h);
//   print('Минимум функции на [-5,1] равен $result');
// }

// double getValueOfFunction(double x) {
//   double valueOfFunction = -(2 * (pow(x, 2) + 3)) / (pow(x, 2) + 2 * x + 5);
//   return valueOfFunction;
// }

// double algorithm(double a, double b, double esp, double h) {
//   double x0 = a;
//   double f0 = getValueOfFunction(x0);

//   while (true) {
//     double x1 = x0 + h;
//     double f1 = getValueOfFunction(x1);
//     if (f0 > f1) {
//       x0 = x1;
//       f0 = f1;
//       if (x0 + h > a && x0 + h < b) {
//         continue;
//       } else if (h.abs() <= esp) {
//         return x0;
//       } else {
//         h = -h / 4;
//       }
//     } else if (h.abs() <= esp) {
//       return x0;
//     } else {
//       x0 = x1;
//       f0 = f1;
//       h = -h / 4;
//     }
//   }
// }

// import 'dart:math';

// double s1(double x, double H) {
//   return sqrt(x * x + H * H);
// }

// double s2(double x, double h, double L) {
//   return sqrt((L - x) * (L - x) + h * h);
// }

// double S(double x, double H, double h, double L) {
//   return s1(x, H) + s2(x, h, L);
// }

// // Золотое сечение: минимизируем f на [left, right] с точностью eps
// Map<String, dynamic> goldenSection(
//   double left,
//   double right,
//   double eps,
//   double H,
//   double h,
//   double L,
// ) {
//   final double phi = (1 + sqrt(5)) / 2;
//   double c = right - (right - left) / phi;
//   double d = left + (right - left) / phi;
//   double fc = S(c, H, h, L);
//   double fd = S(d, H, h, L);
//   int iters = 0;

//   while ((right - left) > eps) {
//     iters++;
//     if (fc < fd) {
//       right = d;
//       d = c;
//       fd = fc;
//       c = right - (right - left) / phi;
//       fc = S(c, H, h, L);
//     } else {
//       left = c;
//       c = d;
//       fc = fd;
//       d = left + (right - left) / phi;
//       fd = S(d, H, h, L);
//     }
//   }

//   double xMin = (left + right) / 2;
//   double sMin = S(xMin, H, h, L);
//   return {'x': xMin, 'S': sMin, 'iters': iters};
// }

// void main() {
//   double a = 600;
//   double b = 900;
//   double H = 1200;
//   double h = 900;
//   double L = 2100;
//   double left = a;
//   double right = b;
//   double eps = 1e-6;

//   var res = goldenSection(left, right, eps, H, h, L);
//   double xMin = res['x'];
//   double sMin = res['S'];

//   print('Минимум S на отрезке [$a, ${a + b}] в x = ${xMin.toStringAsFixed(6)}');
//   print('S_min = ${sMin.toStringAsFixed(2)}');
//   print(
//     'S1 = ${s1(xMin, H).toStringAsFixed(2)}, S2 = ${s2(xMin, h, L).toStringAsFixed(2)}',
//   );
//   print('Итераций: ${res['iters']}');
// }

// //Задание 4 (методы первого порядка: метод средней точки)
// void main() {
//   double a = 0.1;
//   double b = 10;
//   var result = algorithm(a, b, 0.001);
//   result['x'] != null
//       ? print('''Минимум функции на [$a; $b] равен ${result['x']}
//   количество итераций ${result['k']}''')
//       : print(result['message']);
// }

// double getDerOfF(double x) {
//   double valueOfFunction = exp(x) - (1 / pow(x, 2));
//   return valueOfFunction;
// }

// Map<String, dynamic> algorithm(double a, double b, double esp) {
//   double ak = a;
//   double bk = b;
//   int k = 0;

//   double fa = getDerOfF(ak);
//   double fb = getDerOfF(bk);

//   if (fa * fb > 0) {
//     return {'message': 'Внутри отрезка нет корня'};
//   }
//   while (true) {
//     double xk = (ak + bk) / 2;
//     double value = getDerOfF(xk);

//     if (value.abs() <= esp) {
//       return {'x': xk, 'k': k};
//     } else {
//       if (value > 0) {
//         bk = xk;
//       } else {
//         ak = xk;
//       }
//       k++;
//     }
//   }
// }

//Задание 5 (методы второго порядка: метод Ньютона)
// void main() {
//   var result = algorithm(0.001);
//   print('''Минимум функции на [0.5; 1.5] равен ${result['x']}
//   значение f(x): ${result['v']}
//   количество итераций ${result['k']}''');
// }

// double getFisrtDerOfF(double x) {
//   return exp(x) - (1 / pow(x, 2));
// }

// double getSecondDerOfF(double x) {
//   return exp(x) + (2 / pow(x, 3));
// }

// double getAnotherApprouch(double x) {
//   return x - (getFisrtDerOfF(x) / getSecondDerOfF(x));
// }

// double getF(double x) {
//   return exp(x) + 1 / x;
// }

// Map<String, dynamic> algorithm(double esp) {
//   double x = 0.5;
//   int k = 1;

//   while (true) {
//     x = getAnotherApprouch(x);
//     double firstDerV = getFisrtDerOfF(x);
//     if (firstDerV.abs() <= esp) {
//       return {'x': x, 'v': getF(x), 'k': k};
//     } else {
//       k++;
//     }
//   }
// }

//Задание 6
// void main() {
//   //   print((a - b).abs() <= getLipschitz() * (8 - 12).abs());

//   double a = 8;
//   double b = 12;
//   double eps = 0.001;

//   double getF(double x) {
//     return log(x) + 0.1 * sin(0.1 * x);
//   }

//   double getValueDerivative(int x) {
//     return 1 / x + (0.1 * cos(x * 0.1) * 0.1);
//   }

//   int left = int.parse(a.toStringAsFixed(0));
//   int right = int.parse(b.toStringAsFixed(0));

//   double getLipschitz() {
//     List<double> values = [];
//     for (int i = left; i <= right; i++) {
//       values.add(getValueDerivative(i).abs());
//     }
//     return values.reduce(max);
//   }

//   // (методы покрытия: метод равномерного перебора)
//   double L = getLipschitz();
//   final double h = 2 * eps / L;
//   final int n = ((b - a) / h).ceil();

//   // print(a + h / 2 + (n - 2) * h < b - h / 2);
//   // print(a + h / 2 + (n - 1) * h >= b - h / 2);

//   double parabolaVertex = a;
//   double minValue = double.infinity;
//   double x = 0;

//   for (int i = 0; i < n; i++) {
//     if (i == 0) {
//       x = a + h / 2;
//     } else if (i == n - 1) {
//       x = min(a + h / 2 + (n - 1) * h, b);
//     } else {
//       x = x + h;
//       // print(h);
//     }

//     final double value = getF(x);
//     // print('значение $value');
//     // print('точка $x');

//     // Сравнивается текущее значение f(x) с наименьшим из предыдущих результатов
//     if (value < minValue) {
//       minValue = value;
//       parabolaVertex = x;
//     }
//   }
//   print('Метод равномерного перебора');
//   print('точка $parabolaVertex');
//   print('Значение f(x): $minValue');

//   print('---------------------------------------------------------');

//   // (метод ломанных)
//   // 2. Вычислить x0 и y0
//   double x0 = (getF(a) - getF(b) + L * (a + b)) / (2 * L);
//   double y0 = (getF(a) + getF(b) + L * (a - b)) / 2;

//   // Мин значение равно
//   double p0 = y0;

//   // 3. Ввести новые пары (х1, р1) и (х11, р1)
//   double increment = (getF(x0) - p0) / (2 * L);
//   double x1 = x0 - increment;
//   double x11 = x0 + increment;
//   double p1 = (getF(x0) + p0) / 2;

//   List<List<double>> array = [
//     [x11, p1],
//   ];

//   // Исключаем одну любую пару из полученных
//   List<List<double>> deleted = [
//     [x1, p1],
//   ];

//   // Вместо удаленной пары добавить две новые пары (х2, р2) и (х22, р2)
//   increment = (getF(x1) - p1) / (2 * L);
//   double x2 = x1 - increment;
//   double x22 = x1 + increment;
//   double p2 = (getF(x1) + p1) / 2;

//   // В результате получается мн-во из трех пар
//   array.addAll([
//     [x2, p2],
//     [x22, p2],
//   ]);

//   // Выполняется до того, пока условие верно
//   while (2 * L * increment > eps) {
//     int minIndex = 0;
//     var minPair = array[0];
//     // Ищем пару, у которой вторая компонента минимальная
//     for (int i = 1; i < array.length; i++) {
//       if (array[i][1] < minPair[1]) {
//         minIndex = i;
//         minPair = array[i];
//       }
//     }
//     // Исключаем из рассматриваемого множества
//     deleted.add(array.removeAt(minIndex));
//     // Вычисляем новые две пары
//     increment = (getF(minPair[0]) - minPair[1]) / (2 * L);
//     double xn1 = minPair[0] - increment;
//     double xn11 = minPair[0] + increment;
//     double pn1 = (getF(minPair[0]) + minPair[1]) / 2;
//     // Добавляем их в множество
//     array.addAll([
//       [xn1, pn1],
//       [xn11, pn1],
//     ]);
//   }
//   print(array);
//   print('Метод ломанных');
//   double result = deleted[deleted.length - 1][0];
//   print('точка $result\nЗначение f(x): ${getF(result)}');
// }

//Задание 7
// Методы аппроксимации. Метод парабол (для унимодальной и достаточной гладкой функции)
// List<double> getResult(double left, double right) {
//   // 2) Попытка скорректировать середину (если условие всё ещё не выполняется)
//   double x1 = left;
//   double x3 = right;
//   double x2 = (x1 + x3) / 2;
//   double f1v = f(x1);
//   double f2v = f(x2);
//   double f3v = f(x3);

//   if (f1v >= f2v && f2v <= f3v) {
//     return [x1, x2, x3, f1v, f2v, f3v];
//   }

//   // попробуем сдвинуть середину влево/вправо (половинные шаги)
//   double leftMid = x1 + (x2 - x1) / 2;
//   double rightMid = x2 + (x3 - x2) / 2;
//   double flm = f(leftMid);
//   double frm = f(rightMid);

//   // если какое-то смещение даёт унимодальность — используем его
//   if (f1v >= flm && flm <= f3v) {
//     x2 = leftMid;
//     f2v = flm;
//     return [x1, x2, x3, f(x1), f2v, f(x3)];
//   }
//   if (f1v >= frm && frm <= f3v) {
//     x2 = rightMid;
//     f2v = frm;
//     return [x1, x2, x3, f(x1), f2v, f(x3)];
//   }

//   // 3) Локальная выборка: возьмём 5 точек и найдём локальный минимум не на краю
//   List<double> xs = [x1, x1 + (x2 - x1) / 2, x2, x2 + (x3 - x2) / 2, x3];
//   List<double> fs = xs.map((xi) => f(xi)).toList();

//   // индекс глобального минимума среди выборки
//   int minIdx = 0;
//   for (int i = 1; i < fs.length; i++) {
//     if (fs[i] < fs[minIdx]) minIdx = i;
//   }

//   // если минимум внутри, берем соседние точки как границы -> гарантируем унимодальность
//   if (minIdx > 0 && minIdx < xs.length - 1) {
//     x2 = xs[minIdx];
//     x1 = xs[minIdx - 1];
//     x3 = xs[minIdx + 1];
//     return [x1, x2, x3, f(x1), f(x2), f(x3)];
//   }

//   // 4) Если минимум упёрся в край (редкий случай) — просто вернём безопасный триплет (midpoint + края)
//   // и позволим вызову algorithm привести его к сжатию/коррекции
//   x1 = left;
//   x3 = right;
//   x2 = (x1 + x3) / 2;
//   return [x1, x2, x3, f(x1), f(x2), f(x3)];
// }

// void main() {
//   double a = -5;
//   double b = 1;
//   var result = algorithm(a, b, 0.00001);
//   print('точка ${result['x']}');
//   print('Значение функции равно ${result['f']}');
// }

// double f(double x) {
//   return -(2 * (pow(x, 2) + 3)) / (pow(x, 2) + 2 * x + 5);
// }

// List<double> findInitialPointsByGolden(
//   double a,
//   double b, [
//   double esp = 1e-6,
//   int maxIter = 500,
// ]) {
//   double phi = (sqrt(5) - 1) / 2;
//   double left = a;
//   double right = b;
//   int iter = 0;

//   while (iter < maxIter && (right - left) > esp) {
//     double c = right - phi * (right - left);
//     double d = left + phi * (right - left);

//     double fc = f(c);
//     double fd = f(d);

//     if (fc < fd) {
//       right = d;
//     } else {
//       left = c;
//     }

//     // проверка
//     double x1 = left;
//     double x3 = right;
//     double x2 = (x1 + x3) / 2;
//     double f1 = f(x1);
//     double f2 = f(x2);
//     double f3 = f(x3);
//     if (f1 >= f2 && f2 <= f3) {
//       return [x1, x2, x3, f1, f2, f3];
//     }

//     iter++;
//   }

//   return getResult(left, right);
// }

// Map<String, dynamic> algorithm(double a, double b, double esp) {
//   // находим три точки x1, x2 и x3 такие, что x1 < x2 < x3 и f(x1) >= f(x2) <= f(x3)
//   var [x1, x2, x3, f1, f2, f3] = findInitialPointsByGolden(a, b);

//   int k = 0;

//   while (true) {
//     k++;
//     // находим стационарную точку параболы по формуле
//     double parabolaVertex = getMinPoint(f1, f2, f3, x1, x2, x3);
//     parabolaVertex = check(parabolaVertex, x1, x3);

//     // и значение функции в этой точке
//     double fparabolaVertex = f(parabolaVertex);

//     // проверка на окончание поиска
//     if ((x1 - x3).abs() < esp || k > 20) {
//       return {'x': parabolaVertex, 'f': fparabolaVertex};
//     } else {
//       // иначе выбираем новые три точки по правилам
//       if (parabolaVertex >= x2 &&
//           parabolaVertex <= x3 &&
//           fparabolaVertex <= f2) {
//         x1 = x2;
//         f1 = f2;
//         x2 = parabolaVertex;
//         f2 = fparabolaVertex;
//       } else if (parabolaVertex >= x2 &&
//           parabolaVertex <= x3 &&
//           fparabolaVertex > f2) {
//         x3 = parabolaVertex;
//         f3 = fparabolaVertex;
//       } else if (parabolaVertex >= x1 &&
//           parabolaVertex <= x2 &&
//           fparabolaVertex <= f2) {
//         x3 = x2;
//         f3 = f2;
//         x2 = parabolaVertex;
//         f2 = fparabolaVertex;
//       } else if (parabolaVertex >= x1 &&
//           parabolaVertex <= x2 &&
//           fparabolaVertex > f2) {
//         x1 = parabolaVertex;
//         f1 = fparabolaVertex;
//       }
//     }
//   }
// }

// double getMinPoint(
//   double f1,
//   double f2,
//   double f3,
//   double x1,
//   double x2,
//   double x3,
// ) {
//   double parabolaVertex =
//       1 /
//       2 *
//       ((f1 * (pow(x2, 2) - pow(x3, 2)) +
//               f2 * (pow(x3, 2) - pow(x1, 2)) +
//               f3 * (pow(x1, 2) - pow(x2, 2))) /
//           (f1 * (x2 - x3) + f2 * (x3 - x1) + f3 * (x1 - x2)));
//   return parabolaVertex;
// }

// double check(double parabolaVertex, double x1, double x3) {
//   if (parabolaVertex.isNaN || parabolaVertex.isInfinite) {
//     parabolaVertex = (x1 + x3) / 2;
//   }
//   if (parabolaVertex < x1) parabolaVertex = x1;
//   if (parabolaVertex > x3) parabolaVertex = x3;
//   return parabolaVertex;
// }

// Задание 9 (Минимум ФНП - методы прямого поиска)
// метод (наискорейшего) циклического покоординатного спуска
// (функция либо не обладает нужной гладкостью, либо является гладкой, но вычисление производных трудоемко)
// double goldenMethod(double Function(double) phi, [epsilon = 0.001]) {
//   double a = -10;
//   double b = 10;
//   double tau = (sqrt(5) - 1) / 2;
//   double c = b - tau * (b - a);
//   double d = a + tau * (b - a);

//   while ((b - a).abs() > epsilon) {
//     if (phi(c) < phi(d)) {
//       b = d;
//       d = c;
//       c = b - tau * (b - a);
//     } else {
//       a = c;
//       c = d;
//       d = a + tau * (b - a);
//     }
//   }

//   return (a + b) / 2;
// }

// double normOfVector(List<double> xy, List<double> xyPrev) =>
//     sqrt(pow(xy[0] - xyPrev[0], 2) + pow(xy[1] - xyPrev[1], 2));

// double f(List<double> xy) =>
//     (pow(xy[0] + 3 * xy[1], 2) + pow(xy[1] + 5, 2)).toDouble();

// void cyclicCoordinateDescent() {
//   // мерность пространства
//   const int n = 2;
//   // единичные координатные векторы
//   const List<List<int>> e = [
//     [1, 0],
//     [0, 1],
//   ];
//   // точность
//   const double epsilon = 0.00001;
//   // начальное приближение
//   List<double> xy = [-10, 10];

//   for (int i = 0; i < 1000; i++) {
//     // шаг 1
//     // для сохранения предыдущего значения приближения
//     List<double> xyPrev = List.of(xy);

//     // шаг 2. решение задачи одномерной минимизации
//     for (int j = 0; j < n; j++) {
//       // проходим по каждому единичному координатному вектору
//       final dir0 = e[j][0];
//       final dir1 = e[j][1];

//       double phi(double alpha) =>
//           f([xy[0] + alpha * dir0, xy[1] + alpha * dir1]);

//       // находим alpha с помощью метода золотого сечения
//       double alpha = goldenMethod(phi);
//       // вычисляем следующе начальное приближение
//       xy[0] += alpha * dir0;
//       xy[1] += alpha * dir1;
//     }

//     // проверка условия окончания
//     if (normOfVector(xy, xyPrev) < epsilon) {
//       break;
//     }
//     // иначе переходим к шагу 1
//   }
//   print('\n точка, в котором достигается минимум: $xy\n ${f(xy)}');
// }

// void main() {
//   cyclicCoordinateDescent();
// }

// Задание 10. Методы первого порядка. Метод сопряжённых градиентов
void main() {
  int maxIter = 100;
  double esp = 0.01;
  // произвольное начальное приближение
  List<double> x = [1, 10];
  // градиент в точке x
  List<double> gradient = getGradient(x);
  int n = x.length;
  List<double> p = List.generate(n, (_) => 0);
  int k = 0;
  int i = 0;

  for (int i = 0; i < maxIter; i++) {
    if (k == 0) {
      // меняем направление поиска (вектор p)
      p = [-gradient[0], -gradient[1]];
    }
    k++;
    i++;

    // решение задачи одномерной минимизации (находим alpha - шаг)
    double alpha = armiho(x, p, gradient);

    // вычисляем следующее приближение
    x = [x[0] + alpha * p[0], x[1] + alpha * p[1]];

    //  градиент
    List<double> newGradient = getGradient(x);

    // проверка условия окончания
    if (sqrt(pow(newGradient[0], 2) + pow(newGradient[1], 2)) <= esp) {
      print("\nМинимум ${f(x[0], x[1])} достигается в точке: $x\n $i");
      break;
    } else {
      if (k == n) {
        // происходит рестарт
        k = 0;
      } else {
        // иначе находим коэффициент beta и новое направление спуска
        double beta = getBeta(newGradient, gradient);
        for (int i = 0; i < n; i++) {
          p[i] = -newGradient[i] + beta * p[i];
        }
      }
    }

    gradient = newGradient;
  }
}

double f(double x, double y) {
  return sqrt(pow(x, 2) + pow(y, 2) + 1) + x / 2 - y / 2;
}

double dfdx(double x, double y) {
  return x / sqrt(pow(x, 2) + pow(y, 2) + 1) + 0.5;
}

double dfdy(double x, double y) {
  return y / sqrt(pow(x, 2) + pow(y, 2) + 1) - 0.5;
}

List<double> getGradient(List<double> x0) {
  return [dfdx(x0[0], x0[1]), dfdy(x0[0], x0[1])];
}

double getBeta(List<double> newGradient, List<double> oldGradient) {
  return dot(newGradient, newGradient) / dot(oldGradient, oldGradient);
}

// скалярное произведение двух векторов
double dot(List<double> a, List<double> b) {
  double s = 0;
  for (int i = 0; i < a.length; i++) s += a[i] * b[i];
  return s;
}

double armiho(
  List<double> x,
  List<double> p,
  List<double> grad, {
  double alpha = 1.0, // фиксируем начальное значение шага
  // выьираем параметры
  double gamma = 0.5, // уменьшение шага (0 < y < 1)
  double beta = 0.0001, // константа Армихо (0 < betta < 1)
}) {
  double f0 = f(x[0], x[1]);

  while (true) {
    List<double> xNew = [x[0] + alpha * p[0], x[1] + alpha * p[1]];

    double fNew = f(xNew[0], xNew[1]);

    // Условие Армихо:
    // f(x + αp) ≤ f(x) + Bα ∇f(x)·p
    double rhs = f0 + beta * alpha * dot(grad, p);

    if (fNew <= rhs) break; // условие выполнено → шаг найден

    alpha *= gamma; // иначе уменьшаем α

    if (alpha < 1e-12) break; // защита, чтобы α не стал нулём
  }

  return alpha;
}
