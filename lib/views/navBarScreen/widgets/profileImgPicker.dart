import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:saletrack/controllers/profileImagePickerController/profileImagePickerController.dart';
import 'package:saletrack/controllers/themeProvider.dart/themeProvider.dart';
import 'package:saletrack/views/navBarScreen/navBarScreen.dart';

class ProfileImagePicker extends StatefulWidget {
  const ProfileImagePicker({super.key});

  @override
  State<ProfileImagePicker> createState() => _ProfileImagePickerState();
}

class _ProfileImagePickerState extends State<ProfileImagePicker> {
  bool _isHovered = false;

  @override
  Widget build(BuildContext context) {final themeProvider=Provider.of<ThemeProvider>(context);
    return Consumer<ProfileImageProvider>(
      builder: (context, profileProvider, child) {
        if (profileProvider.isLoading) {
          return const SizedBox(
            height: 120,
            width: 120,
            child: Center(
              child: CircularProgressIndicator(
                color: Colors.grey,
              ),
            ),
          );
        }

        return MouseRegion(
          onEnter: (_) => setState(() => _isHovered = true),
          onExit: (_) => setState(() => _isHovered = false),
          child: GestureDetector(
            onTap: () => profileProvider.pickImage(),
            child: Stack(
              alignment: Alignment.center,
              children: [
                // Base container with image or initials
                SizedBox(width: 120,
                  child: GlassContainer(padding: EdgeInsets.all(0),margin: EdgeInsets.all(0),borderRadius: 200,
                    child: Center(
                      child: Container(
                        height: 120,
                        width: 120,
                        alignment: Alignment.center,
                        decoration: BoxDecoration(
                          // border: Border.all(width: 3),
                          color: profileProvider.hasImage
                              ? Colors.transparent
                              : Colors.transparent,
                          shape: BoxShape.circle,
                          image: profileProvider.hasImage
                              ? DecorationImage(
                                  image: MemoryImage(profileProvider.profileImageBytes!),
                                  fit: BoxFit.cover,
                                )
                              : null,
                        ),
                        child: !profileProvider.hasImage
                            ? Icon(
                                Icons.person
                                ,color: themeProvider.themeTextColor,size: 60,
                              )
                            : null,
                      ),
                    ),
                  ),
                ),
                // Hover overlay
                AnimatedOpacity(
                  opacity: _isHovered ? 1.0 : 0.0,
                  duration: const Duration(milliseconds: 100),
                  child: Container(
                    height: 120,
                    width: 120,
                    decoration: BoxDecoration(
                      color: Colors.black.withOpacity(0.6),
                      shape: BoxShape.circle,
                    ),
                    child: Icon(
                      Icons.camera,
                      color: Colors.grey[400],
                      size: 40,
                    ),
                  ),
                ),
              ],
            ),
          ),
        );
      },
    );
  }
}