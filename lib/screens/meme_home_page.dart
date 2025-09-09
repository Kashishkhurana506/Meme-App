import 'package:flutter/material.dart';
import 'package:meme_app/models/meme_model.dart';
import 'package:meme_app/widgets/meme_card.dart';
import 'package:meme_app/services/meme_service.dart';

class MemeHomePage extends StatefulWidget {
  const MemeHomePage({super.key});

  @override
  State<MemeHomePage> createState() => _MemeHomePageState();
}

class _MemeHomePageState extends State<MemeHomePage> {
  List<Meme> memes = [];
  bool isLoading = true;
  Color backgroundColor = Colors.deepPurple;

  @override
  void initState() {
    // TODO: implement initState
    super.initState();
    fetchMemes();

  }

  Future<void> fetchMemes() async{
    final fetchMemes = await MemeService.fetchMemes(context);
    setState(() {
      memes = fetchMemes ?? [];
      isLoading = false;
    });
  }

  void updateBackgroundColor(Color color){
    setState(() {

      backgroundColor = color;
    });
  }
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('Meme App'),
        centerTitle: true,
        backgroundColor: Colors.white,
      ),
      body: Container(
        decoration: BoxDecoration(
          gradient: LinearGradient(
            begin: Alignment.topLeft,
            end: Alignment.topRight,
            colors: [Colors.deepPurple,
            Colors.deepPurpleAccent]
          )
        ),
        child: isLoading ? Center(child: CircularProgressIndicator(),): memes.isEmpty ? Center(child: Text('No Memes Found'),) : ListView.builder(itemCount: memes.length,itemBuilder: (context, index){
          final meme = memes[index];
          return MemeCard(title: meme.title, imageUrl: meme.url
              , ups: meme.ups, postLink: meme.postlink, onColorExtracted: updateBackgroundColor);
        }),
      ),
    );
  }
}
