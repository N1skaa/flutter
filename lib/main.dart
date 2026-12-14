import 'package:material_ui/material_ui.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Калории за день',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        useMaterial3: true,
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.green),
      ),
      home: const CaloriesPage(),
    );
  }
}

class CaloriesPage extends StatefulWidget {
  const CaloriesPage({super.key});

  @override
  State<CaloriesPage> createState() => _CaloriesPageState();
}

class _CaloriesPageState extends State<CaloriesPage> {
  int calories = 0;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Калории за день'),
        centerTitle: true,
        backgroundColor: Colors.green,
        foregroundColor: Colors.white,
      ),
      body: Padding(
        padding: const EdgeInsets.all(24),
        child: Column(
          children: [
            const SizedBox(height: 20),
            const Text(
              'Съедено сегодня',
              style: TextStyle(fontSize: 20),
            ),
            const SizedBox(height: 12),
            Text(
              '$calories ккал',
              style: const TextStyle(
                fontSize: 48,
                fontWeight: FontWeight.bold,
                color: Colors.green,
              ),
            ),
            const Text(
              'Норма: 2000 ккал',
              style: TextStyle(fontSize: 16),
            ),
            const SizedBox(height: 20),
            LinearProgressIndicator(
              value: calories / 2000 > 1 ? 1 : calories / 2000,
              minHeight: 16,
            ),
            const SizedBox(height: 20),
            Text(
              calories > 2000
                  ? 'Норма превышена на ${calories - 2000} ккал'
                  : 'Осталось ${2000 - calories} ккал',
              style: const TextStyle(fontSize: 18),
            ),
            const SizedBox(height: 30),
            ElevatedButton(
              onPressed: () {
                setState(() {
                  calories = calories + 300;
                });
              },
              child: const Text('+ Завтрак (300 ккал)'),
            ),
            const SizedBox(height: 12),
            ElevatedButton(
              onPressed: () {
                setState(() {
                  calories = calories + 600;
                });
              },
              child: const Text('+ Обед (600 ккал)'),
            ),
            const SizedBox(height: 12),
            ElevatedButton(
              onPressed: () {
                setState(() {
                  calories = calories + 150;
                });
              },
              child: const Text('+ Перекус (150 ккал)'),
            ),
            const SizedBox(height: 12),
            OutlinedButton(
              onPressed: () {
                setState(() {
                  if (calories >= 150) {
                    calories = calories - 150;
                  } else {
                    calories = 0;
                  }
                });
              },
              child: const Text('− Убрать 150 ккал'),
            ),
          ],
        ),
      ),
    );
  }
}
