import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:video_player/video_player.dart';
import 'package:chewie/chewie.dart';
import '../../core/services/api_service.dart';
import '../../models/video_model.dart';

class SubjectsController extends GetxController {
  final ApiService _apiService = ApiService();
  
  final isLoading = true.obs;
  final errorMessage = ''.obs;
  final isVideoLoading = false.obs;
  
  final videos = <VideoModel>[].obs;
  final currentVideo = Rxn<VideoModel>();
  final sectionTitle = 'Meditation Journey'.obs;
  
  VideoPlayerController? _videoPlayerController;
  ChewieController? _chewieController;
  final Map<String, bool> _completedVideos = {}; // Track completed videos to avoid duplicate triggers
  
  ChewieController? get chewieController => _chewieController;

  @override
  void onInit() {
    super.onInit();
    loadVideos();
  }

  @override
  void onClose() {
    _videoPlayerController?.removeListener(_videoPlayerListener);
    _chewieController?.dispose();
    _videoPlayerController?.dispose();
    super.onClose();
  }

  void _videoPlayerListener() {
    if (_videoPlayerController != null &&
        _videoPlayerController!.value.isInitialized) {
      final position = _videoPlayerController!.value.position;
      final duration = _videoPlayerController!.value.duration;
      
      // Check if video has reached the end (within 2 seconds of duration)
      // This handles cases where the video might be slightly before the end
      if (duration.inMilliseconds > 0) {
        final progress = position.inMilliseconds / duration.inMilliseconds;
        
        // Mark as completed if video is at least 90% watched or at the end
        if (progress >= 0.9 || 
            (position.inMilliseconds >= duration.inMilliseconds - 2000 && 
             !_videoPlayerController!.value.isPlaying)) {
          _markVideoAsCompleted();
        }
      }
    }
  }

  void _markVideoAsCompleted() {
    final current = currentVideo.value;
    if (current == null) return;

    // Prevent duplicate completion triggers
    if (_completedVideos[current.id] == true) {
      return;
    }

    // Find the index of current video
    final currentIndex = videos.indexWhere((v) => v.id == current.id);
    if (currentIndex == -1) return;

    // Mark as completed in tracking map
    _completedVideos[current.id] = true;

    // Mark current video as completed
    final updatedVideos = List<VideoModel>.from(videos);
    final currentVideoData = updatedVideos[currentIndex];
    
    // Create updated video model
    final updatedVideo = VideoModel(
      id: currentVideoData.id,
      title: currentVideoData.title,
      description: currentVideoData.description,
      videoUrl: currentVideoData.videoUrl,
      thumbnailUrl: currentVideoData.thumbnailUrl,
      isCompleted: true,
      isLocked: false,
      duration: currentVideoData.duration,
      status: 'completed',
      icon: 'checkmark',
      hasPlayButton: currentVideoData.hasPlayButton,
    );
    
    updatedVideos[currentIndex] = updatedVideo;
    
    // Unlock next video if exists
    if (currentIndex + 1 < updatedVideos.length) {
      final nextVideoData = updatedVideos[currentIndex + 1];
      if (nextVideoData.isLocked) {
        final unlockedNextVideo = VideoModel(
          id: nextVideoData.id,
          title: nextVideoData.title,
          description: nextVideoData.description,
          videoUrl: nextVideoData.videoUrl,
          thumbnailUrl: nextVideoData.thumbnailUrl,
          isCompleted: false,
          isLocked: false,
          duration: nextVideoData.duration,
          status: 'unlocked',
          icon: 'play',
          hasPlayButton: nextVideoData.hasPlayButton,
        );
        updatedVideos[currentIndex + 1] = unlockedNextVideo;
        
        print('=== Video Unlocked ===');
        print('Unlocked video: ${unlockedNextVideo.title}');
        print('======================');
      }
    }
    
    videos.value = updatedVideos;
    
    // Update current video if it's the one that was completed
    if (currentVideo.value?.id == current.id) {
      currentVideo.value = updatedVideo;
    }
    
    print('=== Video Completed ===');
    print('Completed video: ${updatedVideo.title}');
    print('=======================');
  }

  Future<void> loadVideos() async {
    try {
      isLoading.value = true;
      errorMessage.value = '';

      // API call
      final response = await _apiService.get('video_details.php');
      
      // Debug: Print full API response
      print('=== API Response ===');
      print(response.toString());
      print('==================');
      
      if (response.containsKey('videos') && response['videos'] is Map) {
        final videosData = response['videos'] as Map<String, dynamic>;
        
        // Get section title
        if (videosData.containsKey('title')) {
          sectionTitle.value = videosData['title'] ?? 'Meditation Journey';
        }
        
        if (videosData.containsKey('videos') && videosData['videos'] is List) {
          final videosList = videosData['videos'] as List;
          
          // Debug: Print videos list
          print('=== Videos List ===');
          print('Total videos: ${videosList.length}');
          for (var i = 0; i < videosList.length; i++) {
            print('Video $i: ${videosList[i]}');
          }
          print('==================');
          
          videos.value = videosList
              .map((videoJson) => VideoModel.fromJson(videoJson as Map<String, dynamic>))
              .toList();

          // Debug: Print parsed video models
          print('=== Parsed Videos ===');
          for (var video in videos) {
            print('Video ID: ${video.id}');
            print('Title: ${video.title}');
            print('Video URL: ${video.videoUrl}');
            print('Status: ${video.status}');
            print('Is Locked: ${video.isLocked}');
            print('Is Completed: ${video.isCompleted}');
            print('---');
          }
          print('====================');

          if (videos.isNotEmpty) {
            final firstUnlocked = videos.firstWhere(
              (v) => !v.isLocked,
              orElse: () => videos.first,
            );
            currentVideo.value = firstUnlocked;
            
            // Debug: Print selected video
            print('=== Selected Video ===');
            print('Video URL: ${firstUnlocked.videoUrl}');
            print('Is Locked: ${firstUnlocked.isLocked}');
            print('=====================');
            
            if (!firstUnlocked.isLocked) {
              initializeVideoPlayer(firstUnlocked.videoUrl);
            }
          }
        } else {
          throw Exception('Invalid API response: videos array not found');
        }
      } else {
        throw Exception('Invalid API response: videos key not found');
      }

      isLoading.value = false;
    } catch (e) {
      isLoading.value = false;
      errorMessage.value = e.toString();
      print('=== Error ===');
      print(e.toString());
      print('=============');
    }
  }

  void selectVideo(VideoModel video) {
    if (!video.isLocked) {
      currentVideo.value = video;
      
      // Initialize new video player
      initializeVideoPlayer(video.videoUrl);
    }
  }

  Future<void> initializeVideoPlayer(String videoUrl) async {
    try {
      isVideoLoading.value = true;
      errorMessage.value = '';
      
      // Remove listener from previous controller
      _videoPlayerController?.removeListener(_videoPlayerListener);
      
      // Dispose previous controllers
      _chewieController?.dispose();
      await _videoPlayerController?.dispose();
      
      if (videoUrl.isEmpty) {
        errorMessage.value = 'Video URL is empty';
        isVideoLoading.value = false;
        print('=== Video Player Error ===');
        print('Video URL is empty');
        print('==========================');
        return;
      }

      // Debug: Print video URL being used
      print('=== Initializing Video Player ===');
      print('Video URL: $videoUrl');
      print('=================================');

      _videoPlayerController = VideoPlayerController.networkUrl(
        Uri.parse(videoUrl),
      );

      print('VideoPlayerController created, initializing...');
      
      // Add timeout for initialization
      await _videoPlayerController!.initialize().timeout(
        const Duration(seconds: 30),
        onTimeout: () {
          throw Exception('Video initialization timeout. Please check your internet connection.');
        },
      );
      
      print('VideoPlayerController initialized successfully');

      // Add listener to detect video completion
      _videoPlayerController!.addListener(_videoPlayerListener);

      _chewieController = ChewieController(
        videoPlayerController: _videoPlayerController!,
        autoPlay: true,
        looping: false,
        allowFullScreen: true,
        allowMuting: true,
        showControls: true,
        materialProgressColors: ChewieProgressColors(
          playedColor: const Color(0xFF00ABBC),
          handleColor: const Color(0xFF00ABBC),
          backgroundColor: const Color(0xFF9E9E9E).withOpacity(0.3),
          bufferedColor: const Color(0xFF00ABBC).withOpacity(0.3),
        ),
        errorBuilder: (context, errorMessage) {
          return Center(
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                const Icon(
                  Icons.error_outline,
                  color: Colors.white,
                  size: 40,
                ),
                const SizedBox(height: 8),
                Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 16),
                  child: Text(
                    errorMessage,
                    style: const TextStyle(color: Colors.white, fontSize: 12),
                    textAlign: TextAlign.center,
                    maxLines: 2,
                    overflow: TextOverflow.ellipsis,
                  ),
                ),
              ],
            ),
          );
        },
      );
      
      print('ChewieController created successfully');
      errorMessage.value = '';
      isVideoLoading.value = false;
      update();
    } catch (e, stackTrace) {
      isVideoLoading.value = false;
      errorMessage.value = 'Error loading video: $e';
      print('=== Video Player Error ===');
      print('Error: $e');
      print('Stack Trace: $stackTrace');
      print('==========================');
      update();
    }
  }
}

