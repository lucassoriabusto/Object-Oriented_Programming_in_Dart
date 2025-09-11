import 'smart_device.dart';

class Alarm extends SmartDevice{
  @override
  void turnOn() {
    status = true;
    print("Alarm turned on.");
  }

  @override
  void turnOff() {
    status = false;
    print("Alarm turned off.");
  }

  void triggerAlarm() {
    if (!status) {
      status = true;
      print("Alarm triggered! (because it was off)");
    } else {
      print("Alarm is already on");
    }
  }
}