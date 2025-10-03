import 'dart:io';
import 'dart:math';

void main() {
  while (true) {
    print("\n=== КРЕСТИКИ-НОЛИКИ ===");
    print("Выберите режим игры:");
    print("1. Игрок против игрока");
    print("2. Игрок против компьютера");
    stdout.write("Ваш выбор: ");
    String? choice = stdin.readLineSync();

    if (choice == "1") {
      print("Выбран режим: Игрок против игрока");
      playGame(false);
    } else if (choice == "2") {
      print("Выбран режим: Игрок против компьютера");
      playGame(true);
    } else {
      print("Неверный выбор! Попробуйте снова.");
      continue;
    }

    stdout.write("\nХотите сыграть снова? (y/n): ");
    String? again = stdin.readLineSync();
    if (again?.toLowerCase() != "y") {
      print("Спасибо за игру!");
      break;
    }
  }
}

void playGame(bool vsBot) {
  int size;
  while (true) {
    stdout.write("Введите размер поля (3-9): ");
    String? input = stdin.readLineSync();
    size = int.tryParse(input ?? "") ?? 0;
    if (size >= 3 && size <= 9) break;
    print("Некорректный размер, попробуйте снова.");
  }

  List<List<String>> board =
      List.generate(size, (_) => List.filled(size, ".", growable: false));

  String currentPlayer = Random().nextBool() ? "X" : "O";
  print("\nПервым ходит: $currentPlayer");

  while (true) {
    printBoard(board);

    if (vsBot && currentPlayer == "O") {
      print("Ход компьютера...");
      botMove(board, currentPlayer);
      print("Компьютер сделал ход.");
    } else {
      while (true) {
        stdout.write("$currentPlayer, введите строку и столбец (например: 1 2): ");
        List<String> input = (stdin.readLineSync() ?? "").split(" ");
        if (input.length != 2) {
          print("Ошибка ввода! Введите два числа через пробел.");
          continue;
        }
        int row = int.tryParse(input[0]) ?? -1;
        int col = int.tryParse(input[1]) ?? -1;

        if (row < 1 || row > size || col < 1 || col > size) {
          print("Некорректные координаты! Используйте числа от 1 до $size.");
          continue;
        }
        if (board[row - 1][col - 1] != ".") {
          print("Клетка занята! Выберите другую.");
          continue;
        }
        board[row - 1][col - 1] = currentPlayer;
        break;
      }
    }

    if (checkWin(board, currentPlayer)) {
      printBoard(board);
      print("\n=== $currentPlayer ПОБЕДИЛ! ===");
      break;
    }

    if (isDraw(board)) {
      printBoard(board);
      print("\n=== НИЧЬЯ! ===");
      break;
    }

    currentPlayer = (currentPlayer == "X") ? "O" : "X";
  }
}

void printBoard(List<List<String>> board) {
  int size = board.length;
  print("");
  stdout.write("   ");
  for (int i = 1; i <= size; i++) {
    stdout.write("$i ");
  }
  print("");
  for (int i = 0; i < size; i++) {
    stdout.write("${i + 1} ");
    for (int j = 0; j < size; j++) {
      stdout.write("|${board[i][j]}");
    }
    print("|");
  }
  print("");
}

bool checkWin(List<List<String>> board, String player) {
  int size = board.length;

  // Проверка строк
  for (int i = 0; i < size; i++) {
    if (board[i].every((cell) => cell == player)) return true;
  }

  // Проверка столбцов
  for (int i = 0; i < size; i++) {
    bool win = true;
    for (int j = 0; j < size; j++) {
      if (board[j][i] != player) {
        win = false;
        break;
      }
    }
    if (win) return true;
  }

  // Главная диагональ
  bool mainDiagWin = true;
  for (int i = 0; i < size; i++) {
    if (board[i][i] != player) {
      mainDiagWin = false;
      break;
    }
  }
  if (mainDiagWin) return true;

  // Побочная диагональ
  bool antiDiagWin = true;
  for (int i = 0; i < size; i++) {
    if (board[i][size - i - 1] != player) {
      antiDiagWin = false;
      break;
    }
  }
  if (antiDiagWin) return true;

  return false;
}

bool isDraw(List<List<String>> board) {
  return board.every((row) => row.every((cell) => cell != "."));
}

void botMove(List<List<String>> board, String player) {
  int size = board.length;
  Random random = Random();
  
  // Сначала проверим, есть ли выигрышный ход
  for (int i = 0; i < size; i++) {
    for (int j = 0; j < size; j++) {
      if (board[i][j] == ".") {
        board[i][j] = player;
        if (checkWin(board, player)) {
          return;
        }
        board[i][j] = ".";
      }
    }
  }
  
  // Если нет выигрышного хода, сделаем случайный
  while (true) {
    int row = random.nextInt(size);
    int col = random.nextInt(size);
    if (board[row][col] == ".") {
      board[row][col] = player;
      break;
    }
  }
}