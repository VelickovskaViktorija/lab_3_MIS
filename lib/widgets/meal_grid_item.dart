import 'package:flutter/material.dart';
import '../models/meal.dart';
import '../services/favorites_service.dart';

class MealGridItem extends StatelessWidget {
  final MealSummary meal;
  final VoidCallback onTap;
  final VoidCallback? onToggleFavorite;

  MealGridItem({
    super.key,
    required this.meal,
    required this.onTap,
    this.onToggleFavorite,
  });

  final FavoritesService _favoritesService = FavoritesService();

  @override
  Widget build(BuildContext context) {
    final bool isFavorite = _favoritesService.isFavorite(meal);

    return InkWell(
      onTap: onTap,
      child: Card(
        clipBehavior: Clip.hardEdge,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(12),
        ),
        elevation: 4,
        child: Stack(
          children: [
           
            Positioned.fill(
              child: Image.network(
                meal.thumb,
                fit: BoxFit.cover,
              ),
            ),

            
            Positioned(
              left: 0,
              right: 0,
              bottom: 0,
              child: Container(
                color: Colors.black54,
                padding: const EdgeInsets.symmetric(
                  horizontal: 6,
                  vertical: 4,
                ),
                child: Text(
                  meal.name,
                  maxLines: 2,
                  overflow: TextOverflow.ellipsis,
                  textAlign: TextAlign.center,
                  style: const TextStyle(
                    color: Colors.white,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ),
            ),

            // ⭐ Favorite button
            Positioned(
              right: 4,
              top: 4,
              child: IconButton(
                icon: Icon(
                  isFavorite ? Icons.star : Icons.star_border,
                  color: isFavorite ? Colors.yellow : Colors.white,
                ),
                onPressed: () {
                  _favoritesService.toggleFavorite(meal);

                  if (onToggleFavorite != null) {
                    onToggleFavorite!();
                  }
                },
              ),
            ),
          ],
        ),
      ),
    );
  }
}
