import 'dart:io';
import 'dart:math';
import 'dart:typed_data';
import 'package:flutter/material.dart';
import 'package:image/src/image/image.dart' as img;
import 'package:path_provider/path_provider.dart';
import 'package:wallpaper_manager_flutter/wallpaper_manager_flutter.dart';

List<String> quotes = [
  "오늘도 잘 해낼 거예요! 💪",
  "작은 발걸음이 큰 변화를 만듭니다.",
  "스스로를 믿으세요 ✨",
  "실패는 성공의 또 다른 이름이에요.",
  "당신은 이미 충분히 멋져요 🌟",
];

String getRandomQuote() {
  final random = Random();
  return quotes[random.nextInt(quotes.length)];
}

Future<File> generateQuoteWallpaper() async {
  // 배경 이미지 (여기서는 흰색 단색)
  final img.Image baseImage = img.Image(width: 1080, height: 1920);
  img.fill(baseImage, color: img. (255, 255, 255) );

  // 응원 문구 랜덤 선택
  String quote = getRandomQuote();

  // 텍스트 그리기
  img.drawString(baseImage, img.arial_48, 50, 800, quote,
      color: img.getColor(0, 0, 0), font: );

  // 파일로 저장
  final directory = await getTemporaryDirectory();
  final filePath = "${directory.path}/wallpaper.png";
  final file = File(filePath);
  await file.writeAsBytes(img.encodePng(baseImage));

  return file;
}

Future<void> setWallpaper(File file) async {
  await WallpaperManagerFlutter().setWallpaper(
    file,
    WallpaperManagerFlutter.lockScreen, // 또는 HOME_SCREEN / BOTH_SCREENS
  );
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      home: Scaffold(
        appBar: AppBar(title: const Text("응원 잠금화면")),
        body: Center(
          child: ElevatedButton(
            onPressed: () async {
              final file = await generateQuoteWallpaper();
              await setWallpaper(file);
            },
            child: const Text("잠금화면 바꾸기"),
          ),
        ),
      ),
    );
  }
}

void main() {
  runApp(const MyApp());
}
