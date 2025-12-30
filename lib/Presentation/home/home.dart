import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import '../../Core/Constansts/app_images.dart';

class Home extends StatefulWidget {
  const Home({super.key});

  @override
  State<Home> createState() => _HomeState();
}

class _HomeState extends State<Home> {
  //=================== subject ============
  List<String> subject = ['Annual + 3-day free trial', 'Monthly'];
  List<String> title = [
    'Cancel up to 24 hours before trial ends.',
    'Recurring billing. Cancel any time.',
  ];
  List<String> paper = ['₹2,999.00 / year', '₹699.00 / month'];
  //=============================2nd ListView==================
  List<String> title2 = [
    'Today: get instant access',
    '17 October 2025: trial reminder',
    "20 October 2025: trial ends",
  ];
  List<String> subtitle2 = [
    'Get Studylet Plus free for 3 days with the annual\n subscription',
    'We’ll send you an email. Cancel anytime.',
    "Trial ends. You billed for one year unless you\n cancel before this date.",
  ];
  List<IconData> icons = [
    Icons.lock_outlined,
    Icons.notifications_none_outlined,
    Icons.attach_money,
  ]; //====================selected button ================
  int selectedButton = 0;
  int imageButton = 0;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        centerTitle: true,
        surfaceTintColor: Colors.white,
        leading: IconButton(
          onPressed: () {},
          icon: Icon(Icons.arrow_back_ios_new),
        ),
        title: Text(
          "Choose your plan",
          style: TextStyle(
            color: Color(0xff303545),
            fontSize: 16.sp,
            fontWeight: FontWeight.w600,
          ),
        ),
      ),
      body: Padding(
        padding: EdgeInsets.symmetric(horizontal: 20.w, vertical: 12),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            ListView.builder(
              itemCount: subject.length,
              shrinkWrap: true,
              physics: NeverScrollableScrollPhysics(),
              itemBuilder: (context, index) {
                final bool isSelected = selectedButton == index;
                return Padding(
                  padding: EdgeInsets.symmetric(vertical: 6.w),
                  child: GestureDetector(
                    onTap: () {
                      setState(() {
                        selectedButton = index;
                      });
                    },
                    child: Container(
                      height: 126.h,
                      width: double.maxFinite,
                      decoration: BoxDecoration(
                        color: Color(0xffFFFFFF),
                        borderRadius: BorderRadius.circular(12.r),
                        border: Border(
                          bottom: BorderSide(
                            color: isSelected
                                ? Color(0xffA3A3EB)
                                : Colors.transparent,
                            width: 4,
                          ),
                        ),
                        boxShadow: [
                          BoxShadow(
                            offset: Offset(0, 4),
                            blurRadius: 24,
                            spreadRadius: 0,
                            color: Color(0x14000000),
                          ),
                        ],
                      ),
                      child: Stack(
                        children: [
                          Row(
                            mainAxisAlignment: MainAxisAlignment.end,
                            children: [
                              if (isSelected)
                                Padding(
                                  padding: EdgeInsets.symmetric(
                                    horizontal: 16.w,
                                    vertical: 12,
                                  ),
                                  child: Container(
                                    height: 26.h,
                                    width: 26.w,
                                    decoration: BoxDecoration(
                                      shape: BoxShape.circle,
                                      color: Color(0xff43D890),
                                      image: DecorationImage(
                                        image: AssetImage(AppImages.image1),
                                      ),
                                    ),
                                  ),
                                ),
                            ],
                          ),
                          Padding(
                            padding: EdgeInsets.symmetric(
                              horizontal: 16.w,
                              vertical: 26.w,
                            ),
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Text(
                                  subject[index],
                                  style: TextStyle(
                                    color: Color(0xff303545),
                                    fontSize: 14.sp,
                                    fontWeight: FontWeight.w700,
                                  ),
                                ),
                                SizedBox(height: 6.h),
                                Text(
                                  paper[index],
                                  style: TextStyle(
                                    color: Color(0xff303545),
                                    fontSize: 12.sp,
                                    fontWeight: FontWeight.w900,
                                  ),
                                ),
                                SizedBox(height: 6.h),
                                Text(
                                  title[index],
                                  style: TextStyle(
                                    color: Color(0xff646F79),
                                    fontSize: 12.sp,
                                    fontWeight: FontWeight.w400,
                                  ),
                                ),
                              ],
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),
                );
              },
            ),
            //SizedBox(height: 16.h),
            Text(
              "How an annual subscription with free trial works",
              style: TextStyle(
                color: Color(0xff1D1F2C),
                fontSize: 14.sp,
                fontWeight: FontWeight.w700,
              ),
            ),
            SizedBox(height: 11.h),
            ListView.builder(
              itemCount: icons.length,
              shrinkWrap: true,
              physics: NeverScrollableScrollPhysics(),
              itemBuilder: (context, index) {
                final bool SelectedButton = imageButton == index;
                return GestureDetector(
                  onTap: () {
                    setState(() {
                      imageButton = index;
                    });
                  },
                  child: Container(
                    height: 68.h,
                    width: double.maxFinite,
                    child: Padding(
                      padding:EdgeInsets.symmetric(
                        vertical:5.w
                      ),
                      child: Row(
                        mainAxisAlignment:MainAxisAlignment.start,
                        children: [
                          Column(
                            //crossAxisAlignment: CrossAxisAlignment.start,
                            mainAxisAlignment: MainAxisAlignment.start,
                            children: [
                              Container(
                                height:40.h,
                                width:40.h,
                                decoration: BoxDecoration(
                                  shape: BoxShape.circle,
                                  color: SelectedButton
                                      ? Color(0xffFFF8E1)
                                      : Color(0xffEAEBEE),
                                  border: Border.all(
                                    color: SelectedButton
                                        ? Color(0xffFFCD1F)
                                        : Colors.transparent,
                                  ),
                                ),
                                child: Icon(
                                  icons[index],
                                  size: 20.sp,
                                  color: SelectedButton
                                      ? Color(0xff141B34)
                                      : Color(0xff9094A7),
                                ),
                              ),
                              SizedBox(height:2.h),
                              Container(
                                height:14.h,
                                width: 2.w,
                                color: Color(0xffD8DCEE),
                              ),
                            ],
                          ),
                          SizedBox(width:8.h),
                          Column(
                            crossAxisAlignment:CrossAxisAlignment.start,
                            children: [
                              Text(
                                title2[index],
                                style: TextStyle(
                                  color: Color(0xff1D1F2C),
                                  fontSize: 14.sp,
                                  fontWeight: FontWeight.w500,
                                ),
                              ),
                              Text(
                                subtitle2[index],
                                style: TextStyle(
                                  color: Color(0xff4A4C56),
                                  fontSize: 12.sp,
                                  fontWeight: FontWeight.w400,
                                ),
                              ),
                            ],
                          ),
                        ],
                      ),
                    ),
                  ),
                );
              },
            ),
            SizedBox(height: 12.h),
            Align(
              alignment: Alignment.center,
              child: Text(
                "Terms and Conditions",
                style: TextStyle(
                  color: Color(0xff1D1F2C),
                  fontSize: 14.sp,
                  fontWeight: FontWeight.w400,
                ),
              ),
            ),
            SizedBox(height: 12.h),
            Container(
              alignment: Alignment.center,
              height: 48.h,
              width: double.maxFinite,
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(20),
                color: Color(0xffFDCB1F),
              ),
              child: Text(
                "Try free and subscribe",
                style: TextStyle(
                  color: Color(0xff000000),
                  fontSize: 16.sp,
                  fontWeight: FontWeight.w500,
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
