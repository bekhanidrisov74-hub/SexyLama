import 'package:amtshilfe_app/screens/employment_entitlements_screen.dart';
import 'package:flutter/material.dart';

class BankDetailsScreen extends StatelessWidget {
  const BankDetailsScreen({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Bankverbindung'),
      ),
      body: Column(
        children: [
          const Padding(
            padding: EdgeInsets.all(16.0),
            child: Column(
              children: [
                Text('Schritt 3 von 5: Bankdaten'),
                SizedBox(height: 8),
                Row(
                  children: [
                    Expanded(child: LinearProgressIndicator(value: 1.0)),
                    SizedBox(width: 4),
                    Expanded(child: LinearProgressIndicator(value: 1.0)),
                    SizedBox(width: 4),
                    Expanded(child: LinearProgressIndicator(value: 1.0)),
                    SizedBox(width: 4),
                    Expanded(child: LinearProgressIndicator(value: 0.0)),
                    SizedBox(width: 4),
                    Expanded(child: LinearProgressIndicator(value: 0.0)),
                  ],
                ),
              ],
            ),
          ),
          Expanded(
            child: ListView(
              padding: const EdgeInsets.all(16.0),
              children: [
                Card(
                  child: Padding(
                    padding: const EdgeInsets.all(16.0),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        const Text(
                          'Ihre Bankdaten',
                          style: TextStyle(
                            fontSize: 24,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                        const SizedBox(height: 8),
                        const Text(
                          'Bitte geben Sie Ihre Bankverbindung an. Diese wird für zukünftige Transaktionen benötigt.',
                        ),
                        const SizedBox(height: 16),
                        TextFormField(
                          decoration: const InputDecoration(
                            labelText: 'Bank (BIC)',
                            border: OutlineInputBorder(),
                            suffixIcon: Icon(Icons.help_outline),
                          ),
                        ),
                        const SizedBox(height: 16),
                        TextFormField(
                          initialValue: 'AT61 1904 4002 3457 3201',
                          decoration: const InputDecoration(
                            labelText: 'IBAN',
                            border: OutlineInputBorder(),
                          ),
                        ),
                        const SizedBox(height: 8),
                        const Text(
                          'Beispiel: AT611904400234573201',
                          style: TextStyle(
                            fontSize: 12,
                            color: Colors.grey,
                          ),
                        ),
                        const SizedBox(height: 16),
                        TextFormField(
                          initialValue: 'AT12 3456',
                          decoration: const InputDecoration(
                            labelText: 'IBAN (mit Fehler)',
                            border: OutlineInputBorder(
                              borderSide: BorderSide(color: Colors.red),
                            ),
                            errorText: 'Die IBAN ist ungültig. Bitte überprüfen Sie Ihre Eingabe.',
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
      bottomNavigationBar: Padding(
        padding: const EdgeInsets.all(16.0),
        child: ElevatedButton(
          onPressed: () {
            Navigator.of(context).push(
              MaterialPageRoute(
                builder: (context) => const EmploymentEntitlementsScreen(),
              ),
            );
          },
          child: const Text('Weiter'),
        ),
      ),
    );
  }
}
