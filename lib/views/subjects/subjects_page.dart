import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:chewie/chewie.dart';
import '../../controllers/subjects/subjects_controller.dart';
import '../../core/theme/app_theme.dart';
import '../../models/video_model.dart';

class SubjectsPage extends StatelessWidget {
  SubjectsPage({super.key});

  final SubjectsController controller = Get.put(SubjectsController());

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppTheme.lightGrey,
      appBar: AppBar(
        leading: IconButton(
          icon: const Icon(Icons.arrow_back),
          onPressed: () => Get.back(),
        ),
        title: const Text('Subjects/Videos Page'),
      ),
      body: Obx(() {
        if (controller.isLoading.value) {
          return const Center(
            child: CircularProgressIndicator(color: AppTheme.primaryColor),
          );
        }

        if (controller.errorMessage.value.isNotEmpty) {
          return Center(
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Text('Error: ${controller.errorMessage.value}'),
                ElevatedButton(
                  onPressed: () => controller.loadVideos(),
                  child: const Text('Retry'),
                ),
              ],
            ),
          );
        }

        if (controller.videos.isEmpty) {
          return const Center(child: Text('No videos available'));
        }

        return SingleChildScrollView(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // Video Player Section
              _buildVideoPlayerSection(),
              const SizedBox(height: 16),
              // Current Video Details
              _buildCurrentVideoDetails(),
              const SizedBox(height: 24),
              // Video List Section
              _buildVideoListSection(),
            ],
          ),
        );
      }),
    );
  }

  Widget _buildVideoPlayerSection() {
    return Obx(() {
      final video = controller.currentVideo.value;
      if (video == null) return const SizedBox();

      final chewieController = controller.chewieController;
      final isVideoLoading = controller.isVideoLoading.value;
      final errorMessage = controller.errorMessage.value;

      return Container(
        width: double.infinity,
        height: 250,
        margin: const EdgeInsets.all(16),
        decoration: BoxDecoration(
          color: AppTheme.black,
          borderRadius: BorderRadius.circular(16),
        ),
        child: ClipRRect(
          borderRadius: BorderRadius.circular(16),
          child: chewieController != null && !isVideoLoading
              ? Chewie(controller: chewieController)
              : Container(
                  color: AppTheme.black,
                  child: Center(
                    child: errorMessage.isNotEmpty
                        ? Column(
                            mainAxisAlignment: MainAxisAlignment.center,
                            children: [
                              const Icon(
                                Icons.error_outline,
                                color: AppTheme.white,
                                size: 40,
                              ),
                              const SizedBox(height: 8),
                              Padding(
                                padding: const EdgeInsets.symmetric(
                                  horizontal: 16,
                                ),
                                child: Text(
                                  errorMessage,
                                  style: const TextStyle(
                                    color: AppTheme.white,
                                    fontSize: 12,
                                  ),
                                  textAlign: TextAlign.center,
                                  maxLines: 3,
                                  overflow: TextOverflow.ellipsis,
                                ),
                              ),
                              const SizedBox(height: 16),
                              ElevatedButton(
                                onPressed: () {
                                  if (!video.isLocked) {
                                    controller.initializeVideoPlayer(
                                      video.videoUrl,
                                    );
                                  }
                                },
                                style: ElevatedButton.styleFrom(
                                  backgroundColor: AppTheme.primaryColor,
                                ),
                                child: const Text(
                                  'Retry',
                                  style: TextStyle(color: AppTheme.white),
                                ),
                              ),
                            ],
                          )
                        : Column(
                            mainAxisAlignment: MainAxisAlignment.center,
                            children: [
                              const CircularProgressIndicator(
                                color: AppTheme.white,
                              ),
                              const SizedBox(height: 16),
                              Text(
                                'Loading video...',
                                style: TextStyle(
                                  color: AppTheme.white.withOpacity(0.7),
                                  fontSize: 12,
                                ),
                              ),
                            ],
                          ),
                  ),
                ),
        ),
      );
    });
  }

  Widget _buildCurrentVideoDetails() {
    return Obx(() {
      final video = controller.currentVideo.value;
      if (video == null) return const SizedBox();

      return Container(
        margin: const EdgeInsets.symmetric(horizontal: 16),
        padding: const EdgeInsets.all(16),
        decoration: BoxDecoration(
          color: AppTheme.white,
          borderRadius: BorderRadius.circular(16),
        ),
        child: Row(
          children: [
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    video.title,
                    style: const TextStyle(
                      fontSize: 18,
                      fontWeight: FontWeight.bold,
                      color: AppTheme.black,
                    ),
                  ),
                  const SizedBox(height: 4),
                  Text(
                    video.description,
                    style: TextStyle(fontSize: 14, color: AppTheme.grey),
                  ),
                ],
              ),
            ),
            IconButton(
              icon: const Icon(Icons.download, color: AppTheme.primaryColor),
              onPressed: () {},
            ),
          ],
        ),
      );
    });
  }

  Widget _buildVideoListSection() {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 16),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Obx(
            () => Text(
              controller.sectionTitle.value,
              style: const TextStyle(
                fontSize: 20,
                fontWeight: FontWeight.bold,
                color: AppTheme.black,
              ),
            ),
          ),
          const SizedBox(height: 16),
          Obx(
            () => ListView.builder(
              shrinkWrap: true,
              physics: const NeverScrollableScrollPhysics(),
              itemCount: controller.videos.length,
              itemBuilder: (context, index) {
                final video = controller.videos[index];
                return _buildVideoListItem(video, index);
              },
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildVideoListItem(VideoModel video, int index) {
    return Obx(() {
      final isCurrentVideo = controller.currentVideo.value?.id == video.id;

      return GestureDetector(
        onTap: video.isLocked
            ? null
            : () {
                controller.selectVideo(video);
              },
        child: Opacity(
          opacity: video.isLocked ? 0.8 : 1.0,
          child: Container(
            margin: const EdgeInsets.only(bottom: 16),
            padding: const EdgeInsets.all(16),
            decoration: BoxDecoration(
              color: AppTheme.white,
              borderRadius: BorderRadius.circular(16),
              border: isCurrentVideo
                  ? Border.all(color: AppTheme.primaryColor, width: 2)
                  : video.isLocked
                  ? Border.all(color: AppTheme.grey.withOpacity(0.3), width: 1)
                  : null,
              boxShadow: [
                BoxShadow(
                  color: AppTheme.black.withOpacity(0.05),
                  blurRadius: 4,
                  offset: const Offset(0, 2),
                ),
              ],
            ),
            child: Row(
              children: [
                // Status Icon
                Container(
                  width: 48,
                  height: 48,
                  decoration: BoxDecoration(
                    color: video.isCompleted
                        ? AppTheme.primaryColor
                        : video.isLocked
                        ? AppTheme.lightGrey
                        : AppTheme.primaryColor.withOpacity(0.1),
                    shape: BoxShape.circle,
                  ),
                  child: Icon(
                    video.isCompleted
                        ? Icons.check_circle
                        : video.isLocked
                        ? Icons.lock
                        : Icons.play_arrow,
                    color: video.isCompleted || !video.isLocked
                        ? AppTheme.white
                        : AppTheme.grey,
                    size: 24,
                  ),
                ),
                const SizedBox(width: 16),
                // Video Info
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Row(
                        children: [
                          Expanded(
                            child: Text(
                              video.title,
                              style: TextStyle(
                                fontSize: 16,
                                fontWeight: FontWeight.bold,
                                color: video.isLocked
                                    ? AppTheme.grey
                                    : AppTheme.black,
                              ),
                            ),
                          ),
                          if (video.isLocked)
                            Container(
                              padding: const EdgeInsets.symmetric(
                                horizontal: 8,
                                vertical: 4,
                              ),
                              decoration: BoxDecoration(
                                color: AppTheme.lightGrey,
                                borderRadius: BorderRadius.circular(12),
                              ),
                              child: Text(
                                'Locked',
                                style: TextStyle(
                                  fontSize: 10,
                                  fontWeight: FontWeight.w600,
                                  color: AppTheme.grey,
                                ),
                              ),
                            ),
                        ],
                      ),
                      const SizedBox(height: 4),
                      Text(
                        video.description,
                        style: TextStyle(
                          fontSize: 14,
                          color: video.isLocked
                              ? AppTheme.grey.withOpacity(0.7)
                              : AppTheme.grey,
                        ),
                      ),
                    ],
                  ),
                ),
                // Play Button or Lock Icon
                if (video.isLocked)
                  Container(
                    padding: const EdgeInsets.all(8),
                    decoration: BoxDecoration(
                      color: AppTheme.lightGrey,
                      shape: BoxShape.circle,
                    ),
                    child: Icon(
                      Icons.lock_outline,
                      color: AppTheme.grey,
                      size: 24,
                    ),
                  )
                else
                  Container(
                    padding: const EdgeInsets.all(8),
                    decoration: BoxDecoration(
                      color: AppTheme.primaryColor.withOpacity(0.1),
                      shape: BoxShape.circle,
                    ),
                    child: const Icon(
                      Icons.play_circle_outline,
                      color: AppTheme.primaryColor,
                      size: 24,
                    ),
                  ),
              ],
            ),
          ),
        ),
      );
    });
  }
}
