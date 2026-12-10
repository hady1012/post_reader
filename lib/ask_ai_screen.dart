import 'package:flutter/material.dart';
import 'ai_service.dart';

class AskAiScreen extends StatefulWidget {
  const AskAiScreen({super.key});
  @override
  State<AskAiScreen> createState() => _AskAiScreenState();
}

class _AskAiScreenState extends State<AskAiScreen> {
  final _ai = AiService();
  final _controller = TextEditingController();
  Future<String>? _answerFuture; // null = nothing asked yet

  void _send() {
    final prompt = _controller.text.trim();
    if (prompt.isEmpty) return;
    FocusScope.of(context).unfocus();
    setState(() => _answerFuture = _ai.ask(prompt));
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Ask AI')),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          children: [
            Row(
              children: [
                Expanded(
                  child: TextField(
                    controller: _controller,
                    decoration: const InputDecoration(
                      hintText: 'Type your question...',
                      border: OutlineInputBorder(),
                    ),
                    onSubmitted: (_) => _send(),
                  ),
                ),
                const SizedBox(width: 8),
                ElevatedButton(onPressed: _send, child: const Text('Send')),
              ],
            ),
            const SizedBox(height: 16),
            Expanded(
              child: _answerFuture == null
                  ? const Center(child: Text('Ask something to get started.'))
                  : FutureBuilder<String>(
                      future: _answerFuture,
                      builder: (context, snapshot) {
                        // 1. Waiting
                        if (snapshot.connectionState ==
                            ConnectionState.waiting) {
                          return const Center(
                              child: CircularProgressIndicator());
                        }
                        // 2. Error
                        if (snapshot.hasError) {
                          return Center(
                            child: Column(
                              mainAxisSize: MainAxisSize.min,
                              children: [
                                Text('Error: ${snapshot.error}',
                                    textAlign: TextAlign.center),
                                const SizedBox(height: 12),
                                ElevatedButton(
                                    onPressed: _send,
                                    child: const Text('Retry')),
                              ],
                            ),
                          );
                        }
                        // 3. Data
                        return SingleChildScrollView(
                          child: SelectableText(snapshot.data ?? ''),
                        );
                      },
                    ),
            ),
          ],
        ),
      ),
    );
  }
}
