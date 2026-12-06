import 'day_solver.dart';

//import '../util/aoc_file_reader.dart';

// Pattern roygbv
class Day02 extends DaySolver {
  static const int _day = 2;

  @override
  int get day => Day02._day;

  static const colors = "roygbv";

  /// Maps the distance of one color to the next (given as String, e.g. "rg" means from red to green)
  late Map<String, int> distanceMap;

  void _createDistanceMap() {
    distanceMap = {};
    String sequence = colors + colors;
    for (int startIdx = 0; startIdx < colors.length; startIdx++) {
      String startColor = colors[startIdx];
      print("Start color: $startColor");
      for (int endIndex = 0; endIndex < colors.length; endIndex++) {
        String endColor = colors[endIndex];
        String mapKey = startColor + endColor;
        int dist = 1;
        int idx = startIdx + dist;
        while (sequence[idx] != endColor) {
          dist++;
          idx = startIdx + dist;
        }
        distanceMap[mapKey] = dist;
        print("Distance from $startColor to $endColor is $dist");
      }
    }
  }

  /// Creates a new instance with the given input and inits other members
  Day02({required super.input, required super.useDemoInput}) {
    _createDistanceMap();
  }

  @override
  int solvePart1() {
    //print("Input: >$input<");
    int distanceSum = 0;
    for (int i = -1; i < input.length - 1; i++) {
      String startColor = (i < 0) ? "r" : input[i];
      String endColor = input[i + 1];
      String mapKey = startColor + endColor;
      distanceSum += distanceMap[mapKey]!;
      //print("Distance from $startColor to $endColor is ${distanceMap[mapKey]}");
    }
    return distanceSum;
  }

  Map<String, int> _createColorCounterMap() {
    Map<String, int> colorCounterMap = {};
    for (int i = 0; i < input.length; i++) {
      String color = input[i];
      colorCounterMap[color] = (colorCounterMap[color] ?? 0) + 1;
    }
    return colorCounterMap;
  }

  bool _colorMapStillHasEntries(Map<String, int> colorCounterMap) {
    for (int i = 0; i < colors.length; i++) {
      String color = colors[i];
      if ((colorCounterMap[color] ?? 0) > 0) {
        return true;
      }
    }
    return false;
  }

  @override
  int solvePart2() {
    Map<String, int> colorCounterMap = _createColorCounterMap();
    //print("Initial color counter map: $colorCounterMap");

    String currentColor = "r";
    int stepSum = 0;
    int redSteps = (colorCounterMap["r"] ?? 0) * 6;
    stepSum += redSteps;
    colorCounterMap["r"] = 0;

    //print("Initial color counter map after red steps: $colorCounterMap. stepSum: $stepSum");

    while (_colorMapStillHasEntries(colorCounterMap)) {
      List<_ColorCounter> colorDistanceList = [];
      for (int i = 0; i < colors.length; i++) {
        String otherColor = colors[i];
        if (otherColor == currentColor) {
          continue;
        } else if (colorCounterMap[otherColor] == null ||
            colorCounterMap[otherColor] == 0) {
          continue;
        } else {
          String possibleColorStep = currentColor + otherColor;
          colorDistanceList.add(
            _ColorCounter(
              color: possibleColorStep,
              count: distanceMap[possibleColorStep]!,
            ),
          );
        }
      }
      //print("CurColor: $currentColor - Candidates: $colorDistanceList");
      colorDistanceList.sort((a, b) => b.count.compareTo(a.count));
      //print("CurColor: $currentColor - Candidates sorted: $colorDistanceList");
      _ColorCounter bestMatch = colorDistanceList.first;
      String nextColor = bestMatch.color.substring(1);
      //print("Choosing next color: $nextColor");
      //print("-: ColorCounterMap: $colorCounterMap. stepSum: $stepSum");

      stepSum += bestMatch.count;
      colorCounterMap[nextColor] = (colorCounterMap[nextColor] ?? 0) - 1;
      //print("A: ColorCounterMap: $colorCounterMap. stepSum: $stepSum");

      stepSum += ((colorCounterMap[nextColor] ?? 0) * 6);
      colorCounterMap[nextColor] = 0;
      //print("B: ColorCounterMap: $colorCounterMap. stepSum: $stepSum");
      currentColor = nextColor;
    }
    return stepSum;
  }
}

class _ColorCounter {
  final String color;
  final int count;

  _ColorCounter({required this.color, required this.count});

  @override
  String toString() => '($color: $count)';
}
