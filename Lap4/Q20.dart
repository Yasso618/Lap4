abstract class Loggable {
  void log(String message);
}

class ConsoleLogger implements Loggable {
  @override
  void log(String message) {
    print(message);
  }
}

class FileLogger implements Loggable {
  @override
  void log(String message) {
    print(message);
  }
}

class DatabaseLogger implements Loggable {
  @override
  void log(String message) {
    print(message);
  }
}

void main() {
  ConsoleLogger().log('Hello yesmeen');
  FileLogger().log('Hello yesmeen');
  DatabaseLogger().log('Hello yesmeen');
}
