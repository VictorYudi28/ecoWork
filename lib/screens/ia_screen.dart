import 'package:flutter/material.dart';
import 'package:flutter_gemini/flutter_gemini.dart';

class IAScreen extends StatefulWidget {
  const IAScreen({super.key});

  @override
  State<IAScreen> createState() => _IAScreenState();
}

class _IAScreenState extends State<IAScreen> {
  final TextEditingController _perguntaController = TextEditingController();
  String _respostaIA = '';
  bool _carregando = false;

  Future<void> chamarIA(String pergunta) async {
    setState(() {
      _carregando = true;
      _respostaIA = '';
    });

    try {
      final response = await Gemini.instance.chat([
        Content(
          parts: [Part.text("Responda em português: $pergunta")],
          role: "user",
        ),
      ]);

      final texto = response?.output ?? 'Sem resposta';

      setState(() {
        _respostaIA = texto;
      });
    } catch (e) {
      setState(() {
        _respostaIA = 'Erro ao conectar: $e';
      });
    } finally {
      setState(() {
        _carregando = false;
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.grey.shade100,
      appBar: AppBar(
        title: const Text(
          'Eco IA',
          style: TextStyle(fontWeight: FontWeight.bold),
        ),
        backgroundColor: Colors.green.shade700,
        elevation: 4,
        centerTitle: true,
        leading: const Icon(Icons.lightbulb, color: Colors.white),
      ),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          children: [
            TextField(
              controller: _perguntaController,
              decoration: InputDecoration(
                labelText: 'Digite sua pergunta',
                prefixIcon: const Icon(Icons.question_answer),
                filled: true,
                fillColor: Colors.white,
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(12),
                ),
              ),
            ),
            const SizedBox(height: 12),
            ElevatedButton.icon(
              style: ElevatedButton.styleFrom(
                backgroundColor: Colors.green.shade600,
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(12),
                ),
                padding:
                const EdgeInsets.symmetric(horizontal: 24, vertical: 12),
              ),
              icon: const Icon(Icons.send, color: Colors.white),
              label: const Text(
                'Perguntar',
                style: TextStyle(fontSize: 16, color: Colors.white),
              ),
              onPressed: _carregando
                  ? null
                  : () {
                final pergunta = _perguntaController.text.trim();
                if (pergunta.isNotEmpty) {
                  chamarIA(pergunta);
                }
              },
            ),
            const SizedBox(height: 20),
            Expanded(
              child: _carregando
                  ? const Center(child: CircularProgressIndicator())
                  : SingleChildScrollView(
                child: Container(
                  width: double.infinity,
                  padding: const EdgeInsets.all(16.0),
                  decoration: BoxDecoration(
                    color: Colors.transparent,
                    borderRadius: BorderRadius.circular(12),
                  ),
                  child: Text(
                    _respostaIA,
                    style: const TextStyle(
                      fontSize: 16,
                      height: 1.4,
                    ),
                    textAlign: TextAlign.justify,
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
