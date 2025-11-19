import 'package:flutter/material.dart';
import 'contact_info_card.dart';

class PersonCard extends StatelessWidget {
  final int counter;
  final VoidCallback onPressed;

  const PersonCard({
    super.key,
    required this.counter,
    required this.onPressed,
  });

  @override
  Widget build(BuildContext context) {
    return Center(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          const Icon(
            Icons.account_circle,
            color: Colors.blue,
            size: 150,
          ),
          const Text(
            "Петр Иванов",
            style: TextStyle(fontSize: 28, fontWeight: FontWeight.bold),
          ),
          const SizedBox(height: 50),
          const ContactInfoCard(),
          const SizedBox(height: 50),
          TextButton(
            onPressed: onPressed,
            style: TextButton.styleFrom(
              backgroundColor: Colors.blue,
              foregroundColor: Colors.white,
              minimumSize: const Size(300, 50),
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(10),
              ),
            ),
            child: Text(
              "Свяжитесь со мной ($counter)",
              style: const TextStyle(fontSize: 18),
            ),
          )


        ],
      ),
    );
  }
}
