import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:intl/intl.dart';
import 'package:sjdvs/screens/live_scream/astrologer/presentation/provider/astrologer_live_provider.dart';

class LiveStreamHistoryScreen extends StatefulWidget {
  final String astrologerId;

  const LiveStreamHistoryScreen({super.key, required this.astrologerId});

  @override
  State<LiveStreamHistoryScreen> createState() =>
      _LiveStreamHistoryScreenState();
}

class _LiveStreamHistoryScreenState extends State<LiveStreamHistoryScreen> {
  bool _hasError = false;
  String _errorMessage = '';

  @override
  void initState() {
    super.initState();
    _fetchHistory();
  }

  Future<void> _fetchHistory() async {
    setState(() {
      _hasError = false;
      _errorMessage = '';
    });

    try {
      await context
          .read<AstrologerLiveProvider>()
          .fetchLiveStreamHistory(astrologerId: widget.astrologerId);
    } catch (e) {
      setState(() {
        _hasError = true;
        _errorMessage = 'Failed to load history. Please try again.';
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Live Stream History"),
        centerTitle: true,
      ),
      body: Consumer<AstrologerLiveProvider>(
        builder: (context, provider, child) {
          if (provider.isLoading) {
            return const Center(child: CircularProgressIndicator());
          }

          if (_hasError) {
            return Center(
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Text(
                    _errorMessage,
                    style: const TextStyle(color: Colors.red, fontSize: 16),
                    textAlign: TextAlign.center,
                  ),
                  const SizedBox(height: 12),
                  ElevatedButton(
                    onPressed: _fetchHistory,
                    child: const Text("Retry"),
                  ),
                ],
              ),
            );
          }

          if (provider.history.isEmpty) {
            return const Center(
              child: Text(
                "No history found",
                style: TextStyle(fontSize: 16, color: Colors.grey),
              ),
            );
          }

          return RefreshIndicator(
            onRefresh: _fetchHistory,
            child: ListView.builder(
              padding: const EdgeInsets.symmetric(vertical: 8, horizontal: 12),
              itemCount: provider.history.length,
              itemBuilder: (context, index) {
                final item = provider.history[index];

                DateTime dateTime;
                try {
                  dateTime = DateTime.parse(item['created_at'] ?? "");
                } catch (_) {
                  dateTime = DateTime.now();
                }

                final formattedDate =
                    DateFormat('dd MMM yyyy, hh:mm a').format(dateTime);
                final status = item['status'] == 1 ? "Live" : "Ended";
                final statusColor =
                    item['status'] == 1 ? Colors.green : Colors.red;

                return Card(
                  shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(12)),
                  elevation: 3,
                  margin: const EdgeInsets.symmetric(vertical: 6),
                  child: Padding(
                    padding: const EdgeInsets.symmetric(
                        horizontal: 16, vertical: 12),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Row(
                          children: [
                            Expanded(
                              child: Text(
                                item['title'] ?? "No title",
                                style: const TextStyle(
                                    fontSize: 16, fontWeight: FontWeight.bold),
                              ),
                            ),
                            Container(
                              padding: const EdgeInsets.symmetric(
                                  horizontal: 8, vertical: 4),
                              decoration: BoxDecoration(
                                color: statusColor.withOpacity(0.2),
                                borderRadius: BorderRadius.circular(8),
                              ),
                              child: Text(
                                status,
                                style: TextStyle(
                                    color: statusColor,
                                    fontWeight: FontWeight.bold),
                              ),
                            ),
                          ],
                        ),
                        const SizedBox(height: 6),
                        Text(
                          item['description'] ?? "No description",
                          style: const TextStyle(
                              fontSize: 14, color: Colors.black87),
                        ),
                        const SizedBox(height: 8),
                        Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            Text(
                              "Users: ${item['user_counts'] ?? 0}",
                              style: const TextStyle(color: Colors.black54),
                            ),
                            Text(
                              "Comments: ${item['user_commets_count'] ?? 0}",
                              style: const TextStyle(color: Colors.black54),
                            ),
                            Text(
                              formattedDate,
                              style: const TextStyle(
                                  color: Colors.black45, fontSize: 12),
                            ),
                          ],
                        ),
                      ],
                    ),
                  ),
                );
              },
            ),
          );
        },
      ),
    );
  }
}
