import 'package:material_ui/material_ui.dart';
import 'package:mockup/mockup.dart';

import '../widgets/demo_widgets.dart';

/// Demonstrates infinite scrolling against a simulated backend:
/// paginated loading with latency, random failures and retry.
class ApiSimulationScreen extends StatefulWidget {
  const ApiSimulationScreen({super.key});

  @override
  State<ApiSimulationScreen> createState() => _ApiSimulationScreenState();
}

class _ApiSimulationScreenState extends State<ApiSimulationScreen> {
  static const _pageSize = 10;
  static const _totalUsers = 60;
  static const _failureRate = 0.2;

  final _users = <UserModel>[];
  final _scrollController = ScrollController();
  int? _nextPage = 1;
  bool _loading = false;
  String? _error;

  @override
  void initState() {
    super.initState();
    _scrollController.addListener(() {
      final position = _scrollController.position;
      if (position.pixels >= position.maxScrollExtent - 200) _loadNextPage();
    });
    // The first build hasn't happened yet, so no setState is needed.
    _loading = true;
    _fetch(1);
  }

  @override
  void dispose() {
    _scrollController.dispose();
    super.dispose();
  }

  Future<void> _loadNextPage() async {
    final page = _nextPage;
    if (_loading || page == null) return;
    setState(() {
      _loading = true;
      _error = null;
    });
    await _fetch(page);
  }

  Future<void> _fetch(int page) async {
    try {
      final result = await Mockup.user.fetchPage(
        page,
        pageSize: _pageSize,
        totalItems: _totalUsers,
        failureRate: _failureRate,
      );
      if (!mounted) return;
      setState(() {
        _users.addAll(result.items);
        _nextPage = result.nextPage;
      });
    } on MockupException catch (e) {
      if (!mounted) return;
      setState(() => _error = e.message);
    } finally {
      if (mounted) setState(() => _loading = false);
    }
  }

  Future<void> _refresh() async {
    setState(() {
      _users.clear();
      _nextPage = 1;
    });
    await _loadNextPage();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('API Simulation')),
      body: RefreshIndicator(
        onRefresh: _refresh,
        child: ListView.builder(
          controller: _scrollController,
          physics: const AlwaysScrollableScrollPhysics(),
          itemCount: _users.length + 2,
          itemBuilder: (context, index) {
            if (index == 0) {
              return const CodeBanner(
                'Mockup.user.fetchPage(page, pageSize: 10, failureRate: 0.2)',
                note:
                    'Like a real server: each page takes half a second, '
                    'and 2 in 10 requests fail on purpose. Scroll down to '
                    'load more. Pull down to start again.',
              );
            }
            final i = index - 1;
            if (i < _users.length) {
              final user = _users[i];
              final name = '${user.firstName} ${user.lastName}';
              return ListTile(
                leading: MockAvatar(name: name),
                title: Text(name),
                subtitle: Text(user.occupation ?? ''),
                trailing: Text(
                  '#${i + 1}',
                  style: Theme.of(context).textTheme.labelLarge,
                ),
              );
            }
            return _buildFooter();
          },
        ),
      ),
    );
  }

  Widget _buildFooter() {
    final Widget child;
    if (_error != null) {
      final scheme = Theme.of(context).colorScheme;
      child = Card(
        color: scheme.errorContainer,
        child: Padding(
          padding: const EdgeInsets.all(12),
          child: Row(
            children: [
              Icon(Icons.cloud_off, color: scheme.onErrorContainer),
              const SizedBox(width: 12),
              Expanded(
                child: Text(
                  _error!,
                  style: TextStyle(color: scheme.onErrorContainer),
                ),
              ),
              FilledButton.tonal(
                onPressed: _loadNextPage,
                child: const Text('Retry'),
              ),
            ],
          ),
        ),
      );
    } else if (_loading) {
      child = const CircularProgressIndicator();
    } else if (_nextPage == null) {
      child = Text('All ${_users.length} users loaded');
    } else {
      child = const SizedBox.shrink();
    }
    return Padding(
      padding: const EdgeInsets.all(16),
      child: Center(child: child),
    );
  }
}
