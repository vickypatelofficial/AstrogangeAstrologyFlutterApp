import 'dart:async';
import 'dart:io';
import 'package:device_info_plus/device_info_plus.dart';
import 'package:flutter/material.dart';
import 'package:sjdvs/widgets/custom_safe_area.dart';
import 'package:flutter_pdfview/flutter_pdfview.dart';
import 'package:intl/intl.dart';
import 'package:open_filex/open_filex.dart';
import 'package:path_provider/path_provider.dart';
import 'package:permission_handler/permission_handler.dart';
import 'package:share_plus/share_plus.dart';
import 'package:sjdvs/main.dart';
import 'package:external_path/external_path.dart';

class PDFViewerPage extends StatefulWidget {
  final File file;
  final String title;

  const PDFViewerPage({
    super.key,
    required this.file,
    required this.title,
  });

  @override
  // ignore: library_private_types_in_public_api
  _PDFViewerPageState createState() => _PDFViewerPageState();
}

class _PDFViewerPageState extends State<PDFViewerPage> {
  PDFViewController? controller;
  int pages = 0;
  int indexPage = 0;

  bool isLoading = true;
  bool isError = false;

Future<void> downloadFile(File sourceFile, String title, BuildContext context) async {
  try {
    int sdkInt = 30; // default
    if (Platform.isAndroid) {
      final info = await DeviceInfoPlugin().androidInfo;
      sdkInt = info.version.sdkInt;
    }

    // On Android 10 and below → need storage permission
    if (Platform.isAndroid && sdkInt < 30) {
      final status = await Permission.storage.request();
      if (!status.isGranted) {
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(content: Text("❌ Storage permission denied")),
        );
        return;
      }
    }

    // Always use Downloads directory
    final downloadsDir = Directory('/storage/emulated/0/Download');
    if (!await downloadsDir.exists()) {
      await downloadsDir.create(recursive: true);
    }

    final fileName =
        '${title}_${DateTime.now().millisecondsSinceEpoch}${_extension(sourceFile.path)}';
    final savedFile = File('${downloadsDir.path}/$fileName');

    await sourceFile.copy(savedFile.path);

    ScaffoldMessenger.of(context).showSnackBar(
      // SnackBar(content: Text("File saved: ${savedFile.path}")),
      SnackBar(content: Text("File Downloaded}")),
    );
    await Future.delayed(const Duration(seconds: 1));

    if (_isImage(savedFile.path)) {
      _showImageDialog(context, savedFile.path);
    } else if (_extension(savedFile.path).toLowerCase() == '.pdf') {
      await OpenFilex.open(savedFile.path);
    }
  } catch (e) {
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(content: Text("⚠️ Error: $e")),
    );
  }
}

bool _isImage(String path) {
  final ext = _extension(path).toLowerCase();
  return ext == '.png' || ext == '.jpg' || ext == '.jpeg' || ext == '.gif' || ext == '.bmp' || ext == '.webp';
}

void _showImageDialog(BuildContext context, String imagePath) {
  showDialog(
    context: context,
    builder: (context) => Dialog(
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          Padding(
            padding: const EdgeInsets.all(8.0),
            child: Image.file(File(imagePath)),
          ),
          Text('Downloaded Image', style: TextStyle(fontWeight: FontWeight.bold)),
          Text(imagePath, style: TextStyle(fontSize: 12)),
          TextButton(
            child: const Text('Close'),
            onPressed: () => Navigator.of(context).pop(),
          ),
        ],
      ),
    ),
  );
}

String _extension(String path) {
  return path.contains(".") ? path.substring(path.lastIndexOf(".")) : "";
}

/// Helper to get extension safely
String extension(String path) {
  return path.contains(".") ? path.substring(path.lastIndexOf(".")) : "";
}


  Future<void> shareFile() async {
    try {
      await Share.shareXFiles([XFile(widget.file.path)],
          text: 'Sharing ${widget.title}');
    } catch (e) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text('Share failed: $e')),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    final text = '${indexPage + 1} of $pages';

    return CustomSafeArea(
        child: Scaffold(
      appBar: AppBar(
        title: Text(widget.title),
        actions: [
          IconButton(
            icon: const Icon(Icons.download),
            tooltip: "Download PDF",
            onPressed: () {
              downloadFile( widget.file, widget.title,context);
            },
          ),
          IconButton(
            icon: const Icon(Icons.share),
            tooltip: "Share PDF",
            onPressed: shareFile,
          ),
          if (pages >= 2) ...[
            Center(child: Text(text)),
            IconButton(
              icon: const Icon(Icons.chevron_left, size: 32),
              onPressed: () {
                final page = indexPage == 0 ? pages : indexPage - 1;
                controller?.setPage(page);
              },
            ),
            IconButton(
              icon: const Icon(Icons.chevron_right, size: 32),
              onPressed: () {
                final page = indexPage == pages - 1 ? 0 : indexPage + 1;
                controller?.setPage(page);
              },
            ),
          ],
        ],
      ),
      body: Stack(
        children: [
          PDFView(
            filePath: widget.file.path,
            onRender: (pages) {
              setState(() {
                this.pages = pages ?? 0;
                isLoading = false;
              });
            },
            onError: (error) {
              setState(() {
                isError = true;
                isLoading = false;
              });
            },
            onViewCreated: (controller) =>
                setState(() => this.controller = controller),
            onPageChanged: (indexPage, _) =>
                setState(() => this.indexPage = indexPage ?? 0),
          ),
          if (isLoading)
            const Center(
              child: CircularProgressIndicator(),
            ),
          if (isError)
            const Center(
              child: Text(
                'Error loading PDF',
                style: TextStyle(color: Colors.red, fontSize: 18),
              ),
            ),
        ],
      ),
    ));
  }
}
