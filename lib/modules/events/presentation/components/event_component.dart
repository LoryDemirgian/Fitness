import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:gymify/core/constants/apis_urls.dart';
import 'package:gymify/core/constants/app_colors.dart';
import 'package:gymify/core/core_component/app_button.dart';
import 'package:gymify/generated/locale_keys.g.dart';
import 'package:gymify/modules/events/domain/entities/events_entity.dart';
import 'package:gymify/modules/home/presentation/components/post_component.dart';
import 'package:gymify/modules/home/presentation/components/video_component.dart';

class EventComponent extends StatefulWidget {
  final EventsEntity event;
  final void Function() onTap;
  const EventComponent({super.key, required this.onTap, required this.event});

  @override
  State<EventComponent> createState() => _EventComponentState();
}

class _EventComponentState extends State<EventComponent> {
  int currentIndex = 0;
  @override
  void initState() {
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: 246.h,
      width: 392.w,
      child: PageView.builder(
        scrollDirection: Axis.horizontal,

        itemCount: widget.event.media.length,

        itemBuilder: (context, index) {
          final type = MediaType.type(widget.event.media[index].type);
          final path = widget.event.media[index].file.replaceFirst(
            'http://192.168.1.106:8000/storage/public/',
            '',
          );

          return Padding(
            padding: const EdgeInsets.all(8.0),
            child: ClipRRect(
              borderRadius: BorderRadius.circular(10),
              child: GridTile(
                footer: Container(
                  color: Colors.transparent,
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Padding(
                        padding: const EdgeInsets.all(8.0),
                        child: Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            Text(
                              widget.event.title,
                              style: Theme.of(context).textTheme.bodyLarge!
                                  .copyWith(color: AppColors.white),
                            ),

                            AppButton(
                              width: 96,
                              height: 39,
                              label: LocaleKeys.join.tr(),
                              onTap: widget.onTap,
                            ),
                          ],
                        ),
                      ),
                      Text(
                        widget.event.description,
                        style: Theme.of(context).textTheme.bodyMedium!.copyWith(
                          color: AppColors.white,
                        ),
                      ),
                      SizedBox(height: 20.h),
                    ],
                  ),
                ),
                child:
                    type == MediaType.image
                        ? Image.network(
                          ApisUrls().baseImagesUrl(path),
                          height: 246.h,
                          width: 392.w,
                          fit: BoxFit.cover,
                        )
                        : VideoComponent(url: ApisUrls().baseImagesUrl(path)),
              ),
            ),
          );
        },
      ),
    );
  }
}
