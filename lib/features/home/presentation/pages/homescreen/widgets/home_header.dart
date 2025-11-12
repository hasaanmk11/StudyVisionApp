import 'package:app/features/home/presentation/pages/homescreen/widgets/dysplay_user_name.dart';
import 'package:app/features/home/presentation/pages/homescreen/widgets/welcome_user_text.dart';
import 'package:app/features/home/presentation/pages/profilescreen/bloc/profile_bloc_bloc.dart';
import 'package:flutter/material.dart' show CircularProgressIndicator, Colors;
import 'package:flutter/widgets.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:google_fonts/google_fonts.dart' show GoogleFonts;

class UserHeader extends StatelessWidget {
  const UserHeader();

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        BlocBuilder<ProfileBlocBloc, ProfileBlocState>(
          builder: (context, state) {
            if (state is ProfileBlocInitial) {
              context.read<ProfileBlocBloc>().add(GetUserInfo());
            }
            if (state is ProfileBlocLoading) {
              return const CircularProgressIndicator(color: Colors.white);
            } else if (state is ProfileBlocLoaded) {
              return DysplayuserName(name: state.user.name);
            } else if (state is ProfileBlocError) {
              return Text(
                state.message,
                style: GoogleFonts.poppins(
                  color: Colors.red,
                  fontSize: 16,
                  fontWeight: FontWeight.bold,
                ),
              );
            } else {
              return const DysplayUserText();
            }
          },
        ),
        const SizedBox(height: 6),
        Text(
          "Ready to continue your learning journey?",
          style: GoogleFonts.poppins(color: Colors.grey[400], fontSize: 14),
        ),
      ],
    );
  }
}
