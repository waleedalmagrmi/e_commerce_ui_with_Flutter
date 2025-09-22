// ignore_for_file: unused_import

import 'dart:convert';

import 'package:http/http.dart' as http;
import 'package:flutter/material.dart';

class HttpPart extends StatefulWidget {
  const HttpPart({super.key});

  @override
  State<HttpPart> createState() => _HttpPartState();
}

class _HttpPartState extends State<HttpPart> {
  List data = [];
  getData() async {
    var respons =
        await http.get(Uri.parse('https://jsonplaceholder.typicode.com/posts'));
    var responsbody = jsonDecode(respons.body);
    data.addAll(responsbody);
    print('done');
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
        appBar: AppBar(
          foregroundColor: Colors.white,
          backgroundColor: Colors.blue,
          title: const Text('Packges in Flutter (http)'),
        ),
        body: FutureBuilder(
            future: getData(),
            builder: (context, snapshot) {
              if (snapshot.connectionState == ConnectionState.done) {
                return ListView.builder(
                    itemCount: data.length,
                    itemBuilder: (context, index) => ListTile(
                          title: Text(data[index]['title']),
                          subtitle: Text(data[index]['body']),
                        ));
              } else {
                return Center(
                  child: CircularProgressIndicator(),
                );
              }
            }));
  }
}
