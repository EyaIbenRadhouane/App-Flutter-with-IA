import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:nutrition/features/analysis/screens/camera_screen.dart';
import 'package:nutrition/features/auth/screens/account_screen.dart';
import 'package:nutrition/features/history/services/history_service.dart';
import 'package:nutrition/models/food_model.dart';
import 'package:nutrition/core/services/error_handler.dart';
import 'package:nutrition/widgets/home_widgets.dart';
import 'package:nutrition/features/home/services/home_logic.dart';
import '../../auth/providers/auth_provider.dart';

// ─────────────────────────────────────────────────────────────────────────────
// Provider pour l'historique des aliments
// ─────────────────────────────────────────────────────────────────────────────
final historyProvider = StreamProvider<List<FoodModel>>((ref) {
  final user = ref.watch(currentUserProvider).value;
  if (user == null) return Stream.value([]);
  return HistoryService().getHistory();
});

// ─────────────────────────────────────────────────────────────────────────────
// Widget Principal
// ─────────────────────────────────────────────────────────────────────────────
class HomeScreen extends ConsumerStatefulWidget {
  const HomeScreen({super.key});

  @override
  ConsumerState<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends ConsumerState<HomeScreen> {
  int _currentIndex = 0;

  @override
  void initState() {
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    final user = ref.watch(currentUserProvider).value;
    return Scaffold(
      backgroundColor: const Color(0xFFF5F5F5),
      body: SafeArea(child: _buildContent(context, user)),
      bottomNavigationBar: _buildNavigationBar(context),
    );
  }

  // ─────────────────────────────────────────────────────────────────────────
  // Navigation Bar
  // ─────────────────────────────────────────────────────────────────────────
  Widget _buildNavigationBar(BuildContext context) {
    return BottomNavigationBar(
      currentIndex: _currentIndex,
      selectedItemColor: const Color(0xFF1B5E20),
      unselectedItemColor: Colors.grey,
      type: BottomNavigationBarType.fixed,
      backgroundColor: Colors.white,
      elevation: 8,
      onTap: (index) {
        if (index == 1) {
          setState(() => _currentIndex = 1);
          Navigator.push(
            context,
            MaterialPageRoute(builder: (_) => const CameraScreen()),
          ).then((_) {
            if (!mounted) return;
            setState(() => _currentIndex = 0);
          });
          return;
        }
        setState(() => _currentIndex = index);
      },
      items: const [
        BottomNavigationBarItem(
          icon: Icon(Icons.home_outlined),
          activeIcon: Icon(Icons.home, color: Color(0xFF1B5E20)),
          label: 'Home',
        ),
        BottomNavigationBarItem(
          icon: Icon(Icons.camera_alt_outlined),
          activeIcon: Icon(Icons.camera_alt, color: Color(0xFF1B5E20)),
          label: 'Camera',
        ),
        BottomNavigationBarItem(
          icon: Icon(Icons.person_outline),
          activeIcon: Icon(Icons.person, color: Color(0xFF1B5E20)),
          label: 'Account',
        ),
      ],
    );
  }

  // ─────────────────────────────────────────────────────────────────────────
  // Router - Bascule entre les pages
  // ─────────────────────────────────────────────────────────────────────────
  Widget _buildContent(BuildContext context, User? user) {
    if (_currentIndex == 2) {
      return AccountScreen(
        user: user,
        onBack: () => setState(() => _currentIndex = 0),
        onSignOut: () => HomeLogic.signOut(context),
      );
    }
    return _buildHomePage(context, user);
  }

  // ─────────────────────────────────────────────────────────────────────────
  // Page Principale - Historique
  // ─────────────────────────────────────────────────────────────────────────
  Widget _buildHomePage(BuildContext context, User? user) {
    final historyAsync = ref.watch(historyProvider);
    final userName = user?.email?.split('@')[0] ?? 'User';

    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 20),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const SizedBox(height: 20),
          HomeHeader(
            userName: userName,
            onSignOut: () => HomeLogic.signOut(context),
          ),
          const SizedBox(height: 28),

          // Titre + Bouton tout supprimer
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              const Text(
                'Historique',
                style: TextStyle(
                  fontSize: 18,
                  fontWeight: FontWeight.bold,
                  color: Color(0xFF1A1A1A),
                ),
              ),
              historyAsync.when(
                data: (items) => items.isNotEmpty
                    ? IconButton(
                        tooltip: 'Tout supprimer',
                        onPressed: () => HomeLogic.deleteAllItems(context, items),
                        icon: const Icon(Icons.delete_sweep_rounded, color: Colors.red),
                      )
                    : const SizedBox.shrink(),
                loading: () => const SizedBox.shrink(),
                error: (_, __) => const SizedBox.shrink(),
              ),
            ],
          ),
          const SizedBox(height: 12),

          // Liste d'historique
          Expanded(
            child: historyAsync.when(
              loading: () => const HistoryLoadingState(),
              error: (e, _) => HistoryErrorState(
                errorMessage: ErrorHandler.getErrorMessage(e),
              ),
              data: (items) {
                if (items.isEmpty) return const HistoryEmptyState();
                return ListView.separated(
                  itemCount: items.length,
                  separatorBuilder: (_, __) => const SizedBox(height: 12),
                  padding: const EdgeInsets.only(bottom: 20),
                  itemBuilder: (ctx, i) => FoodCard(
                    food: items[i],
                    onDelete: () => HomeLogic.deleteItem(context, items[i]),
                    onSwipe: () async {
                      await HistoryService().deleteScan(items[i].id);
                      if (context.mounted) {
                        ErrorHandler.showSuccessSnackBar(context, 'Aliment supprimé');
                      }
                    },
                  ),
                );
              },
            ),
          ),
        ],
      ),
    );
  }
}