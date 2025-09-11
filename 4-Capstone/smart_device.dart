abstract class SmartDevice{
  bool _isOn = false;

  bool get status => _isOn;

  set status(bool value){
    _isOn = value;
  }

  void turnOn();

  void turnOff();

  String printStatus(){
    if(status == true){
      return "ON";
    } else{
      return "OFF";
    }
  }
}