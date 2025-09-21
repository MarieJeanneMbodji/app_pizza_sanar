import 'package:app_pizza_sanar/my_transparent_text_field.dart';
import 'package:flutter/material.dart';

class LoginPage extends StatefulWidget {
  const LoginPage({super.key});

  @override
  State<LoginPage> createState() => _LoginPageState();
}

class _LoginPageState extends State<LoginPage> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Stack(
        alignment: Alignment.center,
        children: [
          buildBackgroundImage(),
          //Le rôle du SingleChildScrollView est de permettre à ce que le contenu puisse
          //défiler quand il est plus long que la taille de l’écran notamment quand le clavier apparait.
          SingleChildScrollView(
            padding: EdgeInsets.symmetric(horizontal: 20),
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              crossAxisAlignment: CrossAxisAlignment.center,
              children: [
                //titre de la page
                Padding(
                  padding: EdgeInsets.symmetric(horizontal: 20, vertical: 80),
                  child: Text(
                    "PIZZA-SANAR",
                    style: TextStyle(
                      fontSize: 50,
                      fontWeight: FontWeight.w300,
                      color: Colors.white,
                    ),
                  ),
                ),

                //email
                const MyTransparentTextField(
                  labelText: "Email",
                  hintText: "Donnez un Email valide",
                  prefixIcon: Icons.mail,
                ),
                const SizedBox(height: 10),

                //PassWord
                const MyTransparentTextField(
                  labelText: "Mot de passe",
                  hintText: "Donnez un mot de paase",
                  prefixIcon: Icons.lock_clock_rounded,
                ),
                SizedBox(height: 5),

                //Mot de passe oublié
                Container(
                  width: double.infinity,
                  alignment: Alignment.bottomRight,
                  child: TextButton(
                    onPressed: () {},
                    child: Text(
                      "Mot de passe oublié?",
                      style: TextStyle(
                        color: Colors.white,
                        fontSize: 20,
                        fontWeight: FontWeight.w300,
                      ),
                    ),
                  ),
                ),
                //Boutton connexion
                Container(
                  width: double.infinity,
                  alignment: Alignment.center,
                  padding: EdgeInsets.all(10),
                  decoration: BoxDecoration(
                    color: Colors.blue,
                    borderRadius: BorderRadius.circular(15),
                  ),
                  child: Text(
                    "Connexion",
                    style: TextStyle(
                      color: Colors.white,
                      fontSize: 22,
                      fontWeight: FontWeight.w800,
                    ),
                  ),
                ),

                //boutton creer un compte
                Container(
                  width: double.infinity,
                  alignment: Alignment.center,
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(15),
                  ),
                  child: TextButton(
                    onPressed: () {},
                    child: Text(
                      "Créer un compte",
                      style: TextStyle(
                        color: Colors.blue,
                        fontSize: 20,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  //la méthode buildBackgroundImage de la classe crée un Container occupant
  //tout l’écran avec une image de fonds et qui est assombrie avec un filtre
  buildBackgroundImage() => Container(
    height: double.infinity,
    width: double.infinity,
    decoration: BoxDecoration(
      image: DecorationImage(
        colorFilter: ColorFilter.mode(Colors.black45, BlendMode.darken),
        fit: BoxFit.cover,
        image: AssetImage("assets/Pizza.jpg"),
      ),
    ),
  );
}
