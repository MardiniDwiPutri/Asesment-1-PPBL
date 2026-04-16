import 'package:flutter/material.dart';
import 'package:percent_indicator/percent_indicator.dart';

void main() => runApp(const MaterialApp(home: DvnStoreAdmin()));

class DvnStoreAdmin extends StatefulWidget {
  const DvnStoreAdmin({Key? key}) : super(key: key);

  @override
  _DvnStoreAdminState createState() => _DvnStoreAdminState();
}

class _DvnStoreAdminState extends State<DvnStoreAdmin> {
  // Pilihan API yang tersedia
  final List<String> _actions = ['GET', 'POST', 'PUT', 'DELETE'];
  String? _selectedAction = 'GET';
  double _progress = 0.0;
  String _log = "Siap memproses data...";

  // Fungsi simulasi API
  void _processAction() {
    setState(() {
      _log = "Sedang melakukan $_selectedAction...";
      // Simulasi progres berdasarkan pilihan
      switch (_selectedAction) {
        case 'GET': _progress = 0.25; break;
        case 'POST': _progress = 0.50; break;
        case 'PUT': _progress = 0.75; break;
        case 'DELETE': _progress = 0.0; break;
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("DVNStore Admin Dashboard")),
      body: Padding(
        padding: const EdgeInsets.all(20.0),
        child: Column(
          children: [
            CircularPercentIndicator(
              radius: 80,
              percent: _progress,
              center: Text("${(_progress * 100).toInt()}%"),
              progressColor: Colors.deepPurple,
            ),
            const SizedBox(height: 30),
            // --- FORM PILIHAN ---
            DropdownButton<String>(
              value: _selectedAction,
              items: _actions.map((action) => DropdownMenuItem(
                value: action, child: Text("Metode $action"),
              )).toList(),
              onChanged: (val) => setState(() => _selectedAction = val),
            ),
            const SizedBox(height: 20),
            ElevatedButton(
              onPressed: _processAction,
              child: const Text("Eksekusi API"),
            ),
            const SizedBox(height: 20),
            Text("Status Log: $_log", style: const TextStyle(fontWeight: FontWeight.bold)),
          ],
        ),
      ),
    );
  }
}