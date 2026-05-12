import 'package:flutter/material.dart';
import 'package:itg_mobile_pertemuan_5/pages/register_page.dart';
import 'package:itg_mobile_pertemuan_5/pages/detail_quest_page.dart';
import 'package:itg_mobile_pertemuan_5/widgets/chips.widget.dart';
import 'package:itg_mobile_pertemuan_5/widgets/quest_widget.dart';
import './widgets/header.widget.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Pertemuan 6 - Adventure Guild',
      initialRoute: "/",
      onGenerateRoute: (datas) {
        if (datas.name == "/") {
          if (datas.arguments == null || datas.arguments is! Map) {
            return MaterialPageRoute(builder: (context) => const RegisterPage());
          }

          final args = Map<String, dynamic>.from(datas.arguments as Map);
          return MaterialPageRoute(
            builder: (context) => HomePage(userData: args),
          );
        }
        return null;
      },
    );
  }
}

class HomePage extends StatefulWidget {
  final Map<String, dynamic> userData;

  const HomePage({super.key, required this.userData});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  final List<Map<String, dynamic>> quests = [
    {
      "title": "Slay the Dragon",
      "rank": "S",
      "reward": "1000 Gold",
      "image": "https://images.unsplash.com/photo-1577456795415-e23a3250b73c?q=80&w=1000&auto=format&fit=crop",
      "desc": "Defeat the ancient dragon causing havoc in the northern mountains.",
      "isTaken": false,
    },
    {
      "title": "Gather Medicinal Herbs",
      "rank": "F",
      "reward": "10 Gold",
      "image": "https://images.unsplash.com/photo-1542614561-9f939e607421?q=80&w=1000&auto=format&fit=crop",
      "desc": "Gather 10 medicinal herbs from the dark forest.",
      "isTaken": false,
    },
    {
      "title": "Escort the Merchant",
      "rank": "B",
      "reward": "500 Gold",
      "image": "https://images.unsplash.com/photo-1605806616949-1e87b487cb2a?q=80&w=1000&auto=format&fit=crop",
      "desc": "Escort a wealthy merchant to the capital city.",
      "isTaken": false,
    }
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(
          "Out Sourcing",
          style: TextStyle(fontWeight: FontWeight.bold, color: Colors.white),
        ),
        backgroundColor: Colors.amber,
      ),
      body: Padding(
        padding: const EdgeInsets.all(12),
        child: SingleChildScrollView(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              HeaderWidget(
                name: widget.userData['name'] ?? "Unknown",
                level: widget.userData['level'] ?? 1,
                role: widget.userData['job'] ?? "Jobless",
                rank: widget.userData['rank'] ?? "None",
              ),
              SizedBox(height: 12),
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                children: [
                  ChipsWidget(
                    color: Colors.red,
                    icon: Icons.favorite,
                    label: "Skills",
                    value: "Weng Dev",
                    bg: Colors.black,
                  ),
                  ChipsWidget(
                    color: Colors.yellow,
                    icon: Icons.star,
                    label: "Status",
                    value: "Student",
                    bg: Colors.red,
                  ),
                  ChipsWidget(
                    color: Colors.blue,
                    icon: Icons.numbers,
                    label: "Semester",
                    value: "6",
                    bg: Colors.yellow,
                  ),
                ],
              ),
              SizedBox(height: 16),
              Text("Quest List", style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
              SizedBox(height: 12),
              Column(
                children: quests.asMap().entries.map((entry) {
                  int index = entry.key;
                  var q = entry.value;
                  return Padding(
                    padding: const EdgeInsets.only(bottom: 10),
                    child: QuestWidget(
                      title: q['title'],
                      rank: q['rank'],
                      isTaken: q['isTaken'],
                      onTap: () async {
                        final result = await Navigator.push(
                          context,
                          MaterialPageRoute(
                            builder: (context) => DetailQuestPage(quest: q),
                          ),
                        );

                        if (result == true) {
                          setState(() {
                            quests[index]['isTaken'] = true;
                          });
                        }
                      },
                    ),
                  );
                }).toList(),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
