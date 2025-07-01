import 'package:carousel_slider/carousel_slider.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:gymify/core/constants/apis_urls.dart';
import 'package:gymify/core/constants/app_colors.dart';
import 'package:gymify/modules/home/domain/entities/ads_entity.dart';

class AdsComponent extends StatefulWidget {
  final List<AdsEntity> ads;
  const AdsComponent({super.key, required this.ads});

  @override
  State<AdsComponent> createState() => _AdsComponentState();
}

class _AdsComponentState extends State<AdsComponent> {
  int currentIndex = 0;
  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(borderRadius: BorderRadius.circular(20.r)),
      child: Column(
        children: [
          Padding(
            padding: const EdgeInsets.all(8.0),
            child: CarouselSlider.builder(
              itemBuilder:
                  (context, index, realIndex) => ClipRRect(
                    borderRadius: BorderRadius.circular(20.r),
                    child: Image.network(
                      ApisUrls().baseImagesUrl(widget.ads[index].image),
                      fit: BoxFit.none,
                      width: 441.w,
                    ),
                  ),
              itemCount: widget.ads.length,
              options: CarouselOptions(
                autoPlay: true,
                viewportFraction: 1.0,
                enlargeCenterPage: false,
                height: 200.h,
                onPageChanged: (index, reason) {
                  setState(() {
                    currentIndex = index;
                  });
                },
              ),
            ),
          ),
          Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: List.generate(widget.ads.length, (index) {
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
      ),
    );
  }
}
