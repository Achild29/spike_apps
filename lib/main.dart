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