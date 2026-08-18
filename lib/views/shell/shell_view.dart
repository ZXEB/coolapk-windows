import 'package:flutter/material.dart';
import '../../theme/app_colors.dart';
import '../../components/navigation/ember_sidebar.dart';
import '../../logic/models/feed_model.dart';
import '../home/home_feed_view.dart';
import '../feed_detail/feed_detail_view.dart';
import '../coolpic/coolpic_view.dart';
import '../search/search_view.dart';
import '../settings/settings_view.dart';

class ShellView extends StatefulWidget {
  const ShellView({super.key});

  @override
  State<ShellView> createState() => _ShellViewState();
}

class _ShellViewState extends State<ShellView> {
  int _selectedIndex = 0;
  FeedItem? _selectedFeed;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.background,
      body: Row(
        children: [
          // Fixed 256px Ember Studio Sidebar
          EmberSidebar(
            selectedIndex: _selectedIndex,
            onDestinationSelected: (index) {
              setState(() {
                _selectedIndex = index;
                _selectedFeed = null;
              });
            },
          ),

          // Main Responsive Content Area
          Expanded(
            child: _buildMainContent(),
          ),
        ],
      ),
    );
  }

  Widget _buildMainContent() {
    if (_selectedFeed != null) {
      return FeedDetailView(
        initialFeed: _selectedFeed!,
        onBack: () {
          setState(() => _selectedFeed = null);
        },
      );
    }

    switch (_selectedIndex) {
      case 0:
        return HomeFeedView(
          onFeedSelected: (feed) {
            setState(() => _selectedFeed = feed);
          },
        );
      case 1:
        return HomeFeedView(
          key: const ValueKey('hot_view'),
          onFeedSelected: (feed) {
            setState(() => _selectedFeed = feed);
          },
        );
      case 2:
        return const CoolpicView();
      case 3:
        return SearchView(
          onFeedSelected: (feed) {
            setState(() => _selectedFeed = feed);
          },
        );
      case 4:
        return const SettingsView();
      default:
        return const Center(child: Text('页面建设中'));
    }
  }
}
