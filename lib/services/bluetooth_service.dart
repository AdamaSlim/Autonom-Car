
import 'package:bluetooth_serial_android/bluetooth_serial_android.dart';

class BluetoothService {
  Future<bool> requestPermissions() async {
    return await FlutterBluetoothSerial.ensurePermissions();
  }

  Future<List<Map<String, String>>> getPairedDevices() async {
    return await FlutterBluetoothSerial.getPairedDevices();
  }

Future<bool> connect(String address) async {
  return await FlutterBluetoothSerial.connect(
    address,
    uuid: '00001101-0000-1000-8000-00805F9B34FB',
    timeoutMs: 10000,
  );
}

  Future<void> send(String command) async {
    await FlutterBluetoothSerial.write(command);
  }

  Future<void> disconnect() async {
    await FlutterBluetoothSerial.disconnect();
  }
}
