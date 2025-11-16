import 'package:flutter/material.dart';
import '../services/inscricao_service.dart';

class ListaCursos extends StatefulWidget {
  const ListaCursos({super.key});

  @override
  State<ListaCursos> createState() => _ListaCursosState();
}

class _ListaCursosState extends State<ListaCursos> {
  List<Map<String, String>> cursos = [];

  @override
  void initState() {
    super.initState();
    carregarCursos();
  }

  Future<void> carregarCursos() async {
    final lista = await InscricaoService.listarCursos();
    setState(() => cursos = lista);
  }

  Future<void> removerCurso(String titulo) async {
    await InscricaoService.removerCurso(titulo);
    await carregarCursos();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Meus Cursos"),
        backgroundColor: Colors.blue,
        centerTitle: true,
      ),
      body: cursos.isEmpty
          ? const Center(
              child: Text(
                "Nenhum curso inscrito ainda",
                style: TextStyle(fontSize: 18, color: Colors.black54),
              ),
            )
          : ListView.builder(
              itemCount: cursos.length,
              itemBuilder: (context, index) {
                final curso = cursos[index];
                return Card(
                  margin: const EdgeInsets.all(10),
                  child: ListTile(
                    leading: Image.network(
                      curso['imagem']!,
                      width: 70,
                      height: 70,
                      fit: BoxFit.cover,
                    ),
                    title: Text(
                      curso['titulo']!,
                      style: const TextStyle(fontWeight: FontWeight.bold),
                    ),
                    trailing: IconButton(
                      icon: const Icon(Icons.delete, color: Colors.red),
                      onPressed: () => removerCurso(curso['titulo']!),
                    ),
                  ),
                );
              },
            ),
    );
  }
}
