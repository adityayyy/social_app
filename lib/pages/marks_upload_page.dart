// plugin-free paste/preview/upload page
import 'dart:convert';
import 'package:flutter/material.dart';
import 'package:csv/csv.dart';
import 'package:dio/dio.dart';
import 'package:flutter_secure_storage/flutter_secure_storage.dart';

class MarksUploadPage extends StatefulWidget {
  const MarksUploadPage({super.key});
  @override
  State<MarksUploadPage> createState() => _MarksUploadPageState();
}

class _MarksUploadPageState extends State<MarksUploadPage> {
  List<List<dynamic>>? rows;
  String? error;
  final _storage = const FlutterSecureStorage();
  final Dio _dio = Dio(BaseOptions(baseUrl: 'http://10.0.2.2:4000')); // change when backend ready
  bool _uploading = false;
  final TextEditingController _csvController = TextEditingController();

  void _parseFromString(String content) {
    try {
      final parsed = const CsvToListConverter().convert(content, eol: '\n');
      setState(() {
        rows = parsed;
        error = null;
      });
    } catch (e) {
      setState(() {
        rows = null;
        error = 'Parse error: $e';
      });
    }
  }

  Future<void> _uploadCsvString(String csvContent) async {
    final courseId = await showDialog<String>(
      context: context,
      builder: (context) {
        final ctrl = TextEditingController();
        return AlertDialog(
          title: const Text('Course ID'),
          content: TextField(controller: ctrl, decoration: const InputDecoration(labelText: 'Enter courseId (e.g. 1)')),
          actions: [
            TextButton(onPressed: () => Navigator.pop(context), child: const Text('Cancel')),
            TextButton(onPressed: () => Navigator.pop(context, ctrl.text), child: const Text('OK')),
          ],
        );
      },
    );
    if (courseId == null || courseId.isEmpty) return;

    setState(() => _uploading = true);
    try {
      final token = await _storage.read(key: 'jwt');
      final headers = <String, String>{};
      if (token != null) headers['Authorization'] = 'Bearer $token';
      final bytes = utf8.encode(csvContent);
      final formData = FormData.fromMap({
        'courseId': courseId,
        'file': MultipartFile.fromBytes(bytes, filename: 'upload.csv', contentType: null),
      });

      final resp = await _dio.post('/api/marks/upload', data: formData, options: Options(headers: headers, contentType: 'multipart/form-data'));
      if (resp.statusCode == 200) {
        final data = resp.data;
        final summary = data['summary'];
        final failures = data['failures'] as List;
        showDialog(context: context, builder: (_) => AlertDialog(
          title: const Text('Upload Result'),
          content: SingleChildScrollView(child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
            Text('Total: ${summary['total']}'),
            Text('Successes: ${summary['successes']}'),
            Text('Failures: ${summary['failures']}'),
            if (failures.isNotEmpty) ...[
              const SizedBox(height: 8),
              Text('First failure: ${failures[0]['reason']}')
            ]
          ])),
          actions: [TextButton(onPressed: () => Navigator.pop(context), child: const Text('OK'))],
        ));
      } else {
        throw Exception('Upload failed: ${resp.statusCode}');
      }
    } catch (e) {
      ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text('Upload error: $e')));
    } finally {
      setState(() => _uploading = false);
    }
  }

  void _loadSampleCsv() {
    const sample = '''
roll_no,term,assessment_type,score,max_score
S1001,Mid,Quiz1,18,20
S1002,Mid,Quiz1,16,20
S1003,Mid,Quiz1,19,20
''';
    _csvController.text = sample;
    _parseFromString(sample);
  }

  @override
  void dispose() {
    _csvController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Upload Marks')),
      body: Padding(
        padding: const EdgeInsets.all(12),
        child: Column(children: [
          Row(children: [
            ElevatedButton(onPressed: _loadSampleCsv, child: const Text('Load Sample')),
            const SizedBox(width: 12),
            ElevatedButton(onPressed: () {
              final content = _csvController.text;
              if (content.trim().isEmpty) {
                ScaffoldMessenger.of(context).showSnackBar(const SnackBar(content: Text('Paste CSV into the box first')));
                return;
              }
              _parseFromString(content);
            }, child: const Text('Preview')),
          ]),
          const SizedBox(height: 12),
          Expanded(
            child: Column(children: [
              Expanded(child: TextField(
                controller: _csvController,
                maxLines: null,
                expands: true,
                decoration: const InputDecoration(
                  hintText: 'Paste CSV here. Columns: roll_no,term,assessment_type,score,max_score',
                  border: OutlineInputBorder(),
                ),
                style: const TextStyle(fontFamily: 'monospace', fontSize: 13),
              )),
              const SizedBox(height: 8),
              if (error != null) Text(error!, style: const TextStyle(color: Colors.red)),
              if (rows != null) Expanded(child: ListView.builder(itemCount: rows!.length, itemBuilder: (context, i) {
                final r = rows![i];
                return ListTile(title: Text(r.join(', ')));
              })),
            ]),
          ),
          const SizedBox(height: 12),
          SizedBox(
            width: double.infinity,
            child: ElevatedButton(onPressed: rows == null || _uploading ? null : () => _uploadCsvString(_csvController.text), child: _uploading ? const CircularProgressIndicator() : const Text('Upload')),
          )
        ]),
      ),
    );
  }
}
