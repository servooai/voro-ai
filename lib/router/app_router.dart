import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

// Screens
import 'package:voro_ai/features/splash/splash_screen.dart';
import 'package:voro_ai/features/onboarding/onboarding_screen.dart';
import 'package:voro_ai/features/auth/auth_screen.dart';
import 'package:voro_ai/features/home/home_screen.dart';
import 'package:voro_ai/features/home/navigation_shell.dart';
import 'package:voro_ai/features/search/search_screen.dart';
import 'package:voro_ai/features/document_vault/vault_screen.dart';
import 'package:voro_ai/features/settings/settings_screen.dart';
import 'package:voro_ai/features/categories/category_detail_screen.dart';
import 'package:voro_ai/features/collections/collections_screen.dart';
import 'package:voro_ai/features/collections/collection_detail_screen.dart';
import 'package:voro_ai/features/collections/create_collection_screen.dart';
import 'package:voro_ai/features/image_viewer/image_viewer_screen.dart';
import 'package:voro_ai/features/ai_assistant/assistant_screen.dart';
import 'package:voro_ai/features/notifications/notifications_screen.dart';
import 'package:voro_ai/features/document_vault/vault_lock_screen.dart';
import 'package:voro_ai/features/document_vault/document_detail_screen.dart';
import 'package:voro_ai/features/document_vault/add_document_screen.dart';
import 'package:voro_ai/features/settings/profile_screen.dart';
import 'package:voro_ai/features/settings/security_settings_screen.dart';
import 'package:voro_ai/features/settings/ai_settings_screen.dart';

final _rootNavigatorKey = GlobalKey<NavigatorState>();
final _shellNavigatorHomeKey = GlobalKey<NavigatorState>(debugLabel: 'home');
final _shellNavigatorSearchKey = GlobalKey<NavigatorState>(debugLabel: 'search');
final _shellNavigatorVaultKey = GlobalKey<NavigatorState>(debugLabel: 'vault');
final _shellNavigatorSettingsKey = GlobalKey<NavigatorState>(debugLabel: 'settings');

final appRouterProvider = Provider<GoRouter>((ref) {
  return GoRouter(
    navigatorKey: _rootNavigatorKey,
    initialLocation: '/',
    routes: [
      // Splash
      GoRoute(
        path: '/',
        parentNavigatorKey: _rootNavigatorKey,
        builder: (context, state) => const SplashScreen(),
      ),

      // Onboarding
      GoRoute(
        path: '/onboarding',
        parentNavigatorKey: _rootNavigatorKey,
        builder: (context, state) => const OnboardingScreen(),
      ),

      // Auth
      GoRoute(
        path: '/auth',
        parentNavigatorKey: _rootNavigatorKey,
        builder: (context, state) => const AuthScreen(),
      ),

      // Shell Route for bottom navigation
      StatefulShellRoute.indexedStack(
        parentNavigatorKey: _rootNavigatorKey,
        builder: (context, state, navigationShell) {
          return NavigationShell(navigationShell: navigationShell);
        },
        branches: [
          // Home Branch
          StatefulShellBranch(
            navigatorKey: _shellNavigatorHomeKey,
            routes: [
              GoRoute(
                path: '/home',
                builder: (context, state) => const HomeScreen(),
              ),
            ],
          ),

          // Search Branch
          StatefulShellBranch(
            navigatorKey: _shellNavigatorSearchKey,
            routes: [
              GoRoute(
                path: '/search',
                builder: (context, state) => const SearchScreen(),
              ),
            ],
          ),

          // Vault Branch
          StatefulShellBranch(
            navigatorKey: _shellNavigatorVaultKey,
            routes: [
              GoRoute(
                path: '/vault',
                builder: (context, state) => const VaultScreen(),
              ),
            ],
          ),

          // Settings Branch
          StatefulShellBranch(
            navigatorKey: _shellNavigatorSettingsKey,
            routes: [
              GoRoute(
                path: '/settings',
                builder: (context, state) => const SettingsScreen(),
              ),
            ],
          ),
        ],
      ),

      // Category Detail
      GoRoute(
        path: '/category/:id',
        parentNavigatorKey: _rootNavigatorKey,
        builder: (context, state) {
          final categoryId = state.pathParameters['id'] ?? '';
          return CategoryDetailScreen(categoryName: categoryId);
        },
      ),

      // Collections
      GoRoute(
        path: '/collections',
        parentNavigatorKey: _rootNavigatorKey,
        builder: (context, state) => const CollectionsScreen(),
      ),

      // Collection Detail
      GoRoute(
        path: '/collection/:id',
        parentNavigatorKey: _rootNavigatorKey,
        builder: (context, state) {
          final collectionId = state.pathParameters['id'] ?? '';
          return CollectionDetailScreen(collectionName: collectionId);
        },
      ),

      // Create Collection
      GoRoute(
        path: '/create-collection',
        parentNavigatorKey: _rootNavigatorKey,
        builder: (context, state) => const CreateCollectionScreen(),
      ),

      // Image Viewer
      GoRoute(
        path: '/image/:id',
        parentNavigatorKey: _rootNavigatorKey,
        builder: (context, state) {
          final imageId = state.pathParameters['id'] ?? '';
          return ImageViewerScreen(imageId: imageId);
        },
      ),

      // AI Assistant
      GoRoute(
        path: '/assistant',
        parentNavigatorKey: _rootNavigatorKey,
        builder: (context, state) => const AssistantScreen(),
      ),

      // Notifications
      GoRoute(
        path: '/notifications',
        parentNavigatorKey: _rootNavigatorKey,
        builder: (context, state) => const NotificationsScreen(),
      ),

      // Vault Lock
      GoRoute(
        path: '/vault-lock',
        parentNavigatorKey: _rootNavigatorKey,
        builder: (context, state) => const VaultLockScreen(),
      ),

      // Document Detail
      GoRoute(
        path: '/document/:id',
        parentNavigatorKey: _rootNavigatorKey,
        builder: (context, state) {
          final documentId = state.pathParameters['id'] ?? '';
          return DocumentDetailScreen(documentId: documentId);
        },
      ),

      // Add Document
      GoRoute(
        path: '/add-document',
        parentNavigatorKey: _rootNavigatorKey,
        builder: (context, state) => const AddDocumentScreen(),
      ),

      // Profile
      GoRoute(
        path: '/profile',
        parentNavigatorKey: _rootNavigatorKey,
        builder: (context, state) => const ProfileScreen(),
      ),

      // Security Settings
      GoRoute(
        path: '/security-settings',
        parentNavigatorKey: _rootNavigatorKey,
        builder: (context, state) => const SecuritySettingsScreen(),
      ),

      // AI Settings
      GoRoute(
        path: '/ai-settings',
        parentNavigatorKey: _rootNavigatorKey,
        builder: (context, state) => const AiSettingsScreen(),
      ),
    ],
  );
});




