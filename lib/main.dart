import 'package:flutter/material.dart';

void main() {
  runApp(const RockInRio());
}

class RockInRio extends StatelessWidget {
  const RockInRio({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Rock in Rio',
      theme: ThemeData(
        brightness: Brightness.dark,
        scaffoldBackgroundColor: const Color(0xff121212),
        colorScheme: ColorScheme.fromSeed(brightness: Brightness.dark, seedColor: Colors.red), 
        appBarTheme: const AppBarTheme(
          centerTitle: true,
          backgroundColor: Colors.black,
        ),
      ),
      
      home: const HomePage(),
    );
  }
}
class HomePage extends StatefulWidget{
  const HomePage({super.key});
  @override
  State<HomePage> createState()=> _HomePageState();
}
class _HomePageState extends State<HomePage>{
  List<String> favoritos=[];
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Rock in Rio")),
      body: ListView.builder(
        physics: const BouncingScrollPhysics(),
        padding: const EdgeInsets.all(16),
        itemCount: listaAtracoes.length,
        itemBuilder: (context, index) {
          final atracao = listaAtracoes[index];
          final isFavorito = favoritos.contains(atracao.nome);

          return Card(
            margin: const EdgeInsets.only(bottom: 20),
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(20),
            ),
            clipBehavior: Clip.antiAlias,
            elevation: 6,
            child: InkWell(
              onTap: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (_) => AtracaoPage(atracao: atracao),
                  ),
                );
              },
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Hero( //widget de animação
                    tag: atracao.nome,
                    child: Image.asset(
                      atracao.imagemUrl,
                      height: 200,
                      width: double.infinity,
                      fit: BoxFit.cover,
                    ),
                  ),
                  Padding(
                    padding: const EdgeInsets.all(16),
                    child: Row(
                      children: [
                        Expanded(
                          child: Text(
                            atracao.nome,
                            style: const TextStyle(
                              fontSize: 20,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                        ),
                        IconButton(
                          icon: Icon(
                            isFavorito ? Icons.favorite : Icons.favorite_border,
                            color: isFavorito ? Colors.red : Colors.white,
                          ),
                          onPressed: () {
                            setState(() {
                              if (isFavorito) {
                                favoritos.remove(atracao.nome);
                              } else {
                                favoritos.add(atracao.nome);
                              }
                            });
                          },
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ),
          );
        },
      ),
    );
  }
}

class AtracaoPage extends StatelessWidget{
  final Atracao atracao;
  const AtracaoPage({super.key, required this.atracao});
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SingleChildScrollView(
        physics: const BouncingScrollPhysics(),//comportamento da rolagem
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start, // alinha colunas e linhas = start - início
          children: [
            Hero(
              tag: atracao.nome,
              child: Image.asset(
                atracao.imagemUrl,
                height: 300,
                width: double.infinity,
                fit: BoxFit.cover,
              ),
            ),
            Padding(
              padding: const EdgeInsets.all(24),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    atracao.nome,
                    style: const TextStyle(
                      fontSize: 26,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  const SizedBox(height: 10),
                  Text(
                    "Dia ${atracao.dia}",
                    style: const TextStyle(fontSize: 18),
                  ),
                  const SizedBox(height: 20),
                  Wrap(//organiza linhas e colunas
                    spacing: 8,
                    runSpacing: 8,
                    children: atracao.tags
                        .map(
                          (tag) => Chip(
                            label: Text('#$tag'),
                            backgroundColor: Colors.red.shade800,
                          ),
                        )
                        .toList(),
                  ),
                  const SizedBox(height: 40),
                  SizedBox(
                    width: double.infinity,
                    child: ElevatedButton.icon(
                      style: ElevatedButton.styleFrom(
                        padding: const EdgeInsets.symmetric(vertical: 16),
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(16),
                        ),
                      ),
                      onPressed: () {
                        Navigator.pop(context);
                      },
                      icon: const Icon(Icons.arrow_back),
                      label: const Text("Voltar"),
                    ),
                  ),
                  const SizedBox(height: 30),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class Atracao{
  final String nome;
  final int dia;
  final List<String> tags;
  final String imagemUrl;

  const Atracao(this.nome,this.dia,this.tags,this.imagemUrl);
}

const listaAtracoes = [
  Atracao(
    "Iron Maiden",
    2,
    ["Espetáculo", "Fãs", "Novo Álbum"],
    "assets/img/iron.jpg",
  ),
  Atracao("Alok", 3, [
    "Influente",
    "Top",
    "Show",
  ], "assets/img/alok.jpg"),
  Atracao(
    "Justin Bieber",
    4,
    ["TopCharts", "Hits", "Pop"],
    "assets/img/justin.jpg",
  ),
  Atracao("Green Day", 9, [
    "Sucesso",
    "Reconhecimento",
    "Show",
  ], "assets/img/green_day.jpg"),
  Atracao(
    "Ivete Sangalo",
    10,
    ["Carreira", "Energia", "Brasil"],
    "assets/img/ivete.jpg",
  ),
];