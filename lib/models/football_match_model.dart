class FootballMatchModel {
  final String? docId;
  final String team1Name;
  final String team2Name;
  final int team1Score;
  final int team2Score;
  final bool isRunning;
  final String winnerTeam;

  FootballMatchModel({
    required this.team1Name,
    required this.team2Name,
    required this.team1Score,
    required this.team2Score,
    required this.isRunning,
    required this.winnerTeam,
    this.docId,
  });

  factory FootballMatchModel.fromFireStore(
    Map<String, dynamic> jsonData,
    String id,
  ) {
    return FootballMatchModel(
      docId: id,
      team1Name: jsonData['team1_name'],
      team2Name: jsonData['team2_name'],
      team1Score: jsonData['team1_score'],
      team2Score: jsonData['team2_score'],
      isRunning: jsonData['is_running'],
      winnerTeam: jsonData['winner_team'],
    );
  }
  Map<String, dynamic> toFireStore() {
    return {
      if (team1Name != null) 'team1_name': team1Name,
      if (team2Name != null) 'team2_name': team2Name,
      if (team1Score != null) 'team1_score': team1Score,
      if (team2Score != null) 'team2_score': team2Score,
      if (isRunning != null) 'is_running': isRunning,
      if (winnerTeam != null) 'winner_team': winnerTeam,
    };
  }
}
