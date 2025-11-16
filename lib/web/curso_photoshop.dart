import 'package:flutter/material.dart';
import '../services/inscricao_service.dart';

class CursoPhotoshop extends StatelessWidget {
  const CursoPhotoshop({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Curso de Photoshop"),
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
                  'https://picsum.photos/id/1025/600/300',
                  height: 200,
                  width: double.infinity,
                  fit: BoxFit.cover,
                ),
              ),
              const SizedBox(height: 20),
              const Text(
                'Curso de Photoshop para Iniciantes',
                style: TextStyle(
                    fontSize: 24,
                    fontWeight: FontWeight.bold,
                    color: Colors.blueAccent),
              ),
              const SizedBox(height: 10),
              const Text(
                'Aprenda a editar imagens e criar designs profissionais com o Adobe Photoshop.',
                textAlign: TextAlign.justify,
                style: TextStyle(fontSize: 16, height: 1.4),
              ),
              const SizedBox(height: 30),
              Center(
                child: ElevatedButton.icon(
                  onPressed: () async {
                    await InscricaoService.inscreverCurso({
                      'titulo': 'Curso de Photoshop',
                      'imagem': 'https://picsum.photos/id/1025/600/300',
                    });
                    ScaffoldMessenger.of(context).showSnackBar(
                      const SnackBar(content: Text('Inscrição realizada com sucesso!')),
                    );
                  },
                  icon: const Icon(Icons.brush),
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


