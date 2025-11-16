import 'package:flutter/material.dart';
import '../services/inscricao_service.dart';

class CursoEdicao extends StatelessWidget {
  const CursoEdicao({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Curso de Edição de Vídeo"),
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
                  'https://picsum.photos/id/1044/600/300',
                  height: 200,
                  width: double.infinity,
                  fit: BoxFit.cover,
                ),
              ),
              const SizedBox(height: 20),
              const Text(
                'Curso de Edição de Vídeo Profissional',
                style: TextStyle(
                    fontSize: 24,
                    fontWeight: FontWeight.bold,
                    color: Colors.blueAccent),
              ),
              const SizedBox(height: 10),
              const Text(
                'Domine ferramentas como Premiere Pro, DaVinci Resolve e CapCut para criar vídeos incríveis!',
                textAlign: TextAlign.justify,
              ),
              const SizedBox(height: 30),
              Center(
                child: ElevatedButton.icon(
                  onPressed: () async {
                    await InscricaoService.inscreverCurso({
                      'titulo': 'Curso de Edição de Vídeo',
                      'imagem': 'https://picsum.photos/id/1044/600/300',
                    });
                    ScaffoldMessenger.of(context).showSnackBar(
                      const SnackBar(content: Text('Inscrição realizada com sucesso!')),
                    );
                  },
                  icon: const Icon(Icons.movie_creation_outlined),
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
