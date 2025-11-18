import 'package:flutter/material.dart';

class CursosScreen extends StatelessWidget {
  const CursosScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final cursos = [
      {
        'titulo': 'Sustentabilidade no Trabalho',
        'descricao': 'Aprenda práticas ecológicas para o dia a dia corporativo.',
        'icone': Icons.eco,
      },
      {
        'titulo': 'Gestão de Energia',
        'descricao': 'Como reduzir consumo e aumentar eficiência energética.',
        'icone': Icons.bolt,
      },
      {
        'titulo': 'Bem-estar e Produtividade',
        'descricao': 'Equilibre saúde mental e desempenho profissional.',
        'icone': Icons.self_improvement,
      },
    ];

    return Scaffold(
      appBar: AppBar(
        title: const Text('Cursos'),
        backgroundColor: Colors.green,
        elevation: 0,
      ),
      body: ListView.builder(
        padding: const EdgeInsets.all(16),
        itemCount: cursos.length,
        itemBuilder: (context, index) {
          final curso = cursos[index];
          return Card(
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(20),
            ),
            elevation: 5,
            margin: const EdgeInsets.symmetric(vertical: 10),
            child: ListTile(
              leading: Icon(curso['icone'] as IconData, color: Colors.green, size: 32),
              title: Text(
                curso['titulo'] as String,
                style: const TextStyle(
                  fontWeight: FontWeight.bold,
                  fontSize: 18,
                ),
              ),
              subtitle: Text(curso['descricao'] as String),
              trailing: const Icon(Icons.arrow_forward_ios, size: 18),
              onTap: () {
                // TODO: abrir detalhes do curso
              },
            ),
          );
        },
      ),
    );
  }
}
