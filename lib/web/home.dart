import 'package:flutter/material.dart';
import 'package:firebase_auth/firebase_auth.dart';

class HomePage extends StatelessWidget {
  const HomePage({super.key});
  
  Future<void> _logout(BuildContext context) async {
    await FirebaseAuth.instance.signOut();
    Navigator.pushReplacementNamed(context, '/login');
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      drawer: Drawer(
        child: ListView(
          padding: EdgeInsets.zero,
          children: [
            const DrawerHeader(
              decoration: BoxDecoration(
                color: Colors.blue,
              ),
              child: Text(
                'Menu',
                style: TextStyle(
                  color: Colors.white,
                  fontSize: 24,
                ),
              ),
            ),
            ListTile(
              leading: const Icon(Icons.list),
              title: const Text('Lista'),
              onTap: () {
                Navigator.pop(context); 
                Navigator.pushNamed(context, '/lista'); 
              },
            ),
          ],
        ),
      ),
      
      appBar: AppBar(
        title: const Text("LearnUp"),
        centerTitle: true,
        backgroundColor: Colors.blue,
        actions: [
          IconButton(
            icon: const Icon(Icons.logout),
            tooltip: "Sair",
            onPressed: () => _logout(context),
          ),
        ],
      ),

      body: SingleChildScrollView( 
        child: Center(
          child: Padding(
            padding: const EdgeInsets.all(16.0),
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                
                const Text(
                  "Bem-vindo ao LearnUp",
                  style: TextStyle(
                    fontSize: 26,
                    fontWeight: FontWeight.bold,
                    color: Colors.blueAccent,
                  ),
                  textAlign: TextAlign.center,
                ),

                const SizedBox(height: 10),

                const Text(
                  "Nosso aplicativo tem como objetivo oferecer uma plataforma simples e acessível "
                  "para quem deseja aprender novas habilidades online. Aqui você encontrará cursos "
                  "gratuitos em diversas áreas, como tecnologia, design, marketing digital e edição de vídeos. "
                  "Explore os conteúdos e comece hoje mesmo sua jornada de aprendizado!",
                  textAlign: TextAlign.center,
                  style: TextStyle(fontSize: 16, color: Colors.black87, height: 1.4),
                ),

                const SizedBox(height: 30),

                const Text(
                  'Confira abaixo os cursos disponíveis:',
                  textAlign: TextAlign.center,
                  style: TextStyle(fontSize: 18, fontWeight: FontWeight.w500),
                ),

                const SizedBox(height: 20),

                _buildCourseCard(
                  context,
                  title: 'Curso de Flutter Básico',
                  description: 'Aprenda a desenvolver aplicativos móveis com Flutter e Dart, do zero ao avançado!',
                  imageUrl: 'https://picsum.photos/400/200?flutter',
                  route: '/curso_ti',
                ),

                const SizedBox(height: 30),

                _buildCourseCard(
                  context,
                  title: 'Curso de Photoshop',
                  description: 'Aprenda a editar fotos e criar imagens incríveis com ferramentas profissionais.',
                  imageUrl: 'https://picsum.photos/400/200?photoshop',
                  route: '/curso_photoshop',
                ),

                const SizedBox(height: 30),

                _buildCourseCard(
                  context,
                  title: 'Curso de Marketing Digital',
                  description: 'Descubra estratégias para divulgar marcas e aumentar vendas na internet.',
                  imageUrl: 'https://picsum.photos/400/200?marketing',
                  route: '/curso_marketing',
                ),

                const SizedBox(height: 30),

                _buildCourseCard(
                  context,
                  title: 'Curso de Edição de Vídeo',
                  description: 'Aprenda a editar vídeos com qualidade profissional e melhore seus projetos visuais.',
                  imageUrl: 'https://picsum.photos/400/200?video',
                  route: '/curso_edicao',
                ),

                const SizedBox(height: 40),

                Container(
                  color: Colors.blueGrey[50],
                  padding: const EdgeInsets.all(10),
                  child: const Text(
                    "© 2025 - LearnUp | Todos os direitos reservados",
                    textAlign: TextAlign.center,
                    style: TextStyle(color: Colors.black54),
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildCourseCard(
    BuildContext context, {
    required String title,
    required String description,
    required String imageUrl,
    required String route,
  }) {
    return Card(
      elevation: 5,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(15)),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          ClipRRect(
            borderRadius: const BorderRadius.vertical(top: Radius.circular(15)),
            child: Image.network(
              imageUrl,
              height: 150,
              fit: BoxFit.cover,
            ),
          ),
          Padding(
            padding: const EdgeInsets.all(12.0),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  title,
                  style: const TextStyle(
                    fontSize: 18,
                    fontWeight: FontWeight.bold,
                    color: Colors.black87,
                  ),
                ),
                const SizedBox(height: 8),
                Text(description),
                const SizedBox(height: 12),
                ElevatedButton(
                  onPressed: () => Navigator.pushNamed(context, route),
                  child: const Text('Ver mais'),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
