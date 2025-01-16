import 'dart:io';
// import 'package:android_path_provider/android_path_provider.dart';
import 'package:dio/dio.dart';
import 'package:flutter/material.dart';
import 'package:permission_handler/permission_handler.dart';

class FlutterDemo extends StatefulWidget {
  const FlutterDemo({Key? key}) : super(key: key);

  @override
  State<FlutterDemo> createState() => _FlutterDemoState();
}

class _FlutterDemoState extends State<FlutterDemo> {
  final Dio dio = Dio();
  bool loading = false;
  double progress = 0;
  void showSnackBar(BuildContext context, progressValue, path) {
    final snackBar = SnackBar(
      content: Text(
        'File Downloaded in $path',
        style:
            const TextStyle(color: Colors.purple, fontWeight: FontWeight.bold),
      ),
      backgroundColor: Colors.white,
    );
    if (progressValue == 1) {
      ScaffoldMessenger.of(context).showSnackBar(snackBar);
    }
  }

  Future<bool> saveVideo(String url, String fileName) async {
    try {
      if (await _requestPermission(Permission.storage)) {
        // Provide your custom path here
        // var downloadsPath = await AndroidPathProvider.downloadsPath;
        // File saveFile = File('$downloadsPath/$fileName');
        // await dio.download(url, saveFile.path,
        //     onReceiveProgress: (value1, value2) {
        //   setState(() {
        //     progress = value1 / value2;
        //   });
        //   showSnackBar(context, progress, downloadsPath);
        // });
        return true;
      } else {
        return false;
      }
    } catch (e) {
      print(e);
      return false;
    }
  }

  Future<bool> _requestPermission(Permission permission) async {
    if (await permission.isGranted) {
      return true;
    } else {
      var result = await permission.request();
      if (result == PermissionStatus.granted) {
        return true;
      }
    }
    return false;
  }

  downloadFile() async {
    setState(() {
      loading = true;
      progress = 0;
    });
    bool downloaded = await saveVideo(
        "https://www.learningcontainer.com/wp-content/uploads/2020/05/sample-mp4-file.mp4",
        "video.mp4");
    if (downloaded) {
      print("File Downloaded");
    } else {
      print("Problem Downloading File");
    }
    setState(() {
      loading = false;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Container(
        color: Colors.deepPurpleAccent,
        child: Center(
          child: loading
              ? Padding(
                  padding: const EdgeInsets.all(8.0),
                  child: LinearProgressIndicator(
                    minHeight: 10,
                    value: progress,
                  ),
                )
              : TextButton.icon(
                  icon: Icon(
                    Icons.download_rounded,
                    color: Colors.white,
                  ),
                  onPressed: downloadFile,
                  label: Text(
                    "Download Video",
                    style: TextStyle(color: Colors.white, fontSize: 25),
                  )),
        ),
      ),
    );
  }
}
