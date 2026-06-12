import 'package:flutter/material.dart';

class EditProfileScreen extends StatefulWidget {
  const EditProfileScreen({super.key});

  @override
  State<EditProfileScreen> createState() =>
      _EditProfileScreenState();
}

class _EditProfileScreenState
    extends State<EditProfileScreen> {

  final TextEditingController nameController =
  TextEditingController(text: "Devamritha");

  final TextEditingController emailController =
  TextEditingController(text: "devamrithaxx@gmail.com");

  final TextEditingController phoneController =
  TextEditingController(text: "+91 751040xxxx");

  static const brown = Color(0xFF5C3C2A);
  static const beige = Color(0xFFEDE0D4);

  @override
  void dispose() {

    nameController.dispose();
    emailController.dispose();
    phoneController.dispose();

    super.dispose();
  }

  @override
  Widget build(BuildContext context) {

    return Scaffold(

      backgroundColor: beige,

      appBar: AppBar(

        backgroundColor: brown,

        title: const Text(
          'Edit Profile',
          style: TextStyle(color: Colors.white),
        ),

        iconTheme:
        const IconThemeData(color: Colors.white),
      ),

      body: SingleChildScrollView(

        padding: const EdgeInsets.all(20),

        child: Column(
          children: [

            const CircleAvatar(
              radius: 50,
              backgroundColor: Color(0xFFBCAAA4),

              child: Icon(
                Icons.person,
                size: 55,
                color: Colors.white,
              ),
            ),

            const SizedBox(height: 14),

            TextButton.icon(

              onPressed: () {},

              icon: const Icon(
                Icons.camera_alt,
                color: brown,
              ),

              label: const Text(
                "Change Photo",

                style: TextStyle(
                  color: brown,
                  fontWeight: FontWeight.w600,
                ),
              ),
            ),

            const SizedBox(height: 30),

            profileField(
              title: "Full Name",
              controller: nameController,
              icon: Icons.person,
            ),

            const SizedBox(height: 18),

            profileField(
              title: "Email",
              controller: emailController,
              icon: Icons.email,
            ),

            const SizedBox(height: 18),

            profileField(
              title: "Phone Number",
              controller: phoneController,
              icon: Icons.phone,
            ),

            const SizedBox(height: 35),

            SizedBox(
              width: double.infinity,

              child: ElevatedButton(

                style: ElevatedButton.styleFrom(
                  backgroundColor: brown,
                  foregroundColor: Colors.white,
                  padding: const EdgeInsets.symmetric(
                    vertical: 15,
                  ),

                  shape: RoundedRectangleBorder(
                    borderRadius:
                    BorderRadius.circular(12),
                  ),
                ),

                onPressed: () {

                  ScaffoldMessenger.of(context)
                      .showSnackBar(

                    const SnackBar(
                      content:
                      Text("Profile Updated"),
                    ),
                  );
                },

                child: const Text(
                  "Save Changes",

                  style: TextStyle(
                    fontSize: 16,
                    fontWeight: FontWeight.w600,
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget profileField({
    required String title,
    required TextEditingController controller,
    required IconData icon,
  }) {

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,

      children: [

        Text(
          title,

          style: const TextStyle(
            fontSize: 15,
            fontWeight: FontWeight.w600,
            color: brown,
          ),
        ),

        const SizedBox(height: 8),

        Container(

          decoration: BoxDecoration(
            color: Colors.white,
            borderRadius: BorderRadius.circular(14),
          ),

          child: TextField(

            controller: controller,

            decoration: InputDecoration(

              prefixIcon: Icon(
                icon,
                color: brown,
              ),

              border: InputBorder.none,

              contentPadding:
              const EdgeInsets.symmetric(
                vertical: 18,
                horizontal: 10,
              ),
            ),
          ),
        ),
      ],
    );
  }
}