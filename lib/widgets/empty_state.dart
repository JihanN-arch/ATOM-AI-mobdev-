// kalo blm ada massage alias screen awal
import 'package:google_fonts/google_fonts.dart';
import 'package:flutter/material.dart';

class Emptystate extends StatelessWidget {
  const Emptystate({super.key});

  @override
  Widget build(BuildContext context) {
    return Center(
      child: Text(
        "How can i help you?",
        style: GoogleFonts.alfaSlabOne(color: Colors.white, fontSize: 20),
      ),
    );
  }
}
