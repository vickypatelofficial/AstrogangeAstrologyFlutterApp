import 'package:flutter/material.dart';
import 'package:sjdvs/widgets/custom_safe_area.dart';

class StatusToggleButton extends StatefulWidget {
  final bool isOn;
  final Function(bool) onToggle;

  const StatusToggleButton({
    Key? key,
    required this.isOn,
    required this.onToggle,
  }) : super(key: key);

  @override
  _StatusToggleButtonState createState() => _StatusToggleButtonState();
}

class _StatusToggleButtonState extends State<StatusToggleButton> {
  late bool _isOn;

  @override
  void initState() {
    super.initState();
    _isOn = widget.isOn; // Initialize with the provided initial state
  }

  void _toggleStatus() {
    setState(() {
      _isOn = !_isOn;
    });
    widget.onToggle(_isOn); // Callback to notify about the status change
  }

  @override
  Widget build(BuildContext context) {
    return IconButton(
      iconSize: 30.0,
    
      icon: Icon(
        _isOn ? Icons.toggle_on : Icons.toggle_off,
        color:  _isOn ?Colors.green: Colors.black,
      ),
      onPressed: _toggleStatus,
    );
  }
}
