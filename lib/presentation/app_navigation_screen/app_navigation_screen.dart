// El contine un meniu de navigare pentru a testa diferitele ecrane din aplicatie.
import 'package:flutter/material.dart';

// Importa rutele si alte elemente de configurare ale aplicatiei.
import '../../core/app_export.dart';

// Acesta este widget-ul care defineste ecranul de navigare.
// Este un "StatelessWidget" pentru ca aspectul sau nu se schimba.
class AppNavigationScreen extends StatelessWidget {
  const AppNavigationScreen({Key? key}) : super(key: key);

  // Metoda 'build' este chemata de Flutter pentru a desena interfata pe ecran.
  @override
  Widget build(BuildContext context) {
    // 'SafeArea' se asigura ca interfata nu este acoperita de elementele
    // sistemului de operare (cum ar fi ceasul sau bara de baterie).
    return SafeArea(
      child: Scaffold(
        // 'Scaffold' este o structura de baza pentru un ecran in Material Design.
        backgroundColor: Colors.white, // Seteaza culoarea de fundal la alb.
        body: ListView(
          // 'ListView' este o lista de elemente care poate fi derulata (scroll).
          // Este mai simplu decat o combinatie de Column si SingleChildScrollView.
          children: [
            // Aici cream butoanele pentru fiecare ecran din aplicatie.
            // Fiecare buton este creat folosind metoda ajutatoare '_buildScreenTitle'.

            _buildScreenTitle(
              context,
              screenTitle: "home screen", // Numele afisat pe buton.
              onTapScreenTitle: () => onTapScreenTitle(
                  context, AppRoutes.learningDashboardScreen), // Actiunea la apasare.
            ),

            _buildScreenTitle(
              context,
              screenTitle: "course display", // Numele afisat pe buton.
              onTapScreenTitle: () =>
                  onTapScreenTitle(context, AppRoutes.courseDetailScreen), // Actiunea la apasare.
            ),
          ],
        ),
      ),
    );
  }

  /// O metoda ajutatoare care creeaza un singur rand (buton) in lista de navigare.
  /// Foloseste 'ListTile' pentru ca este un widget standard si simplu pentru asta.
  Widget _buildScreenTitle(
      BuildContext context, {
        required String screenTitle, // Parametru obligatoriu: textul care va fi afisat.
        Function? onTapScreenTitle, // Parametru optional: functia care se executa la click.
      }) {
    // 'ListTile' este un widget perfect pentru un rand dintr-o lista.
    // Are spatiu pentru titlu, o iconita la final si gestioneaza apasarile.
    return ListTile(
      title: Text(
        screenTitle, // Textul principal al randului.
        style: TextStyle(
          // Stilul textului: culoare si marime.
          color: Colors.black,
          fontSize: 20.0,
        ),
      ),
      trailing: Icon(
        // 'trailing' este widget-ul de la finalul randului.
        Icons.arrow_forward, // O iconita standard de sageata.
        color: Color(0XFF343330),
      ),
      onTap: () {
        // Aici se defineste ce se intampla cand utilizatorul apasa pe acest rand.
        // 'call()' executa functia primita ca parametru.
        onTapScreenTitle?.call();
      },
    );
  }

  /// O functie simpla care este chemata la apasarea unui buton.
  /// Aceasta functie navigheaza catre un ecran nou.
  void onTapScreenTitle(BuildContext context, String routeName) {
    // 'Navigator.pushNamed' este comanda standard in Flutter pentru a deschide
    // un ecran nou, folosind numele rutei (ex: '/home').
    Navigator.pushNamed(context, routeName);
  }

}