import 'package:api_alunos/services/cep_services.dart';
import 'package:flutter/material.dart';

class CepPage extends StatefulWidget {
  const CepPage({super.key});

  @override
  State<CepPage> createState() => _CepPageState();
}

class _CepPageState extends State<CepPage> {
  final TextEditingController controller = TextEditingController();

  Map<String, dynamic>? cepData;
  bool isLoading = false;
  bool buscou = false;

  Future<void> buscarCep() async {
    setState(() {
      isLoading = true;
      buscou = false;
      cepData = null;
    });

    final result = await CepService.consultarCep(controller.text);

    setState(() {
      cepData = result;
      isLoading = false;
      buscou = true;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.pinkAccent[100],
      appBar: AppBar(
        backgroundColor: Colors.black54,
        title: Text(
          "Consulta de CEP",
          style: TextStyle(color: Colors.grey[100]),
        ),
        centerTitle: true,
      ),
      body: Padding(
        padding: EdgeInsets.all(20),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Container(
              padding: EdgeInsets.all(20),
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(15),
                boxShadow: [
                  BoxShadow(
                    color: Colors.black.withOpacity(0.1),
                    blurRadius: 8,
                  ),
                ],
              ),
              child: Column(
                children: [
                  Icon(Icons.location_on, size: 60, color: Colors.pinkAccent),
                  SizedBox(height: 16),
                  TextField(
                    controller: controller,
                    keyboardType: TextInputType.number,
                    decoration: InputDecoration(
                      labelText: "Digite o CEP",
                      hintText: "Ex: 00.000-000",
                      border: OutlineInputBorder(),
                    ),
                  ),
                  SizedBox(height: 20),
                  ElevatedButton.icon(
                    onPressed: buscarCep,
                    icon: Icon(Icons.search),
                    label: Text("Buscar"),
                    style: ElevatedButton.styleFrom(
                      padding: EdgeInsets.symmetric(horizontal: 30, vertical: 15),
                      backgroundColor: Colors.pinkAccent,
                    ),
                  ),
                  SizedBox(height: 20),
                  if (isLoading)
                    CircularProgressIndicator()
                  else if (buscou && cepData == null)
                    Text(
                      "CEP não encontrado ",
                      style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
                    )
                  else if (buscou && cepData != null)
                    Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        _infoLinha(Icons.pin, "CEP", cepData?['cep']),
                        _infoLinha(Icons.signpost, "Rua", cepData?['street']),
                        _infoLinha(Icons.holiday_village, "Bairro", cepData?['neighborhood']),
                        _infoLinha(Icons.location_city, "Cidade", cepData?['city']),
                        _infoLinha(Icons.map, "Estado", cepData?['state']),
                      ],
                    ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _infoLinha(IconData icone, String label, String? valor) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 6),
      child: Row(
        children: [
          Icon(icone, color: Colors.pinkAccent, size: 20),
          SizedBox(width: 8),
          Text(
            "$label: ",
            style: TextStyle(fontWeight: FontWeight.bold),
          ),
          Expanded(
            child: Text(valor ?? '-'),
          ),
        ],
      ),
    );
  }
}