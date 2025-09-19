import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatefulWidget {
  const MyApp({super.key});

  @override
  State<MyApp> createState() => _MyAppState();
}

class _MyAppState extends State<MyApp> {
  int _counter = 0;
  bool _isFirstImage = true;
  bool _isDarkMode = false;

  final String _img1 = "assets/malfoy.jpeg";
  final String _img2 = "assets/harry1.jpg";

  @override
  void initState() {
    super.initState();
    _loadState();
  }

  Future<void> _loadState() async {
    final prefs = await SharedPreferences.getInstance();
    setState(() {
      _counter = prefs.getInt("counter") ?? 0;
      _isFirstImage = prefs.getBool("isFirstImage") ?? true;
      _isDarkMode = prefs.getBool("isDarkMode") ?? false;
    });
  }

  Future<void> _saveState() async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setInt("counter", _counter);
    await prefs.setBool("isFirstImage", _isFirstImage);
    await prefs.setBool("isDarkMode", _isDarkMode);
  }

  void _incrementCounter() {
    setState(() => _counter++);
    _saveState();
  }

  void _toggleImage() {
    setState(() => _isFirstImage = !_isFirstImage);
    _saveState();
  }

  void _toggleTheme() {
    setState(() => _isDarkMode = !_isDarkMode);
    _saveState();
  }

  Future<void> _resetApp() async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.clear();

    setState(() {
      _counter = 0;
      _isFirstImage = true; // malfoy.jpeg
      _isDarkMode = false;  // light theme
    });
  }

  @override
  Widget build(BuildContext context) {
    final currentImage = _isFirstImage ? _img1 : _img2;

    return MaterialApp(
      debugShowCheckedModeBanner: false,
      theme: _isDarkMode ? ThemeData.dark() : ThemeData.light(),
      home: Scaffold(
        appBar: AppBar(title: const Text("CW1V3")),
        body: Center(
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Text("Counter: $_counter",
                  style: const TextStyle(fontSize: 28)),
              const SizedBox(height: 10),
              ElevatedButton(
                onPressed: _incrementCounter,
                child: const Text("Increment"),
              ),
              const SizedBox(height: 20),
              Image.asset(
                currentImage,
                height: 200,
                errorBuilder: (ctx, error, stack) =>
                    const Text("⚠️ Image not found! Check pubspec.yaml and path."),
              ),
              const SizedBox(height: 10),
              ElevatedButton(
                onPressed: _toggleImage,
                child: const Text("Toggle Image"),
              ),
              const SizedBox(height: 20),
              ElevatedButton(
                onPressed: _toggleTheme,
                child: const Text("Toggle Theme"),
              ),
              const SizedBox(height: 20),
              ElevatedButton(
                style: ElevatedButton.styleFrom(backgroundColor: Colors.red),
                onPressed: _resetApp,
                child: const Text("Reset"),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
