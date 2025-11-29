import 'dart:math';
import 'dart:async';
import 'package:mqtt_client/mqtt_server_client.dart';
import 'package:mqtt_client/mqtt_client.dart';

const STUDENT_ID = "12217536";

Future<void> main() async {
  final client = MqttServerClient(
      'localhost', 'humidity_pub${DateTime.now().millisecondsSinceEpoch}');

  client.logging(on: false);
  client.keepAlivePeriod = 20;

  await client.connect();

  final rand = Random();

  while (true) {
    final hum = (rand.nextDouble() * 40 + 30).toStringAsFixed(2);
    final message = "$STUDENT_ID | Humidity: $hum %";

    final builder = MqttClientPayloadBuilder();
    builder.addString(message);

    client.publishMessage(
      "sensors/humidity",
      MqttQos.atMostOnce,
      builder.payload!,
    );

    print("Published: $message");
    await Future.delayed(Duration(seconds: 2));
  }
}
