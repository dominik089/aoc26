import 'dart:math';

import 'package:aoc26/util/grid_util.dart';

import 'day_solver.dart';

class Day06 extends DaySolver {
  static const int _day = 6;

  late final Map<int, _Light> lights;
  late final List<List<int>> grid;

  @override
  int get day => Day06._day;

  /// Creates a new instance with the given input and inits other members
  Day06({required super.input, required super.useDemoInput}) {
    List<String> configs = input
        .split('\n')
        .where((line) => line.isNotEmpty)
        .toList();
    Map<int, _Light> tmpLights = {};
    for (String config in configs) {
      // 5-7,6,2
      int lightID = int.tryParse(config.split('-')[0])!;
      List<String> otherIds = config.split('-')[1].split(',');
      for (String otherIdStr in otherIds) {
        int otherId = int.tryParse(otherIdStr)!;
        Day06._createConnection(lightID, otherId, tmpLights);
      }
    }
    lights = tmpLights;
  }

  static void _createConnection(
    int id,
    int otherId,
    Map<int, _Light> lightsMap,
  ) {
    if (!lightsMap.keys.contains(id)) {
      lightsMap[id] = _Light(id);
    }
    if (!lightsMap.keys.contains(otherId)) {
      lightsMap[otherId] = _Light(otherId);
    }
    lightsMap[id]!.addConnection(otherId);
    lightsMap[otherId]!.addConnection(id);
  }

  List<List<int>> _createGrid() {
    Set<int> usedIds = {};
    List<int> firstRow = [];
    for (_Light light in lights.values) {
      if (light.isCorner()) {
        firstRow.add(light.id);
        usedIds.add(light.id);
        break;
      }
    }

    bool keepRunning = true;
    _Light lastLight = lights[firstRow[0]]!;
    while (keepRunning) {
      candidateSearch:
      for (int neighbor in lastLight.connectedLights) {
        if (usedIds.contains(neighbor)) {
          continue;
        }
        _Light neighborLight = lights[neighbor]!;
        if (!neighborLight.isBorderOrCorner()) {
          continue;
        } else {
          firstRow.add(neighborLight.id);
          usedIds.add(neighborLight.id);
          lastLight = neighborLight;
          if (neighborLight.isCorner()) {
            keepRunning = false;
          }
          break candidateSearch;
        }
      }
    }
    print('Found first row: $firstRow');

    List<List<int>> rows = [firstRow];

    List<int> upperRow = firstRow;
    List<int> nextRow = [];

    while (usedIds.length < lights.keys.length) {
      // find start Node
      _Light startLight = lights[upperRow[0]]!;
      for (int lightId in startLight.connectedLights) {
        _Light someLight = lights[lightId]!;
        if (someLight.isBorderOrCorner() && !usedIds.contains(someLight.id)) {
          startLight = someLight;
          break;
        }
      }
      nextRow.add(startLight.id);
      usedIds.add(startLight.id);

      // Walk the line...
      for (int i = 1; i < upperRow.length; i++) {
        _Light newLineBevor = lights[nextRow[i - 1]]!;
        _Light aboveLineNeighbor = lights[upperRow[i]]!;
        Set<int> commonIds = newLineBevor.connectedLights
            .intersection(aboveLineNeighbor.connectedLights)
            .difference(usedIds);
        if (commonIds.length != 1) {
          print('XX ERROR!!! $newLineBevor. $aboveLineNeighbor');
        } else {
          nextRow.add(commonIds.first);
          usedIds.add(commonIds.first);
        }
      }
      rows.add(nextRow);
      upperRow = nextRow;
      nextRow = [];
    }

    print('Grid created');

    if (useDemoInput) {
      for (List<int> row in rows) {
        print(row);
      }
    }
    return rows;
  }

  /// DemoPrint
  void _dp(String line) {
    if (useDemoInput) {
      print(line);
    }
  }

  @override
  int solvePart1() {
    List<List<int>> grid = _createGrid();
    int middleIdx = grid[0].length ~/ 2;
    List<int> middleRow = grid[middleIdx];
    return middleRow[middleIdx];
  }

  @override
  int solvePart2() {
    List<List<int>> grid = _createGrid();
    print('as is');
    XY offset = calculateOffset(grid);
    print('1: ${getCoordinates(1, grid, offset)}');
    print('2: ${getCoordinates(2, grid, offset)}');
    print('3: ${getCoordinates(3, grid, offset)}');

    print('rotate right');
    GridUtil.rotateGridRight(grid);
    offset = calculateOffset(grid);
    print('1: ${getCoordinates(1, grid, offset)}');
    print('2: ${getCoordinates(2, grid, offset)}');
    print('3: ${getCoordinates(3, grid, offset)}');

    print('rotate right');
    GridUtil.rotateGridRight(grid);
    offset = calculateOffset(grid);
    print('1: ${getCoordinates(1, grid, offset)}');
    print('2: ${getCoordinates(2, grid, offset)}');
    print('3: ${getCoordinates(3, grid, offset)}');

    print('rotate right');
    GridUtil.rotateGridRight(grid);
    offset = calculateOffset(grid);
    print('1: ${getCoordinates(1, grid, offset)}');
    print('2: ${getCoordinates(2, grid, offset)}');
    print('3: ${getCoordinates(3, grid, offset)}');

    print('rotate right. Mirror on Y-Axis');
    GridUtil.rotateGridRight(grid);
    GridUtil.alterGridByMirroringOnYAxis(grid);
    offset = calculateOffset(grid);
    print('1: ${getCoordinates(1, grid, offset)}');
    print('2: ${getCoordinates(2, grid, offset)}');
    print('3: ${getCoordinates(3, grid, offset)}');
    print('2026: ${getCoordinates(2026, grid, offset)}');

    return -1;
  }

  XY calculateOffset(List<List<int>> grid) {
    // we want 1 to be at x=47 and y=30
    XY xy = getCoordinates(1, grid, XY(0, 0));
    return XY(47 - xy.x, 30 - xy.y);
  }

  XY getCoordinates(int lightID, List<List<int>> grid, XY offset) {
    int x = 0;
    int y = 0;
    for (List<int> row in grid) {
      y += 1;
      for (x = 0; x < grid.length; x++) {
        if (row[x] == lightID) {
          return XY(x + offset.x, y + offset.y);
        }
      }
    }
    throw Exception('LightID not found in grid');
  }
}

class _Light {
  final int id;
  Set<int> connectedLights = <int>{};

  _Light(this.id);

  @override
  bool operator ==(Object other) {
    if (other is _Light) {
      return id == other.id;
    } else {
      return false;
    }
  }

  @override
  int get hashCode => id.hashCode;

  @override
  String toString() => 'Light[$id]. Connections: $connectedLights';

  void addConnection(int lightId) {
    connectedLights.add(lightId);
  }

  bool isCorner() => connectedLights.length == 2;

  bool isBorder() => connectedLights.length == 3;

  bool isBorderOrCorner() => (isCorner() || isBorder());
}

class XY {
  final int x;
  final int y;
  XY(this.x, this.y);

  @override
  String toString() => '($x, $y)';
}
