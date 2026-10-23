import 'package:flutter/material.dart';

import '../models/education.dart';
import '../models/user_challenge.dart';
import '../repositories/challenges_repository.dart';
import '../repositories/education_repository.dart';
import '../theme/app_colors.dart';
import '../widgets/eco_card.dart';
import '../widgets/mock_data_banner.dart';
import 'article_detail_screen.dart';

class EducationScreen extends StatefulWidget {
  const EducationScreen({super.key});

  @override
  State<EducationScreen> createState() => _EducationScreenState();
}

class _EducationScreenState extends State<EducationScreen> {
  final _repo = EducationRepository();
  final _challengesRepo = ChallengesRepository();
  List<EducationArticle> _articles = [];
  List<UserChallenge> _myChallenges = [];
  List<EducationChallenge> _activeChallenges = [];
  bool _loading = true;
  bool _joining = false;

  @override
  void initState() {
    super.initState();
    _load();
  }

  Future<void> _load() async {
    final articlesResult = await _repo.fetchArticles();
    final activeResult = await _repo.fetchActiveChallenges();
    final mineResult = await _challengesRepo.fetchMine();
    if (!mounted) return;
    setState(() {
      _articles = articlesResult.data;
      _activeChallenges = activeResult.data;
      _myChallenges = mineResult.data;
      _loading = false;
    });
    if (articlesResult.usedMock ||
        activeResult.usedMock ||
        mineResult.usedMock) {
      showMockDataBanner(context);
    }
  }

  Future<void> _joinChallenge(EducationChallenge challenge) async {
    final id = challenge.id;
    if (id == null) return;
    setState(() => _joining = true);
    final ok = await _challengesRepo.join(id);
    if (!mounted) return;
    setState(() => _joining = false);
    if (ok) {
      await _load();
      if (!mounted) return;
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text('Te uniste al reto "${challenge.title}"')),
      );
    } else {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('No se pudo unir al reto.')),
      );
    }
  }

  Set<String?> get _joinedIds =>
      _myChallenges.map((c) => c.challenge.id).toSet();

  @override
  Widget build(BuildContext context) {
    if (_loading) {
      return const Scaffold(
        body: Center(child: CircularProgressIndicator()),
      );
    }

    final tip = _articles.isNotEmpty
        ? _articles.first.excerpt
        : 'Separa tus residuos correctamente.';

    final availableToJoin = _activeChallenges
        .where((c) => c.id != null && !_joinedIds.contains(c.id))
        .toList();

    return Scaffold(
      appBar: AppBar(title: const Text('Educación ambiental')),
      body: ListView(
        padding: const EdgeInsets.all(20),
        children: [
          Container(
            padding: const EdgeInsets.all(20),
            decoration: BoxDecoration(
              gradient: const LinearGradient(
                colors: [AppColors.primary, AppColors.primaryLight],
                begin: Alignment.topLeft,
                end: Alignment.bottomRight,
              ),
              borderRadius: BorderRadius.circular(16),
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  children: [
                    const Icon(Icons.wb_sunny_outlined, color: Colors.white),
                    const SizedBox(width: 8),
                    Text(
                      'Consejo del día',
                      style: Theme.of(context).textTheme.titleMedium?.copyWith(
                            color: Colors.white,
                            fontWeight: FontWeight.w800,
                          ),
                    ),
                  ],
                ),
                const SizedBox(height: 12),
                Text(
                  tip,
                  style: const TextStyle(color: Colors.white, height: 1.5),
                ),
              ],
            ),
          ),
          const SizedBox(height: 20),
          Text(
            'Artículos',
            style: Theme.of(context).textTheme.titleMedium?.copyWith(
                  fontWeight: FontWeight.w800,
                ),
          ),
          const SizedBox(height: 12),
          ..._articles.map((article) {
            return Padding(
              padding: const EdgeInsets.only(bottom: 12),
              child: EcoCard(
                onTap: () async {
                  var resolved = article;
                  if (resolved.content.isEmpty) {
                    final fetched =
                        await _repo.fetchArticleBySlug(resolved.slug);
                    if (fetched != null) resolved = fetched;
                  }
                  if (!context.mounted) return;
                  Navigator.of(context).push(
                    MaterialPageRoute(
                      builder: (_) => ArticleDetailScreen(article: resolved),
                    ),
                  );
                },
                child: Row(
                  children: [
                    Container(
                      padding: const EdgeInsets.all(12),
                      decoration: BoxDecoration(
                        color: AppColors.primary.withValues(alpha: 0.1),
                        borderRadius: BorderRadius.circular(12),
                      ),
                      child: const Icon(
                        Icons.menu_book_outlined,
                        color: AppColors.primary,
                      ),
                    ),
                    const SizedBox(width: 16),
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            article.title,
                            style: const TextStyle(fontWeight: FontWeight.w700),
                          ),
                          Text(
                            article.excerpt,
                            style: const TextStyle(
                              color: AppColors.textSecondary,
                              fontSize: 13,
                            ),
                          ),
                        ],
                      ),
                    ),
                    const Icon(Icons.chevron_right, color: AppColors.textSecondary),
                  ],
                ),
              ),
            );
          }),
          if (_myChallenges.isNotEmpty) ...[
            const SizedBox(height: 8),
            Text(
              'Mis retos',
              style: Theme.of(context).textTheme.titleMedium?.copyWith(
                    fontWeight: FontWeight.w800,
                  ),
            ),
            const SizedBox(height: 12),
            ..._myChallenges.map(_buildMyChallengeCard),
          ],
          if (availableToJoin.isNotEmpty) ...[
            const SizedBox(height: 8),
            Text(
              'Retos disponibles',
              style: Theme.of(context).textTheme.titleMedium?.copyWith(
                    fontWeight: FontWeight.w800,
                  ),
            ),
            const SizedBox(height: 12),
            ...availableToJoin.map((challenge) {
              return Padding(
                padding: const EdgeInsets.only(bottom: 12),
                child: EcoCard(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        challenge.title,
                        style: Theme.of(context).textTheme.titleMedium?.copyWith(
                              fontWeight: FontWeight.w800,
                            ),
                      ),
                      const SizedBox(height: 8),
                      Text(challenge.description),
                      const SizedBox(height: 8),
                      Text(
                        'Recompensa: ${challenge.rewardPoints} puntos',
                        style: const TextStyle(
                          color: AppColors.textSecondary,
                          fontSize: 13,
                        ),
                      ),
                      const SizedBox(height: 12),
                      ElevatedButton(
                        onPressed: _joining ? null : () => _joinChallenge(challenge),
                        child: _joining
                            ? const SizedBox(
                                width: 20,
                                height: 20,
                                child: CircularProgressIndicator(strokeWidth: 2),
                              )
                            : const Text('Unirme al reto'),
                      ),
                    ],
                  ),
                ),
              );
            }),
          ],
        ],
      ),
    );
  }

  Widget _buildMyChallengeCard(UserChallenge userChallenge) {
    final challenge = userChallenge.challenge;
    final progress = userChallenge.progressRatio;
    return Padding(
      padding: const EdgeInsets.only(bottom: 12),
      child: EcoCard(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                Expanded(
                  child: Text(
                    challenge.title,
                    style: Theme.of(context).textTheme.titleMedium?.copyWith(
                          fontWeight: FontWeight.w800,
                        ),
                  ),
                ),
                if (userChallenge.isCompleted)
                  const Chip(
                    label: Text('Completado'),
                    backgroundColor: AppColors.success,
                    labelStyle: TextStyle(color: Colors.white, fontSize: 12),
                    visualDensity: VisualDensity.compact,
                  ),
              ],
            ),
            const SizedBox(height: 8),
            Text(challenge.description),
            const SizedBox(height: 12),
            Semantics(
              label: 'Progreso del reto',
              value: '${(progress * 100).round()}%',
              child: LinearProgressIndicator(
                value: progress,
                backgroundColor: AppColors.primary.withValues(alpha: 0.15),
                color: AppColors.primary,
                borderRadius: BorderRadius.circular(8),
              ),
            ),
            const SizedBox(height: 8),
            Text(
              '${userChallenge.progress} / ${challenge.targetCount} · Recompensa: ${challenge.rewardPoints} puntos',
              style: const TextStyle(
                color: AppColors.textSecondary,
                fontSize: 13,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
