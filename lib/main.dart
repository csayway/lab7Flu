import 'package:flutter/material.dart';

void main() {
  runApp(const MyConfiguratorApp());
}

class MyConfiguratorApp extends StatelessWidget {
  const MyConfiguratorApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      home: Scaffold(
        appBar: AppBar(
          title: const Text('Flutter Demo Home Page'),
          backgroundColor: Colors.black12,
        ),
        body: const CornerConfigurator(),
      ),
    );
  }
}

class CornerConfigurator extends StatefulWidget {
  const CornerConfigurator({super.key});

  @override
  State<CornerConfigurator> createState() => _CornerConfiguratorState();
}

class _CornerConfiguratorState extends State<CornerConfigurator> {
  double _topLeft = 0.0;
  double _topRight = 0.0;
  double _bottomLeft = 0.0;
  double _bottomRight = 0.0;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 20.0, vertical: 40.0),
      child: Column(
        children: [
          Expanded(
            child: Center(
              child: Container(
                width: 150,
                height: 150,
                decoration: BoxDecoration(
                  color: Colors.redAccent,
                  borderRadius: BorderRadius.only(
                    topLeft: Radius.circular(_topLeft),
                    topRight: Radius.circular(_topRight),
                    bottomLeft: Radius.circular(_bottomLeft),
                    bottomRight: Radius.circular(_bottomRight),
                  ),
                ),
              ),
            ),
          ),


          Row(
            children: [
              _buildControlParam(
                label: "TL",
                value: _topLeft,
                onChanged: (val) => setState(() => _topLeft = val),
              ),
              const SizedBox(width: 20),
              _buildControlParam(
                label: "TR",
                value: _topRight,
                onChanged: (val) => setState(() => _topRight = val),
              ),
            ],
          ),

          const SizedBox(height: 20),

          Row(
            children: [
              _buildControlParam(
                label: "BL",
                value: _bottomLeft,
                onChanged: (val) => setState(() => _bottomLeft = val),
              ),
              const SizedBox(width: 20),
              _buildControlParam(
                label: "BR",
                value: _bottomRight,
                onChanged: (val) => setState(() => _bottomRight = val),
              ),
            ],
          ),

          const SizedBox(height: 40),
        ],
      ),
    );
  }

  Widget _buildControlParam({
    required String label,
    required double value,
    required ValueChanged<double> onChanged,
  }) {
    return Expanded(
      child: Column(
        children: [
          Text(
            '$label: ${value.toStringAsFixed(2)}',
            style: const TextStyle(
              fontWeight: FontWeight.bold,
              fontSize: 14,
            ),
          ),
          Slider(
            value: value,
            min: 0,
            max: 100,
            activeColor: Colors.black,
            onChanged: onChanged,
          ),
        ],
      ),
    );
  }
}