import 'dart:convert';

import 'package:bbs/pages/bbs_edit.dart';
import 'package:bbs/pages/bbs_inser.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:http/http.dart' as http;
import 'package:responsive_framework/responsive_framework.dart'
    as responsive;

class BbsQuery extends StatefulWidget {
  const BbsQuery({super.key});

  @override
  State<BbsQuery> createState() => _BbsQueryState();
}

class _BbsQueryState extends State<BbsQuery> {
  late List<dynamic> data;
  late int startRow;
  late int endRow;
  bool isLoading = false;
  String? errorMessage;

  @override
  void initState() {
    super.initState();
    data = [];
    startRow = 1;
    endRow = 8;
    getJSONData();
  }

  Future<void> getJSONData() async {
    setState(() {
      isLoading = true;
      errorMessage = null;
    });

    try {
      final url = Uri.parse('/select');
      final response = await http.get(url);

      if (response.statusCode != 200) {
        throw Exception('HTTP ${response.statusCode}');
      }

      final decoded = json.decode(utf8.decode(response.bodyBytes));
      final result = List<dynamic>.from(decoded['results'] ?? []);

      if (!mounted) {
        return;
      }

      setState(() {
        data = result;
      });
    } catch (error) {
      if (!mounted) {
        return;
      }

      setState(() {
        errorMessage = '데이터를 불러오지 못했습니다: $error';
        data = [];
      });
    } finally {
      if (!mounted) {
        return;
      }

      setState(() {
        isLoading = false;
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Row(
          children: [
            Icon(Icons.format_list_bulleted),
            Text('   게시판'),
          ],
        ),
        centerTitle: true,
        actions: [
          responsive.ResponsiveVisibility(
            hiddenConditions: [
              responsive.Condition.largerThan(
                value: true,
                name: responsive.MOBILE,
              ),
            ],
            child: TextButton(
              style: TextButton.styleFrom(
                foregroundColor: Theme.of(context).colorScheme.primary,
                textStyle: const TextStyle(fontWeight: FontWeight.bold),
              ),
              onPressed: () => Get.to(
                () => const BbsInser(),
                transition: Transition.noTransition,
              )!.then((value) => reloadData()),
              child: const Text('게시글 작성'),
            ),
          ),
          IconButton(
            onPressed: () => Get.to(
              () => const BbsInser(),
              transition: Transition.noTransition,
            )!.then((value) => reloadData()),
            icon: const Icon(Icons.edit_note),
          ),
          const SizedBox(width: 20),
        ],
      ),
      body: SingleChildScrollView(
        child: Column(
          children: [
            const Text(
              '게시판 검색',
              style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 20),
            Center(child: buildBody()),
          ],
        ),
      ),
    );
  }

  Widget buildBody() {
    if (isLoading) {
      return const CircularProgressIndicator();
    }

    if (errorMessage != null) {
      return Column(
        children: [
          Text(errorMessage!),
          const SizedBox(height: 12),
          ElevatedButton(
            onPressed: getJSONData,
            child: const Text('다시 시도'),
          ),
        ],
      );
    }

    if (data.isEmpty) {
      return const Text('게시글이 없습니다.');
    }

    return Column(
      children: [
        DataTable(
          columns: const [
            DataColumn(
              label: SizedBox(
                width: 30,
                child: Text(
                  '순서',
                  style: TextStyle(fontWeight: FontWeight.bold),
                ),
              ),
            ),
            DataColumn(
              label: SizedBox(
                width: 30,
                child: Text(
                  'Key',
                  style: TextStyle(fontWeight: FontWeight.bold),
                ),
              ),
            ),
            DataColumn(
              label: SizedBox(
                width: 50,
                child: Text(
                  '작성자',
                  style: TextStyle(fontWeight: FontWeight.bold),
                ),
              ),
            ),
            DataColumn(
              label: SizedBox(
                width: 100,
                child: Text(
                  '제목',
                  style: TextStyle(fontWeight: FontWeight.bold),
                ),
              ),
            ),
            DataColumn(
              label: SizedBox(
                width: 80,
                child: Text(
                  '작성일자',
                  style: TextStyle(fontWeight: FontWeight.bold),
                ),
              ),
            ),
          ],
          rows: getRows(),
        ),
        Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            IconButton(
              onPressed: () {
                startRow -= 8;
                endRow -= 8;
                if (startRow <= 0) {
                  startRow += 8;
                  endRow += 8;
                }
                setState(() {});
              },
              icon: const Icon(Icons.arrow_back),
            ),
            Text(
              '$startRow ~ ${endRow >= data.length ? data.length : endRow} / ${data.length}',
            ),
            IconButton(
              onPressed: () {
                startRow += 8;
                endRow += 8;
                if (endRow > data.length + 7) {
                  startRow -= 8;
                  endRow -= 8;
                }
                setState(() {});
              },
              icon: const Icon(Icons.arrow_forward),
            ),
          ],
        ),
      ],
    );
  }

  void reloadData() {
    data = [];
    getJSONData();
  }

  List<DataRow> getRows() {
    final dataRow = <DataRow>[];

    for (int i = 0; i < data.length; i++) {
      if (i + 1 >= startRow && i + 1 <= endRow) {
        final cells = <DataCell>[
          DataCell(Text((i + 1).toString())),
          DataCell(Text(data[i]['bId'].toString())),
          DataCell(Text(data[i]['bName'].toString())),
          DataCell(
            Text(data[i]['bTitle'].toString()),
            onTap: () {
              Get.to(
                () => const BbsEdit(),
                arguments: [
                  data[i]['bId'],
                  data[i]['bName'],
                  data[i]['bTitle'],
                  data[i]['bContent'],
                ],
                transition: Transition.noTransition,
              )!.then((value) => reloadData());
            },
          ),
          DataCell(Text(data[i]['bDate'].toString())),
        ];

        dataRow.add(DataRow(cells: cells));
      }
    }

    return dataRow;
  }
}
