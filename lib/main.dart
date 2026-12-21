import 'package:flutter/material.dart';

void main() => runApp(GameSpaceApp());

class GameSpaceApp extends StatefulWidget {
  @override
  _GameSpaceAppState createState() => _GameSpaceAppState();
}

class _GameSpaceAppState extends State<GameSpaceApp> {
  bool xMode = true;

  final games = [
    {'name': 'PUBG Mobile', 'img': '🎯', 'hours': '12.4 jam', 'fps': '120 FPS'},
    {'name': 'Mobile Legends', 'img': '⚔️', 'hours': '8.2 jam', 'fps': '120 FPS'},
    {'name': 'Genshin Impact', 'img': '🌌', 'hours': '5.6 jam', 'fps': '60 FPS'},
    {'name': 'Free Fire MAX', 'img': '🔥', 'hours': '3.1 jam', 'fps': '90 FPS'},
  ];

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      theme: ThemeData.dark(),
      home: Scaffold(
        backgroundColor: Color(0xFF0A0A0F),
        body: SafeArea(
          child: SingleChildScrollView(
            padding: EdgeInsets.all(16),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Text('GAME SPACE', style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold, letterSpacing: 2)),
                    Icon(Icons.settings, color: Colors.white70),
                  ],
                ),
                SizedBox(height: 16),
                Container(
                  padding: EdgeInsets.all(16),
                  decoration: BoxDecoration(
                    gradient: LinearGradient(colors: [Color(0xFF1A0A2E), Color(0xFF0F0F1A)]),
                    borderRadius: BorderRadius.circular(20),
                    border: Border.all(color: Colors.purpleAccent.withOpacity(0.5)),
                  ),
                  child: Column(
                    children: [
                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text('X MODE', style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold, color: xMode ? Colors.redAccent : Colors.grey)),
                              Text(xMode ? 'ON - Performance Max' : 'OFF', style: TextStyle(color: Colors.white70)),
                            ],
                          ),
                          Switch(
                            value: xMode,
                            activeColor: Colors.redAccent,
                            onChanged: (v) => setState(() => xMode = v),
                          ),
                        ],
                      ),
                      SizedBox(height: 12),
                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceAround,
                        children: [
                          _stat('120', 'FPS'),
                          _stat('38C', 'SUHU'),
                          _stat('78%', 'BATERAI'),
                          _stat('8GB', 'RAM'),
                        ],
                      ),
                      SizedBox(height: 12),
                      SizedBox(
                        width: double.infinity,
                        child: ElevatedButton(
                          style: ElevatedButton.styleFrom(backgroundColor: Colors.redAccent, shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12))),
                          onPressed: () {
                            ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text('BOOST! RAM dibersihkan, game siap digas')));
                          },
                          child: Text('BOOST NOW', style: TextStyle(fontWeight: FontWeight.bold)),
                        ),
                      ),
                    ],
                  ),
                ),
                SizedBox(height: 20),
                Text('MY GAMES', style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold, letterSpacing: 1.5)),
                SizedBox(height: 12),
                ...games.map((g) => Container(
                  margin: EdgeInsets.only(bottom: 12),
                  padding: EdgeInsets.all(12),
                  decoration: BoxDecoration(color: Color(0xFF15151F), borderRadius: BorderRadius.circular(16)),
                  child: Row(
                    children: [
                      Container(width: 56, height: 56, decoration: BoxDecoration(color: Colors.purple.withOpacity(0.2), borderRadius: BorderRadius.circular(12)), child: Center(child: Text(g['img'] as String, style: TextStyle(fontSize: 28)))),
                      SizedBox(width: 12),
                      Expanded(child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(g['name'] as String, style: TextStyle(fontWeight: FontWeight.bold, fontSize: 16)),
                          Text('${g['hours']} - ${g['fps']}', style: TextStyle(color: Colors.white54, fontSize: 12)),
                        ],
                      )),
                      ElevatedButton(
                        style: ElevatedButton.styleFrom(backgroundColor: Colors.white, foregroundColor: Colors.black),
                        onPressed: () {},
                        child: Text('PLAY'),
                      ),
                    ],
                  ),
                )).toList(),
              ],
            ),
          ),
        ),
      ),
    );
  }

  Widget _stat(String val, String label) {
    return Column(children: [
      Text(val, style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold, color: Colors.cyanAccent)),
      Text(label, style: TextStyle(fontSize: 10, color: Colors.white54)),
    ]);
  }
}
