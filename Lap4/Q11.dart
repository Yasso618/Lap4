abstract class SmartDevice {
  void turnOn();
  void turnOff();
}

abstract class VoiceControlled {
  void voiceControl(String voiceCommand);
}

abstract class AppControlled {
  void appControl(String appCommand);
}

class SmartLight extends SmartDevice implements VoiceControlled, AppControlled {
  @override
  void appControl(String appCommand) {
    print('App command: $appCommand');
  }

  @override
  void turnOff() {
    print('Turned off');
  }

  @override
  void turnOn() {
    print('Turned on');
  }

  @override
  void voiceControl(String voiceCommand) {
    print('Voice command: $voiceCommand');
  }
}

class TV extends SmartDevice implements AppControlled {
  @override
  void appControl(String appCommand) {
    print('App command: $appCommand');
  }

  @override
  void turnOff() {
    print('Turned off');
  }

  @override
  void turnOn() {
    print('Turned on');
  }
}

void main() {
  SmartLight smartLight = SmartLight();
  smartLight.turnOn();
  smartLight.turnOff();
  smartLight.voiceControl('Turn on');
  smartLight.appControl('Turn off');
  TV tv = TV();
  tv.turnOn();
  tv.turnOff();
  tv.appControl('Turn off');
}
