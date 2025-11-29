import 'package:mqtt_client/mqtt_server_client.dart';
import 'package:mqtt_client/mqtt_client.dart';

const STUDENT_ID = "12217536";

Future<void> main() async {
  final client = MqttServerClient(
    'localhost',
    'humidity_sub_${DateTime.now().millisecondsSinceEpoch}',
  );

  client.keepAlivePeriod = 20;
  client.logging(on: true);

  try {
    await client.connect();
  } catch (e) {
    print('Connection failed: $e');
    return;
  }

  if (client.connectionStatus!.state == MqttConnectionState.connected) {
    print('Humidity Subscriber Connected!');
    client.subscribe("sensors/humidity", MqttQos.atMostOnce);
  } else {
    print('ERROR: Connection failed - status: ${client.connectionStatus}');
    client.disconnect();
    return;
  }

  client.updates!.listen((messages) {
    final msg = messages[0].payload as MqttPublishMessage;
    final payload =
        MqttPublishPayload.bytesToStringAsString(msg.payload.message);
    print("Received: $payload");
  });
}
