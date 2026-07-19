import 'dart:io';

import 'package:dio/dio.dart';
import 'package:file_picker/file_picker.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart' hide FormData, MultipartFile;
import 'package:image_picker/image_picker.dart';

import '../../../backend/secure_api_controller.dart';
import '../../../utils/device/device_utlities.dart';
import '../model/ticket_message_response_model.dart';
import '../model/ticket_response_model.dart';

class MyTicketController extends GetxController {
  final SecureApiController secureApiController;

  MyTicketController({required this.secureApiController});

  final ScrollController scrollController = ScrollController();
  RxBool isLoading = false.obs;
  RxBool isSubmitting = false.obs;
  RxBool loadMessage = false.obs;
  RxString isRead = ''.obs;
  RxList<Ticket> tickets = <Ticket>[].obs;

  final replyController = TextEditingController();
  RxBool isSending = false.obs;
  RxBool isClose = false.obs;

  //
  final formKey = GlobalKey<FormState>();
  TextEditingController titleController = TextEditingController();
  TextEditingController descriptionController = TextEditingController();
  final RxMap<String, File> pickedFiles = <String, File>{}.obs;
  final RxMap<String, File> pickedReplyFiles = <String, File>{}.obs;
  final ImagePicker imagePicker = ImagePicker();
  final Rxn<MessageData> messageData = Rxn<MessageData>();

  // for reply message
  final FocusNode replyFocusNode = FocusNode();
  final Rxn<Message> repliedMessage = Rxn<Message>();

  @override
  void onInit() {
    super.onInit();
    loadTicket();
  }

  void setReplyMessage(Message message) {
    repliedMessage.value = message;
    replyFocusNode.requestFocus();
  }

  void cancelReply() {
    repliedMessage.value = null;
    replyFocusNode.unfocus();
  }

  void clearReplyData() {
    repliedMessage.value = null;
    replyController.clear();
    pickedReplyFiles.clear();
    replyFocusNode.unfocus();
  }

  void clearNewTicketData() {
    titleController.clear();
    descriptionController.clear();
    pickedFiles.clear();
  }

  Future<void> loadTicket() async {
    isLoading.value = true;
    await secureApiController.ensureInitialized();
    try {
      final response = await secureApiController.api!.getTicket();
      if (response.status == true) {
        tickets.value = response.data ?? [];
      }
    } catch (e, stackTrace) {
      if (kDebugMode) {
        debugPrint('Error loading tickets: $e\n$stackTrace');
      }
    } finally {
      isLoading.value = false;
    }
  }

  Future<void> pickFile(String fieldName) async {
    try {
      final result = await FilePicker.platform.pickFiles(
        type: FileType.image,
        allowMultiple: false,
      );
      if (result != null) {
        for (final file in result.files) {
          if (file.path != null) {
            pickedFiles[fieldName] = File(file.path!);
          }
        }
      }
    } catch (e) {
      if (kDebugMode) {
        debugPrint('File picking error: $e');
      }
    }
  }

  /// Picks a file for the ticket reply.
  Future<void> pickReplyFile() async {
    try {
      final result = await FilePicker.platform.pickFiles(
        type: FileType.image,
        allowMultiple: true,
      );

      if (result != null) {
        for (final file in result.files) {
          if (file.path != null) {
            final key =
                'reply_${DateTime.now().millisecondsSinceEpoch}_${file.name}';
            pickedReplyFiles[key] = File(file.path!);
          }
        }
      }
    } catch (e) {
      if (kDebugMode) {
        debugPrint('File picking error: $e');
      }
    }
  }

  Future<void> pickReplyImageFromCamera() async {
    try {
      final picked = await imagePicker.pickImage(source: ImageSource.camera);
      if (picked == null) return;

      final key = 'reply_camera_${DateTime.now().millisecondsSinceEpoch}';
      pickedReplyFiles[key] = File(picked.path);
    } catch (e) {
      if (kDebugMode) {
        debugPrint('Camera image picking error: $e');
      }
    }
  }

  Future<void> submitTicket() async {
    if (!formKey.currentState!.validate()) return;

    isSubmitting.value = true;

    try {
      await secureApiController.ensureInitialized();

      final formData = FormData();

      // Required fields
      formData.fields.add(MapEntry('title', titleController.text.trim()));
      formData.fields.add(
        MapEntry('message', descriptionController.text.trim()),
      );

      if (pickedFiles.isNotEmpty) {
        for (final file in pickedFiles.values) {
          formData.files.add(
            MapEntry(
              'attachment[]',
              await MultipartFile.fromFile(
                file.path,
                filename: file.path.split('/').last,
              ),
            ),
          );
        }
      }

      for (var f in formData.files) {
        if (kDebugMode) {
          debugPrint('File key: ${f.key}, filename: ${f.value.filename}');
        }
      }

      final response = await secureApiController.api!.createNewTicket(formData);

      if (response.status == true) {
        await loadTicket();

        clearNewTicketData();
        formKey.currentState?.reset();

        Get.back();
      }
    } catch (e, stackTrace) {
      if (kDebugMode) {
        debugPrint('Ticket submission error: $e\n$stackTrace');
      }
    } finally {
      isSubmitting.value = false;
    }
  }

  Future<void> getMessage(String id) async {
    loadMessage.value = true;
    await secureApiController.ensureInitialized();
    try {
      final response = await secureApiController.api!.ticketMessage(id: id);
      if (response.status == true) {
        messageData.value = response.data ?? MessageData();
        Future.delayed(const Duration(milliseconds: 80), () {
          if (scrollController.hasClients) {
            scrollController.animateTo(
              scrollController.position.maxScrollExtent,
              duration: const Duration(milliseconds: 250),
              curve: Curves.easeOut,
            );
          }
        });
      }
    } catch (e, stackTrace) {
      if (kDebugMode) {
        debugPrint('Error loading tickets: $e\n$stackTrace');
      }
    } finally {
      loadMessage.value = false;
    }
  }

  // send reply message
  Future<void> sendReply(String id) async {
    AppDeviceUtils.hideKeyboard();
    isSending.value = true;
    await secureApiController.ensureInitialized();

    final text = replyController.text.trim();
    if (text.isEmpty) {
      isSending.value = false;
      return;
    }

    try {
      final formData = FormData();

      // message
      formData.fields.add(MapEntry('message', text));

      // attachments[]
      for (final file in pickedReplyFiles.values) {
        formData.files.add(
          MapEntry(
            'attachments[]',
            await MultipartFile.fromFile(
              file.path,
              filename: file.path.split('/').last,
            ),
          ),
        );
      }

      // Check if it's a reply to another message
      if (repliedMessage.value != null) {
        formData.fields.add(
          MapEntry('parent_id', repliedMessage.value!.id.toString()),
        );
      }

      for (var f in formData.files) {
        if (kDebugMode) {
          debugPrint('File key: ${f.key}, filename: ${f.value.filename}');
        }
      }

      final response = await secureApiController.api!.replyTicket(
        id: id,
        payload: formData,
      );

      if (response.status == true) {
        await getMessage(id);
        replyController.clear();
        pickedReplyFiles.clear();
        cancelReply();
      }
    } catch (e) {
      if (kDebugMode) {
        debugPrint('Error sending reply: $e');
      }
    } finally {
      isSending.value = false;
    }
  }

  //mark as complete
  Future<void> markAsCompleted(String id) async {
    isClose.value = true;
    await secureApiController.ensureInitialized();
    try {
      final response = await secureApiController.api!.markAsComplete(id: id);
      if (response.status == true) {
        await getMessage(id);
      }
    } catch (e) {
      if (kDebugMode) {
        debugPrint('Error marking ticket as complete: $e');
      }
    } finally {
      isClose.value = false;
    }
  }

  void removeFile(String key) {
    if (pickedReplyFiles.containsKey(key)) {
      pickedReplyFiles.remove(key);
    }
  }

  @override
  void onClose() {
    titleController.dispose();
    descriptionController.dispose();
    replyController.dispose();
    replyFocusNode.dispose();

    super.onClose();
  }
}
