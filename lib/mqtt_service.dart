import 'package:mqtt_client/mqtt_client.dart';
import 'package:mqtt_client/mqtt_server_client.dart';

class MQTTService {
  late MqttServerClient client;

  Future<void> connect() async {
    client = MqttServerClient(
      'test.mosquitto.org',
      'flutter_sender_${DateTime.now().millisecondsSinceEpoch}',
    );

    client.port = 1883;
    client.keepAlivePeriod = 20;
    client.autoReconnect = true;

    final connMess = MqttConnectMessage()
        .withClientIdentifier(client.clientIdentifier!)
        .startClean()
        .withWillQos(MqttQos.atLeastOnce);

    client.connectionMessage = connMess;

    try {
      await client.connect();

      print("MQTT Connected");
    } catch (e) {
      print("Connection failed: $e");

      client.disconnect();
    }
  }

  void publish(String topic, String msg) {
    final builder = MqttClientPayloadBuilder();

    builder.addString(msg);

    client.publishMessage(topic, MqttQos.atLeastOnce, builder.payload!);
  }
}
