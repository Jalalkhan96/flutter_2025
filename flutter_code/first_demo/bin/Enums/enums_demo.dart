// Enums examples: an enhanced enum with a label and a minimum score,
// and a plain enum used with a switch to decide what to do.
// Enhanced enums (with fields) need Dart 2.17 or later.

enum Level {
  beginner('Beginner', 0),
  intermediate('Intermediate', 40),
  advanced('Advanced', 70),
  expert('Expert', 90);

  const Level(this.label, this.minScore);

  final String label;
  final int minScore;

  // Returns the level a score belongs to (the highest level it qualifies for).
  static Level forScore(int score) {
    var result = beginner;
    for (var level in Level.values) {
      if (score >= level.minScore) {
        result = level;
      }
    }
    return result;
  }
}

enum TrafficLight { red, yellow, green }

String actionFor(TrafficLight light) {
  switch (light) {
    case TrafficLight.red:
      return 'Stop';
    case TrafficLight.yellow:
      return 'Slow down';
    case TrafficLight.green:
      return 'Go';
  }
}

void main() {
  // Every level carries its own label and minimum score.
  for (var level in Level.values) {
    print('${level.label}: needs at least ${level.minScore} points');
  }

  print('Score 55 is level: ${Level.forScore(55).label}');
  print('Score 95 is level: ${Level.forScore(95).label}');
  print('Score 20 is level: ${Level.forScore(20).label}');

  // A switch over the enum covers every case.
  for (var light in TrafficLight.values) {
    print('$light -> ${actionFor(light)}');
  }
}
