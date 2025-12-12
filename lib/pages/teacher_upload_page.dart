import 'dart:convert';
import 'package:flutter/material.dart';
import 'package:csv/csv.dart';
import 'package:dio/dio.dart';

class TeacherUploadPage extends StatefulWidget {
  final String studentName;
  final String studentId;
  const TeacherUploadPage({super.key, required this.studentName, required this.studentId});

  @override
  State<TeacherUploadPage> createState() => _TeacherUploadPageState();
}

class _TeacherUploadPageState extends State<TeacherUploadPage> {
  final TextEditingController _csvCtrl = TextEditingController();
  List<List<dynamic>>? rows;
  String? error;
  bool uploading = false;
  final Dio _dio = Dio(BaseOptions(baseUrl: 'http://10.0.2.2:4000'));

  void _parse() {
    try {
      final parsed = const CsvToListConverter().convert(_csvCtrl.text, eol: '\n');
      setState(() { rows = parsed; error = null; });
    } catch (e) {
      setState(() { rows = null; error = 'Parse error: $e'; });
    }
  }

  Future<void> _upload() async {
    if (rows == null) return;
    setState(() => uploading = true);
    try {
      final bytes = utf8.encode(_csvCtrl.text);
      final form = FormData.fromMap({'studentId': widget.studentId, 'file': MultipartFile.fromBytes(bytes, filename: 'marks.csv')});
      // demo endpoint — replace with your server later
      final resp = await _dio.post('/api/upload', data: form);
      if (resp.statusCode == 200) {
        ScaffoldMessenger.of(context).showSnackBar(const SnackBar(content: Text('Uploaded (demo)')));
      } else {
        ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text('Upload failed: ${resp.statusCode}')));
      }
    } catch (e) {
      ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text('Upload error: $e')));
    } finally {
      setState(() => uploading = false);
    }
  }

  @override
  void dispose() { _csvCtrl.dispose(); super.dispose(); }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text('Upload — ${widget.studentName}')),
      body: Padding(
        padding: const EdgeInsets.all(12),
        child: Column(children: [
          const Text('Paste CSV (roll_no,term,assessment_type,score,max_score)'),
          const SizedBox(height: 8),
          Expanded(child: TextField(controller: _csvCtrl, maxLines: null, expands: true, decoration: const InputDecoration(border: OutlineInputBorder()))),
          if (error != null) Text(error!, style: const TextStyle(color: Colors.red)),
          const SizedBox(height: 8),
          Row(children: [
            ElevatedButton(onPressed: _parse, child: const Text('Preview')),
            const SizedBox(width: 12),
            ElevatedButton(onPressed: rows == null || uploading ? null : _upload, child: uploading ? const SizedBox(width:18,height:18,child:CircularProgressIndicator(color: Colors.white,strokeWidth:2)) : const Text('Upload')),
          ])
        ]),
      ),
    );
  }
}
