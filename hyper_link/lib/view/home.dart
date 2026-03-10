import 'package:flutter/material.dart';
import 'package:url_launcher/url_launcher.dart';

class Home extends StatefulWidget {
  const Home({super.key});

  @override
  State<Home> createState() => _HomeState();
}

class _HomeState extends State<Home> {
  // property

  late TextEditingController textController;
  String result = '';

  @override
  void initState() {
    super.initState();
    textController = TextEditingController();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text('주류 구매 가능'), centerTitle: true),
      body: Column(
        children: [
          Center(
            child: InkWell(
              onTap: () async {
                await openUrl('');
              },
              child: const Text(
                '당신의 나이는?',
                style: TextStyle(
                  fontSize: 14,
                  color: Colors.blueAccent,
                  decoration: TextDecoration.underline,
                  decorationColor: Colors.blue,
                ),
              ),
            ),
          ),
          TextField(controller: textController, decoration: InputDecoration()),
          Text('귀하의 나이는 ${textController.text} 이므로 주류 구매가 $result 합니다.'),
        ],
      ),
    );
  } // build

  void rule() {
    final int? age = int.tryParse(textController.text);

    setState(() {
      if (age == null) {
        result = '나이를 숫자로 입력해주세요';
      } else if (age >= 19) {
        result = '가능';
      } else {
        result = '불가능';
      }
    });
  }

  Future<void> openUrl(String urlLocation) async {
    final Uri url = Uri.parse('https://$urlLocation');

    if (await canLaunchUrl(url)) {
      await launchUrl(url);
    } else {
      throw Exception('Could not launch $url');
    }
  } // launchURL
} // class
