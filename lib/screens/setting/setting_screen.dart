import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:ecommerce_app/core/utils/date_time_helper.dart';
import 'package:ecommerce_app/models/user_info_dto.dart';
import 'package:ecommerce_app/screens/setting/cubit/setting_cubit.dart';
import 'package:ecommerce_app/screens/setting/cubit/setting_state.dart';
import 'package:ecommerce_app/shared/common_dialogs.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class SettingScreen extends StatelessWidget {
  const SettingScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (context) => SettingCubit()..getUserInfo(),
      child: const _SettingView(),
    );
  }
}

class _SettingView extends StatelessWidget {
  const _SettingView();

  @override
  Widget build(BuildContext context) {
    return BlocConsumer<SettingCubit, SettingState>(
      builder: (context, state) {
        if (state.userInfo == null) {
          return const Center(child: Text("User not found"));
        }
        final userInfo = state.userInfo!;
        return Scaffold(
          backgroundColor: Colors.grey.shade100,
          body: SafeArea(
            child: SingleChildScrollView(
              child: Column(
                children: [
                  const SizedBox(height: 20),
                  // Avatar
                  CircleAvatar(
                    radius: 40,
                    backgroundImage: NetworkImage(
                      userInfo.avatarUrl ??
                          "https://cdn-icons-png.flaticon.com/512/3135/3135715.png",
                    ),
                  ),
                  const SizedBox(height: 12),

                  // Thông tin user
                  Container(
                    margin: const EdgeInsets.symmetric(
                      horizontal: 16,
                      vertical: 12,
                    ),
                    padding: const EdgeInsets.all(16),
                    decoration: BoxDecoration(
                      color: Colors.white,
                      borderRadius: BorderRadius.circular(12),
                    ),
                    child: Row(
                      children: [
                        Expanded(
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(
                                "${userInfo.firstName} ${userInfo.lastName}",
                                style: TextStyle(
                                  fontWeight: FontWeight.bold,
                                  fontSize: 16,
                                ),
                              ),
                              SizedBox(height: 4),
                              Text(
                                userInfo.email,
                                style: TextStyle(
                                  color: Colors.grey,
                                  fontSize: 14,
                                ),
                              ),
                              SizedBox(height: 2),
                              Text(
                                userInfo.dateOfBirth != null
                                    ? DateTimeHelper.formatDateTime(
                                        userInfo.dateOfBirth!,
                                      )
                                    : "Date of birth: Not set",
                                style: TextStyle(
                                  color: Colors.grey,
                                  fontSize: 14,
                                ),
                              ),
                            ],
                          ),
                        ),
                        GestureDetector(
                          onTap: () {
                            _showEditBottomSheet(
                              context,
                              state: state,
                              cubit: context.read<SettingCubit>(),
                            );
                          },
                          child: const Text(
                            "Edit",
                            style: TextStyle(color: Colors.purple),
                          ),
                        ),
                      ],
                    ),
                  ),

                  // List menu
                  _buildMenuItem("Address", Icons.location_on_outlined),
                  _buildMenuItem("Wishlist", Icons.favorite_border),
                  _buildMenuItem("Payment", Icons.payment_outlined),
                  _buildMenuItem("Help", Icons.help_outline),
                  _buildMenuItem("Support", Icons.support_agent),

                  const SizedBox(height: 20),
                  // Sign out
                  GestureDetector(
                    onTap: () {},
                    child: const Text(
                      "Sign Out",
                      style: TextStyle(
                        color: Colors.red,
                        fontWeight: FontWeight.bold,
                        fontSize: 16,
                      ),
                    ),
                  ),
                  const SizedBox(height: 30),
                ],
              ),
            ),
          ),
        );
      },
      listener: (context, state) {
        if (state.isLoading) {
          CommonDialogs.showLoadingDialog(context);
        } else {
          CommonDialogs.hideLoadingDialog(context);
          if (state.apiErrorMessage.isNotEmpty) {
            CommonDialogs.showErrorDialog(
              context: context,
              message: state.apiErrorMessage,
              onTap: () => context.read<SettingCubit>().clearErrorMessage(),
            );
          }
        }
      },
    );
  }

  Widget _buildMenuItem(String title, IconData icon) {
    return Container(
      margin: const EdgeInsets.symmetric(horizontal: 16, vertical: 6),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(12),
      ),
      child: ListTile(
        title: Text(title),
        trailing: const Icon(Icons.arrow_forward_ios, size: 18),
        leading: Icon(icon, color: Colors.grey),
        onTap: () {},
      ),
    );
  }

  /// Hàm mở bottom sheet Edit Profile
  void _showEditBottomSheet(
    BuildContext context, {
    required SettingState state,
    required SettingCubit cubit,
  }) {
    final firstNameController = TextEditingController(
      text: state.userInfo?.firstName,
    );
    final lastNameController = TextEditingController(
      text: state.userInfo?.lastName,
    );
    final avatarController = TextEditingController(
      text: state.userInfo?.avatarUrl?.isEmpty ?? true
          ? "https://cdn-icons-png.flaticon.com/512/3135/3135715.png"
          : state.userInfo?.avatarUrl,
    );

    showModalBottomSheet(
      context: context,
      isScrollControlled: true, // để mở rộng full
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(20)),
      ),
      builder: (ctx) {
        final userInfo = state.userInfo!;
        DateTime? dateOfBirth = userInfo.dateOfBirth != null
            ? DateTime.parse(userInfo.dateOfBirth!)
            : null;
        return Padding(
          padding: EdgeInsets.only(
            bottom: MediaQuery.of(ctx).viewInsets.bottom,
            left: 16,
            right: 16,
            top: 20,
          ),
          child: StatefulBuilder(
            builder: (context, setStateModal) {
              return Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  const Text(
                    "Edit Profile",
                    style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
                  ),
                  const SizedBox(height: 16),

                  // Avatar
                  CircleAvatar(
                    radius: 40,
                    backgroundImage: NetworkImage(avatarController.text),
                  ),
                  TextField(
                    controller: avatarController,
                    decoration: const InputDecoration(labelText: "Avatar URL"),
                    onChanged: (_) {
                      setStateModal(() {}); // cập nhật avatar ngay
                    },
                  ),
                  const SizedBox(height: 12),

                  // First name
                  TextField(
                    controller: firstNameController,
                    decoration: const InputDecoration(labelText: "First Name"),
                  ),
                  const SizedBox(height: 12),

                  // Last name
                  TextField(
                    controller: lastNameController,
                    decoration: const InputDecoration(labelText: "Last Name"),
                  ),
                  const SizedBox(height: 12),

                  // Date of birth
                  Row(
                    children: [
                      Expanded(
                        child: Text(
                          dateOfBirth != null
                              ? "Date of birth: ${dateOfBirth!.day}/${dateOfBirth!.month}/${dateOfBirth!.year}"
                              : "Date of birth: Not set",
                        ),
                      ),
                      TextButton(
                        onPressed: () async {
                          final picked = await showDatePicker(
                            context: context,
                            initialDate: state.userInfo?.dateOfBirth != null
                                ? DateTime.parse(state.userInfo!.dateOfBirth!)
                                : DateTime(2000, 1, 1),
                            firstDate: DateTime(1900),
                            lastDate: DateTime.now(),
                          );
                          if (picked != null) {
                            setStateModal(() {
                              dateOfBirth = picked;
                            });
                          }
                        },
                        child: const Text("Pick"),
                      ),
                    ],
                  ),
                  const SizedBox(height: 20),

                  ElevatedButton(
                    style: ElevatedButton.styleFrom(
                      backgroundColor: Colors.purple,
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(12),
                      ),
                      minimumSize: const Size(double.infinity, 50),
                    ),
                    onPressed: () {
                      cubit.updateUserInfo(
                        UserInfoDto(
                          firstName: firstNameController.text,
                          lastName: lastNameController.text,
                          avatarUrl: avatarController.text,
                          dateOfBirth: dateOfBirth?.toIso8601String(),
                          uid: userInfo.uid,
                          email: userInfo.email,
                          createdAt: userInfo.createdAt,
                          updatedAt: Timestamp.now(),
                          phoneNumber: userInfo.phoneNumber,
                        ),
                      );
                      Navigator.pop(context);
                    },
                    child: const Text(
                      "Save",
                      style: TextStyle(color: Colors.white, fontSize: 16),
                    ),
                  ),
                  const SizedBox(height: 20),
                ],
              );
            },
          ),
        );
      },
    );
  }
}
