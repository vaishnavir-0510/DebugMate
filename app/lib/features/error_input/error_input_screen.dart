import 'package:flutter/material.dart';
import 'package:flutter_animate/flutter_animate.dart';
import 'package:go_router/go_router.dart';
import 'package:file_picker/file_picker.dart';
import '../../widgets/glass_card.dart';
import '../../widgets/gradient_button.dart';
import '../../services/api_service.dart';

class ErrorInputScreen extends StatefulWidget {
  const ErrorInputScreen({super.key});

  @override
  State<ErrorInputScreen> createState() => _ErrorInputScreenState();
}

class _ErrorInputScreenState extends State<ErrorInputScreen> {
  final _errorController = TextEditingController();
  String _selectedMode = 'AI';
  bool _isLoading = false;

  void _analyze() async {
    if (_errorController.text.isEmpty) return;
    setState(() => _isLoading = true);
    final result = await ApiService().analyzeError(_errorController.text, _selectedMode);
    setState(() => _isLoading = false);
    
    final navResult = result ?? {
      'explanation': 'This is a mock explanation. We detected a null pointer exception which happens when you call a property on a null object.',
      'solution': '1. Check the variable initializing.\n2. Ensure it gets data before usage.\n3. Add a null check.',
      'code': 'if (val != null) {\n  print(val.toString());\n}',
      'type': 'AI'
    };
    
    if (context.mounted) {
      context.push('/result', extra: navResult);
    }
  }

  void _uploadImage() async {
    FilePickerResult? result = await FilePicker.platform.pickFiles(type: FileType.image);
    if (result != null && result.files.single.path != null) {
      setState(() => _isLoading = true);
      final text = await ApiService().uploadImage(result.files.single.path!);
      setState(() {
        _isLoading = false;
        if (text != null && text.isNotEmpty) {
          _errorController.text = text;
        } else {
          ScaffoldMessenger.of(context).showSnackBar(const SnackBar(content: Text('Failed to extract text from image')));
        }
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('New Search'),
        backgroundColor: Colors.transparent,
        elevation: 0,
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(24),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            const Text(
              'What issue are you facing?',
              style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold),
            ).animate().fadeIn(delay: 100.ms),
            const SizedBox(height: 24),
            GlassCard(
              child: Column(
                children: [
                  TextField(
                    controller: _errorController,
                    maxLines: 8,
                    decoration: const InputDecoration(
                      hintText: 'Paste your error log or code here...',
                      border: InputBorder.none,
                      enabledBorder: InputBorder.none,
                      focusedBorder: InputBorder.none,
                      filled: false,
                    ),
                  ),
                  const Divider(color: Colors.white24),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      TextButton.icon(
                        onPressed: _uploadImage,
                        icon: const Icon(Icons.image),
                        label: const Text('Upload Image'),
                      ),
                      TextButton.icon(
                        onPressed: () => _errorController.clear(),
                        icon: const Icon(Icons.clear, color: Colors.grey),
                        label: const Text('Clear', style: TextStyle(color: Colors.grey)),
                      ),
                    ],
                  ),
                ],
              ),
            ).animate().slideY(begin: 0.1, end: 0, delay: 200.ms).fadeIn(delay: 200.ms),
            const SizedBox(height: 32),
            const Text('Search Mode', style: TextStyle(fontWeight: FontWeight.bold)),
            const SizedBox(height: 12),
            Row(
              children: [
                Expanded(
                  child: _ModeSelector(
                    title: 'AI Magic',
                    icon: Icons.auto_awesome,
                    isSelected: _selectedMode == 'AI',
                    onTap: () => setState(() => _selectedMode = 'AI'),
                  ),
                ),
                const SizedBox(width: 16),
                Expanded(
                  child: _ModeSelector(
                    title: 'Community',
                    icon: Icons.people,
                    isSelected: _selectedMode == 'Manual',
                    onTap: () => setState(() => _selectedMode = 'Manual'),
                  ),
                ),
              ],
            ).animate().slideY(begin: 0.1, end: 0, delay: 300.ms).fadeIn(delay: 300.ms),
            const SizedBox(height: 48),
            GradientButton(
              text: 'Find Fix 🚀',
              onPressed: _analyze,
              isLoading: _isLoading,
            ).animate().scale(delay: 400.ms),
          ],
        ),
      ),
    );
  }
}

class _ModeSelector extends StatelessWidget {
  final String title;
  final IconData icon;
  final bool isSelected;
  final VoidCallback onTap;

  const _ModeSelector({
    required this.title,
    required this.icon,
    required this.isSelected,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 300),
        padding: const EdgeInsets.symmetric(vertical: 16),
        decoration: BoxDecoration(
          color: isSelected ? const Color(0xFF6C63FF).withOpacity(0.2) : Colors.white.withOpacity(0.05),
          borderRadius: BorderRadius.circular(16),
          border: Border.all(
            color: isSelected ? const Color(0xFF6C63FF) : Colors.transparent,
            width: 2,
          ),
        ),
        child: Column(
          children: [
            Icon(icon, color: isSelected ? const Color(0xFF00E5FF) : Colors.white54, size: 32),
            const SizedBox(height: 8),
            Text(title, style: TextStyle(color: isSelected ? Colors.white : Colors.white54, fontWeight: FontWeight.bold)),
          ],
        ),
      ),
    );
  }
}
