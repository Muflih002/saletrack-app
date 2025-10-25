import 'dart:convert';
import 'dart:io';
import 'dart:typed_data';
import 'package:file_picker/file_picker.dart';
import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';

class ProfileImageProvider extends ChangeNotifier {
  Uint8List? _profileImageBytes;
  bool _isLoading = true;
  String _initials = 'AB';
  
  static const String _imageKey = 'profile_image';
  static const String _initialsKey = 'user_initials';

  Uint8List? get profileImageBytes => _profileImageBytes;
  bool get isLoading => _isLoading;
  String get initials => _initials;
  bool get hasImage => _profileImageBytes != null;

  ProfileImageProvider() {
    loadImageFromPreferences();
  }

  // Load image from SharedPreferences
  Future<void> loadImageFromPreferences() async {
    try {
      final prefs = await SharedPreferences.getInstance();
      final String? imageString = prefs.getString(_imageKey);
      final String? savedInitials = prefs.getString(_initialsKey);
      
      print('Loading image from preferences...');
      print('Image string exists: ${imageString != null}');
      
      if (savedInitials != null) {
        _initials = savedInitials;
      }
      
      if (imageString != null && imageString.isNotEmpty) {
        _profileImageBytes = base64Decode(imageString);
        print('Image loaded successfully, size: ${_profileImageBytes!.length} bytes');
      } else {
        print('No saved image found');
      }
      
      _isLoading = false;
      notifyListeners();
    } catch (e) {
      print('Error loading image: $e');
      _isLoading = false;
      notifyListeners();
    }
  }

  // Save image to SharedPreferences
  Future<void> _saveImageToPreferences(Uint8List imageBytes) async {
    try {
      final prefs = await SharedPreferences.getInstance();
      final String imageString = base64Encode(imageBytes);
      await prefs.setString(_imageKey, imageString);
      print('Image saved successfully, size: ${imageBytes.length} bytes');
      print('Base64 length: ${imageString.length} characters');
    } catch (e) {
      print('Error saving image: $e');
    }
  }

  // Pick image from device
  Future<void> pickImage() async {
    print('Pick image initiated');
    try {
      FilePickerResult? result = await FilePicker.platform.pickFiles(
        type: FileType.image,
        allowMultiple: false,
      );
      
      print('File picker result: ${result != null}');
      
      if (result != null && result.files.isNotEmpty) {
        PlatformFile file = result.files.first;
        Uint8List? fileBytes;
        
        // Try to get bytes directly (works on web)
        if (file.bytes != null) {
          fileBytes = file.bytes;
          print('Got bytes directly from file.bytes');
        } 
        // If bytes are null, read from path (works on mobile)
        else if (file.path != null) {
          print('Reading from file path: ${file.path}');
          final File imageFile = File(file.path!);
          fileBytes = await imageFile.readAsBytes();
          print('Read bytes from file path');
        }
        
        print('File bytes received: ${fileBytes != null}');
        print('File size: ${fileBytes?.length ?? 0} bytes');
        
        if (fileBytes != null) {
          _profileImageBytes = fileBytes;
          notifyListeners();
          await _saveImageToPreferences(fileBytes);
          print('Image updated in UI and saved to preferences');
        } else {
          print('File bytes are null - could not read file');
        }
      } else {
        print('No file selected');
      }
    } catch (e) {
      print('Error picking image: $e');
      print('Error stack trace: ${StackTrace.current}');
    }
  }

  // Clear the saved image
  Future<void> clearImage() async {
    try {
      final prefs = await SharedPreferences.getInstance();
      await prefs.remove(_imageKey);
      _profileImageBytes = null;
      notifyListeners();
      print('Image cleared');
    } catch (e) {
      print('Error clearing image: $e');
    }
  }

  // Update initials
  Future<void> updateInitials(String newInitials) async {
    try {
      final prefs = await SharedPreferences.getInstance();
      await prefs.setString(_initialsKey, newInitials);
      _initials = newInitials;
      notifyListeners();
      print('Initials updated to: $newInitials');
    } catch (e) {
      print('Error updating initials: $e');
    }
  }
}
