import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:flutter/material.dart';
import 'package:live_score_app/models/football_match_model.dart';

class AddNewMatchScreen extends StatefulWidget {
  const AddNewMatchScreen({super.key});
  static String name = '/addNewMatchScreen';

  @override
  State<AddNewMatchScreen> createState() => _AddNewMatchScreenState();
}

class _AddNewMatchScreenState extends State<AddNewMatchScreen> {
  TextEditingController _team1NameController = TextEditingController();
  TextEditingController _team2NameController = TextEditingController();
  TextEditingController _team1ScoreController = TextEditingController();
  TextEditingController _team2ScoreController = TextEditingController();
  TextEditingController _winningTeamNameController = TextEditingController();
  GlobalKey<FormState> _formKey = GlobalKey<FormState>();
  bool _isYesSelected = true;
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        centerTitle: true,
        backgroundColor: Colors.teal,
        title: Text(
          'Add New ⚽Match',
          style: Theme.of(context).textTheme.titleLarge,
        ),
      ),
      body: SingleChildScrollView(
        child: Padding(
          padding: const EdgeInsets.all(8.0),
          child: Form(
            key: _formKey,
            autovalidateMode: AutovalidateMode.onUserInteraction,
            child: Column(
              spacing: 15,
              children: [
                SizedBox(height: 10),
                Text(
                  'Add New Football Match',
                  style: Theme.of(context).textTheme.bodyLarge,
                ),
                TextFormField(
                  controller: _team1NameController,
                  decoration: InputDecoration(hintText: 'Team 1 Name'),
                  validator: (value) {
                    if (value?.trim().isEmpty ?? true) {
                      return 'Enter the Team Name';
                    }
                    return null;
                  },
                ),
                TextFormField(
                  controller: _team2NameController,
                  decoration: InputDecoration(hintText: 'Team 2 Name'),
                  validator: (value) {
                    if (value?.trim().isEmpty ?? true) {
                      return 'Enter the Team Name';
                    }
                    return null;
                  },
                ),
                TextFormField(
                  controller: _team1ScoreController,
                  keyboardType: TextInputType.number,
                  decoration: InputDecoration(hintText: 'Team 1 Score'),
                  validator: (value) {
                    if (value?.trim().isEmpty ?? true) {
                      return 'Enter the Team Score';
                    }
                    return null;
                  },
                ),
                TextFormField(
                  controller: _team2ScoreController,
                  keyboardType: TextInputType.number,
                  decoration: InputDecoration(hintText: 'Team 2 Score'),
                  validator: (value) {
                    if (value?.trim().isEmpty ?? true) {
                      return 'Enter the Team Score';
                    }
                    return null;
                  },
                ),
                Text(
                  'Is the game running?',
                  style: Theme.of(context).textTheme.bodyMedium,
                ),
                Row(
                  children: [
                    Expanded(
                      child: RadioListTile<bool>(
                        value: true,
                        groupValue: _isYesSelected,
                        title: Text('Yes'),
                        onChanged: (bool? value) {
                          setState(() {
                            _isYesSelected = value!;
                          });
                        },
                      ),
                    ),
                    Expanded(
                      child: RadioListTile<bool>(
                        value: false,
                        groupValue: _isYesSelected,
                        title: Text('No'),
                        onChanged: (bool? value) {
                          setState(() {
                            _isYesSelected = value!;
                          });
                        },
                      ),
                    ),
                  ],
                ),
                if (!_isYesSelected)
                  TextFormField(
                    controller: _winningTeamNameController,
                    decoration: InputDecoration(hintText: 'Winning Team Name'),
                  ),
                SizedBox(height: 10),
                FilledButton(
                  onPressed: _submitButton,
                  child: Icon(Icons.arrow_forward_ios, size: 30),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }

  void _submitButton() {
    if (_formKey.currentState!.validate()) {
      _getData();
    }
  }

  Future<void> _getData() async {
    FirebaseFirestore _fireStore = FirebaseFirestore.instance;

    FootballMatchModel _footballMatchModel = FootballMatchModel(
      team1Name: _team1NameController.text.trim(),
      team2Name: _team2NameController.text.trim(),
      team1Score: int.parse(_team1ScoreController.text.trim()),
      team2Score: int.parse(_team2ScoreController.text.trim()),
      isRunning: _isYesSelected,
      winnerTeam: _isYesSelected ? '' : _winningTeamNameController.text.trim(),
    );
    try {
      await _fireStore
          .collection('football')
          .add(_footballMatchModel.toFireStore());
      ScaffoldMessenger.of(
        context,
      ).showSnackBar(SnackBar(content: Text('New Match data added')));
      Navigator.pop(context);
    } catch (e) {
      ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text('$e')));
    }
  }
  @override
  void dispose() {
    // TODO: implement dispose
    super.dispose();
    _team1NameController.dispose();
    _team2NameController.dispose();
    _team1ScoreController.dispose();
    _team2ScoreController.dispose();
    _winningTeamNameController.dispose();
  }
}
