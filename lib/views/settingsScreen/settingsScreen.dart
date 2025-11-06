



import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:saletrack/controllers/languageProvider/laguageProvider.dart';
import 'package:saletrack/controllers/themeProvider.dart/themeProvider.dart';
import 'package:saletrack/views/navBarScreen/navBarScreen.dart';
import 'package:saletrack/views/settingsScreen/laguageSelectionScreen.dart';
import 'package:saletrack/views/themeSelectionScreen/theme_selection_screen.dart';

class SettingsScreen extends StatelessWidget {
  const SettingsScreen({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    final languageProvider = Provider.of<LanguageProvider>(context);  
    return Scaffold(
      backgroundColor: Colors.transparent,
     
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            _buildSectionTitle(languageProvider.translate('General Settings'), context),
                  const SizedBox(height: 15),
                  _buildSettingItem(
                    context,
                    icon: Icons.language,
                    title: languageProvider.translate('Language'),
                    subtitle: languageProvider.translate('Change app language'),
                    color: Colors.blue,
                    onTap: () => Navigator.push(context, CupertinoPageRoute(builder: (context)=>LanguageSelectionScreen())),
                  ),
                  _buildSettingItem(
                    context,
                    icon: Icons.color_lens,
                    title: languageProvider.translate('Theme'),
                    subtitle: languageProvider.translate('Switch between light/dark mode'),
                    color: Colors.purple,
                    onTap: () => Navigator.of(context).push(
                      CupertinoPageRoute(
                        builder: (context) => ThemeSelectionScreen(),
                      ),
                    ),
                  ),
                  const SizedBox(height: 30),
                  _buildSectionTitle(languageProvider.translate('Account Settings'), context),
                  const SizedBox(height: 15),
                  _buildSettingItem(
                    context,
                    icon: Icons.person,
                    title: languageProvider.translate('Profile'),
                    subtitle: languageProvider.translate('Update account details'),
                    color: Colors.teal,
                    onTap: () => _navigateToScreen(context, 'Profile'),
                  ),
                  _buildSettingItem(
                    context,
                    icon: Icons.lock,
                    title: languageProvider.translate('Change Password'),
                    subtitle: languageProvider.translate('Update account password'),
                    color: Colors.red,
                    onTap: () => _navigateToScreen(context, 'Change Password'),
                  ),
          ],
        ),
      ),
    );
  }

  Widget _buildSectionTitle(String title,BuildContext context) {final themeProvider=Provider.of<ThemeProvider>(context);
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 5),
      child: Text(
        title,
        style: TextStyle(
          fontSize: 18,
          fontWeight: FontWeight.bold,
          color: themeProvider.themeTextColor,
        ),
      ),
    );
  }

  Widget _buildSettingItem(BuildContext context,{
    required IconData icon,
    required String title,
    required String subtitle,
    required Color color,
    required VoidCallback onTap,
      
  }) {
    final themeProvider=Provider.of<ThemeProvider>(context);
    return GestureDetector(
      onTap: onTap,
      child: GlassContainer(padding: EdgeInsets.all(0),margin: EdgeInsets.only(bottom: 10),borderRadius: 12 ,reflectionIntensity: 0.3,
        child: Container(
         
          padding: const EdgeInsets.all(15),
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(12),
            // boxShadow: [
            //   BoxShadow(
            //     color: Colors.grey.withOpacity(0.1),
            //     blurRadius: 5,
            //     offset: const Offset(0, 2),
            //   ),
            // ],
          ),
          child: Row(
            children: [
              GlassContainer(padding: EdgeInsets.all(0),margin: EdgeInsets.all(0),borderRadius: 10    ,
                child: Container(
                  padding: const EdgeInsets.all(10),
                  decoration: BoxDecoration(
                    color: color.withOpacity(0.1),
                    borderRadius: BorderRadius.circular(10),
                  ),
                  child: Icon(
                    icon,
                    size: 24,
                    color: color,
                  ),
                ),
              ),
              const SizedBox(width: 15),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      title,
                      style:  TextStyle(
                        fontSize: 16,
                        fontWeight: FontWeight.w600,
                        color: themeProvider.themeTextColor,
                      ),
                    ),
                    Text(
                      subtitle,
                      style: TextStyle(
                        fontSize: 13,
                        color: themeProvider.themeTextColor.withOpacity(0.7)  ,
                      ),
                    ),
                  ],
                ),
              ),
              Icon(
                Icons.arrow_forward_ios,
                size: 16,
                color: Colors.grey[400],
              ),
            ],
          ),
        ),
      ),
    );
  }

  void _navigateToScreen(BuildContext context, String screenName) {
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text('Navigating to $screenName'),
        duration: const Duration(seconds: 1),
      ),
    );
  }

  
void showLanguageDialog(BuildContext context) {
  showDialog(
    context: context,
    builder: (context) {
      final languageProvider = Provider.of<LanguageProvider>(context, listen: false);
      
      return AlertDialog(
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(20),
        ),
        title: Row(
          children: [
            Icon(Icons.language, color: Colors.deepPurple),
            SizedBox(width: 10),
            Text(
              languageProvider.isArabic ? 'اختر اللغة' : 'Select Language',
              style: TextStyle(
                fontWeight: FontWeight.bold,
                color: Colors.deepPurple[700],
              ),
            ),
          ],
        ),
        content: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            _LanguageOption(
              languageCode: 'en',
              languageName: 'English',
              flag: '🇬🇧',
              isSelected: languageProvider.currentLanguage == 'en',
            ),
            SizedBox(height: 10),
            _LanguageOption(
              languageCode: 'ar',
              languageName: 'العربية',
              flag: '🇸🇦',
              isSelected: languageProvider.currentLanguage == 'ar',
            ),
          ],
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.of(context).pop(),
            style: TextButton.styleFrom(
              foregroundColor: Colors.deepPurple,
            ),
            child: Text(
              languageProvider.isArabic ? 'إلغاء' : 'Cancel',
              style: TextStyle(fontWeight: FontWeight.w600),
            ),
          ),
        ],
      );
    },
  );
}

}

class _LanguageOption extends StatelessWidget {
  final String languageCode;
  final String languageName;
  final String flag;
  final bool isSelected;

  const _LanguageOption({
    required this.languageCode,
    required this.languageName,
    required this.flag,
    required this.isSelected,
  });

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: () async {
        final languageProvider = Provider.of<LanguageProvider>(context, listen: false);
        await languageProvider.setLanguage(languageCode);
        Navigator.of(context).pop();
        
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text(
              languageCode == 'en' 
                ? 'Language set to English' 
                : 'تم تعيين اللغة إلى العربية',
              style: TextStyle(
                fontFamily: languageCode == 'ar' ? 'Arial' : null,
              ),
            ),
            backgroundColor: Colors.deepPurple,
            behavior: SnackBarBehavior.floating,
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(10),
            ),
            duration: Duration(seconds: 2),
          ),
        );
      },
      borderRadius: BorderRadius.circular(12),
      child: Container(
        padding: EdgeInsets.symmetric(horizontal: 16, vertical: 12),
        decoration: BoxDecoration(
          color: isSelected 
            ? Colors.deepPurple.withOpacity(0.1) 
            : Colors.transparent,
          borderRadius: BorderRadius.circular(12),
          border: Border.all(
            color: isSelected ? Colors.deepPurple : Colors.grey.shade300,
            width: isSelected ? 2 : 1,
          ),
        ),
        child: Row(
          children: [
            Text(
              flag,
              style: TextStyle(fontSize: 32),
            ),
            SizedBox(width: 16),
            Expanded(
              child: Text(
                languageName,
                style: TextStyle(
                  fontSize: 16,
                  fontWeight: isSelected ? FontWeight.bold : FontWeight.w500,
                  color: isSelected ? Colors.deepPurple : Colors.black87,
                ),
              ),
            ),
            if (isSelected)
              Icon(
                Icons.check_circle,
                color: Colors.deepPurple,
                size: 24,
              ),
          ],
        ),
      ),
    );
  }
}
class HelpSupportScreen extends StatelessWidget {
  const HelpSupportScreen({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.grey[50],
      appBar: AppBar(
        title: const Text('Help & Support'),
        backgroundColor: Colors.blue[600],
        elevation: 0,
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            _buildSectionTitle('Support Options'),
            const SizedBox(height: 15),
            _buildHelpItem(
              icon: Icons.question_answer,
              title: 'FAQs',
              subtitle: 'Common questions and answers',
              color: Colors.blue,
              onTap: () => _navigateToScreen(context, 'FAQs'),
            ),
            _buildHelpItem(
              icon: Icons.video_library,
              title: 'Tutorials',
              subtitle: 'Video guides and tutorials',
              color: Colors.purple,
              onTap: () => _navigateToScreen(context, 'Tutorials'),
            ),
            _buildHelpItem(
              icon: Icons.email,
              title: 'Contact Support',
              subtitle: 'Reach out to our team',
              color: Colors.green,
              onTap: () => _showContactDialog(context),
            ),
            
            const SizedBox(height: 30),
            
            _buildSectionTitle('Feedback'),
            const SizedBox(height: 15),
            _buildHelpItem(
              icon: Icons.feedback,
              title: 'Submit Feedback',
              subtitle: 'Share your suggestions',
              color: Colors.orange,
              onTap: () => _showFeedbackDialog(context),
            ),
            _buildHelpItem(
              icon: Icons.bug_report,
              title: 'Report Bug',
              subtitle: 'Report issues with the app',
              color: Colors.red,
              onTap: () => _showBugReportDialog(context),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildSectionTitle(String title) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 5),
      child: Text(
        title,
        style: const TextStyle(
          fontSize: 18,
          fontWeight: FontWeight.bold,
          color: Colors.black87,
        ),
      ),
    );
  }

  Widget _buildHelpItem({
    required IconData icon,
    required String title,
    required String subtitle,
    required Color color,
    required VoidCallback onTap,
  }) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        margin: const EdgeInsets.only(bottom: 10),
        padding: const EdgeInsets.all(15),
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(12),
          boxShadow: [
            BoxShadow(
              color: Colors.grey.withOpacity(0.1),
              blurRadius: 5,
              offset: const Offset(0, 2),
            ),
          ],
        ),
        child: Row(
          children: [
            Container(
              padding: const EdgeInsets.all(10),
              decoration: BoxDecoration(
                color: color.withOpacity(0.1),
                borderRadius: BorderRadius.circular(10),
              ),
              child: Icon(
                icon,
                size: 24,
                color: color,
              ),
            ),
            const SizedBox(width: 15),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    title,
                    style: const TextStyle(
                      fontSize: 16,
                      fontWeight: FontWeight.w600,
                      color: Colors.black87,
                    ),
                  ),
                  Text(
                    subtitle,
                    style: TextStyle(
                      fontSize: 13,
                      color: Colors.grey[600],
                    ),
                  ),
                ],
              ),
            ),
            Icon(
              Icons.arrow_forward_ios,
              size: 16,
              color: Colors.grey[400],
            ),
          ],
        ),
      ),
    );
  }

  void _navigateToScreen(BuildContext context, String screenName) {
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text('Navigating to $screenName'),
        duration: const Duration(seconds: 1),
      ),
    );
  }

  void _showContactDialog(BuildContext context) {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text('Contact Support'),
        content: const Text('Email: support@softbill.com\nPhone: +1-800-123-4567'),
        actions: [
          TextButton(
            onPressed: () => Navigator.of(context).pop(),
            child: const Text('OK'),
          ),
        ],
      ),
    );
  }

  void _showFeedbackDialog(BuildContext context) {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text('Submit Feedback'),
        content: const TextField(
          maxLines: 4,
          decoration: InputDecoration(
            hintText: 'Enter your feedback here...',
            border: OutlineInputBorder(),
          ),
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.of(context).pop(),
            child: const Text('Cancel'),
          ),
          TextButton(
            onPressed: () {
              Navigator.of(context).pop();
              ScaffoldMessenger.of(context).showSnackBar(
                const SnackBar(content: Text('Feedback submitted successfully')),
              );
            },
            child: const Text('Submit'),
          ),
        ],
      ),
    );
  }

  void _showBugReportDialog(BuildContext context) {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text('Report Bug'),
        content: const TextField(
          maxLines: 4,
          decoration: InputDecoration(
            hintText: 'Describe the issue...',
            border: OutlineInputBorder(),
          ),
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.of(context).pop(),
            child: const Text('Cancel'),
          ),
          TextButton(
            onPressed: () {
              Navigator.of(context).pop();
              ScaffoldMessenger.of(context).showSnackBar(
                const SnackBar(content: Text('Bug report submitted successfully')),
              );
            },
            child: const Text('Submit'),
          ),
        ],
      ),
    );
  }
}