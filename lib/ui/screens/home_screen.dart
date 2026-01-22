import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
import 'package:live_score_app/messaging/local_notification_service.dart';
import 'package:live_score_app/models/football_match_model.dart';
import 'package:live_score_app/ui/screens/sign_in_screen.dart';
import 'package:live_score_app/ui/screens/edit_alert_dialog.dart';

import 'add_new_match_screen.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});
  static String name = '/homeScreen';

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  final List<FootballMatchModel> _footballMatchList = [];
  final FirebaseFirestore _firestore = FirebaseFirestore.instance;
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        centerTitle: true,
        backgroundColor: Colors.teal,
        title: Text(
          'Live Score⚽',
          style: Theme.of(context).textTheme.titleLarge,
        ),
        actions: [
          IconButton(
            onPressed: _logOutButton,
            icon: Icon(Icons.logout, size: 30),
          ),
        ],
      ),
      body: StreamBuilder(
        stream: _firestore.collection('football').snapshots(),
        builder: (BuildContext context, AsyncSnapshot<dynamic> snapshot) {
          if (snapshot.connectionState == ConnectionState.waiting) {
            return Center(child: CircularProgressIndicator());
          }
          if (snapshot.hasError) {
            return Center(child: Text('Error:${snapshot.error}'));
          }
          if (snapshot.hasData) {
            _footballMatchList.clear();
            for (QueryDocumentSnapshot<Map<String, dynamic>> doc
                in snapshot.data!.docs) {
              _footballMatchList.add(
                FootballMatchModel.fromFireStore(doc.data(), doc.id),
              );
            }
            return ListView.separated(
              itemBuilder: (context, index) {
                final footballMatch = _footballMatchList[index];
                return Container(
                  color: footballMatch.isRunning ? Colors.green : Colors.red,
                  child: ListTile(
                    leading: Icon(Icons.sports_soccer, size: 35),
                    title: Text(
                      '${footballMatch.team1Name} vs ${footballMatch.team2Name}',
                      style: Theme.of(context).textTheme.titleLarge,
                    ),
                    subtitle: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          'Winning Team: ${footballMatch.winnerTeam}',
                          style: Theme.of(context).textTheme.titleMedium,
                        ),
                        Row(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                          children: [
                            IconButton(
                              onPressed: () =>
                                  _deleteMatch(footballMatch.docId!),
                              icon: Icon(
                                Icons.delete,
                                size: 30,
                                color: Colors.white,
                              ),
                            ),
                            IconButton(
                              onPressed: () => _updateMatch(footballMatch),
                              icon: Icon(
                                Icons.edit_note_outlined,
                                size: 30,
                                color: Colors.white,
                              ),
                            ),
                          ],
                        ),
                      ],
                    ),
                    trailing: Text(
                      '${footballMatch.team1Score}:${footballMatch.team2Score}',
                      style: Theme.of(context).textTheme.titleLarge,
                    ),
                  ),
                );
              },
              separatorBuilder: (context, index) {
                return Divider();
              },
              itemCount: _footballMatchList.length,
            );
          }
          return SizedBox();
        },
      ),
      floatingActionButton: Row(
        mainAxisAlignment: MainAxisAlignment.spaceAround,
        children: [
          FloatingActionButton(
            onPressed: () {
              Navigator.pushNamed(context, AddNewMatchScreen.name);
            },
            child: Icon(Icons.add_box, size: 45),
          ),
          FloatingActionButton(
            onPressed: () {
              LocalNotificationService.showNotification();
            },
            child: Icon(Icons.notifications_active, size: 45),
          ),
        ],
      ),
    );
  }

  Future<void> _deleteMatch(String docId) async {
    await _firestore.collection('football').doc(docId).delete();
  }

  void _updateMatch(FootballMatchModel matchData) {
    showDialog(
      context: context,
      builder: (context) {
        return EditAlertDialog(matchModel: matchData);
      },
    );
  }

  Future<void> _logOutButton() async {
    await FirebaseAuth.instance.signOut();
    Navigator.pushNamedAndRemoveUntil(
      context,
      SignInScreen.name,
      (route) => false,
    );
  }
}
