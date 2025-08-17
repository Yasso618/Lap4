class Content {
  String title;
  String body;
  Content(this.body, this.title);
}

abstract class Searchable {
  bool searchable(String keyword);
}

class Article extends Content implements Searchable {
  Article(super.body, super.title);

  @override
  bool searchable(String keyword) {
    return title.contains(keyword);
  }
}

class Video extends Content implements Searchable {
  Video(super.body, super.title);

  @override
  bool searchable(String keyword) {
    return title.contains(keyword);
  }
}

class Podcast extends Content implements Searchable {
  Podcast(super.body, super.title);

  @override
  bool searchable(String keyword) {
    return title.contains(keyword);
  }
}

void main() {
  Article article = Article('learn flutter basics', 'flutter');
  Video video = Video('dart with youtube', 'paython');
  Podcast podcast = Podcast('discoverd dart basics', 'Tech Talk');
  print('searched flutter in Article is ${article.searchable('flutter')}');
  print('searched dart in video is ${video.searchable('dart')}');
  print('searched Talk in Podcast is ${podcast.searchable('Talk')}');
}
