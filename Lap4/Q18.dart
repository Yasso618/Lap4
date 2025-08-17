abstract class Scorable {
  int calcScore();
}

class Player implements Scorable {
  String name;
  int goals;
  Player(this.goals, this.name);

  @override
  int calcScore() {
    return goals;
  }
}

class Team implements Scorable {
  String name;
  List<Player> players;
  Team(this.name, this.players);

  @override
  int calcScore() {
    int totalGoals = 0;
    for (var element in players) {
      totalGoals += element.calcScore();
    }
    return totalGoals;
  }
}

class Match {
  Team team1;
  Team team2;

  Match(this.team1, this.team2);

  int get scoreTeam1 => team1.calcScore();
  int get scoreTeam2 => team2.calcScore();

  void showResult() {
    print('${team1.name} score: $scoreTeam1');
    print('${team2.name} score: $scoreTeam2');
    if (scoreTeam1 > scoreTeam2) {
      print('${team1.name} wins!');
    } else if (scoreTeam2 > scoreTeam1) {
      print('${team2.name} wins!');
    } else {
      print('The match is a draw!');
    }
  }
}

void main() {
  Player p1 = Player(2, 'Ali');
  Player p2 = Player(3, 'Omar');
  Player p3 = Player(1, 'Sara');
  Player p4 = Player(4, 'Mona');

  Team t1 = Team('Team A', [p1, p2]);
  Team t2 = Team('Team B', [p3, p4]);

  Match match = Match(t1, t2);
  match.showResult();
}
