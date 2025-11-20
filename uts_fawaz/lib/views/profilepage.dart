import 'package:flutter/material.dart';

class ProfilePage extends StatelessWidget {
  const ProfilePage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.black,
      body: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 35),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [

            // 🔙 APPBAR (BACK + TITLE + LOGOUT)
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                _circleIcon(Icons.arrow_back, Colors.grey[800]!),
                const Text(
                  "Profile",
                  style: TextStyle(
                      color: Colors.white,
                      fontSize: 20,
                      fontWeight: FontWeight.bold),
                ),
                _circleIcon(Icons.power_settings_new, Colors.redAccent),
              ],
            ),

            const SizedBox(height: 30),

            // 🧑 PROFILE SECTION
            Row(
              children: [
                // PROFILE PICTURE
                CircleAvatar(
                  radius: 28,
                  backgroundImage: AssetImage("assets/icons/user.png"),
                ),
                const SizedBox(width: 16),

                // NAME + EMAIL
                Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: const [
                    Text(
                      "Abdielanim",
                      style: TextStyle(
                        color: Colors.white,
                        fontSize: 18,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    SizedBox(height: 3),
                    Text(
                      "abdielanim@gmail.com",
                      style: TextStyle(color: Colors.grey),
                    )
                  ],
                ),

                const Spacer(),

                // EDIT ICON
                _smallCircleIcon(Icons.edit, Colors.grey),
              ],
            ),

            const SizedBox(height: 30),

            // WALLET BALANCE
            _menuTile(
              icon: "assets/icons/wallet.png",
              bgColor: Colors.orange,
              title: "Wallet Balance",
              trailingText: "\$150.00",
            ),

            const SizedBox(height: 20),

            // DARK MODE SWITCH
            Row(
              children: [
                _circleImage("assets/icons/moon.png", Colors.white),
                const SizedBox(width: 15),
                const Text(
                  "Dark Mode",
                  style: TextStyle(color: Colors.white, fontSize: 16),
                ),
                const Spacer(),
                Switch(
                  value: true,
                  onChanged: (v) {},
                  activeColor: Colors.orange,
                )
              ],
            ),

            const SizedBox(height: 25),

            // LIST MENU 1
            _menuItem(
              icon: "assets/icons/info.png",
              bgColor: Colors.orangeAccent,
              title: "About Wagba",
              subtitle: "Learn more about Wagba app",
            ),

            _menuItem(
              icon: "assets/icons/language.png",
              bgColor: Colors.deepOrange,
              title: "Language",
              subtitle: "Select your preferred language",
            ),

            _menuItem(
              icon: "assets/icons/heart.png",
              bgColor: Colors.redAccent,
              title: "Favorites",
              subtitle: "Your saved favorite meals",
            ),

            _menuItem(
              icon: "assets/icons/settings.png",
              bgColor: Colors.green,
              title: "Settings",
              subtitle: "Security and app customization",
            ),

            const SizedBox(height: 15),
            Divider(color: Colors.grey[700]),
            const SizedBox(height: 15),

            // LIST MENU 2
            _menuItem(
              icon: "assets/icons/faq.png",
              bgColor: Colors.lightBlue,
              title: "FAQ",
              subtitle: "Payments, support, help center",
            ),

            _menuItem(
              icon: "assets/icons/terms.png",
              bgColor: Colors.purple,
              title: "Terms Of Use",
              subtitle: "Security and user conditions",
            ),

            _menuItem(
              icon: "assets/icons/privacy.png",
              bgColor: Colors.blueAccent,
              title: "Privacy Policy",
              subtitle: "Security and legal information",
            ),
          ],
        ),
      ),
    );
  }

  // 🔘 SMALL ROUND ICON
  static Widget _smallCircleIcon(IconData icon, Color color) {
    return Container(
      padding: const EdgeInsets.all(6),
      decoration: BoxDecoration(
        color: Colors.grey[900],
        shape: BoxShape.circle,
      ),
      child: Icon(icon, color: color, size: 18),
    );
  }

  // 🔘 BIG ROUND ICON (BACK BUTTON)
  static Widget _circleIcon(IconData icon, Color color) {
    return Container(
      padding: const EdgeInsets.all(10),
      decoration: BoxDecoration(
        color: Colors.grey[900],
        shape: BoxShape.circle,
      ),
      child: Icon(icon, color: color, size: 22),
    );
  }

  // 🔘 ROUND ICON USING IMAGE
  static Widget _circleImage(String img, Color bgColor) {
    return Container(
      padding: const EdgeInsets.all(10),
      decoration: BoxDecoration(
        color: Colors.grey[900],
        shape: BoxShape.circle,
      ),
      child: Image.asset(img, height: 22),
    );
  }

  // 🟠 MENU ITEM WITH TRAILING TEXT (Wallet)
  static Widget _menuTile({
    required String icon,
    required Color bgColor,
    required String title,
    required String trailingText,
  }) {
    return Row(
      children: [
        _circleColored(icon, bgColor),
        const SizedBox(width: 16),
        Text(title, style: const TextStyle(color: Colors.white, fontSize: 16)),
        const Spacer(),
        Text(trailingText,
            style: const TextStyle(color: Colors.white, fontSize: 16)),
      ],
    );
  }

  // 🔹 MENU ITEM WITH SUBTITLE
  static Widget _menuItem({
    required String icon,
    required Color bgColor,
    required String title,
    required String subtitle,
  }) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 18),
      child: Row(
        children: [
          _circleColored(icon, bgColor),
          const SizedBox(width: 16),

          // TEXT
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(title,
                    style:
                        const TextStyle(color: Colors.white, fontSize: 16)),


                const SizedBox(height: 4),
                Text(subtitle,
                    style: const TextStyle(color: Colors.grey, fontSize: 13)),
              ],
            ),
          ),

          const Icon(Icons.arrow_forward_ios, color: Colors.white, size: 14),
        ],
      ),
    );
  }

  // 🟡 ROUND COLORED ICON (MENU)
  static Widget _circleColored(String img, Color color) {
    return Container(
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(color: color, shape: BoxShape.circle),
      child: Image.asset(img, height: 22, color: Colors.white),
);
}
}
