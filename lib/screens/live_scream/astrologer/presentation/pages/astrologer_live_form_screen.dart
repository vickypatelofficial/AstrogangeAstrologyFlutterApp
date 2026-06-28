// Path: lib/screens/live_scream/astrologer/presentation/pages/astrologer_live_form_screen.dart
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:sjdvs/screens/live_scream/astrologer/presentation/pages/astrologer_live_screen.dart';
import 'package:sjdvs/screens/live_scream/astrologer/presentation/provider/astrologer_live_provider.dart';
import 'package:sjdvs/utils/app_colors.dart'; // Assuming AppColors is defined here or use standard Colors

class AstrologerLiveFormScreen extends StatefulWidget { 
  final String astrologerId; 
  final String astrologerName;  
  final String astrologerImage;  

  const AstrologerLiveFormScreen({super.key, required this.astrologerId, required this.astrologerName, required this.astrologerImage});

  @override 
  State<AstrologerLiveFormScreen> createState() =>
      _AstrologerLiveFormScreenState();
}

class _AstrologerLiveFormScreenState extends State<AstrologerLiveFormScreen> {
  final _formKey = GlobalKey<FormState>();
  String _title = '';
  String _description = '';
  bool _isLoading = false;

  void _startLiveStream() async {
    if (_formKey.currentState!.validate()) {
      _formKey.currentState!.save();
      setState(() => _isLoading = true);

      final provider =
          Provider.of<AstrologerLiveProvider>(context, listen: false);
 
      final liveStreamData = await provider.updateLiveStreamStatus(
        title: _title,
        description: _description,
        status: 1,
        astrologerId: widget.astrologerId,
        userCounts: 0,
        userCommentsCount: 0,
      );

      setState(() => _isLoading = false);

      if (liveStreamData != null && liveStreamData['data']['id'] != null) { 
        print('success');
        // ignore: use_build_context_synchronously
        Navigator.of(context).pushReplacement(
          MaterialPageRoute(
            builder: (context) => AstrologerLiveScreen(
              astrologerImage: widget.astrologerImage,
              astrologerId: widget.astrologerId,
              astrologerName: widget.astrologerName,
              channelName: 'channel${widget.astrologerId}', 
              title: _title,
              id:liveStreamData['data']['id'],
              description: _description,
              liveStreamId: liveStreamData['data']['id'].toString(),
            ),
          ),
        );
      } else {
        // Handle API failure
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(content: Text('Failed to start live stream. Please try again.')),
        );
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Start New Live Stream'),
        backgroundColor: Colors.white,
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16.0),
        child: Form(
          key: _formKey,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: <Widget>[
              TextFormField(
                decoration: const InputDecoration(
                  labelText: 'Live Stream Title',
                  border: OutlineInputBorder(),
                ),
                validator: (value) {
                  if (value == null || value.isEmpty) {
                    return 'Please enter a title';
                  }
                  return null;
                },
                onSaved: (value) {
                  _title = value!;
                },
              ),
              const SizedBox(height: 20),
              TextFormField(
                decoration: const InputDecoration(
                  labelText: 'Description',
                  border: OutlineInputBorder(),
                ),
                maxLines: 4,
                validator: (value) {
                  if (value == null || value.isEmpty) {
                    return 'Please enter a description';
                  }
                  return null;
                },
                onSaved: (value) {
                  _description = value!;
                },
              ),
              const SizedBox(height: 30),
              _isLoading
                  ? const Center(child: CircularProgressIndicator())
                  : ElevatedButton(
                      onPressed: _startLiveStream,
                      style: ElevatedButton.styleFrom(
                        backgroundColor: AppColors.appThemColorColor, // Use your theme color
                        padding: const EdgeInsets.symmetric(vertical: 15),
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(8),
                        ),
                      ),
                      child: const Text(
                        'Start Live Stream',
                        style: TextStyle(fontSize: 18, color: Colors.white),
                      ),
                    ),
            ],
          ),
        ),
      ),
    );
  }
}