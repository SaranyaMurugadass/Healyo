import 'package:flutter/material.dart';
import 'package:youtube_player_flutter/youtube_player_flutter.dart';

class FlexfitDashboard extends StatefulWidget {
  const FlexfitDashboard({Key? key}) : super(key: key);

  @override
  State<FlexfitDashboard> createState() => _FlexfitDashboardState();
}

class _FlexfitDashboardState extends State<FlexfitDashboard> {
  final List<YogaAsana> _yogaAsanas = [
    YogaAsana(
      name: 'Downward-Facing Dog (Adho Mukha Svanasana)',
      description:
          'Stretches the hamstrings, shoulders, calves, arches, hands, and spine while building strength throughout the body. Helps relieve back pain and improves circulation.',
      benefitsPoints: [
        'Energizes the body',
        'Stretches shoulders, hamstrings, calves',
        'Strengthens arms, legs, and core',
        'Improves digestion',
      ],
      imageUrl: 'assets/images/downward_dog.jpg',
      videoId: 'tA8E4l8Dj34', // YouTube video ID
    ),
    YogaAsana(
      name: 'Warrior I (Virabhadrasana I)',
      description:
          'Stretches the chest, lungs, shoulders, neck, belly and groin. Strengthens the shoulders, arms, back muscles, and legs.',
      benefitsPoints: [
        'Improves focus and balance',
        'Strengthens shoulders, arms and legs',
        'Opens chest and lungs',
        'Stimulates abdominal organs',
      ],
      imageUrl: 'assets/images/warrior1.jpg',
      videoId: 'k2jzGQDxDWY', // YouTube video ID
    ),
    YogaAsana(
      name: 'Tree Pose (Vrikshasana)',
      description:
          'Improves balance, focus, memory, and concentration. Strengthens the legs, ankles, and feet while stretching the thighs, groins, and shoulders.',
      benefitsPoints: [
        'Improves balance and stability',
        'Strengthens legs and core',
        'Stretches groins and inner thighs',
        'Reduces flat feet',
      ],
      imageUrl: 'assets/images/tree_pose.jpg',
      videoId: 'y24aHwyBliw', // YouTube video ID
    ),
    YogaAsana(
      name: 'Child\'s Pose (Balasana)',
      description:
          'A resting pose that gently stretches the hips, thighs, and ankles. Calms the brain and helps relieve stress and fatigue.',
      benefitsPoints: [
        'Relieves back, neck, and shoulder tension',
        'Calms the nervous system',
        'Promotes relaxation and stress relief',
        'Gently stretches hips, thighs and ankles',
      ],
      imageUrl: 'assets/images/childs_pose.jpg',
      videoId: 'eqVMAPM4P78', // YouTube video ID
    ),
    YogaAsana(
      name: 'Cobra Pose (Bhujangasana)',
      description:
          'Strengthens the spine while stretching chest and lungs, shoulders, and abdomen. Stimulates abdominal organs and relieves stress.',
      benefitsPoints: [
        'Strengthens spine and back muscles',
        'Opens chest and improves breathing',
        'Elevates mood and energy',
        'Massage internal organs',
      ],
      imageUrl: 'assets/images/cobra_pose.jpg',
      videoId: 'https://www.youtube.com/watch?v=luTSRGXPEMs', // YouTube video ID
    ),
  ];

  int _selectedIndex = -1;
  bool _isSearching = false;
  final TextEditingController _searchController = TextEditingController();
  List<YogaAsana> _filteredAsanas = [];

  @override
  void initState() {
    super.initState();
    _filteredAsanas = _yogaAsanas;
  }

  void _filterAsanas(String query) {
    setState(() {
      if (query.isEmpty) {
        _filteredAsanas = _yogaAsanas;
      } else {
        _filteredAsanas = _yogaAsanas
            .where((asana) =>
                asana.name.toLowerCase().contains(query.toLowerCase()))
            .toList();
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: _isSearching
            ? TextField(
                controller: _searchController,
                decoration: const InputDecoration(
                  hintText: 'Search asanas...',
                  border: InputBorder.none,
                  hintStyle: TextStyle(color: Colors.white70),
                ),
                style: const TextStyle(color: Colors.white),
                onChanged: _filterAsanas,
                autofocus: true,
              )
            : const Text('Flexfit - Yoga Asanas',
                style: TextStyle(fontWeight: FontWeight.bold)),
        backgroundColor: Theme.of(context).primaryColor,
        elevation: 0,
        actions: [
          IconButton(
            icon: Icon(_isSearching ? Icons.close : Icons.search),
            onPressed: () {
              setState(() {
                if (_isSearching) {
                  _isSearching = false;
                  _searchController.clear();
                  _filterAsanas('');
                } else {
                  _isSearching = true;
                }
              });
            },
          ),
          IconButton(
            icon: const Icon(Icons.bookmark_outline),
            onPressed: () {
              // Navigate to saved asanas
            },
          ),
        ],
      ),
      body: Column(
        children: [
          // Fitness stats summary
          Container(
            padding: const EdgeInsets.symmetric(vertical: 12, horizontal: 16),
            color: Colors.green.shade50,
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceAround,
              children: [
                _buildStatCard('7', 'Completed\nSessions'),
                _buildStatCard('120', 'Minutes\nPracticed'),
                _buildStatCard('5', 'Days\nStreak'),
              ],
            ),
          ),
          
          // Main content
          Expanded(
            child: Row(
              children: [
                // Left panel - Asana list
                Expanded(
                  flex: 2,
                  child: Container(
                    color: Colors.grey.shade50,
                    child: ListView.builder(
                      itemCount: _filteredAsanas.length,
                      itemBuilder: (context, index) {
                        final asana = _filteredAsanas[index];
                        return Card(
                          margin: const EdgeInsets.symmetric(
                              horizontal: 16, vertical: 6),
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(12),
                            side: BorderSide(
                              color: _selectedIndex == index
                                  ? Colors.green
                                  : Colors.transparent,
                              width: 2,
                            ),
                          ),
                          elevation: 2,
                          child: InkWell(
                            onTap: () {
                              setState(() {
                                _selectedIndex = index;
                              });
                            },
                            borderRadius: BorderRadius.circular(12),
                            child: Padding(
                              padding: const EdgeInsets.all(12.0),
                              child: Row(
                                children: [
                                  Container(
                                    width: 50,
                                    height: 50,
                                    decoration: BoxDecoration(
                                      color: Colors.green.shade100,
                                      borderRadius: BorderRadius.circular(8),
                                    ),
                                    child: const Icon(
                                      Icons.self_improvement,
                                      color: Colors.green,
                                      size: 30,
                                    ),
                                  ),
                                  const SizedBox(width: 12),
                                  Expanded(
                                    child: Text(
                                      asana.name,
                                      style: const TextStyle(
                                        fontSize: 16,
                                        fontWeight: FontWeight.w600,
                                      ),
                                    ),
                                  ),
                                  const Icon(
                                    Icons.keyboard_arrow_right,
                                    color: Colors.grey,
                                  ),
                                ],
                              ),
                            ),
                          ),
                        );
                      },
                    ),
                  ),
                ),
                
                // Right panel - Asana details
                if (_selectedIndex != -1)
                  Expanded(
                    flex: 3,
                    child: _buildAsanaDetailsPanel(_filteredAsanas[_selectedIndex]),
                  ),
                
                if (_selectedIndex == -1)
                  Expanded(
                    flex: 3,
                    child: Center(
                      child: Column(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          Icon(
                            Icons.self_improvement,
                            size: 80,
                            color: Colors.green.withOpacity(0.3),
                          ),
                          const SizedBox(height: 16),
                          Text(
                            'Select an asana to view details',
                            style: TextStyle(
                              fontSize: 18,
                              color: Colors.grey.shade600,
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),
              ],
            ),
          ),
        ],
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: () {
          // Start yoga session flow
          showDialog(
            context: context,
            builder: (BuildContext context) {
              return AlertDialog(
                title: const Text('Start Yoga Session'),
                content: const Text(
                    'Would you like to start a guided yoga session?'),
                actions: [
                  TextButton(
                    onPressed: () {
                      Navigator.of(context).pop();
                    },
                    child: const Text('CANCEL'),
                  ),
                  ElevatedButton(
                    onPressed: () {
                      Navigator.of(context).pop();
                      // Navigate to session screen
                    },
                    child: const Text('START'),
                  ),
                ],
              );
            },
          );
        },
        backgroundColor: Colors.green,
        child: const Icon(Icons.play_arrow),
        tooltip: 'Start Yoga Session',
      ),
    );
  }

  Widget _buildStatCard(String value, String label) {
    return Column(
      children: [
        Text(
          value,
          style: const TextStyle(
            fontSize: 22,
            fontWeight: FontWeight.bold,
            color: Colors.green,
          ),
        ),
        const SizedBox(height: 4),
        Text(
          label,
          textAlign: TextAlign.center,
          style: TextStyle(
            fontSize: 12,
            color: Colors.grey.shade700,
          ),
        ),
      ],
    );
  }

  Widget _buildAsanaDetailsPanel(YogaAsana asana) {
    return Container(
      color: Colors.white,
      padding: const EdgeInsets.all(20),
      child: SingleChildScrollView(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Asana title
            Text(
              asana.name,
              style: const TextStyle(
                fontSize: 22,
                fontWeight: FontWeight.bold,
              ),
            ),
            const Divider(height: 30),
            
            // Video player thumbnail
            Container(
              height: 220,
              decoration: BoxDecoration(
                color: Colors.black,
                borderRadius: BorderRadius.circular(12),
                image: DecorationImage(
                  image: NetworkImage(
                    YoutubePlayer.getThumbnail(
                      videoId: asana.videoId,
                      quality: ThumbnailQuality.high,
                    ),
                  ),
                  fit: BoxFit.cover,
                ),
              ),
              child: Center(
                child: ElevatedButton.icon(
                  icon: const Icon(Icons.play_circle_outline),
                  label: const Text("Play Video"),
                  onPressed: () {
                    Navigator.push(
                      context,
                      MaterialPageRoute(
                        builder: (context) => AsanaVideoPlayer(
                          asanaName: asana.name,
                          videoId: asana.videoId,
                        ),
                      ),
                    );
                  },
                  style: ElevatedButton.styleFrom(
                    backgroundColor: Colors.green,
                    padding: const EdgeInsets.symmetric(
                        horizontal: 20, vertical: 12),
                  ),
                ),
              ),
            ),
            const SizedBox(height: 24),
            
            // Description
            const Text(
              'Description',
              style: TextStyle(
                fontSize: 18,
                fontWeight: FontWeight.bold,
              ),
            ),
            const SizedBox(height: 8),
            Text(
              asana.description,
              style: TextStyle(
                fontSize: 15,
                color: Colors.grey.shade800,
                height: 1.5,
              ),
            ),
            const SizedBox(height: 24),
            
            // Benefits
            const Text(
              'Benefits',
              style: TextStyle(
                fontSize: 18,
                fontWeight: FontWeight.bold,
              ),
            ),
            const SizedBox(height: 12),
            ...asana.benefitsPoints.map((benefit) {
              return Padding(
                padding: const EdgeInsets.only(bottom: 8.0),
                child: Row(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Icon(
                      Icons.check_circle,
                      color: Colors.green.shade400,
                      size: 20,
                    ),
                    const SizedBox(width: 12),
                    Expanded(
                      child: Text(
                        benefit,
                        style: TextStyle(
                          fontSize: 15,
                          color: Colors.grey.shade800,
                        ),
                      ),
                    ),
                  ],
                ),
              );
            }).toList(),
            const SizedBox(height: 24),
            
            // Action buttons
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceEvenly,
              children: [
                _buildActionButton(
                  icon: Icons.favorite_border,
                  label: 'Save',
                  onTap: () {
                    // Save asana logic
                    ScaffoldMessenger.of(context).showSnackBar(
                      SnackBar(
                        content: Text('${asana.name} saved to favorites'),
                        duration: const Duration(seconds: 2),
                      ),
                    );
                  },
                ),
                _buildActionButton(
                  icon: Icons.share,
                  label: 'Share',
                  onTap: () {
                    // Share asana logic
                  },
                ),
                _buildActionButton(
                  icon: Icons.play_circle_outline,
                  label: 'Practice',
                  onTap: () {
                    // Practice asana with guided audio
                  },
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildActionButton({
    required IconData icon,
    required String label,
    required VoidCallback onTap,
  }) {
    return GestureDetector(
      onTap: onTap,
      child: Column(
        children: [
          Container(
            padding: const EdgeInsets.all(12),
            decoration: BoxDecoration(
              color: Colors.green.shade50,
              borderRadius: BorderRadius.circular(12),
            ),
            child: Icon(
              icon,
              color: Colors.green,
              size: 24,
            ),
          ),
          const SizedBox(height: 6),
          Text(
            label,
            style: TextStyle(
              fontSize: 13,
              color: Colors.grey.shade700,
            ),
          ),
        ],
      ),
    );
  }
}

class AsanaVideoPlayer extends StatefulWidget {
  final String asanaName;
  final String videoId;

  const AsanaVideoPlayer({
    Key? key,
    required this.asanaName,
    required this.videoId,
  }) : super(key: key);

  @override
  State<AsanaVideoPlayer> createState() => _AsanaVideoPlayerState();
}

class _AsanaVideoPlayerState extends State<AsanaVideoPlayer> {
  late YoutubePlayerController _controller;

  @override
  void initState() {
    super.initState();
    _initializePlayer();
  }

  void _initializePlayer() {
    _controller = YoutubePlayerController(
      initialVideoId: widget.videoId,
      flags: const YoutubePlayerFlags(
        autoPlay: true,
        mute: false,
        controlsVisibleAtStart: true,
      ),
    );
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return YoutubePlayerBuilder(
      player: YoutubePlayer(
        controller: _controller,
        showVideoProgressIndicator: true,
        progressIndicatorColor: Colors.green,
        progressColors: const ProgressBarColors(
          playedColor: Colors.green,
          handleColor: Colors.greenAccent,
        ),
      ),
      builder: (context, player) {
        return Scaffold(
          appBar: AppBar(
            title: Text(widget.asanaName),
            backgroundColor: Theme.of(context).primaryColor,
          ),
          body: Column(
            children: [
              // YouTube Player
              player,
              // Instructions
              Container(
                padding: const EdgeInsets.all(16),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const Text(
                      'Instructions:',
                      style: TextStyle(
                        fontSize: 18,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    const SizedBox(height: 8),
                    Text(
                      'Follow along with the video demonstration. Practice at your own pace and remember to breathe deeply throughout the pose.',
                      style: TextStyle(
                        fontSize: 15,
                        color: Colors.grey.shade800,
                      ),
                    ),
                    const SizedBox(height: 16),
                    ElevatedButton.icon(
                      icon: const Icon(Icons.replay),
                      label: const Text('Practice Again'),
                      onPressed: () {
                        _controller.seekTo(const Duration(seconds: 0));
                        _controller.play();
                      },
                      style: ElevatedButton.styleFrom(
                        backgroundColor: Colors.green,
                        minimumSize: const Size(double.infinity, 50),
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
        );
      },
    );
  }
}

class YogaAsana {
  final String name;
  final String description;
  final List<String> benefitsPoints;
  final String imageUrl;
  final String videoId; // Changed from videoUrl to videoId

  YogaAsana({
    required this.name,
    required this.description,
    required this.benefitsPoints,
    required this.imageUrl,
    required this.videoId,
  });
}