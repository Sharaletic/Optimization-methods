//Задание 7
// Методы аппроксимации. Метод парабол (для унимодальной и достаточной гладкой функции)
import 'dart:math';

List<double> getResult(double left, double right) {
  // 2) Попытка скорректировать середину (если условие всё ещё не выполняется)
  double x1 = left;
  double x3 = right;
  double x2 = (x1 + x3) / 2;
  double f1v = f(x1);
  double f2v = f(x2);
  double f3v = f(x3);

  if (f1v >= f2v && f2v <= f3v) {
    return [x1, x2, x3, f1v, f2v, f3v];
  }

  // попробуем сдвинуть середину влево/вправо (половинные шаги)
  double leftMid = x1 + (x2 - x1) / 2;
  double rightMid = x2 + (x3 - x2) / 2;
  double flm = f(leftMid);
  double frm = f(rightMid);

  // если какое-то смещение даёт унимодальность — используем его
  if (f1v >= flm && flm <= f3v) {
    x2 = leftMid;
    f2v = flm;
    return [x1, x2, x3, f(x1), f2v, f(x3)];
  }
  if (f1v >= frm && frm <= f3v) {
    x2 = rightMid;
    f2v = frm;
    return [x1, x2, x3, f(x1), f2v, f(x3)];
  }

  // 3) Локальная выборка: возьмём 5 точек и найдём локальный минимум не на краю
  List<double> xs = [x1, x1 + (x2 - x1) / 2, x2, x2 + (x3 - x2) / 2, x3];
  List<double> fs = xs.map((xi) => f(xi)).toList();

  // индекс глобального минимума среди выборки
  int minIdx = 0;
  for (int i = 1; i < fs.length; i++) {
    if (fs[i] < fs[minIdx]) minIdx = i;
  }

  // если минимум внутри, берем соседние точки как границы -> гарантируем унимодальность
  if (minIdx > 0 && minIdx < xs.length - 1) {
    x2 = xs[minIdx];
    x1 = xs[minIdx - 1];
    x3 = xs[minIdx + 1];
    return [x1, x2, x3, f(x1), f(x2), f(x3)];
  }

  // 4) Если минимум упёрся в край (редкий случай) — просто вернём безопасный триплет (midpoint + края)
  // и позволим вызову algorithm привести его к сжатию/коррекции
  x1 = left;
  x3 = right;
  x2 = (x1 + x3) / 2;
  return [x1, x2, x3, f(x1), f(x2), f(x3)];
}

void main() {
  double a = -5;
  double b = 1;
  var result = algorithm(a, b, 0.00001);
  print('точка ${result['x']}');
  print('Значение функции равно ${result['f']}');
  print('итер ${result['k'] - 5}');
}

double f(double x) {
  return -(2 * (pow(x, 2) + 3)) / (pow(x, 2) + 2 * x + 5);
}

List<double> findInitialPointsByGolden(
  double a,
  double b, [
  double esp = 1e-6,
  int maxIter = 500,
]) {
  double phi = (sqrt(5) - 1) / 2;
  double left = a;
  double right = b;
  int iter = 0;

  while (iter < maxIter && (right - left) > esp) {
    double c = right - phi * (right - left);
    double d = left + phi * (right - left);

    double fc = f(c);
    double fd = f(d);

    if (fc < fd) {
      right = d;
    } else {
      left = c;
    }

    // проверка
    double x1 = left;
    double x3 = right;
    double x2 = (x1 + x3) / 2;
    double f1 = f(x1);
    double f2 = f(x2);
    double f3 = f(x3);
    if (f1 >= f2 && f2 <= f3) {
      return [x1, x2, x3, f1, f2, f3];
    }

    iter++;
  }

  return getResult(left, right);
}

Map<String, dynamic> algorithm(double a, double b, double esp) {
  // находим три точки x1, x2 и x3 такие, что x1 < x2 < x3 и f(x1) >= f(x2) <= f(x3)
  var [x1, x2, x3, f1, f2, f3] = findInitialPointsByGolden(a, b);
  print('x1 = $x1, x2 = $x2, x3 = $x3');
  print('f1 = $f1, f2 = $f2, f3 = $f3');

  int k = 0;

  while (true) {
    k++;
    // находим стационарную точку параболы по формуле
    double parabolaVertex = getMinPoint(f1, f2, f3, x1, x2, x3);
    parabolaVertex = check(parabolaVertex, x1, x3);

    // и значение функции в этой точке
    double fparabolaVertex = f(parabolaVertex);

    // проверка на окончание поиска
    if ((x1 - x3).abs() < esp || k > 20) {
      return {'x': parabolaVertex, 'f': fparabolaVertex, 'k': k};
    } else {
      // иначе выбираем новые три точки по правилам
      if (parabolaVertex >= x2 &&
          parabolaVertex <= x3 &&
          fparabolaVertex <= f2) {
        x1 = x2;
        f1 = f2;
        x2 = parabolaVertex;
        f2 = fparabolaVertex;
      } else if (parabolaVertex >= x2 &&
          parabolaVertex <= x3 &&
          fparabolaVertex > f2) {
        x3 = parabolaVertex;
        f3 = fparabolaVertex;
      } else if (parabolaVertex >= x1 &&
          parabolaVertex <= x2 &&
          fparabolaVertex <= f2) {
        x3 = x2;
        f3 = f2;
        x2 = parabolaVertex;
        f2 = fparabolaVertex;
      } else if (parabolaVertex >= x1 &&
          parabolaVertex <= x2 &&
          fparabolaVertex > f2) {
        x1 = parabolaVertex;
        f1 = fparabolaVertex;
      }
    }
  }
}

double getMinPoint(
  double f1,
  double f2,
  double f3,
  double x1,
  double x2,
  double x3,
) {
  double parabolaVertex =
      1 /
      2 *
      ((f1 * (pow(x2, 2) - pow(x3, 2)) +
              f2 * (pow(x3, 2) - pow(x1, 2)) +
              f3 * (pow(x1, 2) - pow(x2, 2))) /
          (f1 * (x2 - x3) + f2 * (x3 - x1) + f3 * (x1 - x2)));
  return parabolaVertex;
}

double check(double parabolaVertex, double x1, double x3) {
  if (parabolaVertex.isNaN || parabolaVertex.isInfinite) {
    parabolaVertex = (x1 + x3) / 2;
  }
  if (parabolaVertex < x1) parabolaVertex = x1;
  if (parabolaVertex > x3) parabolaVertex = x3;
  return parabolaVertex;
}
