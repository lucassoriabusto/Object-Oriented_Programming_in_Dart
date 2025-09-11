import 'smart_device.dart';

class Thermostat extends SmartDevice{
  int _temperature = 0;

  @override
  void turnOn() {
    status = true;
    print("Thermostat turned on.");
  }

  @override
  void turnOff() {
    status = false;
    print("Thermostat turned off.");
  }

  int get currentTemperature{
    return _temperature;
  }

  set setTemperature(int value){
    if(value >= 10 && value <= 30){
      _temperature = value;
      print("Thermostat set to $_temperature°C.");
    } else {
      print("Invalid temperature value");
    }
  }

  void increaseTemp(){
    if(_temperature <30){
      _temperature++;
      print("Temperature increased to $_temperature°C.");
    } else {
      print("Temperature is already at 30°C.");
    }
  }

  bool get isEcoMode{
    if(_temperature < 20){
      return true;
    } else {
      return false;
    }
  }
}