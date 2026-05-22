import 'package:api_alunos/services/validator_service.dart';
import 'package:flutter/material.dart';

class CnpjValidatorPage extends StatefulWidget {
  const CnpjValidatorPage({super.key});

  @override
  State<CnpjValidatorPage> createState() => _CnpjValidatorPageState();
}

class _CnpjValidatorPageState extends State<CnpjValidatorPage> {
  final TextEditingController controller = TextEditingController();

  String result = "";

  Future<void> validate() async {
    final value = controller.text;

    final isValid = await ValidatorService.validateCNPJ(value);

  setState(() {
    result = isValid ? "CNPJ Válido " : "CNPJ Inválido ";
});
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.pinkAccent[100],
      appBar: AppBar(
        backgroundColor: Colors.black54,
        title: Text(
          "Consulta de CNPJ",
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
                  Icon(Icons.business, size: 60, color: Colors.pinkAccent),
                  SizedBox(height: 16),
                  TextField(
                    controller: controller,
                    keyboardType: TextInputType.number,
                    decoration: InputDecoration(
                      labelText: "Digite o CNPJ",
                      hintText: "Ex: 00.000.000/0000-00",
                      border: OutlineInputBorder(),
                    ),
                  ),
                  SizedBox(height: 20),
                  ElevatedButton.icon(
                    onPressed: validate,
                    label: Text("Validar"),
                    icon: Icon(Icons.check),
                    style: ElevatedButton.styleFrom(
                      padding: EdgeInsets.symmetric(horizontal: 30, vertical: 15),
                      backgroundColor: Colors.pinkAccent,
                    ),
                  ),
                  SizedBox(height: 20),
                  Text(
                    result,
                    style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
                  )
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}