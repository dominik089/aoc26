import 'package:aoc26/util/grid.dart';

import 'day_solver.dart';
import 'dart:math';

// Pattern roygbv
class Day03 extends DaySolver {
  static const int _day = 3;

  /// Grid: Where '1' is a tree '#'. And '0' is an empty space '.'
  late final Grid grid;

  @override
  int get day => Day03._day;

  static int gridMapper(String s) {
    if (s == '#') {
      return 1;
    } else if (s == '.') {
      return 0;
    } else {
      throw ArgumentError('Invalid character for grid: $s');
    }
  }

  /// Creates a new instance with the given input and inits other members
  Day03({required super.input, required super.useDemoInput}) {
    grid = Grid.fromInput(input, gridMapper);
  }

  bool isSquare(int row, int col, int size) {
    int row2 = row + size;
    int col2 = col + size;
    if (row2 >= grid.size || col2 >= grid.size) {
      return false;
    } // square goes out of bounds
    return (grid.isSet(row, col) &&
        grid.isSet(row, col2) &&
        grid.isSet(row2, col) &&
        grid.isSet(row2, col2));
  }

  bool isIrregularSquare(int row, int col, int right, int down) {
    int row2 = row + down;
    int row3 = row + down + right;
    int row4 = row + right;

    int col2 = col + right;
    int col3 = col + right - down;
    int col4 = col - down;

    if (row2 < 0 ||
        row2 >= grid.size ||
        row3 < 0 ||
        row3 >= grid.size ||
        row4 < 0 ||
        row4 >= grid.size ||
        col2 < 0 ||
        col2 >= grid.size ||
        col3 < 0 ||
        col3 >= grid.size ||
        col4 < 0 ||
        col4 >= grid.size) {
      return false;
    }
    return (grid.isSet(row, col) &&
        grid.isSet(row2, col2) &&
        grid.isSet(row3, col3) &&
        grid.isSet(row4, col4));
  }

  @override
  int solvePart1() {
    if (useDemoInput) {
      grid.printGrid();
    }

    int squareSum = 0;
    for (int row = 0; row < grid.size; row++) {
      for (int col = 0; col < grid.size; col++) {
        int maxSize = grid.size - max(row, col);
        for (int size = 1; size < maxSize; size++) {
          if (isSquare(row, col, size)) {
            squareSum++;
            if (useDemoInput) {
              print('Square found at row $row, col $col, size $size');
            }
          }
        }
      }
    }
    return squareSum;
  }

  @override
  int solvePart2() {
    int irregularSquares = 0;
    // we only look at the top-left corner of potential irregular squares to find others
    for (int row = 0; row < grid.size; row++) {
      for (int col = 0; col < grid.size; col++) {
        for (int right = 1; right < grid.size - col; right++) {
          for (int down = 1; down < grid.size - row; down++) {
            if (isIrregularSquare(row, col, right, down)) {
              irregularSquares++;
              if (useDemoInput) {
                print(
                  'Irregular square found at row $row, col $col, right $right, down $down',
                );
              }
            }
          }
        }
      }
    }
    print('Number of irregular squares: $irregularSquares');
    int regularSquares = solvePart1();
    print('Number of regular squares: $regularSquares');
    return irregularSquares + regularSquares;
  }
}
