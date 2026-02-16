import 'dart:async';
import 'package:flutter/material.dart';

class VipFinanceAdPage extends StatefulWidget {
  final VoidCallback onCompleted;

  const VipFinanceAdPage({
    super.key,
    required this.onCompleted,
  });

  @override
  State<VipFinanceAdPage> createState() => _VipFinanceAdPageState();
}

class _VipFinanceAdPageState extends State<VipFinanceAdPage> {
  static const Color primaryYellow = Color(0xFFFFC107);
  static const String _surveyImageAsset = 'lib/assets/images/survey1.png';

  int _secondsLeft = 20;
  Timer? _timer;
  bool _qaUnlocked = false;
  bool _showingQuestion = false;
  int? _selectedIndex; // 0 = A (MAN), 1 = B (AN)

  @override
  void initState() {
    super.initState();
    _timer = Timer.periodic(const Duration(seconds: 1), (_) {
      if (!mounted) return;
      setState(() {
        if (_secondsLeft > 1) {
          _secondsLeft--;
        } else {
          _secondsLeft = 0;
          _qaUnlocked = true;
          _timer?.cancel();
          _timer = null;
        }
      });
    });
  }

  @override
  void dispose() {
    _timer?.cancel();
    super.dispose();
  }

  void _openQuestion() {
    if (!_qaUnlocked) return;
    setState(() {
      _showingQuestion = true;
      _selectedIndex = null;
    });
  }

  void _submitAnswer() {
    if (_selectedIndex == null) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: const Text('Hariultaa songono uu'),
          behavior: SnackBarBehavior.floating,
        ),
      );
      return;
    }
    if (_selectedIndex == 0) {
      showDialog<void>(
        context: context,
        barrierDismissible: false,
        builder: (context) => AlertDialog(
          title: const Text('Tanid bayar hurgey'),
          actions: [
            TextButton(
              onPressed: () {
                Navigator.of(context).pop();
                widget.onCompleted();
                Navigator.of(context).pop();
              },
              child: const Text('OK'),
            ),
          ],
        ),
      );
    } else {
      showDialog<void>(
        context: context,
        builder: (context) => AlertDialog(
          title: const Text('Ta dahin surtalchilgaag uzeed asuultand hariuna uu'),
          actions: [
            TextButton(
              onPressed: () => Navigator.of(context).pop(),
              child: const Text('OK'),
            ),
          ],
        ),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    if (_showingQuestion) {
      return _buildQuestionScreen();
    }
    return _buildVideoScreen();
  }

  Widget _buildVideoScreen() {
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        backgroundColor: Colors.white,
        elevation: 0,
        scrolledUnderElevation: 0,
        leading: IconButton(
          icon: Icon(Icons.arrow_back_ios_new, size: 20, color: Colors.grey.shade800),
          onPressed: () => Navigator.of(context).pop(),
        ),
        title: Text(
          'VIP Finance Ad',
          style: TextStyle(
            fontSize: 17,
            fontWeight: FontWeight.w600,
            color: Colors.grey.shade800,
          ),
        ),
        centerTitle: false,
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            ClipRRect(
              borderRadius: BorderRadius.circular(18),
              child: Card(
                elevation: 0,
                margin: EdgeInsets.zero,
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(18),
                ),
                child: AspectRatio(
                  aspectRatio: 16 / 9,
                  child: Image.asset(
                    _surveyImageAsset,
                    fit: BoxFit.cover,
                    width: double.infinity,
                  ),
                ),
              ),
            ),
            const SizedBox(height: 28),
            if (_qaUnlocked)
              Text(
                'Q&A unlocked',
                style: TextStyle(
                  fontSize: 14,
                  color: Colors.grey.shade600,
                ),
              )
            else
              Text(
                'Q&A unlocks in ${_secondsLeft}s',
                style: TextStyle(
                  fontSize: 14,
                  color: Colors.grey.shade600,
                ),
              ),
            const SizedBox(height: 12),
            FilledButton(
              onPressed: _qaUnlocked ? _openQuestion : null,
              style: FilledButton.styleFrom(
                backgroundColor: _qaUnlocked ? primaryYellow : Colors.grey.shade400,
                foregroundColor: _qaUnlocked ? Colors.black87 : Colors.grey.shade600,
                disabledBackgroundColor: Colors.grey.shade300,
                disabledForegroundColor: Colors.grey.shade600,
                padding: const EdgeInsets.symmetric(vertical: 14),
              ),
              child: const Text('Q&A'),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildQuestionScreen() {
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        backgroundColor: Colors.white,
        elevation: 0,
        scrolledUnderElevation: 0,
        leading: IconButton(
          icon: Icon(Icons.arrow_back_ios_new, size: 20, color: Colors.grey.shade800),
          onPressed: () => setState(() => _showingQuestion = false),
        ),
        title: Text(
          'VIP Finance Ad',
          style: TextStyle(
            fontSize: 17,
            fontWeight: FontWeight.w600,
            color: Colors.grey.shade800,
          ),
        ),
        centerTitle: false,
      ),
      body: Padding(
        padding: const EdgeInsets.all(20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            Text(
              'Hen nuurs iddeg ve',
              style: TextStyle(
                fontSize: 18,
                fontWeight: FontWeight.w600,
                color: Colors.grey.shade800,
              ),
            ),
            const SizedBox(height: 24),
            RadioListTile<int>(
              value: 0,
              groupValue: _selectedIndex,
              onChanged: (v) => setState(() => _selectedIndex = v),
              title: const Text('A. MAN'),
              activeColor: primaryYellow,
            ),
            RadioListTile<int>(
              value: 1,
              groupValue: _selectedIndex,
              onChanged: (v) => setState(() => _selectedIndex = v),
              title: const Text('B. AN'),
              activeColor: primaryYellow,
            ),
            const SizedBox(height: 32),
            FilledButton(
              onPressed: _submitAnswer,
              style: FilledButton.styleFrom(
                backgroundColor: primaryYellow,
                foregroundColor: Colors.black87,
                padding: const EdgeInsets.symmetric(vertical: 14),
              ),
              child: const Text('Submit'),
            ),
          ],
        ),
      ),
    );
  }
}
