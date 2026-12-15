
# Repository Structure Fluter


```
Achild29/spike_apps/
├── android
│   ├── app
│   │   ├── src
│   │   │   ├── debug
│   │   │   │   └── AndroidManifest.xml
│   │   │   ├── main
│   │   │   │   ├── kotlin
│   │   │   │   │   └── com
│   │   │   │   │       └── example
│   │   │   │   │           └── spike_apps
│   │   │   │   │               └── MainActivity.kt
│   │   │   │   ├── res
│   │   │   │   │   ├── drawable
│   │   │   │   │   │   └── launch_background.xml
│   │   │   │   │   ├── drawable-v21
│   │   │   │   │   │   └── launch_background.xml
│   │   │   │   │   ├── values
│   │   │   │   │   │   └── styles.xml
│   │   │   │   │   └── values-night
│   │   │   │   │       └── styles.xml
│   │   │   │   └── AndroidManifest.xml
│   │   │   └── profile
│   │   │       └── AndroidManifest.xml
│   │   └── build.gradle.kts
│   ├── gradle
│   │   └── wrapper
│   │       └── gradle-wrapper.properties
│   ├── build.gradle.kts
│   ├── gradle.properties
│   └── settings.gradle.kts
├── ios
│   ├── Flutter
│   │   ├── AppFrameworkInfo.plist
│   │   ├── Debug.xcconfig
│   │   └── Release.xcconfig
│   ├── Runner
│   │   ├── Assets.xcassets
│   │   │   ├── AppIcon.appiconset
│   │   │   │   └── Contents.json
│   │   │   └── LaunchImage.imageset
│   │   │       └── Contents.json
│   │   ├── Base.lproj
│   │   │   ├── LaunchScreen.storyboard
│   │   │   └── Main.storyboard
│   │   ├── AppDelegate.swift
│   │   ├── Info.plist
│   │   ├── Runner-Bridging-Header.h
│   │   └── SceneDelegate.swift
│   ├── Runner.xcodeproj
│   │   ├── project.xcworkspace
│   │   │   ├── xcshareddata
│   │   │   │   ├── IDEWorkspaceChecks.plist
│   │   │   │   └── WorkspaceSettings.xcsettings
│   │   │   └── contents.xcworkspacedata
│   │   ├── xcshareddata
│   │   │   └── xcschemes
│   │   │       └── Runner.xcscheme
│   │   └── project.pbxproj
│   └── Runner.xcworkspace
│       ├── xcshareddata
│       │   ├── IDEWorkspaceChecks.plist
│       │   └── WorkspaceSettings.xcsettings
│       └── contents.xcworkspacedata
├── lib
│   └── main.dart
├── linux
│   ├── flutter
│   │   ├── CMakeLists.txt
│   │   ├── generated_plugin_registrant.cc
│   │   ├── generated_plugin_registrant.h
│   │   └── generated_plugins.cmake
│   ├── runner
│   │   ├── CMakeLists.txt
│   │   ├── main.cc
│   │   ├── my_application.cc
│   │   └── my_application.h
│   └── CMakeLists.txt
├── macos
│   ├── Flutter
│   │   ├── Flutter-Debug.xcconfig
│   │   ├── Flutter-Release.xcconfig
│   │   └── GeneratedPluginRegistrant.swift
│   ├── Runner
│   │   ├── Assets.xcassets
│   │   │   └── AppIcon.appiconset
│   │   │       └── Contents.json
│   │   ├── Base.lproj
│   │   │   └── MainMenu.xib
│   │   ├── Configs
│   │   │   ├── AppInfo.xcconfig
│   │   │   ├── Debug.xcconfig
│   │   │   ├── Release.xcconfig
│   │   │   └── Warnings.xcconfig
│   │   ├── AppDelegate.swift
│   │   ├── DebugProfile.entitlements
│   │   ├── Info.plist
│   │   ├── MainFlutterWindow.swift
│   │   └── Release.entitlements
│   ├── Runner.xcodeproj
│   │   ├── project.xcworkspace
│   │   │   └── xcshareddata
│   │   │       └── IDEWorkspaceChecks.plist
│   │   ├── xcshareddata
│   │   │   └── xcschemes
│   │   │       └── Runner.xcscheme
│   │   └── project.pbxproj
│   └── Runner.xcworkspace
│       ├── xcshareddata
│       │   └── IDEWorkspaceChecks.plist
│       └── contents.xcworkspacedata
├── web
│   ├── index.html
│   └── manifest.json
├── windows
│   ├── flutter
│   │   ├── CMakeLists.txt
│   │   ├── generated_plugin_registrant.cc
│   │   ├── generated_plugin_registrant.h
│   │   └── generated_plugins.cmake
│   ├── runner
│   │   ├── CMakeLists.txt
│   │   ├── flutter_window.cpp
│   │   ├── flutter_window.h
│   │   ├── main.cpp
│   │   ├── resource.h
│   │   ├── runner.exe.manifest
│   │   ├── Runner.rc
│   │   ├── utils.cpp
│   │   ├── utils.h
│   │   ├── win32_window.cpp
│   │   └── win32_window.h
│   └── CMakeLists.txt
├── assets
│   ├── model
│   │   ├── model_fp32_v2.tflite
│   │   ├── model_fp16_v2.tflite
│   │   ├── model_int8_qat_v2.tflite
│   └── FINAL.ipynb
├── .metadata
├── analysis_options.yaml
└── pubspec.yaml
```

## Repository Information
- **Repository:** Achild29/spike_apps
- **Branch:** main

## pubscpec.yaml
```yaml
name: spike_apps
description: "A new Flutter project."
# The following line prevents the package from being accidentally published to
# pub.dev using `flutter pub publish`. This is preferred for private packages.
publish_to: 'none' # Remove this line if you wish to publish to pub.dev

# The following defines the version and build number for your application.
# A version number is three numbers separated by dots, like 1.2.43
# followed by an optional build number separated by a +.
# Both the version and the builder number may be overridden in flutter
# build by specifying --build-name and --build-number, respectively.
# In Android, build-name is used as versionName while build-number used as versionCode.
# Read more about Android versioning at https://developer.android.com/studio/publish/versioning
# In iOS, build-name is used as CFBundleShortVersionString while build-number is used as CFBundleVersion.
# Read more about iOS versioning at
# https://developer.apple.com/library/archive/documentation/General/Reference/InfoPlistKeyReference/Articles/CoreFoundationKeys.html
# In Windows, build-name is used as the major, minor, and patch parts
# of the product and file versions while build-number is used as the build suffix.
version: 1.0.0+1

environment:
  sdk: ^3.13.0

# Dependencies specify other packages that your package needs in order to work.
# To automatically upgrade your package dependencies to the latest versions
# consider running `flutter pub upgrade --major-versions`. Alternatively,
# dependencies can be manually updated by changing the version numbers below to
# the latest version available on pub.dev. To see which dependencies have newer
# versions available, run `flutter pub outdated`.
dependencies:
  flutter:
    sdk: flutter
  image_picker: ^1.1.2      # Untuk mengambil gambar dari galeri
  tflite_flutter: ^0.12.1   # Mesin utama TFLite
  image: ^4.10.1             # Untuk manipulasi piksel (crop, resize)

  # The following adds the Cupertino Icons font to your application.
  # Use with the CupertinoIcons class for iOS style icons.
  cupertino_icons: ^1.0.8

dev_dependencies:
  flutter_test:
    sdk: flutter
 
  # The "flutter_lints" package below contains a set of recommended lints to
  # encourage good coding practices. The lint set provided by the package is
  # activated in the `analysis_options.yaml` file located at the root of your
  # package. See that file for information about deactivating specific lint
  # rules and activating additional ones.
  flutter_lints: ^6.0.0

# For information on the generic Dart part of this file, see the
# following page: https://dart.dev/tools/pub/pubspec

# The following section is specific to Flutter packages.
flutter:

  # The following line ensures that the Material Icons font is
  # included with your application, so that you can use the icons in
  # the material Icons class.
  uses-material-design: true

  # To add assets to your application, add an assets section, like this:
  assets:
    - assets/models/model_fp32_v2.tflite
    - assets/models/model_fp16_v2.tflite
    - assets/models/model_int8_qat_v2.tflite
  #   - images/a_dot_ham.jpeg

  # An image asset can refer to one or more resolution-specific "variants", see
  # https://flutter.dev/to/resolution-aware-images

  # For details regarding adding assets from package dependencies, see
  # https://flutter.dev/to/asset-from-package

  # To add custom fonts to your application, add a fonts section here,
  # in this "flutter" section. Each entry in this list should have a
  # "family" key with the font family name, and a "fonts" key with a
  # list giving the asset and other descriptors for the font. For
  # example:
  # fonts:
  #   - family: Schyler
  #     fonts:
  #       - asset: fonts/Schyler-Regular.ttf
  #       - asset: fonts/Schyler-Italic.ttf
  #         style: italic
  #   - family: Trajan Pro
  #     fonts:
  #       - asset: fonts/TrajanPro.ttf
  #       - asset: fonts/TrajanPro_Bold.ttf
  #         weight: 700
  #
  # For details regarding fonts from package dependencies,
  # see https://flutter.dev/to/font-from-package

```

## src lib/main.dart

```dart
import 'dart:io';
import 'dart:typed_data';
import 'package:flutter/material.dart';
import 'package:image_picker/image_picker.dart';
import 'package:tflite_flutter/tflite_flutter.dart';
import 'package:image/image.dart' as img;

void main() {
  runApp(const FishFreshnessApp());
}

class FishFreshnessApp extends StatelessWidget {
  const FishFreshnessApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Edge AI - Fish Freshness',
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.blue),
        useMaterial3: true,
      ),
      home: const SpikeHomeScreen(),
    );
  }
}

class SpikeHomeScreen extends StatefulWidget {
  const SpikeHomeScreen({super.key});

  @override
  State<SpikeHomeScreen> createState() => _SpikeHomeScreenState();
}

class _SpikeHomeScreenState extends State<SpikeHomeScreen> {
  File? _imageFile;
  Interpreter? _interpreter;
  String _resultText = "Belum ada gambar yang diproses";
  String _inferenceTime = "";
  
  // Pastikan nama file ini sama persis dengan yang ada di folder assets/models/ Anda
  final List<String> _models = [
    'model_fp32_v2.tflite',
    'model_fp16_v2.tflite',
    'model_int8_qat_v2.tflite'
  ];
  String _selectedModel = 'model_int8_qat_v2.tflite'; // Jadikan model QAT master Anda sebagai default

  // Kelas 0: Fresh, Kelas 1: Non-Fresh (Sesuai output Colab)
  final List<String> _labels = ['Fresh (Segar)', 'Non-Fresh (Tidak Segar)'];

  @override
  void initState() {
    super.initState();
    _loadModel();
  }

  // 1. Memuat Model TFLite ke Memori
  Future<void> _loadModel() async {
    try {
      _interpreter?.close(); // Tutup model sebelumnya jika ada
      _interpreter = await Interpreter.fromAsset('assets/models/$_selectedModel');
      setState(() {
        _resultText = "Model $_selectedModel berhasil dimuat!";
      });
      print("Interpreter loaded: $_selectedModel");
    } catch (e) {
      setState(() {
        _resultText = "Gagal memuat model: $e";
      });
      print("Error loading model: $e");
    }
  }

  // 2. Mengambil Gambar dari Kamera atau Galeri
  Future<void> _pickImage(ImageSource source) async {
    final picker = ImagePicker();
    final pickedFile = await picker.pickImage(source: source);

    if (pickedFile != null) {
      setState(() {
        _imageFile = File(pickedFile.path);
        _resultText = "Memproses gambar...";
        _inferenceTime = "";
      });
      _runInference();
    }
  }

  // 3. Pre-processing dan Inferensi
  Future<void> _runInference() async {
    if (_interpreter == null || _imageFile == null) return;

    // a. Membaca dan men-decode file gambar
    final rawImage = await _imageFile!.readAsBytes();
    img.Image? decodedImage = img.decodeImage(rawImage);
    if (decodedImage == null) return;

    // b. Mengubah ukuran gambar menjadi 224x224 (sesuai input MobileNetV3)
    img.Image resizedImage = img.copyResize(decodedImage, width: 224, height: 224);

    // c. Ekstraksi piksel RGB menjadi Float32List (Nilai 0.0 - 255.0)
    var inputImage = Float32List(1 * 224 * 224 * 3);
    int pixelIndex = 0;
    for (int y = 0; y < 224; y++) {
      for (int x = 0; x < 224; x++) {
        final pixel = resizedImage.getPixel(x, y);
        inputImage[pixelIndex++] = pixel.r.toDouble(); // Red
        inputImage[pixelIndex++] = pixel.g.toDouble(); // Green
        inputImage[pixelIndex++] = pixel.b.toDouble(); // Blue
      }
    }

    // Mengubah bentuk array menjadi [1, 224, 224, 3] Float32
    var inputTensor = inputImage.reshape([1, 224, 224, 3]);
    
    // d. PERUBAHAN KRUSIAL: Wadah output sekarang [1, 1] Float32
    var outputTensor = List.generate(1, (index) => List.filled(1, 0.0));

    // e. Eksekusi Inferensi dengan Timer
    final startTime = DateTime.now();
    _interpreter!.run(inputTensor, outputTensor);
    final endTime = DateTime.now();

    // f. Menghitung hasil untuk Klasifikasi Biner
    double probability = outputTensor[0][0]; // Mengambil nilai probabilitas (0.0 - 1.0)
    int inferenceMillis = endTime.difference(startTime).inMilliseconds;

    // Logika Threshold (0.5)
    int predictedIndex = probability >= 0.5 ? 1 : 0;
    
    // Jika tebakan Non-Fresh (1), keyakinan = probability. Jika Fresh (0), keyakinan = 1 - probability.
    double confidence = predictedIndex == 1 ? (probability * 100) : ((1.0 - probability) * 100);

    setState(() {
      _resultText = "Prediksi: ${_labels[predictedIndex]}\nKeyakinan: ${confidence.toStringAsFixed(2)}%";
      // Menambahkan Raw Output ke UI agar Anda bisa melihat angka mentahnya saat presentasi skripsi
      _inferenceTime = "Waktu Inferensi: $inferenceMillis ms\n(Raw Prob: ${probability.toStringAsFixed(4)})";
    });
  }

  @override
  void dispose() {
    _interpreter?.close();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Edge AI: Fish Freshness'),
        backgroundColor: Theme.of(context).colorScheme.inversePrimary,
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            DropdownButton<String>(
              value: _selectedModel,
              isExpanded: true,
              items: _models.map((String model) {
                return DropdownMenuItem<String>(
                  value: model,
                  child: Text(model),
                );
              }).toList(),
              onChanged: (String? newValue) {
                if (newValue != null) {
                  setState(() {
                    _selectedModel = newValue;
                  });
                  _loadModel(); 
                }
              },
            ),
            const SizedBox(height: 20),
            
            Container(
              height: 300,
              decoration: BoxDecoration(
                border: Border.all(color: Colors.grey),
                borderRadius: BorderRadius.circular(12),
              ),
              child: _imageFile != null
                  ? ClipRRect(
                      borderRadius: BorderRadius.circular(12),
                      child: Image.file(_imageFile!, fit: BoxFit.cover),
                    )
                  : const Center(child: Text('Pilih gambar mata ikan', style: TextStyle(color: Colors.grey))),
            ),
            const SizedBox(height: 20),
            
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceEvenly,
              children: [
                ElevatedButton.icon(
                  onPressed: () => _pickImage(ImageSource.camera),
                  icon: const Icon(Icons.camera_alt),
                  label: const Text('Kamera'),
                ),
                ElevatedButton.icon(
                  onPressed: () => _pickImage(ImageSource.gallery),
                  icon: const Icon(Icons.photo_library),
                  label: const Text('Galeri'),
                ),
              ],
            ),
            const SizedBox(height: 30),
            
            Card(
              elevation: 4,
              color: Colors.blue.shade50,
              child: Padding(
                padding: const EdgeInsets.all(16.0),
                child: Column(
                  children: [
                    Text(
                      _resultText,
                      style: const TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
                      textAlign: TextAlign.center,
                    ),
                    const SizedBox(height: 8),
                    Text(
                      _inferenceTime,
                      style: const TextStyle(fontSize: 16, color: Colors.blueGrey),
                      textAlign: TextAlign.center,
                    ),
                  ],
                ),
              ),
            )
          ],
        ),
      ),
    );
  }
}
```

## output build

Command:

```console
$ flutter build apk --release
```

Output:

```text
Font asset "MaterialIcons-Regular.otf" was tree-shaken, reducing it from 1645184 to 1612 bytes (99.9% reduction). Tree-shaking can be disabled by providing the --no-tree-shake-icons flag when building your app.
Running Gradle task 'assembleRelease'...                           88.4s
✓ Built build/app/outputs/flutter-apk/app-release.apk (90.5MB)
```