import 'dart:convert';

import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:http/http.dart' as http;
import 'package:table_layout_movie/view/detail.dart';

class Home extends StatefulWidget {
  const Home({super.key});

  @override
  State<Home> createState() => _HomeState();
}

class _HomeState extends State<Home> {
  // Property
  late List<Map<String, dynamic>> data;

  @override
  void initState() {
    super.initState();
    data = [];
    getJSONData();
  }

  Future<void> getJSONData() async {
    final url = Uri.parse('https://zeushahn.github.io/Test/movies.json');
    final response = await http.get(url);

    if (response.statusCode != 200) {
      debugPrint('API request failed: ${response.statusCode}');
      return;
    }

    final dataConvertedJSON = json.decode(utf8.decode(response.bodyBytes));
    final List<dynamic> results = dataConvertedJSON['results'] ?? [];

    debugPrint('movies results: $results');

    if (!mounted) {
      return;
    }

    setState(() {
      data = results
          .map((item) => Map<String, dynamic>.from(item as Map))
          .toList();
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Movies List')),
      body: Center(
        child: data.isEmpty
            ? const CircularProgressIndicator()
            : Column(
                children: [
                  DataTable(
                    columns: const [
                      DataColumn(
                        label: Text(
                          'Movie Poster',
                          style: TextStyle(fontWeight: FontWeight.bold),
                        ),
                      ),
                      DataColumn(
                        label: Text(
                          'Movie Title',
                          style: TextStyle(fontWeight: FontWeight.bold),
                        ),
                      ),
                    ],
                    rows: getRows(),
                  ),
                ],
              ),
      ),
    );
  }

  List<DataRow> getRows() {
    List<DataRow> dataRows = [];

    for (int i = 0; i < data.length; i++) {
      List<DataCell> cells = [];

      cells.add(
        DataCell(
          Padding(
            padding: const EdgeInsets.all(12),
            child: GestureDetector(
              onTap: () {
                Get.to(
                  () => const Detail(),
                  arguments: {
                    'image': data[i]['image'],
                    'title': data[i]['title'],
                  },
                );
              },
              child: Image.network(
                data[i]['image'],
                height: 200,
                fit: BoxFit.cover,
                errorBuilder: (context, error, stackTrace) {
                  return const Icon(Icons.broken_image);
                },
              ),
            ),
          ),
        ),
      );

      cells.add(DataCell(Text(data[i]['title'] as String)));
      dataRows.add(DataRow(cells: cells));
    }

    return dataRows;
  }
}
