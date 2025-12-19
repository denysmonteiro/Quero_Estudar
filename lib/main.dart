import 'package:flutter/material.dart';

void main() {
  runApp(const MeuApp());
}

class MeuApp extends StatelessWidget {
  const MeuApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'QueroEstudar',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: const Color(0xFF6200EE)),
        useMaterial3: true,
        scaffoldBackgroundColor: const Color(0xFFF0F0F5),
      ),
      home: const TelaPrincipal(),
    );
  }
}

class TelaPrincipal extends StatefulWidget {
  const TelaPrincipal({super.key});

  @override
  State<TelaPrincipal> createState() => _TelaPrincipalState();
}

class _TelaPrincipalState extends State<TelaPrincipal> {
  List<String> opcoesAreas = [
    'Tecnologia', 'Idiomas', 'Negócios', 'Marketing', 'Design', 
    'Finanças', 'Saúde', 'Culinária', 'Música', 'Direito', 'Games'
  ];

  List<String> opcoesLocais = ['Udemy', 'Alura', 'YouTube', 'Coursera', 'Hotmart', 'Senai'];

  List<Curso> meusCursos = [
    Curso(
      nome: "Desenvolvimento Unity 3D",
      area: "Games",
      local: "Udemy",
      preco: 27.90,
      prioridade: "Pra Amanhã",
    ),
  ];

  double get _totalInvestido {
    return meusCursos.fold(0.0, (soma, curso) => soma + curso.preco);
  }

  void _abrirCadastro() async {
    final resultado = await Navigator.push(
      context,
      MaterialPageRoute(
        builder: (context) => TelaCadastro(
          areasDisponiveis: opcoesAreas,
          locaisSalvos: opcoesLocais,
        ),
      ),
    );

    if (resultado != null) {
      Curso novoCurso = resultado['curso'];
      bool salvarLocal = resultado['salvarLocal'];

      setState(() {
        meusCursos.add(novoCurso);

        if (!opcoesAreas.contains(novoCurso.area)) {
          opcoesAreas.add(novoCurso.area);
          opcoesAreas.sort();
        }
        if (salvarLocal && !opcoesLocais.contains(novoCurso.local)) {
          opcoesLocais.add(novoCurso.local);
          opcoesLocais.sort();
        }
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Meus Cursos', style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold)),
        backgroundColor: Theme.of(context).colorScheme.primary,
        elevation: 4,
      ),
      body: Column(
        children: [
          Expanded(
            child: meusCursos.isEmpty
                ? const Center(child: Text("Nenhum curso ainda."))
                : ListView.builder(
                    padding: const EdgeInsets.all(16),
                    itemCount: meusCursos.length,
                    itemBuilder: (context, index) {
                      return _buildCursoCard(meusCursos[index], index);
                    },
                  ),
          ),
          
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 16),
            decoration: BoxDecoration(
              color: Colors.white,
              boxShadow: [BoxShadow(color: Colors.black12, blurRadius: 10, offset: const Offset(0, -5))],
            ),
            child: Row(
              children: [
                Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const Text("Total Investido:", style: TextStyle(fontSize: 14, color: Colors.grey)),
                    Text(
                      "R\$ ${_totalInvestido.toStringAsFixed(2)}",
                      style: TextStyle(
                        fontSize: 24,
                        fontWeight: FontWeight.bold,
                        color: Theme.of(context).colorScheme.primary,
                      ),
                    ),
                  ],
                ),
                const Spacer(),
                ElevatedButton.icon(
                  onPressed: _abrirCadastro,
                  style: ElevatedButton.styleFrom(
                    backgroundColor: Theme.of(context).colorScheme.primary,
                    padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 12),
                    shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
                  ),
                  icon: const Icon(Icons.add, color: Colors.white),
                  label: const Text("NOVO", style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold)),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildCursoCard(Curso curso, int index) {
    return Card(
      elevation: 2,
      margin: const EdgeInsets.only(bottom: 16),
      color: curso.concluido ? Colors.green[50] : Colors.white,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
      child: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Container(
                  padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                  decoration: BoxDecoration(color: Colors.grey[200], borderRadius: BorderRadius.circular(6)),
                  child: Text(curso.area.toUpperCase(), style: const TextStyle(fontSize: 10, fontWeight: FontWeight.bold)),
                ),
                IconButton(
                  icon: const Icon(Icons.delete_outline, size: 20, color: Colors.grey),
                  onPressed: () {
                    showDialog(
                      context: context,
                      builder: (ctx) => AlertDialog(
                        title: const Text("Excluir Curso?"),
                        content: Text("Tem certeza que deseja apagar '${curso.nome}'?"),
                        actions: [
                          TextButton(
                            onPressed: () => Navigator.of(ctx).pop(),
                            child: const Text("CANCELAR"),
                          ),
                          TextButton(
                            onPressed: () {
                              setState(() {
                                meusCursos.removeAt(index);
                              });
                              Navigator.of(ctx).pop();
                            },
                            child: const Text("EXCLUIR", style: TextStyle(color: Colors.red)),
                          ),
                        ],
                      ),
                    );
                  },
                )
              ],
            ),
            const SizedBox(height: 8),
            Text(
              curso.nome,
              style: TextStyle(
                fontSize: 18,
                fontWeight: FontWeight.bold,
                decoration: curso.concluido ? TextDecoration.lineThrough : null,
                color: curso.concluido ? Colors.grey : Colors.black87,
              ),
            ),
            Text(curso.local, style: TextStyle(color: Colors.grey[600])),
            const SizedBox(height: 12),
            const Divider(), 
            Row(
              children: [
                Text(
                  "R\$ ${curso.preco.toStringAsFixed(2)}",
                  style: TextStyle(
                    fontSize: 16,
                    fontWeight: FontWeight.bold,
                    color: curso.concluido ? Colors.grey : Colors.green[700],
                  ),
                ),
                const Spacer(),
                Checkbox(
                  value: curso.concluido,
                  activeColor: Colors.green,
                  onChanged: (valor) {
                    setState(() {
                      curso.concluido = valor!;
                    });
                  },
                ),
                const Text("Concluído"),
              ],
            ),
          ],
        ),
      ),
    );
  }
}

class TelaCadastro extends StatefulWidget {
  final List<String> areasDisponiveis;
  final List<String> locaisSalvos;

  const TelaCadastro({super.key, required this.areasDisponiveis, required this.locaisSalvos});

  @override
  State<TelaCadastro> createState() => _TelaCadastroState();
}

class _TelaCadastroState extends State<TelaCadastro> {
  final _formKey = GlobalKey<FormState>();
  final _nomeController = TextEditingController();
  final _precoController = TextEditingController();
  final _outraAreaController = TextEditingController();
  
  String? _areaSelecionada;
  String _prioridade = 'Pra Amanhã';
  String _localEscolhido = '';
  bool _salvarLocal = false;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Novo Curso")),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(24.0),
        child: Form(
          key: _formKey,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              TextFormField(
                controller: _nomeController,
                decoration: const InputDecoration(labelText: "Nome do Curso", border: OutlineInputBorder()),
                validator: (v) => v!.isEmpty ? "Obrigatório" : null,
              ),
              const SizedBox(height: 16),

              DropdownButtonFormField<String>(
                value: _areaSelecionada,
                hint: const Text("Selecione a Área"),
                isExpanded: true,
                decoration: const InputDecoration(border: OutlineInputBorder()),
                items: [
                  ...widget.areasDisponiveis.map((area) => DropdownMenuItem(value: area, child: Text(area))),
                  const DropdownMenuItem(value: 'Outra', child: Text('✨ Outra (Adicionar nova)...')),
                ],
                onChanged: (v) => setState(() => _areaSelecionada = v),
                validator: (v) => v == null ? "Selecione uma área" : null,
              ),
              
              if (_areaSelecionada == 'Outra') ...[
                const SizedBox(height: 8),
                TextFormField(
                  controller: _outraAreaController,
                  decoration: const InputDecoration(labelText: "Qual a nova área?", border: OutlineInputBorder(), prefixIcon: Icon(Icons.edit_note)),
                  validator: (v) => v!.isEmpty ? "Digite a nova área" : null,
                ),
              ],

              const SizedBox(height: 16),

              Autocomplete<String>(
                optionsBuilder: (TextEditingValue valor) {
                  if (valor.text == '') return const Iterable<String>.empty();
                  return widget.locaisSalvos.where((local) => local.toLowerCase().contains(valor.text.toLowerCase()));
                },
                onSelected: (String selection) => _localEscolhido = selection,
                fieldViewBuilder: (context, controller, focusNode, onFieldSubmitted) {
                  controller.addListener(() { _localEscolhido = controller.text; });
                  return TextFormField(
                    controller: controller,
                    focusNode: focusNode,
                    decoration: const InputDecoration(labelText: "Onde irei fazer", border: OutlineInputBorder(), hintText: "Ex: Udemy..."),
                    validator: (v) => v!.isEmpty ? "Obrigatório" : null,
                  );
                },
              ),
              
              Row(
                children: [
                  Checkbox(value: _salvarLocal, onChanged: (v) => setState(() => _salvarLocal = v!)),
                  const Text("Desejo salvar este local"),
                ],
              ),

              const SizedBox(height: 16),

              TextFormField(
                controller: _precoController,
                keyboardType: TextInputType.numberWithOptions(decimal: true),
                decoration: const InputDecoration(labelText: "Preço (R\$)", border: OutlineInputBorder(), hintText: "Ex: 29,90"),
              ),

              const SizedBox(height: 16),

              DropdownButtonFormField<String>(
                value: _prioridade,
                decoration: const InputDecoration(labelText: "Prioridade", border: OutlineInputBorder()),
                items: ['Pra Amanhã', 'Posso Esperar', 'Talvez um dia'].map((v) => DropdownMenuItem(value: v, child: Text(v))).toList(),
                onChanged: (v) => setState(() => _prioridade = v!),
              ),
              const SizedBox(height: 32),
              
              SizedBox(
                height: 50,
                child: ElevatedButton(
                  style: ElevatedButton.styleFrom(backgroundColor: const Color(0xFF6200EE)),
                  onPressed: () {
                    if (_formKey.currentState!.validate()) {
                      String precoTexto = _precoController.text.replaceAll('R\$', '').replaceAll(' ', '').replaceAll(',', '.');
                      double precoFinal = double.tryParse(precoTexto) ?? 0.0;

                      String areaFinal = _areaSelecionada == 'Outra' ? _outraAreaController.text : _areaSelecionada!;

                      final curso = Curso(
                        nome: _nomeController.text,
                        area: areaFinal,
                        local: _localEscolhido,
                        preco: precoFinal,
                        prioridade: _prioridade,
                      );
                      
                      Navigator.pop(context, {'curso': curso, 'salvarLocal': _salvarLocal});
                    }
                  },
                  child: const Text("SALVAR", style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold)),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class Curso {
  String nome;
  String area;
  String local;
  double preco;
  String prioridade;
  bool concluido;

  Curso({required this.nome, required this.area, required this.local, required this.preco, required this.prioridade, this.concluido = false});
}