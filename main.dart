import 'package:flutter/material.dart';

void main() => runApp(const LuxiaApp());

const purple = Color(0xFF9B4DFF);
const bg = Color(0xFF08070D);

class LuxiaApp extends StatelessWidget {
  const LuxiaApp({super.key});
  @override
  Widget build(BuildContext context) => MaterialApp(
    debugShowCheckedModeBanner: false,
    title: 'LUXIA',
    theme: ThemeData.dark().copyWith(
      scaffoldBackgroundColor: bg,
      colorScheme: ColorScheme.fromSeed(seedColor: purple, brightness: Brightness.dark),
      appBarTheme: const AppBarTheme(backgroundColor: bg, elevation: 0),
    ),
    home: const Shell(),
  );
}

class Shell extends StatefulWidget {
  const Shell({super.key});
  @override State<Shell> createState() => _ShellState();
}
class _ShellState extends State<Shell> {
  int tab = 0;
  final pages = const [FeedPage(), SearchPage(), CreatePage(), InboxPage(), ProfilePage()];
  @override
  Widget build(BuildContext context) => Scaffold(
    body: IndexedStack(index: tab, children: pages),
    bottomNavigationBar: Container(
      decoration: const BoxDecoration(color: Color(0xFF111018), border: Border(top: BorderSide(color: Color(0xFF282333)))),
      child: SafeArea(child: Row(mainAxisAlignment: MainAxisAlignment.spaceAround, children: [
        nav(Icons.home_rounded, 'Início', 0), nav(Icons.search_rounded, 'Buscar', 1),
        GestureDetector(onTap: () => setState(() => tab = 2), child: Container(
          margin: const EdgeInsets.symmetric(vertical: 9), padding: const EdgeInsets.symmetric(horizontal: 18, vertical: 8),
          decoration: BoxDecoration(color: purple, borderRadius: BorderRadius.circular(12)),
          child: const Icon(Icons.add, color: Colors.white, size: 25))),
        nav(Icons.chat_bubble_outline_rounded, 'Inbox', 3), nav(Icons.person_outline_rounded, 'Perfil', 4),
      ])),
    ),
  );
  Widget nav(IconData icon, String label, int i) => InkWell(
    onTap: () => setState(() => tab = i),
    child: Padding(padding: const EdgeInsets.symmetric(vertical: 9, horizontal: 7),
      child: Column(mainAxisSize: MainAxisSize.min, children: [
        Icon(icon, color: tab == i ? purple : Colors.white70, size: 23),
        Text(label, style: TextStyle(fontSize: 10, color: tab == i ? purple : Colors.white70))
      ])),
  );
}

class FeedPage extends StatefulWidget { const FeedPage({super.key}); @override State<FeedPage> createState()=>_FeedPageState(); }
class _FeedPageState extends State<FeedPage> {
  final liked = <int>{};
  final saved = <int>{};
  @override Widget build(BuildContext context) => PageView.builder(
    scrollDirection: Axis.vertical, itemCount: 8,
    itemBuilder: (context, i) => Stack(fit: StackFit.expand, children: [
      Container(decoration: BoxDecoration(gradient: LinearGradient(begin: Alignment.topLeft, end: Alignment.bottomRight,
        colors: [Color(0xFF24113D + (i*0x00030303)), Color(0xFF090810), Color(0xFF35105A)]))),
      Center(child: Column(mainAxisSize: MainAxisSize.min, children: [
        Icon(Icons.play_circle_fill_rounded, color: Colors.white.withOpacity(.16), size: 92),
        const SizedBox(height: 10), Text('LUXIA • VÍDEO ${i+1}', style: const TextStyle(letterSpacing: 3, fontWeight: FontWeight.bold, color: Colors.white70)),
        const SizedBox(height: 8), const Text('Seu próximo vídeo favorito começa aqui', style: TextStyle(color: Colors.white54))
      ])),
      SafeArea(child: Padding(padding: const EdgeInsets.fromLTRB(18, 12, 14, 12), child: Column(children: [
        Row(children: const [Text('LUXIA', style: TextStyle(fontSize: 25, fontWeight: FontWeight.w900, letterSpacing: 2, color: Colors.white)), Spacer(), Icon(Icons.live_tv_outlined), SizedBox(width: 18), Icon(Icons.search)]),
        const Spacer(),
        Row(crossAxisAlignment: CrossAxisAlignment.end, children: [
          Expanded(child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
            const Text('@criador_luxia', style: TextStyle(fontWeight: FontWeight.bold, fontSize: 16)),
            const SizedBox(height: 7), const Text('Compartilhe momentos, descubra novidades e faça parte da LUXIA.'),
            const SizedBox(height: 8), Row(children: const [Icon(Icons.music_note, size: 16), Text(' Som original • LUXIA')])
          ])),
          Column(children: [
            const CircleAvatar(radius: 25, backgroundColor: purple, child: Icon(Icons.person, color: Colors.white)),
            const SizedBox(height: 18),
            action(Icons.favorite, liked.contains(i) ? Colors.pinkAccent : Colors.white, '${liked.contains(i) ? 1 : 0}', () => setState(() => liked.contains(i) ? liked.remove(i) : liked.add(i))),
            action(Icons.mode_comment_outlined, Colors.white, 'Comentar', () => showMessage(context, 'Comentários')),
            action(Icons.bookmark, saved.contains(i) ? purple : Colors.white, 'Salvar', () => setState(() => saved.contains(i) ? saved.remove(i) : saved.add(i))),
            action(Icons.share_outlined, Colors.white, 'Enviar', () => showMessage(context, 'Compartilhar')),
          ])
        ])
      ])))
    ]),
  );
  Widget action(IconData icon, Color color, String label, VoidCallback tap) => Padding(
    padding: const EdgeInsets.only(bottom: 16), child: InkWell(onTap: tap, child: Column(children: [
      Icon(icon, color: color, size: 29), const SizedBox(height: 3), Text(label, style: const TextStyle(fontSize: 10))
    ])));
}

class SearchPage extends StatelessWidget { const SearchPage({super.key}); @override Widget build(BuildContext context)=>Scaffold(
  appBar: AppBar(title: const Text('Descobrir', style: TextStyle(fontWeight: FontWeight.bold))),
  body: Padding(padding: const EdgeInsets.all(18), child: Column(children: [
    TextField(decoration: InputDecoration(hintText: 'Buscar pessoas, vídeos e sons', prefixIcon: const Icon(Icons.search), filled: true, fillColor: const Color(0xFF191522), border: OutlineInputBorder(borderRadius: BorderRadius.circular(16), borderSide: BorderSide.none))),
    const SizedBox(height: 22), const Align(alignment: Alignment.centerLeft, child: Text('Em alta', style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold))),
    const SizedBox(height: 12), Wrap(spacing: 8, runSpacing: 8, children: ['#luxia', '#vídeos', '#criadores', '#tendências', '#diversão'].map((e)=>Chip(label: Text(e), backgroundColor: const Color(0xFF21172E))).toList())
  ])));}

class CreatePage extends StatelessWidget { const CreatePage({super.key}); @override Widget build(BuildContext context)=>Scaffold(
  appBar: AppBar(title: const Text('Criar publicação', style: TextStyle(fontWeight: FontWeight.bold))),
  body: Center(child: Padding(padding: const EdgeInsets.all(24), child: Column(mainAxisSize: MainAxisSize.min, children: [
    const Icon(Icons.add_circle_outline, color: purple, size: 70), const SizedBox(height: 16),
    const Text('Compartilhe seu momento', style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold)),
    const SizedBox(height: 8), const Text('A publicação de vídeos e fotos será conectada ao armazenamento e à conta na próxima etapa.', textAlign: TextAlign.center, style: TextStyle(color: Colors.white60)),
    const SizedBox(height: 20), FilledButton.icon(onPressed: ()=>showMessage(context, 'A publicação real precisa de configuração de conta e armazenamento.'), icon: const Icon(Icons.add), label: const Text('Nova publicação'))
  ]))));}

class InboxPage extends StatelessWidget { const InboxPage({super.key}); @override Widget build(BuildContext context)=>Scaffold(
  appBar: AppBar(title: const Text('Caixa de entrada', style: TextStyle(fontWeight: FontWeight.bold))),
  body: const Center(child: Column(mainAxisSize: MainAxisSize.min, children: [Icon(Icons.forum_outlined, color: purple, size: 60), SizedBox(height: 12), Text('Suas conversas aparecerão aqui', style: TextStyle(color: Colors.white70))])));}

class ProfilePage extends StatelessWidget { const ProfilePage({super.key}); @override Widget build(BuildContext context)=>Scaffold(
  appBar: AppBar(title: const Text('Perfil', style: TextStyle(fontWeight: FontWeight.bold)), actions: [IconButton(onPressed: ()=>showMessage(context, 'Configurações'), icon: const Icon(Icons.menu))]),
  body: ListView(padding: const EdgeInsets.all(18), children: [
    Container(height: 120, decoration: BoxDecoration(borderRadius: BorderRadius.circular(18), gradient: const LinearGradient(colors: [Color(0xFF32105A), Color(0xFF9B4DFF)])), child: const Align(alignment: Alignment.bottomRight, child: Padding(padding: EdgeInsets.all(10), child: Text('BANNER', style: TextStyle(letterSpacing: 3, color: Colors.white70))))),
    const SizedBox(height: 12), const Center(child: CircleAvatar(radius: 43, backgroundColor: purple, child: Icon(Icons.person, size: 48, color: Colors.white))),
    const SizedBox(height: 10), const Center(child: Text('Seu nome', style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold))),
    const Center(child: Text('@seu_usuario', style: TextStyle(color: Colors.white60))),
    const SizedBox(height: 18), Row(mainAxisAlignment: MainAxisAlignment.spaceEvenly, children: const [
      Stat(value: '0', label: 'Publicações'), Stat(value: '0', label: 'Seguidores'), Stat(value: '0', label: 'Seguindo')]),
    const SizedBox(height: 18), OutlinedButton(onPressed: ()=>Navigator.push(context, MaterialPageRoute(builder: (_)=>const EditProfilePage())), child: const Text('Editar perfil')),
    const SizedBox(height: 16), const Divider(color: Color(0xFF30283A)), const SizedBox(height: 20),
    const Center(child: Text('Ainda não há publicações', style: TextStyle(color: Colors.white54)))
  ]));}

class Stat extends StatelessWidget { final String value,label; const Stat({super.key, required this.value, required this.label}); @override Widget build(BuildContext context)=>Column(children:[Text(value,style:const TextStyle(fontWeight:FontWeight.bold,fontSize:19)),Text(label,style:const TextStyle(color:Colors.white60,fontSize:12))]);}

class EditProfilePage extends StatelessWidget { const EditProfilePage({super.key}); @override Widget build(BuildContext context)=>Scaffold(
  appBar: AppBar(title: const Text('Editar perfil')),
  body: ListView(padding: const EdgeInsets.all(20), children: [
    const Center(child: CircleAvatar(radius: 42, backgroundColor: purple, child: Icon(Icons.person, size: 45))),
    const SizedBox(height: 20), const TextField(decoration: InputDecoration(labelText: 'Nome', border: OutlineInputBorder())),
    const SizedBox(height: 14), const TextField(decoration: InputDecoration(labelText: 'Nome de usuário', border: OutlineInputBorder())),
    const SizedBox(height: 14), const TextField(decoration: InputDecoration(labelText: 'Biografia', border: OutlineInputBorder())),
    const SizedBox(height: 24), const Text('Banners', style: TextStyle(fontWeight: FontWeight.bold, fontSize: 18)),
    const SizedBox(height: 10), OutlinedButton.icon(onPressed: ()=>showMessage(context, 'A seleção e o envio de imagem serão ativados na etapa de armazenamento.'), icon: const Icon(Icons.add), label: const Text('Adicionar banner')),
    const SizedBox(height: 22), FilledButton(onPressed: ()=>Navigator.pop(context), child: const Text('Salvar alterações'))
  ]));}

void showMessage(BuildContext context, String message) => ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text(message)));
