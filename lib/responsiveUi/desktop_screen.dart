import 'package:fl_chart/fl_chart.dart';
import 'package:flutter/material.dart';

class DesktopScreen extends StatelessWidget {
  const DesktopScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF5F6FA),
      body: Row(
        children: [
          // Sidebar
          Flexible(
            flex: 1,
            child: Container(
              color: Colors.white,
              child: Column(
                children: [
                  // Profile Section
                  Container(
                    padding: const EdgeInsets.all(20),
                    child: Column(
                      children: [
                        Row(
                          children: [
                            Container(
                              width: 40,
                              height: 40,
                              decoration: BoxDecoration(
                                color: Colors.red,
                                borderRadius: BorderRadius.circular(8),
                              ),
                              child: const Center(
                                child: Text(
                                  'AS',
                                  style: TextStyle(
                                    color: Colors.white,
                                    fontWeight: FontWeight.bold,
                                  ),
                                ),
                              ),
                            ),
                            const SizedBox(width: 10),
                            const Text(
                              'Adstacks',
                              style: TextStyle(
                                fontSize: 16,
                                fontWeight: FontWeight.bold,
                              ),
                            ),
                          ],
                        ),
                        const SizedBox(height: 20),
                        Container(
                          padding: const EdgeInsets.all(15),
                          decoration: BoxDecoration(
                            color: const Color(0xFFF8F9FA),
                            borderRadius: BorderRadius.circular(12),
                          ),
                          child: Row(
                            children: [
                              const CircleAvatar(radius: 20, child: Text('PM')),
                              const SizedBox(width: 10),
                              Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: const [
                                  Text(
                                    'Pooja Mishra',
                                    style: TextStyle(
                                      fontWeight: FontWeight.bold,
                                    ),
                                  ),
                                  Text(
                                    'Admin',
                                    style: TextStyle(
                                      color: Colors.grey,
                                      fontSize: 12,
                                    ),
                                  ),
                                ],
                              ),
                            ],
                          ),
                        ),
                      ],
                    ),
                  ),

                  // Navigation
                  Expanded(
                    child: ListView(
                      children: [
                        _navItem(Icons.home, 'Home', true),
                        _navItem(Icons.people, 'Employees'),
                        _navItem(Icons.access_time, 'Attendance'),
                        _navItem(Icons.summarize, 'Summary'),
                        _navItem(Icons.info, 'Information'),
                        const Padding(
                          padding: EdgeInsets.all(20),
                          child: Text(
                            'WORKSPACES',
                            style: TextStyle(
                              fontSize: 12,
                              color: Colors.grey,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                        ),
                        _navItem(Icons.keyboard_arrow_down, 'Adstacks'),
                        _navItem(Icons.keyboard_arrow_down, 'Finance'),
                      ],
                    ),
                  ),

                  // Bottom Navigation
                  Padding(
                    padding: const EdgeInsets.all(20),
                    child: Column(
                      children: [
                        _navItem(Icons.settings, 'Setting'),
                        _navItem(Icons.logout, 'Logout'),
                      ],
                    ),
                  ),
                ],
              ),
            ),
          ),

          // Main Content
          Flexible(
            flex: 3,
            child: Padding(
              padding: const EdgeInsets.all(20),
              child: Column(
                children: [
                  // Header
                  Row(
                    children: [
                      const Text(
                        'Home',
                        style: TextStyle(
                          fontSize: 28,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                      const Spacer(),
                      Expanded(
                        flex: 2,
                        child: Container(
                          height: 40,
                          decoration: BoxDecoration(
                            color: const Color(0xFF2C3E50),
                            borderRadius: BorderRadius.circular(20),
                          ),
                          child: const TextField(
                            decoration: InputDecoration(
                              hintText: 'Search',
                              hintStyle: TextStyle(color: Colors.grey),
                              prefixIcon: Icon(
                                Icons.search,
                                color: Colors.grey,
                              ),
                              border: InputBorder.none,
                            ),
                            style: TextStyle(color: Colors.white),
                          ),
                        ),
                      ),
                      const SizedBox(width: 20),
                      IconButton(
                        onPressed: () {},
                        icon: Icon(
                          Icons.notifications_outlined,
                          color: Colors.grey,
                        ),
                      ),
                      const SizedBox(width: 15),
                      IconButton(
                        onPressed: () {},
                        icon: Icon(Icons.language, color: Colors.grey),
                      ),
                      const SizedBox(width: 15),
                      IconButton(
                        onPressed: () {},
                        icon: Icon(
                          Icons.power_settings_new,
                          color: Colors.grey,
                        ),
                      ),
                      const SizedBox(width: 15),
                      const CircleAvatar(radius: 18, child: Text('PM')),
                    ],
                  ),
                  const SizedBox(height: 30),

                  // Content Area
                  Expanded(
                    child: SingleChildScrollView(
                      child: Column(
                        children: [
                          _buildTopCard(context),
                          const SizedBox(height: 20),
                          Row(
                            children: [
                              Expanded(child: _buildProjectsCard()),
                              const SizedBox(width: 20),
                              Expanded(child: _buildCreatorsCard()),
                            ],
                          ),
                          const SizedBox(height: 20),
                          _buildChart(),
                        ],
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ),

          // Right Panel
          Flexible(
            flex: 1,
            child: SingleChildScrollView(
              child: Container(
                color: const Color(0xFF2C3E50),
                padding: const EdgeInsets.all(20),
                child: Column(
                  children: [
                    _buildTimeSection(),
                    const SizedBox(height: 20),
                    _buildEventCard(
                      '🎉 Today Birthday 🎉',
                      '2',
                      'Birthday Wishing',
                      2,
                    ),
                    const SizedBox(height: 20),
                    _buildEventCard(
                      '🎉 Anniversary 🎉',
                      '3',
                      'Anniversary Wishing',
                      3,
                    ),
                  ],
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }

  // 🔹 Widgets (reuse same code as your original, unchanged)
  static Widget _navItem(IconData icon, String title, [bool active = false]) {
    return Container(
      margin: const EdgeInsets.symmetric(horizontal: 15, vertical: 5),
      decoration: BoxDecoration(
        color: active ? const Color(0xFF6C5CE7).withOpacity(0.1) : null,
        borderRadius: BorderRadius.circular(8),
      ),
      child: Padding(
        padding: const EdgeInsets.all(8.0),
        child: IconButton(
          onPressed: () {},
          icon: Row(
            children: [
              Icon(icon, color: active ? const Color(0xFF6C5CE7) : Colors.grey),
              SizedBox(width: 12),
              Text(
                title,
                style: TextStyle(
                  color: active ? const Color(0xFF6C5CE7) : Colors.grey[700],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  static Widget _buildTopCard(BuildContext context) => Container(
    width: double.infinity,
    padding: const EdgeInsets.all(20),
    decoration: BoxDecoration(
      gradient: const LinearGradient(
        colors: [Color(0xFF6C5CE7), Color(0xFFA29BFE)],
      ),
      borderRadius: BorderRadius.circular(15),
    ),
    child: Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: const [
        Text(
          'ETHEREUM 2.0',
          style: TextStyle(color: Colors.white70, fontSize: 12),
        ),
        SizedBox(height: 5),
        Text(
          'Top Rating\nProject',
          style: TextStyle(
            color: Colors.white,
            fontSize: 24,
            fontWeight: FontWeight.bold,
          ),
        ),
        SizedBox(height: 10),
        Text(
          'Trending project and high rating\nProject Created by team',
          style: TextStyle(color: Colors.white70, fontSize: 12),
        ),
      ],
    ),
  );

  static Widget _buildProjectsCard() => Container(
    padding: const EdgeInsets.all(20),
    decoration: BoxDecoration(
      color: const Color(0xFF2C3E50),
      borderRadius: BorderRadius.circular(15),
    ),
    child: Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const Text(
          'All Projects',
          style: TextStyle(
            color: Colors.white,
            fontSize: 16,
            fontWeight: FontWeight.bold,
          ),
        ),
        const SizedBox(height: 20),
        ...[Colors.red, Colors.blue, Colors.orange].map(
          (color) => Padding(
            padding: const EdgeInsets.only(bottom: 15),
            child: Row(
              children: [
                Container(
                  width: 40,
                  height: 40,
                  decoration: BoxDecoration(
                    color: color,
                    borderRadius: BorderRadius.circular(8),
                  ),
                ),
                const SizedBox(width: 15),
                const Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        'Technology behind the Blockchain',
                        style: TextStyle(
                          color: Colors.white,
                          fontSize: 12,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                      Text(
                        'Project • We project allows',
                        style: TextStyle(color: Colors.grey, fontSize: 10),
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
        ),
      ],
    ),
  );

  static Widget _buildCreatorsCard() => Container(
    padding: const EdgeInsets.all(20),
    decoration: BoxDecoration(
      color: const Color(0xFF2C3E50),
      borderRadius: BorderRadius.circular(15),
    ),
    child: Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const Text(
          'Top Creators',
          style: TextStyle(
            color: Colors.white,
            fontSize: 16,
            fontWeight: FontWeight.bold,
          ),
        ),
        const SizedBox(height: 10),
        Row(
          children: const [
            Text('Name', style: TextStyle(color: Colors.grey, fontSize: 12)),
            Spacer(),
            Text(
              'Artworks',
              style: TextStyle(color: Colors.grey, fontSize: 12),
            ),
            SizedBox(width: 20),
            Text('Rating', style: TextStyle(color: Colors.grey, fontSize: 12)),
          ],
        ),
        const SizedBox(height: 15),
        ...['@maddison_c42', '@karl002', '@maddison_c42', '@maddison_c42'].map(
          (name) => Padding(
            padding: const EdgeInsets.symmetric(vertical: 5),
            child: Row(
              children: [
                const CircleAvatar(radius: 12, backgroundColor: Colors.grey),
                const SizedBox(width: 10),
                Text(
                  name,
                  style: const TextStyle(color: Colors.white, fontSize: 12),
                ),
                const Spacer(),
                const Text(
                  '9821',
                  style: TextStyle(color: Colors.grey, fontSize: 12),
                ),
                const SizedBox(width: 30),
                Container(
                  width: 60,
                  height: 4,
                  decoration: BoxDecoration(
                    color: Color(0xFF6C5CE7),
                    borderRadius: BorderRadius.circular(2),
                  ),
                ),
              ],
            ),
          ),
        ),
      ],
    ),
  );

  static Widget _buildChart() => Container(
    height: 300,
    padding: const EdgeInsets.all(20),
    decoration: BoxDecoration(
      color: Colors.white,
      borderRadius: BorderRadius.circular(15),
    ),
    child: LineChart(
      LineChartData(
        gridData: FlGridData(show: false),
        titlesData: FlTitlesData(
          leftTitles: AxisTitles(
            sideTitles: SideTitles(showTitles: true, interval: 10),
          ),
          bottomTitles: AxisTitles(sideTitles: SideTitles(showTitles: true)),
          rightTitles: AxisTitles(sideTitles: SideTitles(showTitles: false)),
          topTitles: AxisTitles(sideTitles: SideTitles(showTitles: false)),
        ),
        borderData: FlBorderData(show: false),
        lineBarsData: [
          LineChartBarData(
            spots: [
              FlSpot(0, 30),
              FlSpot(1, 25),
              FlSpot(2, 35),
              FlSpot(3, 45),
              FlSpot(4, 40),
              FlSpot(5, 50),
            ],
            isCurved: true,
            color: Colors.pink,
            barWidth: 3,
            dotData: FlDotData(show: false),
          ),
          LineChartBarData(
            spots: [
              FlSpot(0, 20),
              FlSpot(1, 30),
              FlSpot(2, 25),
              FlSpot(3, 40),
              FlSpot(4, 35),
              FlSpot(5, 45),
            ],
            isCurved: true,
            color: Colors.blue,
            barWidth: 3,
            dotData: FlDotData(show: false),
          ),
        ],
      ),
    ),
  );

  static Widget _buildTimeSection() => Container(
    padding: const EdgeInsets.all(15),
    decoration: BoxDecoration(
      color: Colors.white12,
      borderRadius: BorderRadius.circular(10),
    ),
    child: Column(
      children: [
        const Text(
          'GENERAL 10:00 AM TO 7:00 PM',
          style: TextStyle(
            color: Colors.white,
            fontSize: 12,
            fontWeight: FontWeight.bold,
          ),
        ),
        const SizedBox(height: 15),
        Container(
          padding: const EdgeInsets.all(10),
          decoration: BoxDecoration(
            color: Colors.white,
            borderRadius: BorderRadius.circular(8),
          ),
          child: Column(
            children: [
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: const [
                  Text(
                    'September',
                    style: TextStyle(fontSize: 14, fontWeight: FontWeight.bold),
                  ),
                  Text(
                    '2024',
                    style: TextStyle(fontSize: 14, color: Colors.grey),
                  ),
                ],
              ),
              const SizedBox(height: 10),
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceAround,
                children: ['Mo', 'Tu', 'We', 'Th', 'Fr', 'Sa', 'Su']
                    .map(
                      (d) => Text(
                        d,
                        style: const TextStyle(
                          fontSize: 10,
                          color: Colors.grey,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                    )
                    .toList(),
              ),
              const SizedBox(height: 5),
              GridView.builder(
                shrinkWrap: true,
                physics: const NeverScrollableScrollPhysics(),
                gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                  crossAxisCount: 7,
                  childAspectRatio: 1,
                ),
                itemCount: 30,
                itemBuilder: (_, i) {
                  int day = i + 1;
                  bool isToday = day == 5;
                  return Container(
                    margin: const EdgeInsets.all(2),
                    decoration: BoxDecoration(
                      color: isToday ? const Color(0xFF6C5CE7) : null,
                      borderRadius: BorderRadius.circular(4),
                    ),
                    child: Center(
                      child: Text(
                        day.toString(),
                        style: TextStyle(
                          fontSize: 10,
                          color: isToday ? Colors.white : Colors.black87,
                        ),
                      ),
                    ),
                  );
                },
              ),
            ],
          ),
        ),
      ],
    ),
  );

  static Widget _buildEventCard(
    String title,
    String count,
    String buttonText,
    int avatarCount,
  ) => Container(
    padding: const EdgeInsets.all(15),
    decoration: BoxDecoration(
      color: Colors.white12,
      borderRadius: BorderRadius.circular(10),
    ),
    child: Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          title,
          style: const TextStyle(
            color: Colors.white,
            fontSize: 14,
            fontWeight: FontWeight.bold,
          ),
        ),
        const SizedBox(height: 15),
        Row(
          children: List.generate(
            avatarCount,
            (i) => Padding(
              padding: const EdgeInsets.only(right: 5),
              child: CircleAvatar(
                radius: 15,
                backgroundColor: [
                  Colors.orange,
                  Colors.blue,
                  Colors.green,
                ][i % 3],
              ),
            ),
          ),
        ),
        const SizedBox(height: 10),
        Row(
          children: [
            const Text(
              'Total',
              style: TextStyle(color: Colors.grey, fontSize: 12),
            ),
            const Spacer(),
            Text(
              count,
              style: const TextStyle(
                color: Colors.white,
                fontSize: 20,
                fontWeight: FontWeight.bold,
              ),
            ),
          ],
        ),
        const SizedBox(height: 15),
        Container(
          width: double.infinity,
          padding: const EdgeInsets.symmetric(vertical: 10),
          decoration: BoxDecoration(
            color: Colors.purple,
            borderRadius: BorderRadius.circular(18),
          ),
          child: Center(
            child: TextButton(
              onPressed: () {},
              child: Text(
                buttonText,
                style: const TextStyle(
                  color: Colors.white,
                  fontSize: 12,
                  fontWeight: FontWeight.bold,
                ),
              ),
            ),
          ),
        ),
      ],
    ),
  );
}
