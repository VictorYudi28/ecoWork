import 'package:flutter/material.dart';

class BemestarScreen extends StatelessWidget {
  const BemestarScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final conteudos = [
      {
        'titulo': 'Pausas Ativas',
        'descricao': 'Exercícios rápidos para relaxar durante o expediente.',
        'icone': Icons.accessibility_new,
      },
      {
        'titulo': 'Meditação Guiada',
        'descricao': 'Práticas simples para reduzir o estresse e aumentar o foco.',
        'icone': Icons.self_improvement,
      },
      {
        'titulo': 'Ergonomia',
        'descricao': 'Dicas para ajustar sua postura e evitar dores.',
        'icone': Icons.chair,
      },
      {
        'titulo': 'Alimentação Saudável',
        'descricao': 'Sugestões de lanches e refeições leves para o dia a dia.',
        'icone': Icons.restaurant,
      },
    ];

    return Scaffold(
      appBar: AppBar(
        title: const Text('Bem-estar'),
        backgroundColor: Colors.green,
        elevation: 0,
      ),
      body: ListView.builder(
        padding: const EdgeInsets.all(16),
        itemCount: conteudos.length,
        itemBuilder: (context, index) {
          final item = conteudos[index];
          return Card(
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(20),
            ),
            elevation: 5,
            margin: const EdgeInsets.symmetric(vertical: 10),
            child: ListTile(
              leading: Icon(item['icone'] as IconData,
                  color: Colors.green, size: 32),
              title: Text(
                item['titulo'] as String,
                style: const TextStyle(
                  fontWeight: FontWeight.bold,
                  fontSize: 18,
                ),
              ),
              subtitle: Text(item['descricao'] as String),
              trailing: const Icon(Icons.arrow_forward_ios, size: 18),
              onTap: () {
                // TODO: abrir detalhes do conteúdo
              },
            ),
          );
        },
      ),
    );
  }
}
