abstract class MediaItem {
  String title;
  MediaItem(this.title);
  void Play();
}

class Song extends MediaItem {
  Song(super.title);

  @override
  void Play() {
    print('playing song $title');
  }
}

class PodcastEpisode extends MediaItem {
  PodcastEpisode(super.title);

  @override
  void Play() {
    print('playing podcast $title');
  }
}

void main() {
  List<MediaItem> playlist = [Song('amr diab'), PodcastEpisode('cup')];
  for (var element in playlist) {
    element.Play();
  }
}
