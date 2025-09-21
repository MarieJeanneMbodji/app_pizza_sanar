import 'package:flutter/material.dart';

class MyTransparentTextField extends StatefulWidget {
  //propriétés du champs texte
  final IconData prefixIcon;
  final String labelText;
  final String hintText;
  final bool isPassword;
  final TextInputType keyboardType;

  //constructeur avec des valeurs par des champs non fournies
  const MyTransparentTextField({
    super.key,
    this.prefixIcon = Icons.fiber_manual_record_rounded,
    this.labelText = "pas de label texte",
    this.hintText = "pas de hintText",
    this.isPassword = false,
    this.keyboardType = TextInputType.text,
  });

  @override
  State<MyTransparentTextField> createState() => _MyTransparentTextFieldState();
}

class _MyTransparentTextFieldState extends State<MyTransparentTextField> {
  @override
  Widget build(BuildContext context) {
    return Container(
      //création de l'effet transparent
      decoration: BoxDecoration(
        color: Colors.grey.withOpacity(0.5),
        borderRadius: BorderRadius.circular(12),
      ),
      child: TextField(
        obscureText: widget.isPassword,
        //mois en forme du texte saisi
        style: TextStyle(
          color: Colors.white,
          fontSize: 18,
          fontWeight: FontWeight.w400,
        ),
        keyboardType: widget
            .keyboardType, //les champs du parent sont accessible via le champ widget
        //mis en forme du champs saisi
        decoration: InputDecoration(
          border: InputBorder.none,
          contentPadding: EdgeInsets.symmetric(vertical: 10),
          //Icone, le champs widget permet d'accéder aux champs du ^parent statefullWidget
          prefixIcon: Icon(widget.prefixIcon, color: Colors.white, size: 30),
          label: Text(
            widget.labelText,
            style: TextStyle(
              color: Colors.white,
              fontSize: 20,
              fontWeight: FontWeight.w300,
            ),
          ),
          hintText: widget.hintText,
          hintStyle: TextStyle(
            color: Colors.white60,
            fontWeight: FontWeight.w500,
            fontSize: 17,
          ),
        ),
      ),
    );
  }
}
