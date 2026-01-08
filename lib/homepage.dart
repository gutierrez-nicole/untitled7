import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';

class Homepage extends StatefulWidget {
  const Homepage({super.key});

  @override
  State<Homepage> createState() => _HomepageState();
}

class _HomepageState extends State<Homepage> {
  bool isLiked = false;

  @override
  Widget build(BuildContext context) {
    return CupertinoPageScaffold(
      navigationBar: CupertinoNavigationBar(
        backgroundColor: CupertinoColors.systemBackground,
        border: const Border(
          bottom: BorderSide(color: CupertinoColors.separator, width: 0.5),
        ),
        leading: const Padding(
          padding: EdgeInsets.only(top: 4),
          child: Text(
            'Facebook',
            style: TextStyle(
              color: CupertinoColors.systemBlue,
              fontSize: 28,
              fontWeight: FontWeight.bold,
            ),
          ),
        ),
        trailing: Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            CupertinoButton(
              padding: EdgeInsets.zero,
              child: const Icon(CupertinoIcons.search),
              onPressed: () {},
            ),
            CupertinoButton(
              padding: EdgeInsets.zero,
              child: const Icon(CupertinoIcons.chat_bubble_2),
              onPressed: () {},
            ),
          ],
        ),
      ),
      child: Stack(
        children: [
          CustomScrollView(
            slivers: [
              SliverToBoxAdapter(
                child: Column(
                  children: [
                    // What's on your mind
                    Padding(
                      padding: const EdgeInsets.fromLTRB(16, 16, 16, 8),
                      child: Row(
                        children: [
                          ClipRRect(
                            borderRadius: BorderRadius.circular(25),
                            child: Image.asset(
                              "assets/nikol1.jpg",
                              width: 50,
                              height: 50,
                              fit: BoxFit.cover,
                            ),
                          ),
                          const SizedBox(width: 12),
                          Expanded(
                            child: CupertinoButton(
                              padding: const EdgeInsets.symmetric(
                                vertical: 12,
                                horizontal: 16,
                              ),
                              color: CupertinoColors.secondarySystemBackground,
                              borderRadius: BorderRadius.circular(25),
                              child: const Align(
                                alignment: Alignment.centerLeft,
                                child: Text(
                                  "What's on your mind?",
                                  style: TextStyle(
                                    color: CupertinoColors.placeholderText,
                                  ),
                                ),
                              ),
                              onPressed: () {},
                            ),
                          ),
                          const SizedBox(width: 12),
                          const Icon(
                            CupertinoIcons.photo_camera,
                            color: CupertinoColors.systemGreen,
                            size: 28,
                          ),
                        ],
                      ),
                    ),

                    const Divider(height: 1),

                    // Stories
                    SizedBox(
                      height: 180,
                      child: ListView.builder(
                        scrollDirection: Axis.horizontal,
                        padding: const EdgeInsets.symmetric(
                          vertical: 8,
                          horizontal: 8,
                        ),
                        itemCount: 6,
                        itemBuilder: (context, index) {
                          return const StoryItem(
                            imagePath: "assets/nikol2.jpg",
                            name: "Nicole Gutierrez",
                          );
                        },
                      ),
                    ),

                    const Divider(height: 12, thickness: 8),
                  ],
                ),
              ),

              // Post
              SliverToBoxAdapter(
                child: Padding(
                  padding: const EdgeInsets.symmetric(
                    horizontal: 16,
                    vertical: 12,
                  ),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      const PostHeader(
                        profileImage: "assets/nikol1.jpg",
                        name: "Nicole Gutierrez",
                        time: "4h",
                      ),
                      const SizedBox(height: 12),
                      Image.asset(
                        "assets/nikol5.jpg",
                        width: double.infinity,
                        fit: BoxFit.cover,
                      ),
                      const SizedBox(height: 12),
                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          InteractionButton(
                            icon: isLiked
                                ? CupertinoIcons.hand_thumbsup_fill
                                : CupertinoIcons.hand_thumbsup,
                            label: "Like",
                            color: isLiked
                                ? CupertinoColors.systemBlue
                                : CupertinoColors.systemGrey,
                            onTap: () {
                              setState(() {
                                isLiked = !isLiked;
                              });
                            },
                          ),
                          const InteractionButton(
                            icon: CupertinoIcons.chat_bubble,
                            label: "Comment",
                          ),
                          const InteractionButton(
                            icon: CupertinoIcons.arrowshape_turn_up_right,
                            label: "Share",
                          ),
                        ],
                      ),
                    ],
                  ),
                ),
              ),

              const SliverFillRemaining(
                hasScrollBody: false,
                child: SizedBox(height: 80),
              ),
            ],
          ),

          // Bottom Navigation
          Positioned(
            bottom: 0,
            left: 0,
            right: 0,
            child: Container(
              decoration: const BoxDecoration(
                color: CupertinoColors.systemBackground,
                border: Border(
                  top: BorderSide(
                    color: CupertinoColors.separator,
                    width: 0.5,
                  ),
                ),
              ),
              child: SafeArea(
                top: false,
                child: Padding(
                  padding: const EdgeInsets.symmetric(vertical: 8),
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.spaceAround,
                    children: [
                      _bottomNavItem(
                        CupertinoIcons.house_fill,
                        "Home",
                        isActive: true,
                      ),
                      _bottomNavItem(
                        CupertinoIcons.play_rectangle,
                        "Watch",
                      ),
                      _bottomNavItem(
                        CupertinoIcons.bag,
                        "Marketplace",
                      ),
                      _bottomNavItem(
                        CupertinoIcons.person_2,
                        "Friends",
                      ),
                      _bottomNavItem(
                        CupertinoIcons.bell,
                        "Notifications",
                      ),
                    ],
                  ),
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _bottomNavItem(
      IconData icon,
      String label, {
        bool isActive = false,
      }) {
    return Column(
      mainAxisSize: MainAxisSize.min,
      children: [
        Icon(
          icon,
          color: isActive
              ? CupertinoColors.systemBlue
              : CupertinoColors.systemGrey,
          size: 26,
        ),
        Text(
          label,
          style: TextStyle(
            fontSize: 11,
            color: isActive
                ? CupertinoColors.systemBlue
                : CupertinoColors.systemGrey,
          ),
        ),
      ],
    );
  }
}

// ===================== STORY ITEM =====================
class StoryItem extends StatelessWidget {
  final String imagePath;
  final String name;

  const StoryItem({
    super.key,
    required this.imagePath,
    required this.name,
  });

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 6),
      child: Stack(
        children: [
          ClipRRect(
            borderRadius: BorderRadius.circular(12),
            child: Image.asset(
              imagePath,
              width: 100,
              height: 170,
              fit: BoxFit.cover,
            ),
          ),
          Positioned(
            bottom: 8,
            left: 8,
            right: 8,
            child: Text(
              name,
              style: const TextStyle(
                color: CupertinoColors.white,
                fontSize: 13,
                fontWeight: FontWeight.w600,
                shadows: [
                  Shadow(
                    blurRadius: 4,
                    color: CupertinoColors.black,
                  ),
                ],
              ),
              overflow: TextOverflow.ellipsis,
            ),
          ),
        ],
      ),
    );
  }
}

class PostHeader extends StatelessWidget {
  final String profileImage;
  final String name;
  final String time;

  const PostHeader({
    super.key,
    required this.profileImage,
    required this.name,
    required this.time,
  });

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        ClipRRect(
          borderRadius: BorderRadius.circular(25),
          child: Image.asset(
            profileImage,
            width: 50,
            height: 50,
            fit: BoxFit.cover,
          ),
        ),
        const SizedBox(width: 12),
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                name,
                style: const TextStyle(
                  fontWeight: FontWeight.w600,
                  fontSize: 16,
                ),
              ),
              Row(
                children: [
                  Text(
                    time,
                    style: const TextStyle(
                      fontSize: 13,
                      color: CupertinoColors.systemGrey,
                    ),
                  ),
                  const SizedBox(width: 4),
                  const Icon(
                    CupertinoIcons.globe,
                    size: 14,
                    color: CupertinoColors.systemGrey,
                  ),
                ],
              ),
            ],
          ),
        ),
        CupertinoButton(
          padding: EdgeInsets.zero,
          child: const Icon(
            CupertinoIcons.ellipsis,
            color: CupertinoColors.systemGrey,
          ),
          onPressed: () {},
        ),
      ],
    );
  }
}

class InteractionButton extends StatelessWidget {
  final IconData icon;
  final String label;
  final Color? color;
  final VoidCallback? onTap;

  const InteractionButton({
    super.key,
    required this.icon,
    required this.label,
    this.color,
    this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return CupertinoButton(
      padding: EdgeInsets.zero,
      minSize: 0,
      onPressed: onTap ?? () {},
      child: Row(
        children: [
          Icon(
            icon,
            color: color ?? CupertinoColors.systemGrey,
            size: 20,
          ),
          const SizedBox(width: 6),
          Text(
            label,
            style: TextStyle(
              color: color ?? CupertinoColors.systemGrey,
              fontSize: 15,
            ),
          ),
        ],
      ),
    );
  }
}
