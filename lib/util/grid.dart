class Grid {
  late List<List<int>> data;

  /// Creates a grid from a list of lists of integers.
  Grid(this.data) {
    checkGrid();
  }

  /// Creates a grid from an input string (single string containing a whole file)
  Grid.fromInput(String input, int Function(String) mapper) {
    List<String> lines = input.trim().split('\n');
    data = lines.map((line) => line.split('').map(mapper).toList()).toList();
    checkGrid();
  }

  void checkGrid() {
    int rowCount = data.length;
    for (List<int> row in data) {
      if (row.length != rowCount) {
        throw ArgumentError(
          'Grid is not square: row length ${row.length} != row count $rowCount',
        );
      }
    }
  }

  /// Number of rows/cols as all grids are a square
  int get size => data.length;

  /// Checks if the cell at [row] and [col] is zero.
  bool isZero(int row, int col) {
    return data[row][col] == 0;
  }

  /// Checks if the cell at [row] and [col] is set (non-zero).
  bool isSet(int row, int col) {
    return data[row][col] != 0;
  }

  void write({required int row, required int col, required int value}) {
    data[row][col] = value;
  }

  /// Reads the value at the cell at [row] and [col].
  int read({required int row, required int col}) {
    return data[row][col];
  }

  /// Returns the maximum value in the grid.
  int getMax() {
    int max = data[0][0];
    for (var row in data) {
      for (var cell in row) {
        if (cell > max) {
          max = cell;
        }
      }
    }
    return max;
  }

  /// Returns the minimum value in the grid.
  int getMin() {
    int min = data[0][0];
    for (var row in data) {
      for (var cell in row) {
        if (cell < min) {
          min = cell;
        }
      }
    }
    return min;
  }

  void printGrid() {
    print('Grid:');
    for (List<int> row in data) {
      print('[${row.join(',')}]');
    }
  }
}
