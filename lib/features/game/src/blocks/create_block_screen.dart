import 'package:flutter/material.dart';
import 'package:tetris/features/game/src/blocks/block_setting.dart';
import 'package:tetris/features/game/src/blocks/blocks.dart';

class CreateBlockScreen extends StatefulWidget {
  const CreateBlockScreen({super.key});

  @override
  State<CreateBlockScreen> createState() => _CreateBlockScreenState();
}

class _CreateBlockScreenState extends State<CreateBlockScreen> {
  // 4x4 матрица будущей фигуры
  List<List<int>> matrix = List.generate(
    4,
    (_) => List.generate(4, (_) => 0),
  );

  String blockName = '';
  Color selectedColor = Colors.red;

  void toggleCell(int row, int col) {
    setState(() {
      matrix[row][col] = matrix[row][col] == 0 ? 1 : 0;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Создать фигуру'),
      ),
      body: Column(
        children: [
          const SizedBox(height: 20),

          // Поле 4x4
          SizedBox(
            width: 200,
            height: 200,
            child: GridView.builder(
              gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                crossAxisCount: 4,
              ),
              itemCount: 16,
              itemBuilder: (context, idx) {
                final row = idx ~/ 4;
                final col = idx % 4;
                final filled = matrix[row][col] == 1;

                return GestureDetector(
                  onTap: () => toggleCell(row, col),
                  child: Container(
                    margin: const EdgeInsets.all(4),
                    color: filled ? selectedColor : Colors.grey[300],
                  ),
                );
              },
            ),
          ),

          const SizedBox(height: 20),

          // Имя фигуры
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 20),
            child: TextField(
              decoration: const InputDecoration(labelText: "Название фигуры"),
              onChanged: (v) => blockName = v,
            ),
          ),

          // Выбор цвета
          DropdownButton<Color>(
            value: selectedColor,
            items: const [
              DropdownMenuItem(value: Colors.red, child: Text("Красный")),
              DropdownMenuItem(value: Colors.green, child: Text("Зелёный")),
              DropdownMenuItem(value: Colors.blue, child: Text("Синий")),
            ],
            onChanged: (val) => setState(() => selectedColor = val!),
          ),

          const SizedBox(height: 20),

          ElevatedButton(
            onPressed: () {
              if (blockName.isEmpty) {
                ScaffoldMessenger.of(context).showSnackBar(
                  const SnackBar(content: Text("Введите название фигуры")),
                );
                return;
              }

              // создаём новый блок
              final newBlock = Block(
                matrix,
                blockName,
                selectedColor,
              );

              // Добавляем в mainBlocks для отображения на экране настроек
              mainBlocks.add(newBlock);

              // Добавляем в defBlocks для игры с поворотами
              addBlockInDef(newBlock);

              blockEnabled[newBlock.name] = false;
              setState(() {});

              Navigator.pop(context, newBlock); // <--- возвращаем блок
            },
            child: const Text("Сохранить фигуру"),
          )
        ],
      ),
    );
  }
}
