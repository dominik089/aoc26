class GridUtil {
  /// Mirror the grid on the y-Axis by moving all values in place
  static void alterGridByMirroringOnYAxis<T>(List<List<T>> grid) {
    for (final row in grid) {
      var left = 0;
      var right = row.length - 1;
      while (left < right) {
        final temp = row[left];
        row[left] = row[right];
        row[right] = temp;
        left++;
        right--;
      }
    }
  }

  /// Rotates the grid right by moving it's values in place.
  static void rotateGridRight<T>(List<List<T>> grid) {
    final n = grid.length;
    if (grid.any((row) => row.length != n)) {
      throw ArgumentError('Grid needs to be sqare.');
    }

    // transport
    for (var r = 0; r < n; r++) {
      for (var c = r + 1; c < n; c++) {
        final temp = grid[r][c];
        grid[r][c] = grid[c][r];
        grid[c][r] = temp;
      }
    }

    // flip every row
    for (final row in grid) {
      var left = 0;
      var right = n - 1;
      while (left < right) {
        final temp = row[left];
        row[left] = row[right];
        row[right] = temp;
        left++;
        right--;
      }
    }
  }
}
