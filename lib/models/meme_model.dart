class Meme{

  final String postlink;
  final String subreddit;
  final String title;
  final String url;
  final bool nsfw;
  final bool spoiler;
  final String author;
  final int ups;
  final List<String> preview;



  Meme({
    required this.postlink,
    required this.subreddit,
    required this.title,
    required this.url,
    required this.nsfw,
    required this.spoiler,
    required this.author,
    required this.ups,
    required this.preview

});

  factory Meme.fromJson(Map<String, dynamic> json){
    return Meme(
        postlink: json['postLink'] ?? '',
        subreddit: json['subreddit'] ?? '',
        title: json['title'] ?? '',
        url: json['url'] ?? '',
        nsfw: json['nsfw'] ?? false,
        spoiler: json['spoiler'] ?? false,
        author: json['author'] ?? '',
        ups: json['ups'] ?? 0,
        preview: List<String>.from(json['preview'] ?? []));
  }

  Map<String, dynamic> toJson(){
    return{
      'postlink':postlink,
      'subreddit':subreddit,
      'title':title,
      'url':url,
      'nsfw':nsfw,
      'spoiler':spoiler,
      'author':author,
      'ups':ups,
      'preview':preview
    };
}
}

//json to dart search krke github ki hai usme api paste krdo wo yeh sara model generate kardega