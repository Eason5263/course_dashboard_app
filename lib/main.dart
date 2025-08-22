import 'package:flutter/material.dart';

void main() => runApp(const MyApp());

class MyApp extends StatelessWidget {
  const MyApp({super.key});
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Course Dashboard',
      home: const CourseDashboard(),
    );
  }
}

class CourseDashboard extends StatefulWidget {
  const CourseDashboard({super.key});
  @override
  State<CourseDashboard> createState() => _CourseDashboardState();
}

class _CourseDashboardState extends State<CourseDashboard> {
  int _selectedIndex = 0;
  String _selectedCategory = 'Science';
  double _scale = 1.0;

  final List<Map<String, dynamic>> courses = [
    {'name': 'Mathematics', 'instructor': 'Dr. Smith', 'icon': Icons.calculate},
    {'name': 'Physics', 'instructor': 'Prof. Johnson', 'icon': Icons.science},
    {'name': 'Literature', 'instructor': 'Dr. Brown', 'icon': Icons.menu_book},
    {'name': 'Computer Science', 'instructor': 'Dr. White', 'icon': Icons.computer},
    {'name': 'History', 'instructor': 'Prof. Black', 'icon': Icons.history},
  ];

  final List<String> categories = ['Science', 'Arts', 'Technology'];

  void _onTabSelected(int index) {
    setState(() {
      _selectedIndex = index;
    });
  }

  void _showLogoutDialog() {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text('Logout'),
        content: const Text('Are you sure you want to exit the app?'),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: const Text('No'),
          ),
          TextButton(
            onPressed: () => Navigator.of(context).popUntil((route) => route.isFirst),
            child: const Text('Yes'),
          ),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Course Dashboard')),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          children: [
            Text(
              ['Home', 'Courses', 'Profile'][_selectedIndex],
              style: const TextStyle(fontSize: 24, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 20),
            if (_selectedIndex == 1)
              Expanded(
                child: ListView.builder(
                  itemCount: courses.length,
                  itemBuilder: (context, index) {
                    final course = courses[index];
                    return ListTile(
                      leading: Icon(course['icon']),
                      title: Text(course['name']),
                      subtitle: Text(course['instructor']),
                    );
                  },
                ),
              ),
            const SizedBox(height: 20),
            DropdownButton<String>(
              value: _selectedCategory,
              onChanged: (value) {
                setState(() {
                  _selectedCategory = value!;
                });
              },
              items: categories
                  .map((cat) => DropdownMenuItem(
                        value: cat,
                        child: Text(cat),
                      ))
                  .toList(),
            ),
            Text('Selected: $_selectedCategory'),
            const SizedBox(height: 20),
            GestureDetector(
              onTapDown: (_) {
                setState(() {
                  _scale = 1.2;
                });
              },
              onTapUp: (_) {
                setState(() {
                  _scale = 1.0;
                });
              },
              child: AnimatedScale(
                scale: _scale,
                duration: const Duration(milliseconds: 200),
                child: ElevatedButton(
                  onPressed: () {},
                  child: const Text('Enroll in a Course'),
                ),
              ),
            ),
            const SizedBox(height: 20),
            ElevatedButton(
              onPressed: _showLogoutDialog,
              child: const Text('Logout'),
            ),
          ],
        ),
      ),
      bottomNavigationBar: BottomNavigationBar(
        currentIndex: _selectedIndex,
        onTap: _onTabSelected,
        items: const [
          BottomNavigationBarItem(icon: Icon(Icons.home), label: 'Home'),
          BottomNavigationBarItem(icon: Icon(Icons.book), label: 'Courses'),
          BottomNavigationBarItem(icon: Icon(Icons.person), label: 'Profile'),
        ],
      ),
    );
  }
}

