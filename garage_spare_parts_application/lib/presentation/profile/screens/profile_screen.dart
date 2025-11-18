import 'dart:io';
import 'package:flutter/material.dart';
import 'package:garage_spare_parts_application/data/model/user_model.dart';
import 'package:image_picker/image_picker.dart';
import 'package:garage_spare_parts_application/core/di/di.dart';
import 'package:garage_spare_parts_application/domain/usecase/profile_usecases/update_profile_usecase.dart';
import 'package:garage_spare_parts_application/presentation/profile/screens/edit_profile_screen.dart';

class ProfileScreen extends StatefulWidget {
  const ProfileScreen({super.key});

  @override
  State<ProfileScreen> createState() => _ProfileScreenState();
}

class _ProfileScreenState extends State<ProfileScreen> {
  File? profileImage;
  UserModel? user;
  bool isLoading = true;

  Future<void> _fetchProfile() async {
    await Future.delayed(const Duration(milliseconds: 500));
    setState(() {
      user = UserModel(
        id: 1,
        fullName: "John Doe",
        email: "johndoe@gmail.com",
        password: "",
        address: "Pune, Maharashtra",
        profileImageURL: "",
      );
      isLoading = false;
    });
  }

  
  Future<void> pickImage() async {
    final picker = ImagePicker();
    final XFile? file = await picker.pickImage(source: ImageSource.gallery);
    if (file != null) {
      setState(() {
        profileImage = File(file.path);
      });
    }
  }

  void removeImage() {
    setState(() {
      profileImage = null;
    });
  }

  
  Future<void> _updateProfileImage() async {
    if (user == null || profileImage == null) return;

    final updateProfileUsecase = di<UpdateProfileUsecase>();

    try {
      await updateProfileUsecase.call(
        id: user!.id,
        fullName: user!.fullName,
        email: user!.email,
        password: user!.password,
        address: user!.address,
        profileImageURL: profileImage!.path, 
      );
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text("Profile image updated successfully")),
      );
    } catch (e) {
      ScaffoldMessenger.of(
        context,
      ).showSnackBar(SnackBar(content: Text("Error: ${e.toString()}")));
    }
  }

  @override
  void initState() {
    super.initState();
    _fetchProfile();
  }

  @override
  Widget build(BuildContext context) {
    if (isLoading) {
      return const Scaffold(body: Center(child: CircularProgressIndicator()));
    }

    if (user == null) {
      return const Scaffold(
        body: Center(child: Text("Failed to load user profile")),
      );
    }

    return Scaffold(
      appBar: AppBar(
        title: const Text(
          "My Profile",
          style: TextStyle(
            color: Color.fromARGB(255, 3, 53, 97),
            fontWeight: FontWeight.bold,
          ),
        ),
      ),

      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Column(
          children: [
            
            Center(
              child: Stack(
                children: [
                  CircleAvatar(
                    radius: 55,
                    backgroundColor: const Color.fromARGB(255, 3, 53, 97),
                    backgroundImage: profileImage != null
                        ? FileImage(profileImage!)
                        : (user!.profileImageURL.isNotEmpty
                                  ? NetworkImage(user!.profileImageURL)
                                  : null)
                              as ImageProvider?,
                    child:
                        (profileImage == null && user!.profileImageURL.isEmpty)
                        ? const Icon(
                            Icons.person,
                            size: 55,
                            color: Colors.white,
                          )
                        : null,
                  ),

                  
                  Positioned(
                    bottom: 0,
                    right: 0,
                    child: GestureDetector(
                      onTap: pickImage,
                      child: Container(
                        padding: const EdgeInsets.all(6),
                        decoration: const BoxDecoration(
                          shape: BoxShape.circle,
                          color: Colors.blue,
                        ),
                        child: const Icon(
                          Icons.edit,
                          color: Colors.white,
                          size: 20,
                        ),
                      ),
                    ),
                  ),
                ],
              ),
            ),

            const SizedBox(height: 20),

            
            _buildInfoCard(title: "Name", value: user!.fullName),
            const SizedBox(height: 12),

            
            _buildInfoCard(title: "Email", value: user!.email),
            const SizedBox(height: 12),

            
            _buildInfoCard(title: "Address", value: user!.address),
            const SizedBox(height: 20),

            if (profileImage != null)
              Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  ElevatedButton.icon(
                    onPressed: _updateProfileImage,
                    style: ElevatedButton.styleFrom(
                      backgroundColor: Colors.blue,
                    ),
                    icon: const Icon(
                      Icons.upload,
                      color: Colors.white,
                      size: 18,
                    ),
                    label: const Text(
                      "Save Picture",
                      style: TextStyle(color: Colors.white),
                    ),
                  ),
                  const SizedBox(width: 10),
                  TextButton(
                    onPressed: removeImage,
                    child: const Text(
                      "Remove",
                      style: TextStyle(color: Colors.red, fontSize: 16),
                    ),
                  ),
                ],
              ),

            const SizedBox(height: 20),

            _buildButton(
              context,
              label: "Edit Profile",
              color: Colors.blue,
              onTap: () async {
                final result = await Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (_) => EditProfileScreen(
                      name: user!.fullName,
                      address: user!.address,
                    ),
                  ),
                );

                
                if (result == true) {
                  _fetchProfile();
                }
              },
            ),

            const SizedBox(height: 12),

            _buildButton(
              context,
              label: "Delete Account",
              color: Colors.red,
              onTap: () {
                showDialog(
                  context: context,
                  builder: (_) => AlertDialog(
                    title: const Text("Confirm Delete"),
                    content: const Text(
                      "Are you sure you want to delete your account?",
                    ),
                    actions: [
                      TextButton(
                        child: const Text("Cancel"),
                        onPressed: () => Navigator.pop(context),
                      ),
                      ElevatedButton(
                        onPressed: () {
                          Navigator.pop(context);
                          Navigator.pop(context);
                          ScaffoldMessenger.of(context).showSnackBar(
                            const SnackBar(
                              content: Text("Account deleted successfully"),
                            ),
                          );
                        },
                        style: ElevatedButton.styleFrom(
                          backgroundColor: Colors.red,
                        ),
                        child: const Text("Delete"),
                      ),
                    ],
                  ),
                );
              },
            ),
          ],
        ),
      ),
    );
  }

  
  Widget _buildInfoCard({required String title, required String value}) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: const Color.fromARGB(255, 3, 53, 97),
        borderRadius: BorderRadius.circular(12),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            title,
            style: const TextStyle(color: Colors.white70, fontSize: 14),
          ),
          const SizedBox(height: 4),
          Text(
            value,
            style: const TextStyle(
              color: Colors.white,
              fontSize: 18,
              fontWeight: FontWeight.bold,
            ),
          ),
        ],
      ),
    );
  }

  
  Widget _buildButton(
    BuildContext context, {
    required String label,
    required Color color,
    required VoidCallback onTap,
  }) {
    return SizedBox(
      width: double.infinity,
      child: ElevatedButton(
        style: ElevatedButton.styleFrom(
          backgroundColor: color,
          padding: const EdgeInsets.symmetric(vertical: 14),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(12),
          ),
        ),
        onPressed: onTap,
        child: Text(
          label,
          style: const TextStyle(fontSize: 16, color: Colors.white),
        ),
      ),
    );
  }
}
