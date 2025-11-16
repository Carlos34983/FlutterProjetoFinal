import 'package:flutter/material.dart';
import 'package:projeto_flutter/web/curso_edicao.dart';
import 'package:projeto_flutter/web/curso_marketing.dart';
import 'package:projeto_flutter/web/curso_photoshop.dart';
import 'package:projeto_flutter/web/curso_ti.dart';
import 'web/cadastro.dart';
import 'web/home.dart';
import 'web/login.dart';
import 'web/lista.dart';

class AppRoutes {
  static const String login = '/login';
  static const String cadastro = '/cadastro';
  static const String home = '/home';
  static const String c_ti = '/curso_ti';
  static const String c_Pho = '/curso_photoshop';
  static const String c_edit = '/curso_edicao';
  static const String c_mark = '/curso_marketing';
  static const String lista = '/lista'; 

  static Map<String, WidgetBuilder> routes = {
    login: (context) => const LoginPage(),
    cadastro: (context) => const CadastroPage(),
    home: (context) => const HomePage(),
    c_ti: (context) => const CursoTi(), 
    c_Pho: (context) => const CursoPhotoshop(),
    c_edit: (context) => const CursoEdicao(),
    c_mark: (context) => const CursoMarketing(),
    lista: (context) => const ListaCursos(), 
  };
}
