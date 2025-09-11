import 'light.dart';
import 'thermostat.dart';
import 'alarm.dart';
import 'smart_home_controller.dart';

void main(){
  Light l = Light();
  // print(l.status); //Estado de isOn
  l.turnOn(); //Prende luces
  // l.turnOff(); //Apaga luces
  print("Current status: ${l.printStatus()}");

  Thermostat t = Thermostat();
  // t.turnOn(); //Prende termostato
  // t.turnOff(); //Apagar termostato
  // t.increaseTemp(); //Aumenta temperatura
  t.setTemperature = 22; //Cambia temperatura
  // print(t.currentTemperature); //Imprime temperatura
  // print(t.isEcoMode); //Imprime modo eco

  Alarm a = Alarm();
  // a.turnOn(); //Prende alarma
  // a.turnOff(); //Apaga alarma
  a.triggerAlarm(); //Activa alarma
  print("");

  SmartHomeController controller = SmartHomeController();
  controller.addDevice(Light());
  controller.addDevice(Thermostat());
  // controller.addDevice(Alarm());
  controller.runDiagnostics();
  print("");

  t.turnOn();
  a.turnOff();
  print("");
  
  print("Smart Light: ${l.printStatus()}");
  print("Thermostat: ${t.printStatus()}, ${t.currentTemperature}°C, EcoMode: ${t.isEcoMode}");
  print("Alarm: ${a.printStatus()} — Triggering emergency signal!");
}