import 'package:material_ui/material_ui.dart';
import '../Widgets/custom_button.dart';
import '../Widgets/post_card.dart';

class ProfileScreen extends StatefulWidget {
  const ProfileScreen({super.key});

  @override
  State<ProfileScreen> createState() => _ProfileScreenState();
}

class _ProfileScreenState extends State<ProfileScreen> {
  int selectedTab = 0;

  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      child: Column(
        children: [
          Container(
            height: 180,
            width: double.infinity,
            decoration: const BoxDecoration(
              image: DecorationImage(
                image: NetworkImage(
                  'https://picsum.photos/800/300',
                ),
                fit: BoxFit.cover,
              ),
            ),
          ),

          Transform.translate(
            offset: const Offset(0, -40),
            child: const CircleAvatar(
              radius: 50,
              backgroundImage: NetworkImage(
                'https://picsum.photos/200',
              ),
            ),
          ),

          const Text(
            'Gabriel Cruz',
            style: TextStyle(
              fontSize: 24,
              fontWeight: FontWeight.bold,
            ),
          ),

          const SizedBox(height: 5),

          const Text(
            '1M Followers • 1 Following',
          ),

          const SizedBox(height: 10),

          Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              CustomButton(
                text: 'Follow',
                onPressed: () {},
              ),

              const SizedBox(width: 10),

              CustomButton(
                text: 'Message',
                onPressed: () {},
              ),
            ],
          ),

          const SizedBox(height: 10),

          Row(
            children: [
              Expanded(
                child: TextButton(
                  onPressed: () {
                    setState(() {
                      selectedTab = 0;
                    });
                  },
                  child: const Text('Posts'),
                ),
              ),

              Expanded(
                child: TextButton(
                  onPressed: () {
                    setState(() {
                      selectedTab = 1;
                    });
                  },
                  child: const Text('About'),
                ),
              ),

              Expanded(
                child: TextButton(
                  onPressed: () {
                    setState(() {
                      selectedTab = 2;
                    });
                  },
                  child: const Text('Photos'),
                ),
              ),
            ],
          ),

          if (selectedTab == 0)
            Column(
              children: [
                PostCard(
                  userName: 'Gabriel Cruz',
                  postContent: 'Working on Lab Activity 3.',
                  numOfLikes: 100,
                  date: 'December 6',
                ),

                PostCard(
                  userName: 'Gabriel Cruz',
                  postContent: 'Flutter is fun to learn.',
                  numOfLikes: 250,
                  date: 'December 5',
                ),
              ],
            ),

          if (selectedTab == 1)
            const Padding(
              padding: EdgeInsets.all(20),
              child: Text(
                'I am Gabriel Cruz, a BSIT student at National University. I enjoy learning Flutter and creating mobile applications.',
                textAlign: TextAlign.center,
              ),
            ),

          if (selectedTab == 2)
            GridView.count(
              crossAxisCount: 3,
              shrinkWrap: true,
              physics: const NeverScrollableScrollPhysics(),
              children: List.generate(
                9,
                (index) => Image.network(
                  'https://picsum.photos/200?random=$index',
                  fit: BoxFit.cover,
                ),
              ),
            ),
        ],
      ),
    );
  }
}