import 'package:flutter/material.dart';
import 'package:get/get.dart';
// --- 1. Dummy Data Model ---
class Friend {
  final String name;
  final int age;
  final String description;
  final String? lastSeen; // Null for suggested friends
  final String avatarAsset;
  final bool
  isOnline; // For illustration, though not explicitly shown in screenshot
  final String? userName; // For suggested friends

  Friend({
    required this.name,
    required this.age,
    required this.description,
    this.lastSeen,
    required this.avatarAsset,
    this.isOnline = false,
    this.userName,
  });
}

// --- 2. Friend List Item (Existing Friends) ---
class FriendListItem extends StatelessWidget {
  final Friend friend;
  final VoidCallback onDelete;

  const FriendListItem({Key? key, required this.friend, required this.onDelete})
    : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Dismissible(
      key: Key(
        friend.name + friend.age.toString(),
      ), // Unique key for Dismissible
      direction: DismissDirection.endToStart, // Only swipe from right to left
      background: Container(
        alignment: Alignment.centerRight,
        padding: const EdgeInsets.only(right: 20.0),
        color: Colors.transparent, // Red background for delete
        child: Image.asset(
          'assets/icons/delete_button.png', // Your delete icon image path here
          width: 80, // Adjust size as needed
          height: 50,
          fit: BoxFit.cover,
        ),
      ),
      onDismissed: (direction) {
        onDelete();
        Get.snackbar(
          'Friend Removed',
          '${friend.name} has been removed.',
          snackPosition: SnackPosition.BOTTOM,
          backgroundColor: Colors.grey[800],
          colorText: Colors.white,
        );
      },
      child: InkWell(
        onTap: () {
          // Get.to(
          //   () => ChatPage(
          //     name: friend.name,
          //     receiverId:
          //         '12345', // Dummy receiverId, replace with actual logic
          //   ),
          // ); // Navigate to chat page on tap
        },
        child: Card(
          margin: const EdgeInsets.symmetric(horizontal: 16.0, vertical: 6.0),
          color: const Color(0xFF2C2C2E), // Dark gray background for cards
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(12.0),
          ),
          child: Padding(
            padding: const EdgeInsets.all(12.0),
            child: Row(
              children: [
                ClipRRect(
                  borderRadius: BorderRadius.circular(
                    8.0,
                  ), // Adjust this value for more or less roundness
                  child: Image.asset(
                    friend.avatarAsset,
                    width: 56, // Diameter equivalent of radius 28 (28 * 2)
                    height: 56, // Diameter equivalent of radius 28 (28 * 2)
                    fit:
                        BoxFit
                            .cover, // Ensures the image fills the rectangular space
                    errorBuilder:
                        (context, error, stackTrace) => Container(
                          width: 56,
                          height: 56,
                          color: Colors.grey[800], // Fallback background color
                          child: const Icon(
                            Icons.person,
                            color: Colors.white54,
                            size: 28,
                          ), // Fallback icon
                        ),
                  ),
                ),
                const SizedBox(width: 12),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        '${friend.name} ,${friend.age}',
                        style: const TextStyle(
                          color: Colors.white,
                          fontSize: 16,
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                      Text(
                        friend.description,
                        style: const TextStyle(
                          color: Colors.white70,
                          fontSize: 13,
                        ),
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                      ),
                    ],
                  ),
                ),
                if (friend.lastSeen != null)
                  Text(
                    friend.lastSeen!,
                    style: const TextStyle(color: Colors.white54, fontSize: 12),
                  ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

// --- 3. Suggested Friend Item (Find Friends) ---
class SuggestedFriendItem extends StatelessWidget {
  final Friend friend;
  final VoidCallback onAdd;
  final VoidCallback onDismiss;

  const SuggestedFriendItem({
    Key? key,
    required this.friend,
    required this.onAdd,
    required this.onDismiss,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Card(
      margin: const EdgeInsets.symmetric(horizontal: 16.0, vertical: 6.0),
      color: Colors.transparent, // Dark gray background for cards
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12.0)),
      child: Padding(
        padding: const EdgeInsets.all(12.0),
        child: Row(
          children: [
            ClipRRect(
              borderRadius: BorderRadius.circular(
                8.0,
              ), // Adjust this value for more or less roundness
              child: Image.asset(
                friend.avatarAsset,
                width: 56, // Diameter equivalent of radius 28 (28 * 2)
                height: 56, // Diameter equivalent of radius 28 (28 * 2)
                fit:
                    BoxFit
                        .cover, // Ensures the image fills the rectangular space
                errorBuilder:
                    (context, error, stackTrace) => Container(
                      width: 56,
                      height: 56,
                      color: Colors.grey[800], // Fallback background color
                      child: const Icon(
                        Icons.person,
                        color: Colors.white54,
                        size: 28,
                      ), // Fallback icon
                    ),
              ),
            ),
            const SizedBox(width: 12),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    '${friend.name} ,${friend.age}',
                    style: const TextStyle(
                      color: Colors.white,
                      fontSize: 16,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                  Text(
                    friend.userName ?? '', // Use userName for suggested friends
                    style: const TextStyle(color: Colors.white70, fontSize: 13),
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                  ),
                ],
              ),
            ),
            const SizedBox(width: 8),

            // In your SuggestedFriendItem widget, find this button:
            OutlinedButton.icon(
              onPressed: onAdd,
              style: OutlinedButton.styleFrom(
                // Set the button's background color to white
                backgroundColor:
                    Colors.white, // This fills the button with white
                // Set the default color for icon and text to black
                foregroundColor:
                    Colors.black, // This applies to both icon and label text
                // Set the border color to black or a very dark grey
                side: const BorderSide(color: Colors.black), // Black border
                // Maintain the very rounded shape
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(
                    20,
                  ), // Adjust this value if needed for more/less roundness
                ),
                // Keep the padding as desired
                padding: const EdgeInsets.symmetric(
                  horizontal: 12,
                  vertical: 8,
                ),
              ),
              // The icon and label will inherit the foregroundColor (black in this case),
              // but you can also explicitly set their colors if needed (though it's redundant here).
              icon: const Icon(
                Icons.person_add,
                size: 18,
              ), // Color is inherited from foregroundColor
              label: const Text(
                'Add',
              ), // Color is inherited from foregroundColor
            ),
            const SizedBox(width: 8),
            IconButton(
              icon: const Icon(Icons.close, color: Colors.white54),
              onPressed: onDismiss,
            ),
          ],
        ),
      ),
    );
  }
}

// --- 4. Main Friends Screen ---
class FriendScreen extends StatefulWidget {
  const FriendScreen({Key? key}) : super(key: key);

  @override
  State<FriendScreen> createState() => _FriendScreenState();
}

class _FriendScreenState extends State<FriendScreen> {
  // Dummy data (in a real app, this would come from a controller or service)
  List<Friend> friendsList = [
    Friend(
      name: 'John Doe',
      age: 25,
      description: 'just one unique person will be your soul mate.',
      lastSeen: '5s ago',
      avatarAsset: 'assets/avatar1.png', // Make sure you have these assets
    ),
    Friend(
      name: 'John Doe',
      age: 25,
      description: 'just one unique person will be your soul mate. 😊',
      lastSeen: '4m ago',
      avatarAsset: 'assets/avatar2.png',
    ),
    Friend(
      name: 'Jenifer Martin',
      age: 30,
      description: 'just one unique person will be your soul mate. 💜💜',
      lastSeen: '2days ago',
      avatarAsset: 'assets/avatar3.png',
    ),
    Friend(
      name: 'John Doe',
      age: 25,
      description: 'just one unique person will be your soul mate. 💜💜',
      lastSeen: '3days ago',
      avatarAsset: 'assets/avatar4.png',
    ),
    Friend(
      name: 'John Doe',
      age: 25,
      description: 'just one unique person will be your soul mate.',
      lastSeen: '5days ago',
      avatarAsset: 'assets/avatar5.png',
    ),
  ];

  List<Friend> suggestedFriends = [
    Friend(
      name: 'John Doe',
      age: 25,
      userName: 'Your_shadowwww',
      description: '', // Not used for suggested friends in this layout
      avatarAsset: 'assets/avatar6.png',
    ),
    Friend(
      name: 'John Doe',
      age: 25,
      userName: 'Your_shadowwww',
      description: '',
      avatarAsset: 'assets/avatar7.png',
    ),
    Friend(
      name: 'John Doe',
      age: 25,
      userName: 'Your_shadowwww',
      description: '',
      avatarAsset: 'assets/avatar8.png',
    ),
    Friend(
      name: 'John Doe',
      age: 25,
      userName: 'Your_shadowwww',
      description: '',
      avatarAsset: 'assets/avatar9.png',
    ),
  ];

  void _deleteFriend(int index) {
    setState(() {
      friendsList.removeAt(index);
    });
  }

  void _addSuggestedFriend(int index) {
    final friendToAdd = suggestedFriends[index];
    setState(() {
      friendsList.add(
        Friend(
          name: friendToAdd.name,
          age: friendToAdd.age,
          description:
              friendToAdd.description.isNotEmpty
                  ? friendToAdd.description
                  : 'New friend!', // Add a default desc
          lastSeen: 'just added', // Set a default status
          avatarAsset: friendToAdd.avatarAsset,
        ),
      );
      suggestedFriends.removeAt(index);
    });
    Get.snackbar(
      'Friend Added',
      '${friendToAdd.name} has been added to your friends.',
      snackPosition: SnackPosition.BOTTOM,
      backgroundColor: Colors.grey[800],
      colorText: Colors.white,
    );
  }

  void _dismissSuggestedFriend(int index) {
    setState(() {
      suggestedFriends.removeAt(index);
    });
    Get.snackbar(
      'Suggestion Dismissed',
      'Suggestion dismissed.',
      snackPosition: SnackPosition.BOTTOM,
      backgroundColor: Colors.grey[800],
      colorText: Colors.white,
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.black, // Dark background
      body: Padding(
        padding: const EdgeInsets.only(bottom: 120),
        child: CustomScrollView(
          // Use CustomScrollView for flexible scroll behavior
          slivers: [
            // AppBar-like section
            SliverAppBar(
              backgroundColor: Colors.black,
              expandedHeight: 80.0, // Adjust height as needed
              floating: true,
              pinned: false,
              flexibleSpace: SafeArea(
                child: Padding(
                  padding: const EdgeInsets.symmetric(
                    horizontal: 16.0,
                    vertical: 12.0,
                  ),
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      const Text(
                        'Friends',
                        style: TextStyle(
                          color: Colors.white,
                          fontSize: 28,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                      IconButton(
                        icon: const Icon(Icons.edit, color: Colors.white),
                        onPressed: () {
                          //Get.snackbar('Edit', 'Edit button tapped!');
                          // Get.to(
                          //  // () => CreateGroupScreen(),
                          // ); // Navigate to chat page on tap
                        },
                      ),
                    ],
                  ),
                ),
              ),
            ),

            // Search Bar
            SliverToBoxAdapter(
              child: Padding(
                padding: const EdgeInsets.symmetric(
                  horizontal: 16.0,
                  vertical: 8.0,
                ),
                child: TextField(
                  style: const TextStyle(color: Colors.white),
                  decoration: InputDecoration(
                    hintText: 'Search friend',
                    hintStyle: TextStyle(color: Colors.white54),
                    prefixIcon: Icon(Icons.search, color: Colors.white54),
                    filled: true,
                    fillColor: const Color(
                      0xFF2C2C2E,
                    ), // Dark gray for search bar
                    border: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(12.0),
                      borderSide: BorderSide.none, // No border line
                    ),
                    contentPadding: const EdgeInsets.symmetric(
                      vertical: 0,
                      horizontal: 16,
                    ),
                  ),
                ),
              ),
            ),

            // Existing Friends List
            SliverList(
              delegate: SliverChildBuilderDelegate((
                BuildContext context,
                int index,
              ) {
                return FriendListItem(
                  friend: friendsList[index],
                  onDelete: () => _deleteFriend(index),
                );
              }, childCount: friendsList.length),
            ),

            // Spacer before "Find friends"
            SliverToBoxAdapter(child: const SizedBox(height: 24)),

            // "Find friends" header
            SliverToBoxAdapter(
              child: Padding(
                padding: const EdgeInsets.only(
                  left: 16.0,
                  right: 16.0,
                  bottom: 8.0,
                ),
                child: Text(
                  'Find friends',
                  style: TextStyle(
                    color: Colors.white,
                    fontSize: 20,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ),
            ),

            // Suggested Friends List
            SliverList(
              delegate: SliverChildBuilderDelegate((
                BuildContext context,
                int index,
              ) {
                return SuggestedFriendItem(
                  friend: suggestedFriends[index],
                  onAdd: () => _addSuggestedFriend(index),
                  onDismiss: () => _dismissSuggestedFriend(index),
                );
              }, childCount: suggestedFriends.length),
            ),
          ],
        ),
      ),
    );
  }
}
