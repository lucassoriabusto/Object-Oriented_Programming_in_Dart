import 'smart_device.dart';

class SmartHomeController{
  List<SmartDevice> devices = [];

  void addDevice(SmartDevice device){
    devices.add(device);
  }

  void runDiagnostics(){
    for(var d in devices){
      print("[${d.runtimeType}] Status: ${d.printStatus()}");
    }
  }
}