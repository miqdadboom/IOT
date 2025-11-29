import 'dart:math';
import 'dart:async';
import 'package:mqtt_client/mqtt_server_client.dart';
import 'package:mqtt_client/mqtt_client.dart';

const STUDENT_ID = "12217536";

Future<void> main() async {
  final client = MqttServerClient(
      'localhost', 'temp_pub${DateTime.now().millisecondsSinceEpoch}');

  client.logging(on: false);
  client.keepAlivePeriod = 20;

  try {
    await client.connect();
  } catch (e) {
    print("Connection failed: $e");
    return;
  }

  final rand = Random();

  while (true) {
    final temp = (rand.nextDouble() * 15 + 20).toStringAsFixed(2);
    final message = "$STUDENT_ID | Temperature: $temp C";

    final builder = MqttClientPayloadBuilder();
    builder.addString(message);

    client.publishMessage(
      "sensors/temperature",
      MqttQos.atMostOnce,
      builder.payload!,
    );

    print("Published: $message");
    await Future.delayed(Duration(seconds: 2));
  }
}
