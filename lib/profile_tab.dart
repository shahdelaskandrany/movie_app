import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:movies/core/app_assets.dart';
import 'package:movies/core/cache/history_helper.dart';
import 'package:movies/core/routes/page_route_name.dart';
import 'package:movies/widgets/history_list.dart';
import 'package:movies/widgets/watch_list.dart';
import 'package:movies/widgets/movie_service.dart'; // <<< ضروري

class ProfileTab extends StatefulWidget {
  const ProfileTab({super.key});

  @override
  State<ProfileTab> createState() => _ProfileTabState();
}

class _ProfileTabState extends State<ProfileTab> {
  String userName = "John Safwat";
  int watchListCount = 0; // متغير ديناميك
  int selectedAvatarIndex = 1;
  int selectedTab = 0;

  final List<String> avatars = const [
    AppAssets.image1,
    AppAssets.image2,
    AppAssets.image3,
    AppAssets.image4,
    AppAssets.image5,
    AppAssets.image6,
    AppAssets.image7,
    AppAssets.image8,
    AppAssets.image9,
  ];

  List<Map<String, String>> historyList = [];

  @override
  void initState() {
    super.initState();
    loadHistory();
    loadWatchListCount(); // هنا
  }

  void loadHistory() async {
    final data = await HistoryHelper.getHistory();
    setState(() {
      historyList = data;
    });
  }

  Future<void> loadWatchListCount() async {
    try {
      final watchList = await MovieService.getFavoriteList();
      setState(() {
        watchListCount = watchList.length;
      });
    } catch (e) {
      setState(() {
        watchListCount = 0;
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return SafeArea(
      child: Scaffold(
        backgroundColor: const Color(0xFF121312),
        body: Padding(
          padding: EdgeInsets.all(16.r),
          child: Column(
            children: [
              SizedBox(height: 20.h),
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Column(
                    children: [
                      GestureDetector(
                        onTap: () {},
                        child: CircleAvatar(
                          radius: 40.r,
                          backgroundImage: AssetImage(
                            avatars[selectedAvatarIndex],
                          ),
                        ),
                      ),
                      SizedBox(height: 12.h),
                      Text(
                        userName,
                        style: theme.textTheme.headlineSmall!.copyWith(
                          color: Colors.white,
                          fontWeight: FontWeight.w700,
                        ),
                      ),
                    ],
                  ),
                  SizedBox(height: 10.h),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Column(
                        children: [
                          Text(
                            "$watchListCount",
                            style: const TextStyle(
                              color: Colors.white,
                              fontSize: 24,
                            ),
                          ),
                          const Text(
                            "Watch List",
                            style: TextStyle(
                                color: Colors.white,
                                fontSize: 20,
                                fontWeight: FontWeight.w700),
                          ),
                        ],
                      ),
                      SizedBox(width: 40.w),
                      Column(
                        children: [
                          Text(
                            "${historyList.length}",
                            style: const TextStyle(
                              color: Colors.white,
                              fontSize: 24,
                            ),
                          ),
                          const Text(
                            "History",
                            style: TextStyle(
                                color: Colors.white,
                                fontSize: 20,
                                fontWeight: FontWeight.w700),
                          ),
                        ],
                      ),
                    ],
                  ),
                ],
              ),
              SizedBox(height: 20.h),
              Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Expanded(
                    child: ElevatedButton(
                      style: ElevatedButton.styleFrom(
                        backgroundColor: Color(0XFFF8BD00),
                      ),
                      child: Text(
                        "Edit Profile",
                        style: TextStyle(color: Colors.black),
                      ),
                      onPressed: () async {
                        final result = await Navigator.pushNamed(
                          context,
                          PageRouteName.uptadeProfileView,
                        );
                        if (result != null && result is Map) {
                          setState(() {
                            userName = result['name'] ?? userName;
                            selectedAvatarIndex = result['avatarIndex'] ?? selectedAvatarIndex;
                          });
                        }
                      },
                    ),
                  ),
                  SizedBox(width: 12.w),
                  Expanded(
                    child: ElevatedButton(
                      style: ElevatedButton.styleFrom(
                        backgroundColor: Color(0XFFE82626),
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(20),
                        ),
                      ),
                      onPressed: () {
                        Navigator.pushNamedAndRemoveUntil(
                          context,
                          PageRouteName.loginView,
                              (route) => false,
                        );
                      },
                      child: Row(
                        mainAxisAlignment: MainAxisAlignment.center,
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          Text(
                            "Exit",
                            style: TextStyle(color: Colors.white, fontSize: 18),
                          ),
                          SizedBox(width: 12),
                          Icon(
                            Icons.exit_to_app,
                            color: Colors.white,
                            size: 25,
                          ),
                        ],
                      ),
                    ),
                  ),
                ],
              ),
              SizedBox(height: 20.h),
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceAround,
                children: [
                  GestureDetector(
                    onTap: () async {
                      // لما ترجع من الواتش ليست اعمل refresh للعدد
                      await Navigator.push(
                        context,
                        MaterialPageRoute(builder: (_) => const WatchListScreen()),
                      );
                      await loadWatchListCount();
                    },
                    child: Column(
                      children: [
                        Icon(Icons.list, color: Color(0XFFF6BD00), size: 30),
                        Text(
                          "Watch List",
                          style: TextStyle(
                              color: Colors.white,
                              fontWeight: selectedTab == 0
                                  ? FontWeight.bold
                                  : FontWeight.normal),
                        ),
                        SizedBox(height: 4),
                        Container(
                          height: 4,
                          width: 70,
                          color: selectedTab == 0
                              ? Color(0XFFF6BD00)
                              : Colors.transparent,
                        ),
                      ],
                    ),
                  ),
                  GestureDetector(
                    onTap: () async {
                      await Navigator.push(
                        context,
                        MaterialPageRoute(builder: (_) => const HistoryListScreen()),
                      );
                      setState(() {
                        loadHistory();
                      });
                    },
                    child: Column(
                      children: [
                        Icon(Icons.folder, color: Color(0XFFF6BD00), size: 30),
                        Text(
                          "History",
                          style: TextStyle(
                              color: Colors.white,
                              fontWeight: selectedTab == 1
                                  ? FontWeight.bold
                                  : FontWeight.normal),
                        ),
                        SizedBox(height: 4),
                        Container(
                          height: 4,
                          width: 70,
                          color: selectedTab == 1
                              ? Color(0XFFF6BD00)
                              : Colors.transparent,
                        ),
                      ],
                    ),
                  ),
                ],
              ),
              SizedBox(height: 50.h),
              // تحت هنا خلي دي بس للعرض الافتراضي مش الهيستوري
              Expanded(
                child: Center(child: Image.asset(AppAssets.popCornImg)),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
