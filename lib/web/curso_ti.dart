import 'package:flutter/material.dart';
import '../services/inscricao_service.dart';

class CursoTi extends StatelessWidget {
  const CursoTi({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Curso de Flutter Básico"),
        backgroundColor: Colors.blue,
        centerTitle: true,
      ),
      body: SingleChildScrollView(
        child: Padding(
          padding: const EdgeInsets.all(16),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              ClipRRect(
                borderRadius: BorderRadius.circular(12),
                child: Image.network(
                  'https://picsum.photos/600/300',
                  height: 200,
                  width: double.infinity,
                  fit: BoxFit.cover,
                ),
              ),
              const SizedBox(height: 20),
              const Text(
                'Curso de Flutter Básico',
                style: TextStyle(
                    fontSize: 24,
                    fontWeight: FontWeight.bold,
                    color: Colors.blueAccent),
              ),
              const SizedBox(height: 10),
              const Text(
                'Aprenda os fundamentos do Flutter e Dart criando aplicativos modernos e responsivos.',
                textAlign: TextAlign.justify,
                style: TextStyle(fontSize: 16, height: 1.4),
              ),
              const SizedBox(height: 30),
              Center(
                child: ElevatedButton.icon(
                  onPressed: () async {
                    await InscricaoService.inscreverCurso({
                      'titulo': 'Curso de Flutter Básico',
                      'imagem': 'https://picsum.photos/600/300',
                    });
                    ScaffoldMessenger.of(context).showSnackBar(
                      const SnackBar(content: Text('Inscrição realizada com sucesso!')),
                    );
                  },
                  icon: const Icon(Icons.school),
                  label: const Text('Inscrever-se no curso'),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

