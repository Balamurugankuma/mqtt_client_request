import 'package:flutter/material.dart';
import 'mqtt_service.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return const MaterialApp(
      debugShowCheckedModeBanner: false,
      home: SenderPage(),
    );
  }
}

class SenderPage extends StatefulWidget {
  const SenderPage({super.key});

  @override
  State<SenderPage> createState() => _SenderPageState();
}

class _SenderPageState extends State<SenderPage> {
  MQTTService mqtt = MQTTService();

  @override
  void initState() {
    super.initState();
    mqtt.connect();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("MQTT Sender")),

      body: Center(
        child: ElevatedButton(
          onPressed: () {
            mqtt.publish("test/topic", "Hello from Flutter");
          },

          child: const Text("Send MQTT Message", style: TextStyle()),
        ),
      ),
    );
  }
}
