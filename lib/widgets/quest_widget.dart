import 'package:flutter/material.dart';

class QuestWidget extends StatelessWidget {
    final String title;
    final String rank;
    final bool isTaken;
    final VoidCallback onTap;

    const QuestWidget({
      super.key, 
      required this.title, 
      required this.rank, 
      required this.isTaken, 
      required this.onTap
    });

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(14),
      child: Ink(
        padding: const EdgeInsets.all(12),
        decoration: BoxDecoration(
          color: Colors.grey.withAlpha(14),
          borderRadius: BorderRadius.circular(14),
          border: Border.all(color: Colors.black.withAlpha(20)),
          boxShadow: [
              BoxShadow(
              color: Colors.black.withAlpha(10),
              blurRadius: 10,
              offset: const Offset(0, 4)
              )
            ]
          ),
          child: Row(
            children: [
              Container(
                width: 40,
                height: 40,
                decoration: BoxDecoration(
                  color: Colors.purpleAccent.withAlpha(12),
                  borderRadius: BorderRadius.circular(12)
                ),
                child: Icon(
                  isTaken ? Icons.check_circle : Icons.radio_button_unchecked, 
                  color: isTaken ? Colors.green : Colors.purpleAccent
                ),
              ),
              SizedBox(width: 12),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(title, style: TextStyle(fontWeight: FontWeight.bold)),
                    SizedBox(height: 2,),
                    Text("Rank: $rank")
                  ],
                )
              )
            ],
          ),
        ),
    );
  }
}