import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'cubit/booking_cubit.dart';
import 'cubit/booking_state.dart';
import 'models/booking.dart';
import 'screens/patient_screen.dart';
import 'screens/reasons_screen.dart';
import 'screens/vet_selection_screen.dart';
import 'screens/otp_screen.dart';
import 'screens/success_screen.dart';
import 'theme/app_theme.dart';
import 'widgets/booking_progress.dart';

void main() {
  runApp(const ModernVetBookingApp());
}

class ModernVetBookingApp extends StatelessWidget {
  const ModernVetBookingApp({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (_) => BookingCubit(),
      child: MaterialApp(
        title: 'ModernVet Booking',
        debugShowCheckedModeBanner: false,
        theme: AppTheme.theme,
        home: const BookingPage(),
      ),
    );
  }
}

class BookingPage extends StatelessWidget {
  const BookingPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: BlocBuilder<BookingCubit, BookingState>(
        buildWhen: (prev, curr) => prev.currentScreen != curr.currentScreen,
        builder: (context, state) {
          return Center(
            child: ConstrainedBox(
              constraints: const BoxConstraints(maxWidth: 480),
              child: CustomScrollView(
                slivers: [
                  // Header
                  SliverToBoxAdapter(
                    child: Container(
                      padding: const EdgeInsets.fromLTRB(24, 48, 24, 20),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          // Logo & brand
                          Row(
                            children: [
                              Container(
                                width: 36,
                                height: 36,
                                decoration: BoxDecoration(
                                  gradient: const LinearGradient(
                                    begin: Alignment.topLeft,
                                    end: Alignment.bottomRight,
                                    colors: [
                                      AppColors.gradientStart,
                                      AppColors.gradientEnd,
                                    ],
                                  ),
                                  borderRadius: BorderRadius.circular(10),
                                ),
                                alignment: Alignment.center,
                                child: const Icon(
                                  Icons.pets,
                                  color: Colors.white,
                                  size: 20,
                                ),
                              ),
                              const SizedBox(width: 10),
                              Text(
                                'ModernVet',
                                style: Theme.of(context)
                                    .textTheme
                                    .titleLarge
                                    ?.copyWith(
                                      color: AppColors.primary,
                                      fontWeight: FontWeight.w800,
                                    ),
                              ),
                            ],
                          ),
                          const SizedBox(height: 16),
                          // Progress
                          BookingProgress(currentScreen: state.currentScreen),
                        ],
                      ),
                    ),
                  ),

                  // Screen content
                  SliverToBoxAdapter(
                    child: Padding(
                      padding: const EdgeInsets.fromLTRB(24, 0, 24, 40),
                      child: AnimatedSwitcher(
                        duration: const Duration(milliseconds: 300),
                        switchInCurve: Curves.easeOut,
                        switchOutCurve: Curves.easeIn,
                        transitionBuilder: (child, animation) {
                          return FadeTransition(
                            opacity: animation,
                            child: SlideTransition(
                              position: Tween<Offset>(
                                begin: const Offset(0.05, 0),
                                end: Offset.zero,
                              ).animate(animation),
                              child: child,
                            ),
                          );
                        },
                        child: KeyedSubtree(
                          key: ValueKey(state.currentScreen),
                          child: _buildScreen(state.currentScreen),
                        ),
                      ),
                    ),
                  ),
                ],
              ),
            ),
          );
        },
      ),
    );
  }

  Widget _buildScreen(ScreenType screen) {
    switch (screen) {
      case ScreenType.patient:
        return const PatientScreen();
      case ScreenType.reasons:
        return const ReasonsScreen();
      case ScreenType.vetSelection:
        return const VetSelectionScreen();
      case ScreenType.otp:
        return const OtpScreen();
      case ScreenType.success:
        return const SuccessScreen();
    }
  }
}
