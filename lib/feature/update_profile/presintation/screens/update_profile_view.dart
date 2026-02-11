import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_bounceable/flutter_bounceable.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:movies/core/app_assets.dart';
import 'package:movies/core/di/di.dart';
import 'package:movies/core/theme/color_pallete.dart';
import 'package:movies/feature/authuntication/rest_password/reset_password_view.dart';
import 'package:movies/feature/update_profile/presintation/bloc/update_profile_bloc.dart';
import 'package:movies/feature/update_profile/presintation/screens/widgets/avatar_menu.dart';
import 'package:movies/widgets/custom_button.dart';
import 'package:movies/widgets/custom_text_form_field.dart';
import '../../../../core/cache/cashe_helper.dart';

class UpdateProfileView extends StatefulWidget {
  const UpdateProfileView({super.key, this.currentName, this.currentAvatar});
  final String? currentName;
  final int? currentAvatar;

  @override
  State<UpdateProfileView> createState() => _UpdateProfileViewState();
}

class _UpdateProfileViewState extends State<UpdateProfileView> {
  final TextEditingController _nameController = TextEditingController();
  final TextEditingController _phoneController = TextEditingController();
  final TextEditingController _emailController = TextEditingController();

  final List<String> avatars = [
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

  int? selectedAvatar;
  final GlobalKey<FormState> _globalKey = GlobalKey<FormState>();

  void _pickeAvatar() {
    showModalBottomSheet(
      context: context,
      backgroundColor: ColorPallete.scaffoldBackgroundColor,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(20)),
      ),
      builder: (_) {
        return Padding(
          padding: const EdgeInsets.all(16),
          child: GridView.builder(
            gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
              crossAxisCount: 3,
              crossAxisSpacing: 12,
              mainAxisSpacing: 12,
            ),
            itemCount: avatars.length,
            itemBuilder: (context, index) {
              return AvatarMenu(
                avatarPath: avatars[index],
                isSelected: selectedAvatar == index,
                onTap: () {
                  setState(() {
                    selectedAvatar = index;
                  });
                  CacheHelper.saveInt('selectedAvatar', index);
                  Navigator.pop(context);
                },
              );
            },
          ),
        );
      },
    );
  }

  @override
  void initState() {
    super.initState();
    _loadSelectedAvatar();
    _loadData();
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    return SafeArea(
      child: Scaffold(
        backgroundColor: const Color(0xFF121312), // اسود
        body: BlocProvider(
          create: (BuildContext context) => getIt<UpdateProfileBloc>(),
          child: Padding(
            padding: EdgeInsets.all(16.r),
            child: Form(
              key: _globalKey,
              child: SingleChildScrollView(
                physics: const ClampingScrollPhysics(),
                child: BlocConsumer<UpdateProfileBloc, UpdateProfileState>(
                  listener: (context, state) {
                    if (state.updateRequestState == RequestState.success) {
                      Navigator.pop(context, {
                        'name': _nameController.text,
                        'avatarIndex': selectedAvatar,
                      });
                    }
                    if (state.deleteRequestState == RequestState.loading) {
                      print("Deleteing Profile.......");
                    } else if (state.deleteRequestState == RequestState.success) {
                      print("Profile deleted Successfully");
                      Navigator.pop(context);
                    } else if (state.deleteRequestState == RequestState.error) {
                      print("Profile deleted failed ${state.deletefailure}");
                    }
                  },
                  builder: (context, state) {
                    return Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Align(
                          alignment: Alignment.center,
                          child: Bounceable(
                            onTap: _pickeAvatar,
                            child: CircleAvatar(
                              radius: 60.r,
                              backgroundImage: selectedAvatar != null
                                  ? AssetImage(avatars[selectedAvatar!])
                                  : null,
                              child: selectedAvatar == null
                                  ? const Icon(Icons.person, size: 50)
                                  : null,
                            ),
                          ),
                        ),
                        SizedBox(height: 35.h),
                        CustomTextFormField(
                          onTap: () async {
                            await CacheHelper.saveString(
                                "name", _nameController.text);
                          },
                          validator: (value) {
                            if (value == null || value.isEmpty) {
                              return "Enter Your Name";
                            }
                            final RegExp name = RegExp('[a-zA-Z]');
                            if (!name.hasMatch(value)) {
                              return "Invalid Name";
                            }
                            return null;
                          },
                          textEditingController: _nameController,
                          prefixIcon: Icon(Icons.person, color: Colors.white),
                          text: "Name",
                          textInputType: TextInputType.text,
                        ),
                        SizedBox(height: 20.h),
                        CustomTextFormField(
                          onTap: () async {
                            await CacheHelper.saveString(
                                "email", _emailController.text);
                          },
                          textInputType: TextInputType.emailAddress,
                          textEditingController: _emailController,
                          prefixIcon: Icon(Icons.email, color: Colors.white),
                          text: "Email",
                          validator: (value) {
                            if (value == null || value.isEmpty) {
                              return "Enter Your Email";
                            }
                            final emailRegExp = RegExp(
                              r'^[\w-\.]+@([\w-]+\.)+[\w-]{2,4}$',
                            );
                            if (!emailRegExp.hasMatch(value)) {
                              return "Invalid Email";
                            }
                            return null;
                          },
                        ),
                        SizedBox(height: 30.h),
                        GestureDetector(
                          onTap: () {
                            Navigator.push(
                              context,
                              MaterialPageRoute(
                                builder: (context) => const ResetPasswordView(),
                              ),
                            );
                          },
                          child: Text(
                            "Reset Password",
                            style: theme.textTheme.headlineSmall!.copyWith(
                              color: Colors.white,
                              decoration: TextDecoration.underline,
                            ),
                          ),
                        ),
                        SizedBox(height: 160.h),
                        CustomButton(
                          onTap: () {
                            BlocProvider.of<UpdateProfileBloc>(context).add(
                                DeleteProfileEvent());
                          },
                          text: "Delete Account",
                          color: Colors.red,
                          textColor: Colors.white,
                        ),
                        SizedBox(height: 20.h),
                        CustomButton(
                          text: "Update Data",
                          color: ColorPallete.primaryColor,
                          onTap: () {
                            if (_globalKey.currentState!.validate()) {
                              BlocProvider.of<UpdateProfileBloc>(context).add(
                                UpdateBtnEvent(
                                  phone: _phoneController.text,
                                  name: _nameController.text,
                                  avaterId: selectedAvatar,
                                  email: _emailController.text,
                                ),
                              );
                            }
                          },
                        ),
                      ],
                    );
                  },
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }

  void _loadSelectedAvatar() {
    final avatarIndex = CacheHelper.getInt('selectedAvatar');
    if (avatarIndex != null) {
      setState(() {
        selectedAvatar = avatarIndex;
      });
    } else if (widget.currentAvatar != null) {
      selectedAvatar = widget.currentAvatar;
    }
  }

  void _loadData() {
    final savedName = CacheHelper.getString('name');
    if (savedName != null && savedName.isNotEmpty) {
      _nameController.text = savedName;
    } else if (widget.currentName != null) {
      _nameController.text = widget.currentName!;
    }
    final savedEmail = CacheHelper.getString('email');
    if (savedEmail != null) {
      _emailController.text = savedEmail;
    }
  }
}
