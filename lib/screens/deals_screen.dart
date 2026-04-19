import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import '../models/deal.dart';
import '../blocs/deals/deals_bloc.dart';
import '../blocs/deals/deals_event.dart';
import '../blocs/deals/deals_state.dart';
import '../blocs/favorites/favorites_bloc.dart';
import '../blocs/favorites/favorites_event.dart';
import 'favorites_screen.dart';

class DealsScreen extends StatefulWidget {
  const DealsScreen({super.key});

  @override
  State<DealsScreen> createState() => _DealsScreenState();
}

class _DealsScreenState extends State<DealsScreen> {
  final TextEditingController _searchController = TextEditingController();

  @override
  void initState() {
    super.initState();
    context.read<DealsBloc>().add(const FetchDeals());
  }

  void _showPriorityDialog(Deal deal) {
    showDialog(
      context: context,
      builder: (context) {
        return AlertDialog(
          title: const Text('Pick Priority'),
          content: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              ListTile(
                leading: const Icon(Icons.circle, color: Colors.red),
                title: const Text('Red (High)'),
                onTap: () => _saveFavorite(deal, 1),
              ),
              ListTile(
                leading: const Icon(Icons.circle, color: Colors.orange),
                title: const Text('Orange (Medium)'),
                onTap: () => _saveFavorite(deal, 2),
              ),
              ListTile(
                leading: const Icon(Icons.circle, color: Colors.yellow),
                title: const Text('Yellow (Low)'),
                onTap: () => _saveFavorite(deal, 3),
              ),
            ],
          ),
        );
      },
    );
  }

  void _saveFavorite(Deal deal, int priority) {
    Navigator.pop(context);
    context.read<FavoritesBloc>().add(AddFavorite(deal: deal, priority: priority));
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(content: Text('${deal.title} added to favorites')),
    );
  }

  Widget _buildRatingBadge(Deal deal) {
    if (deal.steamRatingPercent == null) return const SizedBox.shrink();

    final int rating = int.tryParse(deal.steamRatingPercent!) ?? 0;
    Color color;
    if (rating >= 80) {
      color = Colors.green;
    } else if (rating >= 50) {
      color = Colors.yellow;
    } else {
      color = Colors.red;
    }

    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 6, vertical: 2),
      decoration: BoxDecoration(
        color: color.withOpacity(0.2),
        borderRadius: BorderRadius.circular(4),
        border: Border.all(color: color, width: 1),
      ),
      child: Text(
        '${deal.steamRatingPercent}% ${deal.steamRatingText ?? ""}',
        style: TextStyle(
          color: color,
          fontSize: 12,
          fontWeight: FontWeight.bold,
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Steam Deals'),
        actions: [
          PopupMenuButton<String>(
            icon: const Icon(Icons.sort),
            onSelected: (String value) {
              context.read<DealsBloc>().add(SortDeals(value));
            },
            itemBuilder: (BuildContext context) => <PopupMenuEntry<String>>[
              const PopupMenuItem<String>(
                value: 'Price',
                child: Text('Price'),
              ),
              const PopupMenuItem<String>(
                value: 'Savings',
                child: Text('Savings'),
              ),
              const PopupMenuItem<String>(
                value: 'Reviews',
                child: Text('Reviews'),
              ),
              const PopupMenuItem<String>(
                value: 'Metacritic',
                child: Text('Metacritic'),
              ),
            ],
          ),
          IconButton(
            icon: const Icon(Icons.favorite),
            onPressed: () {
              Navigator.push(
                context,
                MaterialPageRoute(
                  builder: (context) => const FavoritesScreen(),
                ),
              ).then((_) {
                // Refresh deals if needed when returning from favorites
                // Although BLoC should handle it if data changed.
                // But FetchDeals might be needed if they were updated.
              });
            },
          ),
        ],
      ),
      body: Column(
        children: [
          Padding(
            padding: const EdgeInsets.all(8.0),
            child: TextField(
              controller: _searchController,
              decoration: InputDecoration(
                hintText: 'Search for a deal...',
                filled: true,
                fillColor: const Color(0xFF1b2838),
                suffixIcon: IconButton(
                  icon: const Icon(Icons.search, color: Color(0xFF66c0f4)),
                  onPressed: () => context
                      .read<DealsBloc>()
                      .add(SearchDeals(_searchController.text)),
                ),
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(8),
                  borderSide: const BorderSide(color: Color(0xFF2a475e)),
                ),
                enabledBorder: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(8),
                  borderSide: const BorderSide(color: Color(0xFF2a475e)),
                ),
              ),
              onSubmitted: (value) =>
                  context.read<DealsBloc>().add(SearchDeals(value)),
            ),
          ),
          Expanded(
            child: BlocBuilder<DealsBloc, DealsState>(
              builder: (context, state) {
                if (state is DealsLoading) {
                  return const Center(child: CircularProgressIndicator());
                } else if (state is DealsError) {
                  return Center(child: Text(state.message));
                } else if (state is DealsLoaded) {
                  final deals = state.deals;
                  if (deals.isEmpty) {
                    return const Center(child: Text('No deals found.'));
                  }
                  return ListView.builder(
                    itemCount: deals.length,
                    itemBuilder: (context, index) {
                      final deal = deals[index];
                      return Card(
                        margin: const EdgeInsets.symmetric(
                            horizontal: 8, vertical: 4),
                        child: ListTile(
                          leading: Image.network(
                            deal.thumb,
                            width: 50,
                            height: 50,
                            fit: BoxFit.cover,
                            errorBuilder: (context, error, stackTrace) =>
                                const Icon(Icons.image),
                          ),
                          title: Text(deal.title),
                          subtitle: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(
                                'Price: \$${deal.salePrice} (Original: \$${deal.normalPrice})',
                                style: const TextStyle(color: Colors.white70),
                              ),
                              const SizedBox(height: 4),
                              _buildRatingBadge(deal),
                            ],
                          ),
                          trailing: IconButton(
                            icon: const Icon(Icons.favorite_border,
                                color: Color(0xFF66c0f4)),
                            onPressed: () => _showPriorityDialog(deal),
                          ),
                        ),
                      );
                    },
                  );
                }
                return const Center(child: Text('Welcome! Search for deals.'));
              },
            ),
          ),
        ],
      ),
    );
  }

  @override
  void dispose() {
    _searchController.dispose();
    super.dispose();
  }
}
