import 'package:flutter/material.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import 'package:tiktok_clone/constants/breakpoints.dart';
import 'package:tiktok_clone/constants/gaps.dart';
import 'package:tiktok_clone/constants/sizes.dart';
import 'package:tiktok_clone/features/settings/settings_screen.dart';
import 'package:tiktok_clone/features/users/widgets/persistent_tab_bar.dart';

class UserProfileScreen extends StatefulWidget {
  const UserProfileScreen({super.key});

  @override
  State<UserProfileScreen> createState() => _UserProfileState();
}

class _UserProfileState extends State<UserProfileScreen> {
  void _onGearPressed() {
    Navigator.of(
      context,
    ).push(MaterialPageRoute(builder: (context) => const SettingsScreen()));
  }

  @override
  Widget build(BuildContext context) {
    final size = MediaQuery.of(context).size;
    return SafeArea(
      child: DefaultTabController(
        length: 2,
        child: NestedScrollView(
          headerSliverBuilder: (context, innerBoxIsScrolled) {
            return [
              SliverAppBar(
                title: const Text("FIFA"),
                actions: [
                  IconButton(
                    onPressed: _onGearPressed,
                    icon: const FaIcon(
                      FontAwesomeIcons.gear,
                      size: Sizes.size20,
                    ),
                  ),
                ],
              ),
              SliverToBoxAdapter(
                child: Flex(
                  direction:
                      size.width > Breakpoints.lg
                          ? Axis.horizontal
                          : Axis.vertical,
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Column(
                      children: [
                        const CircleAvatar(
                          radius: 50,
                          foregroundImage: NetworkImage(
                            "https://avatars.githubusercontent.com/u/77829187?v=4",
                          ),
                          child: Text("니꼬"),
                        ),
                        Gaps.v20,
                        Row(
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            const Text(
                              "FIFA",
                              style: TextStyle(
                                fontWeight: FontWeight.w600,
                                fontSize: Sizes.size18,
                              ),
                            ),
                            Gaps.h5,
                            FaIcon(
                              FontAwesomeIcons.solidCircleCheck,
                              size: Sizes.size16,
                              color: Colors.blue.shade500,
                            ),
                          ],
                        ),
                        Gaps.v24,
                        SizedBox(
                          height: Sizes.size48,
                          child: Row(
                            mainAxisAlignment: MainAxisAlignment.center,
                            children: [
                              Column(
                                children: [
                                  const Text(
                                    "97",
                                    style: TextStyle(
                                      fontWeight: FontWeight.bold,
                                      fontSize: Sizes.size18,
                                    ),
                                  ),
                                  Gaps.v3,
                                  Text(
                                    "Following",
                                    style: TextStyle(
                                      color: Colors.grey.shade500,
                                    ),
                                  ),
                                ],
                              ),
                              VerticalDivider(
                                width: Sizes.size32,
                                thickness: Sizes.size1,
                                color: Colors.grey.shade400,
                                indent: Sizes.size14,
                                endIndent: Sizes.size14,
                              ),
                              Column(
                                children: [
                                  const Text(
                                    "10M",
                                    style: TextStyle(
                                      fontWeight: FontWeight.bold,
                                      fontSize: Sizes.size18,
                                    ),
                                  ),
                                  Gaps.v3,
                                  Text(
                                    "Followers",
                                    style: TextStyle(
                                      color: Colors.grey.shade500,
                                    ),
                                  ),
                                ],
                              ),
                              VerticalDivider(
                                width: Sizes.size32,
                                thickness: Sizes.size1,
                                color: Colors.grey.shade400,
                                indent: Sizes.size14,
                                endIndent: Sizes.size14,
                              ),
                              Column(
                                children: [
                                  const Text(
                                    "194.3M",
                                    style: TextStyle(
                                      fontWeight: FontWeight.bold,
                                      fontSize: Sizes.size18,
                                    ),
                                  ),
                                  Gaps.v3,
                                  Text(
                                    "Likes",
                                    style: TextStyle(
                                      color: Colors.grey.shade500,
                                    ),
                                  ),
                                ],
                              ),
                            ],
                          ),
                        ),
                      ],
                    ),
                    if (size.width <= Breakpoints.lg) Gaps.v14,
                    ConstrainedBox(
                      constraints: const BoxConstraints(maxWidth: 400),
                      child: Column(
                        children: [
                          Row(
                            mainAxisAlignment: MainAxisAlignment.center,
                            children: [
                              Container(
                                alignment: Alignment.center,
                                height: Sizes.size40,
                                padding: const EdgeInsets.symmetric(
                                  horizontal: Sizes.size40,
                                ),
                                decoration: BoxDecoration(
                                  color: Theme.of(context).primaryColor,
                                  borderRadius: const BorderRadius.all(
                                    Radius.circular(Sizes.size4),
                                  ),
                                ),
                                child: const Text(
                                  "Follow",
                                  style: TextStyle(
                                    color: Colors.white,
                                    fontWeight: FontWeight.w600,
                                  ),
                                  textAlign: TextAlign.center,
                                ),
                              ),
                              Gaps.h5,
                              Container(
                                alignment: Alignment.center,
                                width: Sizes.size40,
                                height: Sizes.size40,
                                decoration: BoxDecoration(
                                  border: Border.all(
                                    color: Colors.grey.shade300,
                                  ),
                                  borderRadius: const BorderRadius.all(
                                    Radius.circular(Sizes.size4),
                                  ),
                                ),
                                child: const FaIcon(
                                  FontAwesomeIcons.youtube,
                                  size: Sizes.size18,
                                ),
                              ),
                              Gaps.h5,
                              Container(
                                alignment: Alignment.center,
                                width: Sizes.size40,
                                height: Sizes.size40,
                                decoration: BoxDecoration(
                                  border: Border.all(
                                    color: Colors.grey.shade300,
                                  ),
                                  borderRadius: const BorderRadius.all(
                                    Radius.circular(Sizes.size4),
                                  ),
                                ),
                                child: const FaIcon(
                                  FontAwesomeIcons.caretDown,
                                  size: Sizes.size14,
                                ),
                              ),
                            ],
                          ),
                          Gaps.v14,
                          const Padding(
                            padding: EdgeInsets.symmetric(
                              horizontal: Sizes.size32,
                            ),
                            child: Text(
                              "All hightlights and where to watch live mathces on FIFA+ I wonder how it would loook",
                              textAlign: TextAlign.center,
                            ),
                          ),
                          Gaps.v14,
                          const Row(
                            mainAxisAlignment: MainAxisAlignment.center,
                            children: [
                              FaIcon(FontAwesomeIcons.link, size: Sizes.size12),
                              Gaps.h4,
                              Text(
                                "https://youtube.com",
                                style: TextStyle(fontWeight: FontWeight.w600),
                              ),
                            ],
                          ),
                          Gaps.v20,
                        ],
                      ),
                    ),
                  ],
                ),
              ),
              SliverPersistentHeader(
                delegate: PersistentTabBar(),
                pinned: true,
              ),
            ];
          },
          body: SizedBox(
            width: size.width,
            height: size.height,
            child: TabBarView(
              children: [
                GridView.builder(
                  keyboardDismissBehavior:
                      ScrollViewKeyboardDismissBehavior.onDrag,
                  itemCount: 20,
                  padding: EdgeInsets.zero,
                  gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                    crossAxisCount: size.width > Breakpoints.lg ? 5 : 3,
                    crossAxisSpacing: Sizes.size2,
                    mainAxisSpacing: Sizes.size2,
                    childAspectRatio: 9 / 14,
                  ),
                  itemBuilder:
                      (context, index) => Column(
                        children: [
                          AspectRatio(
                            aspectRatio: 9 / 14,
                            child: Stack(
                              children: [
                                Positioned.fill(
                                  child: FadeInImage.assetNetwork(
                                    fit: BoxFit.cover,
                                    placeholder:
                                        "assets/images/placeholder.jpg",
                                    image:
                                        "https://images.unsplash.com/photo-1673844969019-c99b0c933e90?ixlib=rb-4.0.3&ixid=MnwxMjA3fDB8MHxwaG90by1wYWdlfHx8fGVufDB8fHx8&auto=format&fit=crop&w=1480&q=80",
                                  ),
                                ),
                                const Positioned(
                                  bottom: Sizes.size4,
                                  left: Sizes.size4,
                                  child: Row(
                                    children: [
                                      FaIcon(
                                        FontAwesomeIcons.play,
                                        size: Sizes.size14,
                                        color: Colors.white,
                                      ),
                                      Gaps.h5,
                                      Text(
                                        "4.1M",
                                        style: TextStyle(
                                          color: Colors.white,
                                          fontSize: Sizes.size12,
                                        ),
                                      ),
                                    ],
                                  ),
                                ),
                              ],
                            ),
                          ),
                        ],
                      ),
                ),
                const Center(child: Text("Page two")),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
