import 'dart:async';
import 'dart:io';

import 'package:flutter/material.dart';
import 'package:image_picker/image_picker.dart';
import 'package:path_provider/path_provider.dart';
import 'package:permission_handler/permission_handler.dart';
import 'package:record/record.dart';
import 'package:tellme/Controller/upload_to_firebase.dart';
import 'package:tellme/Utils/audio_player.dart';

import '../Utils/Constants/MyColors.dart';

class PersonalizeScreen extends StatelessWidget {
  final String? docId;
  final String? existingAudioPath;
  final String? existingImagePath;

  const PersonalizeScreen({
    super.key,
    this.docId,
    this.existingAudioPath,
    this.existingImagePath,
  });

  @override
  Widget build(BuildContext context) {
    return _PersonalizeController(
      docId: docId,
      existingAudioPath: existingAudioPath,
      existingImagePath: existingImagePath,
      child: Builder(
        builder: (context) {
          final controller = _PersonalizeController.of(context);
          return Scaffold(
            backgroundColor: Colors.transparent,
            appBar: AppBar(
              title: Text(controller.isEditing.value
                  ? "Edit Personalization"
                  : "Personalize"),
              backgroundColor: Colors.black,
              foregroundColor: Colors.white,
              elevation: 0,
            ),
            body: Container(
              decoration: BoxDecoration(gradient: Mycolors.backgroundGradient),
              child: ValueListenableBuilder<bool>(
                valueListenable: controller.uploadToFirebase.isUploading,
                builder: (context, isUploading, child) {
                  if (isUploading) {
                    return const Center(
                      child: CircularProgressIndicator(color: Colors.white),
                    );
                  }
                  return SingleChildScrollView(
                    child: Column(
                      children: [
                        const SizedBox(height: 40),
                        _buildImagePicker(context, controller),
                        const SizedBox(height: 30),
                        _buildRecordingControls(context, controller),
                        const SizedBox(height: 100),
                        _buildUploadButton(context, controller),
                      ],
                    ),
                  );
                },
              ),
            ),
          );
        },
      ),
    );
  }

  Widget _buildImagePicker(
      BuildContext context, _PersonalizeController controller) {
    return Padding(
      padding: EdgeInsets.symmetric(
        horizontal: MediaQuery.of(context).size.width * 0.28,
      ),
      child: GestureDetector(
        onTap: () => controller.pickImage(),
        child: Container(
          clipBehavior: Clip.antiAlias,
          height: MediaQuery.of(context).size.width * 0.45,
          width: MediaQuery.of(context).size.width * 0.5,
          decoration: BoxDecoration(
            color: Colors.white,
            borderRadius: BorderRadius.circular(20),
          ),
          child: ValueListenableBuilder<File?>(
            valueListenable: controller.image,
            builder: (context, image, child) {
              if (image != null) {
                return Image.file(image, fit: BoxFit.cover);
              }
              if (existingImagePath != null &&
                  existingImagePath!.startsWith("http")) {
                return Image.network(existingImagePath!, fit: BoxFit.cover);
              }
              return const Icon(Icons.image);
            },
          ),
        ),
      ),
    );
  }

  Widget _buildRecordingControls(
      BuildContext context, _PersonalizeController controller) {
    return ValueListenableBuilder<bool>(
      valueListenable: controller.isRecording,
      builder: (context, isRecording, child) {
        return Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            if (isRecording)
              ValueListenableBuilder<int>(
                valueListenable: controller.recordDuration,
                builder: (context, duration, child) {
                  return Text(
                    "Recording: ${duration}s / ${controller.maxDuration} s",
                    style: const TextStyle(
                      fontSize: 16,
                      color: Colors.white,
                      fontWeight: FontWeight.w500,
                    ),
                  );
                },
              )
            else
              ValueListenableBuilder<String?>(
                valueListenable: controller.recordedFileName,
                builder: (context, fileName, child) {
                  if (fileName != null) {
                    return InkWell(
                      onTap: () {
                        if (controller.recordedFilePath.value != null) {
                          AudioPlayerClass().playAudio(
                              context, controller.recordedFilePath.value!);
                        }
                      },
                      child: Container(
                        padding: const EdgeInsets.symmetric(
                            horizontal: 18, vertical: 6),
                        decoration: BoxDecoration(
                          borderRadius: BorderRadius.circular(6),
                          color: Colors.white,
                        ),
                        child: Text(
                          fileName,
                          style: const TextStyle(
                            fontSize: 16,
                            color: Colors.green,
                            fontWeight: FontWeight.w500,
                          ),
                        ),
                      ),
                    );
                  }
                  return const SizedBox.shrink();
                },
              ),
            const SizedBox(height: 40),
            GestureDetector(
              onTap: controller.toggleRecording,
              child: Container(
                width: MediaQuery.of(context).size.width * 0.5,
                height: MediaQuery.of(context).size.height * 0.05,
                decoration: BoxDecoration(
                  color: isRecording ? Colors.red : const Color(0xff02076b),
                  borderRadius: BorderRadius.circular(5),
                ),
                child: Center(
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Icon(isRecording ? Icons.stop : Icons.mic,
                          color: Colors.white),
                      const SizedBox(width: 10),
                      Text(
                        isRecording ? "Stop" : "Record",
                        style: const TextStyle(color: Colors.white),
                      ),
                    ],
                  ),
                ),
              ),
            ),
          ],
        );
      },
    );
  }

  Widget _buildUploadButton(
      BuildContext context, _PersonalizeController controller) {
    return GestureDetector(
      onTap: () => controller.uploadFiles(context),
      child: Container(
        width: MediaQuery.of(context).size.width * 0.8,
        height: MediaQuery.of(context).size.height * 0.05,
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(5),
        ),
        child: Center(
          child: Text(
            controller.isEditing.value ? "Update" : "Upload Now",
            style: const TextStyle(
              color: Colors.indigo,
              fontWeight: FontWeight.w800,
            ),
          ),
        ),
      ),
    );
  }
}

class _PersonalizeController extends InheritedWidget {
  final ImagePicker _picker = ImagePicker();
  final Record _audioRecorder = Record();
  final ValueNotifier<File?> image = ValueNotifier<File?>(null);
  final ValueNotifier<bool> isRecording = ValueNotifier<bool>(false);
  final ValueNotifier<String?> recordedFilePath = ValueNotifier<String?>(null);
  final ValueNotifier<String?> recordedFileName = ValueNotifier<String?>(null);
  final ValueNotifier<int> recordDuration = ValueNotifier<int>(0);
  final int maxDuration = 10;
  final UploadToFirebase uploadToFirebase = UploadToFirebase();
  final ValueNotifier<bool> isEditing;
  final String? docId;
  final String? existingAudioPath;
  final String? existingImagePath;
  Timer? _timer;

  _PersonalizeController({
    required Widget child,
    required this.docId,
    required this.existingAudioPath,
    required this.existingImagePath,
  })  : isEditing = ValueNotifier<bool>(
            existingAudioPath != null || existingImagePath != null),
        super(child: child) {
    if (existingAudioPath != null && !existingAudioPath!.startsWith("http")) {
      recordedFilePath.value = existingAudioPath;
      recordedFileName.value = existingAudioPath!.split('/').last;
    }
  }

  static _PersonalizeController of(BuildContext context) {
    final controller =
        context.dependOnInheritedWidgetOfExactType<_PersonalizeController>();
    if (controller == null) {
      throw Exception('_PersonalizeController not found in context');
    }
    return controller;
  }

  Future<void> toggleRecording() async {
    if (isRecording.value) {
      await stopRecording();
      recordDuration.value = 0;
    } else {
      await startRecording();
    }
  }

  Future<void> startRecording() async {
    try {
      final status = await Permission.microphone.status;
      if (!status.isGranted) {
        await Permission.microphone.request();
      }

      final tempDir = await getTemporaryDirectory();
      recordedFilePath.value =
          '${tempDir.path}/recording_${DateTime.now().millisecondsSinceEpoch}.aac';

      final success = await _audioRecorder.start(
        path: recordedFilePath.value!,
        encoder: AudioEncoder.aacLc,
        bitRate: 128000,
        samplingRate: 44100,
      );

      // if (!success) throw Exception('Failed to start recording');

      isRecording.value = true;
      recordDuration.value = 0;

      _timer = Timer.periodic(const Duration(seconds: 1), (timer) async {
        if (recordDuration.value >= maxDuration) {
          await stopRecording();
        } else {
          recordDuration.value++;
        }
      });
    } catch (e) {
      // Handle error (e.g., show snackbar)
    }
  }

  Future<void> stopRecording() async {
    try {
      final path = await _audioRecorder.stop();
      if (path == null) throw Exception('No recording file found');

      final audioFile = File(path);
      if (!await audioFile.exists()) {
        throw Exception('Recording file not found');
      }

      isRecording.value = false;
      recordedFileName.value = path.split('/').last;
      _timer?.cancel();
    } catch (e) {
      // Handle error
    }
  }

  Future<void> pickImage() async {
    try {
      final XFile? pickedImage = await _picker.pickImage(
        source: ImageSource.gallery,
        maxHeight: 150,
        maxWidth: 150,
        imageQuality: 90,
      );

      if (pickedImage != null) {
        image.value = File(pickedImage.path);
      }
    } catch (e) {
      // Handle error
    }
  }

  Future<void> uploadFiles(BuildContext context) async {
    if ((recordedFilePath.value == null && image.value == null) &&
        !isEditing.value) {
      return;
    }

    try {
      String? finalAudioPath = recordedFilePath.value;
      if (isEditing.value && recordedFilePath.value == null) {
        finalAudioPath = existingAudioPath;
      } else if (recordedFilePath.value != null) {
        final audioFile = File(recordedFilePath.value!);
        if (!await audioFile.exists()) {
          return;
        }
      }

      String? finalImagePath = "";
      if (isEditing.value && image.value == null) {
        finalImagePath = existingImagePath;
      } else {
        finalImagePath = image.value?.path;
      }

      if (isEditing.value && docId != null) {
        await uploadToFirebase.updateAudioImage(
            docId!, finalImagePath!, finalAudioPath!);
      } else {
        await uploadToFirebase.uploadingAudioImage(
            finalAudioPath!, finalImagePath!, context);
      }

      recordedFilePath.value = null;
      image.value = null;
    } catch (e) {
      // Handle error
    } finally {
      Navigator.pop(context);
    }
  }

  void dispose() {
    _audioRecorder.dispose();
    image.dispose();
    isRecording.dispose();
    recordedFilePath.dispose();
    recordedFileName.dispose();
    recordDuration.dispose();
    isEditing.dispose();
    _timer?.cancel();
  }

  @override
  bool updateShouldNotify(_PersonalizeController oldWidget) => true;
}
