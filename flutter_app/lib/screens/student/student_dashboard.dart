import 'package:flutter/material.dart';
import '../../models/notice_model.dart';
import '../../services/api_service.dart';
import '../../services/auth_service.dart';
import '../../widgets/notice_card.dart';
import '../auth/role_selection_screen.dart'; // Add this import

class StudentDashboard extends StatefulWidget {
  const StudentDashboard({super.key});

  @override
  State<StudentDashboard> createState() => _StudentDashboardState();
}

class _StudentDashboardState extends State<StudentDashboard> {
  final ApiService _apiService = ApiService();
  final AuthService _authService = AuthService();
  List<Notice> _notices = [];
  List<Notice> _filteredNotices = [];
  bool _isLoading = true;
  String _selectedCategory = 'all';
  final List<String> _categories = [
    'all',
    'academic',
    'event',
    'exam',
    'general'
  ];

  @override
  void initState() {
    super.initState();
    _loadNotices();
  }

  Future<void> _loadNotices() async {
    try {
      final notices = await _apiService.getNotices();
      if (mounted) {
        setState(() {
          _notices = notices;
          _filteredNotices = notices;
          _isLoading = false;
        });
      }
    } catch (e) {
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(content: Text('Failed to load notices: $e')),
        );
        setState(() {
          _isLoading = false;
        });
      }
    }
  }

  void _filterNotices(String category) {
    setState(() {
      _selectedCategory = category;
      if (category == 'all') {
        _filteredNotices = _notices;
      } else {
        _filteredNotices = _notices
            .where((notice) => notice.category == category)
            .toList();
      }
    });
  }

  Future<void> _logout() async {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text('Logout'),
        content: const Text('Are you sure you want to logout?'),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: const Text('Cancel'),
          ),
          TextButton(
            onPressed: () async {
              Navigator.pop(context);
              await _authService.logout();
              if (mounted) {
                Navigator.pushAndRemoveUntil(
                  context,
                  MaterialPageRoute(builder: (context) => const RoleSelectionScreen()),
                  (route) => false,
                );
              }
            },
            child: const Text(
              'Logout',
              style: TextStyle(color: Colors.red),
            ),
          ),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('College Notices'),
        backgroundColor: Colors.blue,
        foregroundColor: Colors.white,
        actions: [
          IconButton(
            icon: const Icon(Icons.refresh),
            onPressed: _loadNotices,
            tooltip: 'Refresh',
          ),
          IconButton(
            icon: const Icon(Icons.logout),
            onPressed: _logout,
            tooltip: 'Logout',
          ),
        ],
      ),
      body: Column(
        children: [
          // Category Filter
          Padding(
            padding: const EdgeInsets.all(16.0),
            child: SingleChildScrollView(
              scrollDirection: Axis.horizontal,
              child: Row(
                children: _categories.map((category) {
                  return Padding(
                    padding: const EdgeInsets.only(right: 8.0),
                    child: FilterChip(
                      label: Text(
                        category == 'all' ? 'All' : category,
                        style: TextStyle(
                          color: _selectedCategory == category
                              ? Colors.white
                              : Colors.black,
                        ),
                      ),
                      selected: _selectedCategory == category,
                      onSelected: (selected) => _filterNotices(category),
                      backgroundColor: Colors.grey[300],
                      selectedColor: Colors.blue,
                    ),
                  );
                }).toList(),
              ),
            ),
          ),
          // Notices List
          Expanded(
            child: _isLoading
                ? const Center(child: CircularProgressIndicator())
                : _filteredNotices.isEmpty
                    ? const Center(
                        child: Column(
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            Icon(Icons.announcement, size: 64, color: Colors.grey),
                            SizedBox(height: 16),
                            Text(
                              'No notices available',
                              style: TextStyle(fontSize: 18, color: Colors.grey),
                            ),
                            SizedBox(height: 8),
                            Text(
                              'Pull down to refresh',
                              style: TextStyle(fontSize: 14, color: Colors.grey),
                            ),
                          ],
                        ),
                      )
                    : RefreshIndicator(
                        onRefresh: _loadNotices,
                        child: ListView.builder(
                          itemCount: _filteredNotices.length,
                          itemBuilder: (context, index) {
                            return NoticeCard(notice: _filteredNotices[index]);
                          },
                        ),
                      ),
          ),
        ],
      ),
    );
  }
}