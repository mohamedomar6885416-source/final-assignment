
import 'package:flutter/material.dart';

void main() {
  runApp(const MyApp());
}

const Color primaryColor = Color(0xFF25246F);

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Student App',
      theme: ThemeData(
        primaryColor: primaryColor,
        scaffoldBackgroundColor: Colors.white,
      ),
      home: const HomeScreen(),
    );
  }
}

// 1. HOME SCREEN

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: primaryColor,
        foregroundColor: Colors.white,
        title: const Text('Student Dashboard'),
        actions: [
          IconButton(
            icon: const Icon(Icons.grade),
            onPressed: () {
              Navigator.push(
                context,
                MaterialPageRoute(
                  builder: (context) => const ExamResultsScreen(),
                ),
              );
            },
          ),
        ],
      ),

      body: SingleChildScrollView(
        padding: const EdgeInsets.all(20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Text(
              'Welcome Back, Anwar!',
              style: TextStyle(
                fontSize: 25,
                fontWeight: FontWeight.bold,
                color: primaryColor,
              ),
            ),

            const SizedBox(height: 8),

            const Text(
              'Welcome to your student dashboard.',
              style: TextStyle(color: Colors.grey),
            ),

            const SizedBox(height: 25),

            // University Information Card

            Container(
              width: double.infinity,
              padding: const EdgeInsets.all(20),
              decoration: BoxDecoration(
                color: primaryColor,
                borderRadius: BorderRadius.circular(15),
              ),

              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Image.asset(
                    'image/hel.webp',
                    height: 70,
                    width: 70,
                    fit: BoxFit.contain,
                  ),

                  const SizedBox(height: 15),

                  const Text(
                    'East Africa University',
                    style: TextStyle(
                      color: Colors.white,
                      fontSize: 21,
                      fontWeight: FontWeight.bold,
                    ),
                  ),

                  const SizedBox(height: 5),

                  const Text(
                    'Garowe Campus',
                    style: TextStyle(color: Colors.white70),
                  ),

                  const SizedBox(height: 15),

                  const Text(
                    'Student Dashboard',
                    style: TextStyle(
                      color: Colors.white,
                      fontSize: 15,
                    ),
                  ),
                ],
              ),
            ),

            const SizedBox(height: 30),

            // Quick Actions

            const Text(
              'Quick Actions',
              style: TextStyle(
                fontSize: 21,
                fontWeight: FontWeight.bold,
              ),
            ),

            const SizedBox(height: 15),

            Row(
              children: [
                Expanded(
                  child: actionCard(
                    Icons.calendar_month,
                    'My Attendance',
                    () {
                      Navigator.push(
                        context,
                        MaterialPageRoute(
                          builder: (context) =>
                              const AttendanceScreen(),
                        ),
                      );
                    },
                  ),
                ),

                const SizedBox(width: 15),

                Expanded(
                  child: actionCard(
                    Icons.grade,
                    'Exam Results',
                    () {
                      Navigator.push(
                        context,
                        MaterialPageRoute(
                          builder: (context) =>
                              const ExamResultsScreen(),
                        ),
                      );
                    },
                  ),
                ),
              ],
            ),

            const SizedBox(height: 30),

            // University Information

            const Text(
              'University Information',
              style: TextStyle(
                fontSize: 21,
                fontWeight: FontWeight.bold,
              ),
            ),

            const SizedBox(height: 15),

            const ListTile(
              leading: Icon(
                Icons.campaign,
                color: primaryColor,
              ),
              title: Text('University Announcements'),
              subtitle: Text('Check the latest university news.'),
            ),

            const Divider(),

            const ListTile(
              leading: Icon(
                Icons.calendar_month,
                color: primaryColor,
              ),
              title: Text('Academic Calendar'),
              subtitle: Text('View academic schedules.'),
            ),

            const Divider(),

            const ListTile(
              leading: Icon(
                Icons.menu_book,
                color: primaryColor,
              ),
              title: Text('My Courses'),
              subtitle: Text('View your registered courses.'),
            ),
          ],
        ),
      ),
    );
  }

  // Quick Action Card Widget

  Widget actionCard(
    IconData icon,
    String title,
    VoidCallback onTap,
  ) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        padding: const EdgeInsets.all(20),
        decoration: BoxDecoration(
          color: const Color(0xFFF0F0FA),
          borderRadius: BorderRadius.circular(15),
        ),

        child: Column(
          children: [
            Icon(
              icon,
              size: 40,
              color: primaryColor,
            ),

            const SizedBox(height: 10),

            Text(
              title,
              textAlign: TextAlign.center,
              style: const TextStyle(
                fontWeight: FontWeight.bold,
              ),
            ),
          ],
        ),
      ),
    );
  }
}

// 2. ATTENDANCE SCREEN

class AttendanceScreen extends StatelessWidget {
  const AttendanceScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('My Attendance'),
        backgroundColor: primaryColor,
        foregroundColor: Colors.white,
      ),

      body: SingleChildScrollView(
        padding: const EdgeInsets.all(20),

        child: Column(
          children: [
            const SizedBox(height: 20),

            // Attendance Percentage

            const CircleAvatar(
              radius: 65,
              backgroundColor: Color(0xFFE5E5F5),
              child: Text(
                '85%',
                style: TextStyle(
                  fontSize: 30,
                  fontWeight: FontWeight.bold,
                  color: primaryColor,
                ),
              ),
            ),

            const SizedBox(height: 15),

            const Text(
              'Overall Attendance',
              style: TextStyle(
                fontSize: 23,
                fontWeight: FontWeight.bold,
              ),
            ),

            const SizedBox(height: 30),

            attendanceItem(
              'Classes Attended',
              '34',
              Icons.check_circle,
            ),

            attendanceItem(
              'Classes Absent',
              '6',
              Icons.cancel,
            ),

            attendanceItem(
              'Total Classes',
              '40',
              Icons.menu_book,
            ),

            const SizedBox(height: 30),

            // Subject Attendance

            const Align(
              alignment: Alignment.centerLeft,
              child: Text(
                'Attendance by Subject',
                style: TextStyle(
                  fontSize: 20,
                  fontWeight: FontWeight.bold,
                ),
              ),
            ),

            const SizedBox(height: 20),

            attendanceProgress('Programming', 0.90),

            const SizedBox(height: 20),

            attendanceProgress('Networking', 0.80),

            const SizedBox(height: 20),

            attendanceProgress('Database', 0.85),

            const SizedBox(height: 20),

            attendanceProgress('Mathematics', 0.75),
          ],
        ),
      ),
    );
  }

  Widget attendanceItem(
    String title,
    String value,
    IconData icon,
  ) {
    return ListTile(
      leading: Icon(
        icon,
        color: primaryColor,
        size: 30,
      ),

      title: Text(title),

      trailing: Text(
        value,
        style: const TextStyle(
          fontSize: 18,
          fontWeight: FontWeight.bold,
        ),
      ),
    );
  }

  Widget attendanceProgress(String subject, double percentage) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Text(
              subject,
              style: const TextStyle(
                fontWeight: FontWeight.bold,
              ),
            ),

            Text('${(percentage * 100).toInt()}%'),
          ],
        ),

        const SizedBox(height: 8),

        LinearProgressIndicator(
          value: percentage,
          minHeight: 10,
          color: primaryColor,
          backgroundColor: const Color(0xFFE5E5F5),
          borderRadius: BorderRadius.circular(10),
        ),
      ],
    );
  }
}

// 3. EXAM RESULTS SCREEN

class ExamResultsScreen extends StatelessWidget {
  const ExamResultsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Exam Results'),
        backgroundColor: primaryColor,
        foregroundColor: Colors.white,
      ),

      body: SingleChildScrollView(
        padding: const EdgeInsets.all(20),

        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Text(
              'Academic Performance',
              style: TextStyle(
                fontSize: 24,
                fontWeight: FontWeight.bold,
                color: primaryColor,
              ),
            ),

            const SizedBox(height: 20),

            // GPA Card

            Container(
              width: double.infinity,
              padding: const EdgeInsets.all(25),

              decoration: BoxDecoration(
                color: primaryColor,
                borderRadius: BorderRadius.circular(15),
              ),

              child: const Column(
                children: [
                  Text(
                    'Overall GPA',
                    style: TextStyle(
                      color: Colors.white70,
                      fontSize: 18,
                    ),
                  ),

                  SizedBox(height: 10),

                  Text(
                    '3.65',
                    style: TextStyle(
                      color: Colors.white,
                      fontSize: 40,
                      fontWeight: FontWeight.bold,
                    ),
                  ),

                  Text(
                    'Academic Year 2026',
                    style: TextStyle(
                      color: Colors.white70,
                    ),
                  ),
                ],
              ),
            ),

            const SizedBox(height: 30),

            const Text(
              'Subject Results',
              style: TextStyle(
                fontSize: 21,
                fontWeight: FontWeight.bold,
              ),
            ),

            const SizedBox(height: 15),

            resultItem('Programming', '90', 'A'),

            resultItem('Networking', '85', 'B+'),

            resultItem('Database', '88', 'A'),

            resultItem('Web Development', '92', 'A'),

            resultItem('Mathematics', '78', 'B'),
          ],
        ),
      ),
    );
  }

  Widget resultItem(
    String subject,
    String marks,
    String grade,
  ) {
    return Card(
      elevation: 1,
      margin: const EdgeInsets.only(bottom: 10),

      child: ListTile(
        leading: const Icon(
          Icons.menu_book,
          color: primaryColor,
        ),

        title: Text(
          subject,
          style: const TextStyle(
            fontWeight: FontWeight.bold,
          ),
        ),

        subtitle: Text('Marks: $marks / 100'),

        trailing: Text(
          grade,
          style: const TextStyle(
            color: primaryColor,
            fontSize: 18,
            fontWeight: FontWeight.bold,
          ),
        ),
      ),
    );
  }
}
