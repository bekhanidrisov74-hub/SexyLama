import 'package:amtshilfe_app/screens/employment_entitlements_screen.dart';
import 'package:amtshilfe_app/util/fade_page_route.dart';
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
          Padding(
            padding: const EdgeInsets.all(16.0),
            child: Column(
              children: [
                Text('Schritt 3 von 5: Bankdaten', style: Theme.of(context).textTheme.bodySmall),
                const SizedBox(height: 8),
                Row(
                  children: [
                    Expanded(child: LinearProgressIndicator(value: 1.0, color: Theme.of(context).primaryColor)),
                    const SizedBox(width: 4),
                    Expanded(child: LinearProgressIndicator(value: 1.0, color: Theme.of(context).primaryColor)),
                    const SizedBox(width: 4),
                    Expanded(child: LinearProgressIndicator(value: 1.0, color: Theme.of(context).primaryColor)),
                    const SizedBox(width: 4),
                    const Expanded(child: LinearProgressIndicator(value: 0.0)),
                    const SizedBox(width: 4),
                    const Expanded(child: LinearProgressIndicator(value: 0.0)),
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
                        Text(
                          'Ihre Bankdaten',
                          style: Theme.of(context).textTheme.headlineSmall,
                        ),
                        const SizedBox(height: 8),
                        Text(
                          'Bitte geben Sie Ihre Bankverbindung an. Diese wird für zukünftige Transaktionen benötigt.',
                          style: Theme.of(context).textTheme.bodyMedium,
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
                        Text(
                          'Beispiel: AT611904400234573201',
                          style: Theme.of(context).textTheme.bodySmall,
                        ),
                        const SizedBox(height: 16),
                        TextFormField(
                          initialValue: 'AT12 3456',
                          decoration: InputDecoration(
                            labelText: 'IBAN (mit Fehler)',
                            border: const OutlineInputBorder(
                              borderSide: BorderSide(color: Colors.red),
                            ),
                            errorText: 'Die IBAN ist ungültig. Bitte überprüfen Sie Ihre Eingabe.',
                            errorStyle: TextStyle(color: Theme.of(context).colorScheme.error),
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
              FadePageRoute(
                child: const EmploymentEntitlementsScreen(),
              ),
            );
          },
          child: const Text('Weiter'),
        ),
      ),
    );
  }
}
