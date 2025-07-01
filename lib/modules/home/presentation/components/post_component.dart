import 'package:flutter/widgets.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:gymify/core/constants/app_colors.dart';
import 'package:gymify/modules/home/domain/entities/post_entity.dart';
import 'package:gymify/modules/home/presentation/components/video_component.dart';

class PostComponent extends StatefulWidget {
  final PostEntity postEntity;
  const PostComponent({super.key, required this.postEntity});

  @override
  State<PostComponent> createState() => _PostComponentState();
}

class _PostComponentState extends State<PostComponent> {
  int currentIndex = 0;

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        SizedBox(
          height: 304,
          child: PageView.builder(
            scrollDirection: Axis.horizontal,

            itemCount: widget.postEntity.media.length,

            itemBuilder: (context, index) {
              final type = MediaType.type(widget.postEntity.media[index].type);
              final media = widget.postEntity.media[index];
              return Container(
                child:
                    type == MediaType.image
                        ? Image.network(media.url, height: 304.h)
                        : VideoComponent(url: media.url),
              );
            },
          ),
        ),
        Row(children: [
          
        ]),
        Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: List.generate(widget.postEntity.media.length, (index) {
            return AnimatedContainer(
              duration: Duration(milliseconds: 300),
              margin: EdgeInsets.symmetric(horizontal: 5),
              height: currentIndex == index ? 11.h : 10.h,
              width: currentIndex == index ? 11.h : 10.h,
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                color:
                    currentIndex == index
                        ? AppColors.primary
                        : AppColors.whiteForConsumedBalanceColor,
              ),
            );
          }),
        ),
      ],
    );
  }
}

enum MediaType {
  video,
  image;

  static MediaType type(String type) {
    switch (type) {
      case "image":
        return MediaType.image;
      case "video":
        return MediaType.video;
      default:
        return MediaType.image;
    }
  }
}
