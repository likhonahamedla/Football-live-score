import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:flutter/material.dart';
import 'package:live_score_app/models/football_match_model.dart';
import 'package:live_score_app/ui/widgets/snack_bar_message.dart';

class EditAlertDialog extends StatefulWidget {
  EditAlertDialog({super.key, required this.matchModel});

  FootballMatchModel matchModel;

  @override
  State<EditAlertDialog> createState() => _EditAlertDialogState();
}

class _EditAlertDialogState extends State<EditAlertDialog> {
  TextEditingController _team1NameController = TextEditingController();
  TextEditingController _team2NameController = TextEditingController();
  TextEditingController _team1ScoreController = TextEditingController();
  TextEditingController _team2ScoreController = TextEditingController();
  TextEditingController _winningTeamNameController = TextEditingController();
  GlobalKey<FormState> _formKey = GlobalKey<FormState>();
  bool _isYesSelected = true;
  @override
  void initState() {
    // TODO: implement initState
    super.initState();
    _team1NameController.text = widget.matchModel.team1Name;
    _team2NameController.text = widget.matchModel.team2Name;
    _team1ScoreController.text = widget.matchModel.team1Score.toString();
    _team2ScoreController.text = widget.matchModel.team2Score.toString();
    _isYesSelected = widget.matchModel.isRunning;
    _winningTeamNameController.text = widget.matchModel.winnerTeam;
  }

  @override
  Widget build(BuildContext context) {
    return AlertDialog(
      title: Text('Edit match details'),
      content: Form(
        key: _formKey,
        autovalidateMode: AutovalidateMode.onUserInteraction,
        child: SingleChildScrollView(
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
            ],
          ),
        ),
      ),
      actions: [
        Row(
          children: [
            Expanded(
              child: TextButton(
                onPressed: _cancelButton,
                child: Text('Cancel'),
              ),
            ),
            Expanded(
              child: ElevatedButton(
                onPressed: _updateButton,
                child: Text('Ok'),
              ),
            ),
          ],
        ),
      ],
    );
  }

  void _cancelButton() {
    Navigator.pop(context);
  }

  void _updateButton() async {
    try {
      FirebaseFirestore _fireStore = await FirebaseFirestore.instance;
      _fireStore.collection('football').doc(widget.matchModel.docId).update({
        'team1_name': _team1NameController.text,
        'team2_name': _team2NameController.text,
        'team1_score': int.parse(_team1ScoreController.text),
        'team2_score': int.parse(_team2ScoreController.text),
        'is_running': _isYesSelected,
        'winner_team': _isYesSelected ? '' : _winningTeamNameController.text,
      });
      Navigator.pop(context);
    } catch (e) {
      showSnackbarMessage(context, e.toString());
    }
  }
}
