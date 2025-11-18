import 'package:flutter/material.dart';

class DicasScreen extends StatelessWidget {
  const DicasScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final dicas = [
      {
        'titulo': 'Reduza o uso de papel',
        'descricao': 'Prefira documentos digitais e evite impressões desnecessárias.',
        'icone': Icons.description,
      },
      {
        'titulo': 'Economize energia',
        'descricao': 'Desligue equipamentos quando não estiver usando e aproveite a luz natural.',
        'icone': Icons.bolt,
      },
      {
        'titulo': 'Transporte sustentável',
        'descricao': 'Opte por bicicleta, transporte público ou carona solidária.',
        'icone': Icons.directions_bike,
      },
      {
        'titulo': 'Reciclagem',
        'descricao': 'Separe corretamente o lixo e incentive a coleta seletiva.',
        'icone': Icons.recycling,
      },
      {
        'titulo': 'Consumo consciente',
        'descricao': 'Evite desperdícios e escolha produtos de empresas sustentáveis.',
        'icone': Icons.shopping_cart,
      },
    ];

    return Scaffold(
      appBar: AppBar(
        title: const Text('Dicas Sustentáveis'),
        backgroundColor: Colors.green,
        elevation: 0,
      ),
      body: ListView.builder(
        padding: const EdgeInsets.all(16),
        itemCount: dicas.length,
        itemBuilder: (context, index) {
          final dica = dicas[index];
          return Card(
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(20),
            ),
            elevation: 5,
            margin: const EdgeInsets.symmetric(vertical: 10),
            child: ListTile(
              leading: Icon(dica['icone'] as IconData,
                  color: Colors.green, size: 32),
              title: Text(
                dica['titulo'] as String,
                style: const TextStyle(
                  fontWeight: FontWeight.bold,
                  fontSize: 18,
                ),
              ),
              subtitle: Text(dica['descricao'] as String),
              trailing: const Icon(Icons.arrow_forward_ios, size: 18),
              onTap: () {
                // TODO: abrir detalhes da dica
              },
            ),
          );
        },
      ),
    );
  }
}
