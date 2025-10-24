import 'dart:async';
import 'package:flutter/material.dart';

void main() => runApp(const MaxApp());

class MaxApp extends StatelessWidget {
  const MaxApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'MAX',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        brightness: Brightness.dark,
        scaffoldBackgroundColor: const Color(0xFF0A0A0A),
        colorScheme: const ColorScheme.dark(
          primary: Color(0xFF0D46FF),
          secondary: Color(0xFF0080FF),
          surface: Color(0xFF121212),
        ),
        textTheme: const TextTheme(
          titleLarge: TextStyle(fontSize: 22, fontWeight: FontWeight.w800),
          titleMedium: TextStyle(fontSize: 18, fontWeight: FontWeight.w700),
          bodyMedium: TextStyle(fontSize: 14, height: 1.4),
        ),
        useMaterial3: true,
      ),
      home: const MobileHome(),
    );
  }
}

class MobileHome extends StatefulWidget {
  const MobileHome({super.key});

  @override
  State<MobileHome> createState() => _MobileHomeState();
}

class _MobileHomeState extends State<MobileHome> {
  final PageController _heroController = PageController();
  int _heroIndex = 0;
  Timer? _timer;
  int _bottomIndex = 0;

  final List<Map<String, dynamic>> _heroSlides = [
    {
      'title': 'HOUSE OF THE DRAGON',
      'subtitle': 'The Dance begins. War is coming.',
      'tag': 'NEW SEASON',
      'tagColor': const Color(0xFFFF0046),
      // picsum ensures CORS-friendly and fast loading
      'image': 'https://picsum.photos/seed/hotd/1200/800',
      'cta': 'Continue Watching',
    },
    {
      'title': 'THE LAST OF US',
      'subtitle': 'Survive together.',
      'tag': 'HBO ORIGINAL',
      'tagColor': const Color(0xFF0D46FF),
      'image': 'https://picsum.photos/seed/tlou/1200/800',
      'cta': 'Watch Now',
    },
    {
      'title': 'SUCCESSION',
      'subtitle': 'Every move matters.',
      'tag': 'EMMY® WINNER',
      'tagColor': const Color(0xFF0D46FF),
      'image': 'https://picsum.photos/seed/succession/1200/800',
      'cta': 'Go to Series',
    },
  ];

  final List<String> _pills = const [
    'For You',
    'Series',
    'Movies',
    'HBO',
    'Documentaries',
    'Latino',
  ];
  int _pillIndex = 0;

  final List<Map<String, dynamic>> _continueWatching = [
    {
      'title': 'Game of Thrones',
      'image': 'https://picsum.photos/seed/got/800/450',
      'progress': 0.62,
      'meta': 'S3 E7',
    },
    {
      'title': 'The Wire',
      'image': 'https://picsum.photos/seed/wire/800/450',
      'progress': 0.35,
      'meta': 'S2 E4',
    },
    {
      'title': 'Chernobyl',
      'image': 'https://picsum.photos/seed/chernobyl/800/450',
      'progress': 0.80,
      'meta': 'E4',
    },
  ];

  final List<Map<String, dynamic>> _hboSeries = [
    {
      'title': 'Euphoria',
      'image': 'https://picsum.photos/seed/euphoria/600/900',
      'badge': 'HBO Original',
    },
    {
      'title': 'The White Lotus',
      'image': 'https://picsum.photos/seed/lotus/600/900',
      'badge': 'Emmy Winner',
    },
    {
      'title': 'Barry',
      'image': 'https://picsum.photos/seed/barry/600/900',
      'badge': 'New Season',
    },
  ];

  final List<Map<String, dynamic>> _newAndTrending = [
    {
      'title': 'Dune: Part Two',
      'image': 'https://picsum.photos/seed/dune/800/450',
      'badge': 'New Movie',
    },
    {
      'title': 'The Regime',
      'image': 'https://picsum.photos/seed/regime/800/450',
      'badge': 'New',
    },
    {
      'title': 'The Sympathizer',
      'image': 'https://picsum.photos/seed/sympathizer/800/450',
      'badge': 'New',
    },
  ];

  @override
  void initState() {
    super.initState();
    _timer = Timer.periodic(const Duration(seconds: 5), (t) {
      if (!mounted) return;
      _heroIndex = (_heroIndex + 1) % _heroSlides.length;
      _heroController.animateToPage(
        _heroIndex,
        duration: const Duration(milliseconds: 600),
        curve: Curves.easeInOut,
      );
    });
  }

  @override
  void dispose() {
    _timer?.cancel();
    _heroController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      extendBodyBehindAppBar: true,
      body: SafeArea(
        top: false,
        child: CustomScrollView(
          slivers: [
            // Solid, pinned header so no solapamiento
            SliverAppBar(
              pinned: true,
              backgroundColor: const Color(0xCC0A0A0A),
              elevation: 0,
              title: Row(
                children: [
                  Container(
                    padding: const EdgeInsets.symmetric(
                      horizontal: 10,
                      vertical: 4,
                    ),
                    decoration: BoxDecoration(
                      gradient: const LinearGradient(
                        colors: [Color(0xFF0D46FF), Color(0xFF0080FF)],
                      ),
                      borderRadius: BorderRadius.circular(6),
                    ),
                    child: const Text(
                      'max',
                      style: TextStyle(
                        fontSize: 22,
                        fontWeight: FontWeight.w900,
                        letterSpacing: -0.5,
                      ),
                    ),
                  ),
                ],
              ),
            ),

            // Pills en header separado y pegado
            SliverPersistentHeader(
              pinned: true,
              delegate: _PillsHeaderDelegate(
                minExtent: 48,
                maxExtent: 48,
                child: Container(
                  color: const Color(0xFF0A0A0A),
                  alignment: Alignment.centerLeft,
                  child: SingleChildScrollView(
                    scrollDirection: Axis.horizontal,
                    padding: const EdgeInsets.symmetric(horizontal: 12),
                    child: Row(
                      children: List.generate(
                        _pills.length,
                        (i) => _CategoryPill(
                          text: _pills[i],
                          selected: _pillIndex == i,
                          onTap: () => setState(() => _pillIndex = i),
                        ),
                      ),
                    ),
                  ),
                ),
              ),
            ),

            // HERO
            SliverToBoxAdapter(
              child: _HeroCarousel(
                controller: _heroController,
                slides: _heroSlides,
                onChanged: (i) => setState(() => _heroIndex = i),
              ),
            ),
            SliverToBoxAdapter(child: const SizedBox(height: 12)),
            SliverToBoxAdapter(
              child: _Dots(count: _heroSlides.length, index: _heroIndex),
            ),
            SliverToBoxAdapter(child: const SizedBox(height: 12)),

            // Continue Watching
            SliverToBoxAdapter(
              child: Section(
                title: 'Continue Watching',
                child: SizedBox(
                  height: 230,
                  child: ListView.separated(
                    padding: const EdgeInsets.symmetric(horizontal: 16),
                    scrollDirection: Axis.horizontal,
                    itemCount: _continueWatching.length,
                    separatorBuilder: (_, __) => const SizedBox(width: 12),
                    itemBuilder: (_, i) =>
                        ContinueCard(data: _continueWatching[i]),
                  ),
                ),
              ),
            ),

            // HBO Series (posters 2:3)
            SliverToBoxAdapter(
              child: Section(
                title: 'HBO Series',
                child: SizedBox(
                  height: 260,
                  child: ListView.separated(
                    padding: const EdgeInsets.symmetric(horizontal: 16),
                    scrollDirection: Axis.horizontal,
                    itemCount: _hboSeries.length,
                    separatorBuilder: (_, __) => const SizedBox(width: 12),
                    itemBuilder: (_, i) => PosterCard(data: _hboSeries[i]),
                  ),
                ),
              ),
            ),

            // New & Trending (más alto para evitar overflow)
            SliverToBoxAdapter(
              child: Section(
                title: 'New & Trending',
                child: SizedBox(
                  height: 220,
                  child: ListView.separated(
                    padding: const EdgeInsets.symmetric(horizontal: 16),
                    scrollDirection: Axis.horizontal,
                    itemCount: _newAndTrending.length,
                    separatorBuilder: (_, __) => const SizedBox(width: 12),
                    itemBuilder: (_, i) => WideCard(data: _newAndTrending[i]),
                  ),
                ),
              ),
            ),

            const SliverToBoxAdapter(child: SizedBox(height: 24)),
          ],
        ),
      ),
      bottomNavigationBar: NavigationBar(
        height: 64,
        selectedIndex: _bottomIndex,
        onDestinationSelected: (i) => setState(() => _bottomIndex = i),
        indicatorColor: const Color(0x330D46FF),
        destinations: const [
          NavigationDestination(
            icon: Icon(Icons.home_outlined),
            selectedIcon: Icon(Icons.home),
            label: 'Home',
          ),
          NavigationDestination(
            icon: Icon(Icons.search_outlined),
            selectedIcon: Icon(Icons.search),
            label: 'Search',
          ),
          NavigationDestination(
            icon: Icon(Icons.bookmark_border),
            selectedIcon: Icon(Icons.bookmark),
            label: 'My List',
          ),
          NavigationDestination(
            icon: Icon(Icons.person_outline),
            selectedIcon: Icon(Icons.person),
            label: 'Profile',
          ),
        ],
      ),
    );
  }
}

// ----------------- Sliver Pills Header -----------------
class _PillsHeaderDelegate extends SliverPersistentHeaderDelegate {
  final double minExtent;
  final double maxExtent;
  final Widget child;
  _PillsHeaderDelegate({
    required this.minExtent,
    required this.maxExtent,
    required this.child,
  });
  @override
  Widget build(
    BuildContext context,
    double shrinkOffset,
    bool overlapsContent,
  ) => child;
  @override
  bool shouldRebuild(covariant _PillsHeaderDelegate oldDelegate) => false;
}

// ----------------- HERO -----------------
class _HeroCarousel extends StatelessWidget {
  final PageController controller;
  final List<Map<String, dynamic>> slides;
  final ValueChanged<int> onChanged;
  const _HeroCarousel({
    required this.controller,
    required this.slides,
    required this.onChanged,
  });

  @override
  Widget build(BuildContext context) {
    const height = 480.0; // mobile hero height
    return SizedBox(
      height: height,
      child: PageView.builder(
        controller: controller,
        onPageChanged: onChanged,
        itemCount: slides.length,
        itemBuilder: (_, i) {
          final s = slides[i];
          return Stack(
            fit: StackFit.expand,
            children: [
              Image.network(
                s['image'],
                fit: BoxFit.cover,
                errorBuilder: (_, __, ___) =>
                    Container(color: const Color(0xFF1C1C1C)),
              ),
              Container(
                decoration: BoxDecoration(
                  gradient: LinearGradient(
                    begin: Alignment.centerRight,
                    end: Alignment.centerLeft,
                    colors: [
                      Colors.black.withOpacity(0.0),
                      Colors.black.withOpacity(0.72),
                    ],
                  ),
                ),
              ),
              Container(
                decoration: BoxDecoration(
                  gradient: LinearGradient(
                    begin: Alignment.topCenter,
                    end: Alignment.bottomCenter,
                    colors: [
                      Colors.black.withOpacity(0.15),
                      Colors.transparent,
                      Colors.black.withOpacity(0.85),
                    ],
                    stops: const [0, 0.4, 1],
                  ),
                ),
              ),
              Positioned(
                left: 16,
                right: 16,
                bottom: 22,
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(
                      children: [
                        Container(
                          padding: const EdgeInsets.symmetric(
                            horizontal: 8,
                            vertical: 4,
                          ),
                          decoration: BoxDecoration(
                            borderRadius: BorderRadius.circular(4),
                            border: Border.all(color: Colors.white, width: 1.2),
                          ),
                          child: const Text(
                            'HBO',
                            style: TextStyle(
                              fontSize: 11,
                              fontWeight: FontWeight.w800,
                              letterSpacing: 1.2,
                            ),
                          ),
                        ),
                        const SizedBox(width: 8),
                        const Text(
                          'ORIGINAL',
                          style: TextStyle(
                            fontSize: 11,
                            color: Colors.white70,
                            fontWeight: FontWeight.w700,
                            letterSpacing: 1.2,
                          ),
                        ),
                      ],
                    ),
                    const SizedBox(height: 10),
                    Text(
                      s['title'],
                      maxLines: 2,
                      overflow: TextOverflow.ellipsis,
                      style: const TextStyle(
                        fontSize: 36,
                        height: 1.0,
                        letterSpacing: 2,
                        fontWeight: FontWeight.w900,
                      ),
                    ),
                    const SizedBox(height: 8),
                    Container(
                      padding: const EdgeInsets.symmetric(
                        horizontal: 10,
                        vertical: 4,
                      ),
                      decoration: BoxDecoration(
                        color:
                            (s['tagColor'] as Color?) ??
                            const Color(0xFF0D46FF),
                        borderRadius: BorderRadius.circular(4),
                      ),
                      child: Text(
                        s['tag'],
                        style: const TextStyle(
                          fontSize: 11,
                          fontWeight: FontWeight.w800,
                          letterSpacing: 1.1,
                        ),
                      ),
                    ),
                    const SizedBox(height: 8),
                    Text(
                      s['subtitle'],
                      maxLines: 2,
                      overflow: TextOverflow.ellipsis,
                      style: const TextStyle(color: Colors.white70),
                    ),
                    const SizedBox(height: 12),
                    FilledButton(
                      onPressed: () {},
                      style: FilledButton.styleFrom(
                        backgroundColor: const Color(0xFF1B1B2E),
                        padding: const EdgeInsets.symmetric(
                          horizontal: 18,
                          vertical: 12,
                        ),
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(8),
                        ),
                      ),
                      child: Text(s['cta']),
                    ),
                  ],
                ),
              ),
            ],
          );
        },
      ),
    );
  }
}

class _Dots extends StatelessWidget {
  final int count;
  final int index;
  const _Dots({required this.count, required this.index});
  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.center,
      children: List.generate(
        count,
        (i) => Container(
          margin: const EdgeInsets.symmetric(horizontal: 4),
          width: i == index ? 10 : 6,
          height: 6,
          decoration: BoxDecoration(
            color: i == index ? Colors.white : Colors.white24,
            borderRadius: BorderRadius.circular(6),
          ),
        ),
      ),
    );
  }
}

// --------------- SECTIONS & CARDS ---------------
class Section extends StatelessWidget {
  final String title;
  final Widget child;
  const Section({super.key, required this.title, required this.child});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(top: 8, bottom: 6),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 16),
            child: Text(title, style: Theme.of(context).textTheme.titleLarge),
          ),
          const SizedBox(height: 10),
          child,
        ],
      ),
    );
  }
}

class ContinueCard extends StatelessWidget {
  final Map<String, dynamic> data;
  const ContinueCard({super.key, required this.data});

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: 260,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          ClipRRect(
            borderRadius: BorderRadius.circular(10),
            child: AspectRatio(
              aspectRatio: 16 / 9,
              child: Stack(
                fit: StackFit.expand,
                children: [
                  Image.network(
                    data['image'],
                    fit: BoxFit.cover,
                    errorBuilder: (_, __, ___) =>
                        Container(color: const Color(0xFF222222)),
                  ),
                  Align(
                    alignment: Alignment.center,
                    child: IconButton(
                      onPressed: () {},
                      icon: const Icon(Icons.play_circle_fill, size: 48),
                    ),
                  ),
                ],
              ),
            ),
          ),
          const SizedBox(height: 8),
          LinearProgressIndicator(
            value: (data['progress'] as num?)?.toDouble() ?? 0,
            minHeight: 4,
            backgroundColor: const Color(0xFF2A2A2A),
            valueColor: const AlwaysStoppedAnimation(Color(0xFF0D46FF)),
          ),
          const SizedBox(height: 6),
          Text(
            data['title'],
            maxLines: 1,
            overflow: TextOverflow.ellipsis,
            style: const TextStyle(fontWeight: FontWeight.w700),
          ),
          Text(
            data['meta'],
            style: const TextStyle(color: Colors.white54, fontSize: 12),
          ),
        ],
      ),
    );
  }
}

class PosterCard extends StatelessWidget {
  final Map<String, dynamic> data;
  const PosterCard({super.key, required this.data});

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: 150,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          ClipRRect(
            borderRadius: BorderRadius.circular(10),
            child: AspectRatio(
              aspectRatio: 2 / 3,
              child: Stack(
                fit: StackFit.expand,
                children: [
                  Image.network(
                    data['image'],
                    fit: BoxFit.cover,
                    errorBuilder: (_, __, ___) =>
                        Container(color: const Color(0xFF222222)),
                  ),
                  if (data['badge'] != null)
                    Positioned(
                      top: 8,
                      left: 8,
                      child: Container(
                        padding: const EdgeInsets.symmetric(
                          horizontal: 8,
                          vertical: 4,
                        ),
                        decoration: BoxDecoration(
                          color: const Color(0xFF0D46FF),
                          borderRadius: BorderRadius.circular(4),
                        ),
                        child: Text(
                          '${data['badge']}',
                          style: const TextStyle(
                            fontSize: 10,
                            fontWeight: FontWeight.w800,
                          ),
                        ),
                      ),
                    ),
                ],
              ),
            ),
          ),
          const SizedBox(height: 6),
          Text(
            data['title'],
            maxLines: 2,
            overflow: TextOverflow.ellipsis,
            style: const TextStyle(fontWeight: FontWeight.w700),
          ),
        ],
      ),
    );
  }
}

class WideCard extends StatelessWidget {
  final Map<String, dynamic> data;
  const WideCard({super.key, required this.data});

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: 300,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          ClipRRect(
            borderRadius: BorderRadius.circular(10),
            child: AspectRatio(
              aspectRatio: 16 / 9,
              child: Stack(
                fit: StackFit.expand,
                children: [
                  Image.network(
                    data['image'],
                    fit: BoxFit.cover,
                    errorBuilder: (_, __, ___) =>
                        Container(color: const Color(0xFF222222)),
                  ),
                  Positioned(
                    top: 8,
                    left: 8,
                    child: Container(
                      padding: const EdgeInsets.symmetric(
                        horizontal: 8,
                        vertical: 4,
                      ),
                      decoration: BoxDecoration(
                        color: const Color(0xFF0D46FF),
                        borderRadius: BorderRadius.circular(4),
                      ),
                      child: Text(
                        '${data['badge'] ?? 'NEW'}',
                        style: const TextStyle(
                          fontSize: 10,
                          fontWeight: FontWeight.w800,
                        ),
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ),
          const SizedBox(height: 6),
          Text(
            data['title'],
            maxLines: 2,
            overflow: TextOverflow.ellipsis,
            style: const TextStyle(fontWeight: FontWeight.w700),
          ),
        ],
      ),
    );
  }
}

class _CategoryPill extends StatelessWidget {
  final String text;
  final bool selected;
  final VoidCallback onTap;
  const _CategoryPill({
    required this.text,
    required this.selected,
    required this.onTap,
  });
  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(right: 8.0),
      child: GestureDetector(
        onTap: onTap,
        child: Container(
          padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
          decoration: BoxDecoration(
            color: selected ? const Color(0x330D46FF) : Colors.white12,
            borderRadius: BorderRadius.circular(24),
            border: Border.all(
              color: selected ? const Color(0xFF0D46FF) : Colors.white24,
            ),
          ),
          child: Text(
            text,
            style: TextStyle(
              fontWeight: FontWeight.w700,
              color: selected ? Colors.white : Colors.white70,
            ),
          ),
        ),
      ),
    );
  }
}
