# Dart MQTT Lab – IoT Project

**Student ID:** 12217536

---

## Project Description

This lab shows how to use **MQTT** with Dart for IoT.

* **Publishers:** Temperature, Humidity, People Counter
* **Subscribers:** Each listens to its topic
* All messages include the Student ID.

---

## Requirements

* Dart SDK
* Mosquitto MQTT Server
* `mqtt_client` Dart package

---

## Run Instructions

1. Start Mosquitto server:

```bash
mosquitto -v
```

2. Run publishers:

```bash
dart temp_pub.dart
dart humidity_pub.dart
dart people_pub.dart
```

3. Run subscribers:

```bash
dart temp_sub.dart
dart humidity_sub.dart
dart people_sub.dart
```

---

## Example Output

**Publisher:**

```
Published: 12217536 | Temperature: 28.27 C
Published: 12217536 | People Count: 5
```

**Subscriber:**

```
Temp Subscriber Connected!
Received: 12217536 | Temperature: 28.27 C
People Subscriber Connected!
Received: 12217536 | People Count: 5
```

---

## Notes

* Each client has a unique ID using timestamp.
* Messages use `MqttQos.atMostOnce`.
* Include screenshots of server, publishers, and subscribers for the lab report.

---

**GitHub:** [IOT](https://github.com/miqdadboom/IOT)
