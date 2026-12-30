import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../core/database/app_database.dart';
import '../../core/localization/app_strings.dart';
import '../../core/providers/app_providers.dart';
import '../../core/theme/app_tokens.dart';
import '../../shared/widgets/manuscript_components.dart';
import '../catalog/mezmur_details_screen.dart';

class FavoritesScreen extends ConsumerStatefulWidget {
  const FavoritesScreen({super.key});

  @override
  ConsumerState<FavoritesScreen> createState() => _FavoritesScreenState();
}

class _FavoritesScreenState extends ConsumerState<FavoritesScreen> {
  List<Mezmur> _favorites = [];

  @override
  void initState() {
    super.initState();
    _load();
  }

  Future<void> _load() async {
    final favs = await ref.read(mezmurRepositoryProvider).getFavoriteMezmurs();
    if (mounted) setState(() => _favorites = favs);
  }

  @override
  Widget build(BuildContext context) {
    final strings = AppStrings(ref.watch(settingsProvider).languageCode);

    return Scaffold(
      appBar: AppBar(title: Text(strings.navFavorites)),
      body: RefreshIndicator(
        onRefresh: _load,
        child: _favorites.isEmpty
            ? ListView(
                children: const [
                  SizedBox(height: 74),
                  ManuscriptEmptyState(
                    icon: Icons.favorite_border,
                    title: 'Your favorites will live here',
                    message:
                        'Save a mezmur while reading to keep it close, even offline.',
                  ),
                ],
              )
            : ListView.builder(
                padding: const EdgeInsets.all(AppTokens.spaceMd),
                itemCount: _favorites.length,
                itemBuilder: (context, index) {
                  final m = _favorites[index];
                  return Card(
                    margin: const EdgeInsets.only(bottom: 8),
                    child: ListTile(
                      title: Text(m.primaryTitle),
                      trailing: IconButton(
                        icon: const Icon(
                          Icons.favorite,
                          color: AppTokens.traditionalBurgundy,
                        ),
                        onPressed: () async {
                          await ref
                              .read(mezmurRepositoryProvider)
                              .toggleFavorite(m.id);
                          await _load();
                        },
                      ),
                      onTap: () {
                        Navigator.of(context)
                            .push(
                              MaterialPageRoute(
                                builder: (_) =>
                                    MezmurDetailsScreen(mezmurId: m.id),
                              ),
                            )
                            .then((_) => _load());
                      },
                    ),
                  );
                },
              ),
      ),
    );
  }
}
