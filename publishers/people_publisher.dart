import 'dart:math';
import 'dart:async';
import 'package:mqtt_client/mqtt_server_client.dart';
import 'package:mqtt_client/mqtt_client.dart';

const STUDENT_ID = "12217536";

Future<void> main() async {
  final client = MqttServerClient(
      'localhost', 'people_pub${DateTime.now().millisecondsSinceEpoch}');

  await client.connect();
  final rand = Random();

  while (true) {
    final people = rand.nextInt(20);
    final message = "$STUDENT_ID | People Count: $people";

    final builder = MqttClientPayloadBuilder();
    builder.addString(message);

    client.publishMessage(
      "sensors/people",
      MqttQos.atMostOnce,
      builder.payload!,
    );

    print("Published: $message");
    await Future.delayed(Duration(seconds: 2));
  }
}
