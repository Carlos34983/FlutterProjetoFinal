import 'package:shared_preferences/shared_preferences.dart';
import 'dart:convert';

class InscricaoService {
  static const String _key = 'cursos_inscritos';

  static Future<void> inscreverCurso(Map<String, String> curso) async {
    final prefs = await SharedPreferences.getInstance();
    final data = prefs.getStringList(_key) ?? [];
    final cursoJson = jsonEncode(curso);

    if (!data.contains(cursoJson)) {
      data.add(cursoJson);
      await prefs.setStringList(_key, data);
    }
  }

  static Future<void> removerCurso(String titulo) async {
    final prefs = await SharedPreferences.getInstance();
    final data = prefs.getStringList(_key) ?? [];
    data.removeWhere((item) {
      final c = jsonDecode(item);
      return c['titulo'] == titulo;
    });
    await prefs.setStringList(_key, data);
  }

  static Future<List<Map<String, String>>> listarCursos() async {
    final prefs = await SharedPreferences.getInstance();
    final data = prefs.getStringList(_key) ?? [];
    return data.map((item) => Map<String, String>.from(jsonDecode(item))).toList();
  }
}