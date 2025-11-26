import 'package:aula11/widgets/my_radio.dart';
import 'package:aula11/widgets/my_slider.dart';
import 'package:aula11/widgets/my_switch.dart';
import 'package:aula11/widgets/my_text_field.dart';
import 'package:aula11/widgets/my_title.dart';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:aula11/widgets/my_checkbox.dart';
import 'package:aula11/widgets/my_button.dart';

class FormPage extends StatelessWidget {
  const FormPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(
          'Formulário Flutter',
          style: GoogleFonts.flamenco(
            textStyle: const TextStyle(
              fontSize: 24,
              fontWeight: FontWeight.bold,
              color: Colors.black,
            ),
          ),
        ),
      ),
      body: SingleChildScrollView(
        child: Padding(
          padding: const EdgeInsets.all(16.0),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.spaceEvenly,
            children: <Widget>[
              MyTitle(title: "Dados Pessoais:"),
              SizedBox(
                width: double.infinity,
                child: MyTextField(title: "Nome",),
              ),

              SizedBox(height: 16),

              SizedBox(
                width: double.infinity,
                child: MyTextField(title: "Data de Nascimento",),
              ),

              MyTitle(title: "Gênero:"), 

              SizedBox(height: 16),

              SizedBox(
                child: Row(
                  //mainAxisSize: MainAxisSize.max,
                  mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                  children: <Widget>[
                    MyRadio(title: "Masculino",),
                    MyRadio(title: "Feminino",),
                  ],
                ),
              ),

              SizedBox(height: 16),

              MyTitle(title: "Preferências:"),

              SizedBox(height: 16),

              SizedBox(
                child: Row(
                  //mainAxisSize: MainAxisSize.max,
                  mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                  children: <Widget>[
                    MyCheckbox(title: "Música",),
                    MyCheckbox(title: "Esportes",),
                  ],
                ),
              ),

              SizedBox(
                child: Row(
                  //mainAxisSize: MainAxisSize.max,
                  mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                  children: <Widget>[
                    MyCheckbox(title: "Filmes e Séries",),
                    MyCheckbox(title: "Culinária",),
                  ],
                ),
              ),

              SizedBox(height: 16),

              MyTitle(title: "Escolaridade:"),

              SizedBox(height: 16),

              MySlider(),

              SizedBox(height: 16),

              MyTitle(title: "Notificações:"),

              SizedBox(height: 16),

              MySwitch(title: "Deseja receber notificações?",),

              SizedBox(height: 16),

              MyButton(title: "Salvar", icon: Icons.save,),
            ],
          ),
        ),
      ),
    );
  }
}