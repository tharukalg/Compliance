import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

class CustomKeypad extends StatelessWidget {
  final Function(String) onKeyPress;
  final bool isLoading;

  const CustomKeypad({
    super.key,
    required this.onKeyPress,
    required this.isLoading,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        GridView.builder(
          shrinkWrap: true,
          physics: const NeverScrollableScrollPhysics(),
          gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
            crossAxisCount: 3,
            mainAxisSpacing: 10,
            crossAxisSpacing: 10,
            childAspectRatio: 2,
          ),
          itemCount: 12,
          itemBuilder: (context, index) {
            String label;
            if (index < 9) {
              label = (index + 1).toString();
            } else if (index == 9) {
              label = 'backspace';
            } else if (index == 10) {
              label = '0';
            } else {
              label = 'C';
            }
            return _buildKey(label);
          },
        ),
        const SizedBox(height: 10), // Added spacing for cleaner UI
        _buildSubmitButton(),
      ],
    );
  }

  Widget _buildKey(String value) {
    return Container(
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(15),
        boxShadow: const [
          BoxShadow(color: Colors.black26, blurRadius: 6, offset: Offset(2, 4))
        ],
      ),
      child: ElevatedButton(
        style: ElevatedButton.styleFrom(
          backgroundColor: Colors.white,
          foregroundColor: Colors.grey,
          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(10)),
          elevation: 0,
        ),
        // FIX: Don't set null. Check isLoading inside the function.
        onPressed: () {
          if (isLoading) return; // Ignore taps while loading

          HapticFeedback.heavyImpact();
          SystemSound.play(SystemSoundType.click);
          onKeyPress(value);
        },
        child: value == 'backspace'
            ? const Icon(Icons.backspace)
            : Text(value, style: const TextStyle(fontSize: 25, fontWeight: FontWeight.bold)),
      ),
    );
  }

  Widget _buildSubmitButton() {
    return Container(
      width: double.infinity,
      height: 60,
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(15),
        boxShadow: const [
          BoxShadow(color: Colors.black26, blurRadius: 6, offset: Offset(2, 4))
        ],
      ),
      child: ElevatedButton(
        style: ElevatedButton.styleFrom(
          backgroundColor: Colors.white,
          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(10)),
          elevation: 0,
        ),
        // FIX: Don't set null. Check isLoading inside the function.
        onPressed: () {
          if (isLoading) return; // Ignore taps while loading
          onKeyPress('enter');
        },
        // FIX: AnimatedSwitcher makes the icon->loader transition smooth
        child: AnimatedSwitcher(
          duration: const Duration(milliseconds: 200),
          child: isLoading
              ? const SizedBox(
            height: 24,
            width: 24,
            child: CircularProgressIndicator(
              color: Colors.grey,
              strokeWidth: 3,
            ),
          )
              : const Icon(
            Icons.check,
            color: Colors.grey,
            size: 35,
            key: ValueKey('icon'), // Key helps animation identify change
          ),
        ),
      ),
    );
  }
}