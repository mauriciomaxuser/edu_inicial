import 'package:flutter/material.dart';
import 'package:video_player/video_player.dart';
import 'package:audioplayers/audioplayers.dart';

class VideoLevelScreen extends StatefulWidget {
  @override
  _VideoLevelScreenState createState() => _VideoLevelScreenState();
}

class _VideoLevelScreenState extends State<VideoLevelScreen> {
  late VideoPlayerController _controller;
  final AudioPlayer _audioPlayer = AudioPlayer();

  bool _isError = false;
  bool _videoEnded = false;

  @override
  void initState() {
    super.initState();
    try {
      _controller = VideoPlayerController.asset('assets/videos/vlevel1.mp4');

      _controller.initialize().then((_) {
        setState(() {});
        _controller.play();
      });

      _controller.addListener(() {
        if (!mounted) return;

        setState(() {});

        if (_controller.value.position >= _controller.value.duration &&
            !_videoEnded) {
          _videoEnded = true;
          _showNextLevelDialog();
        }
      });
    } catch (e) {
      print("Error al crear VideoPlayerController: $e");
      _isError = true;
    }
  }

  @override
  void dispose() {
    _controller.dispose();
    _audioPlayer.dispose();
    super.dispose();
  }

  void _showNextLevelDialog() async {
    await _audioPlayer.play(AssetSource('audio/efectoganador.mp3'));

    showDialog(
      context: context,
      barrierDismissible: false,
      builder: (_) => AlertDialog(
        backgroundColor: Colors.black,
        contentPadding: EdgeInsets.all(10),
        content: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Image.asset('assets/images/ganador.gif', height: 250),
            SizedBox(height: 10),
            Text(
              "Vamos al siguiente nivel",
              style: TextStyle(color: Colors.white, fontSize: 18),
              textAlign: TextAlign.center,
            ),
            SizedBox(height: 20),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceEvenly,
              children: [
                ElevatedButton(
                  onPressed: () {
                    Navigator.of(context).pop();
                    print("Sí - siguiente nivel");
                    // Navigator.pushNamed(context, '/level');
                  },
                  child: Text("Sí"),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }

  String _formatDuration(Duration d) {
    String twoDigits(int n) => n.toString().padLeft(2, '0');
    final minutes = twoDigits(d.inMinutes.remainder(60));
    final seconds = twoDigits(d.inSeconds.remainder(60));
    return "$minutes:$seconds";
  }

  @override
  Widget build(BuildContext context) {
    if (_isError) {
      return Scaffold(
        backgroundColor: Colors.black,
        appBar: AppBar(
          title: Text('Caminata con objeto'),
          backgroundColor: Colors.lightBlueAccent,
        ),
        body: Center(
          child: Text(
            "Ocurrió un error al cargar el video",
            style: TextStyle(color: Colors.red, fontSize: 18),
          ),
        ),
      );
    }

    final position = _controller.value.isInitialized
        ? _controller.value.position
        : Duration.zero;
    final duration = _controller.value.isInitialized
        ? _controller.value.duration
        : Duration.zero;

    return Scaffold(
      backgroundColor: Colors.black,
      appBar: AppBar(
        title: Text('Caminata con objeto'),
        backgroundColor: Colors.lightBlueAccent,
      ),
      body: _controller.value.isInitialized
          ? Column(
              children: [
                Expanded(
                  child: Stack(
                    alignment: Alignment.center,
                    children: [
                      GestureDetector(
                        onTap: () {
                          setState(() {
                            _controller.value.isPlaying
                                ? _controller.pause()
                                : _controller.play();
                          });
                        },
                        child: AspectRatio(
                          aspectRatio: _controller.value.aspectRatio,
                          child: VideoPlayer(_controller),
                        ),
                      ),
                      Positioned(
                        bottom: 10,
                        left: 0,
                        right: 0,
                        child: Center(
                          child: ElevatedButton(
                            style: ElevatedButton.styleFrom(
                              shape: CircleBorder(),
                              padding: EdgeInsets.all(10),
                            ),
                            onPressed: () {
                              setState(() {
                                _controller.value.isPlaying
                                    ? _controller.pause()
                                    : _controller.play();
                              });
                            },
                            child: Icon(
                              _controller.value.isPlaying
                                  ? Icons.pause
                                  : Icons.play_arrow,
                              size: 30,
                            ),
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
                SizedBox(height: 10),
                Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 20),
                  child: Column(
                    children: [
                      LinearProgressIndicator(
                        value: duration.inSeconds == 0
                            ? 0
                            : position.inSeconds / duration.inSeconds,
                        color: Colors.lightBlueAccent,
                        backgroundColor: Colors.grey[800],
                      ),
                      SizedBox(height: 5),
                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          Text(
                            _formatDuration(position),
                            style: TextStyle(color: Colors.white),
                          ),
                          Text(
                            _formatDuration(duration),
                            style: TextStyle(color: Colors.white),
                          ),
                        ],
                      ),
                    ],
                  ),
                ),
                SizedBox(height: 20),
              ],
            )
          : Center(
              child: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  CircularProgressIndicator(),
                  SizedBox(height: 20),
                  Text(
                    "Cargando video...",
                    style: TextStyle(color: Colors.white),
                  ),
                ],
              ),
            ),
    );
  }
}
