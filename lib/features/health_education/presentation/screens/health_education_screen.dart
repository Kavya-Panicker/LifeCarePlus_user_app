import 'package:flutter/material.dart';
import '../../../../core/theme/app_colors.dart';
import '../../../../core/theme/app_text_styles.dart';

class HealthEducationScreen extends StatelessWidget {
  const HealthEducationScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Health Education'),
        actions: [
          IconButton(
            icon: const Icon(Icons.search),
            onPressed: () {},
          ),
        ],
      ),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          _buildCategorySection(context, 'Emergency Care', [
            _ArticleItem(
              title: 'What to do during a heart attack',
              category: 'Emergency',
              readTime: '5 min read',
              icon: Icons.favorite_border,
              color: AppColors.cardRedBg,
              iconColor: AppColors.cardRedIcon,
            ),
            _ArticleItem(
              title: 'First aid before ambulance arrives',
              category: 'Emergency',
              readTime: '4 min read',
              icon: Icons.medical_services_outlined,
              color: AppColors.cardBlueBg,
              iconColor: AppColors.cardBlueIcon,
            ),
            _ArticleItem(
              title: 'Recognizing stroke symptoms',
              category: 'Emergency',
              readTime: '6 min read',
              icon: Icons.warning_amber_outlined,
              color: AppColors.cardRedBg,
              iconColor: AppColors.cardRedIcon,
            ),
          ]),
          const SizedBox(height: 24),
          _buildCategorySection(context, 'Chronic Conditions', [
            _ArticleItem(
              title: 'Managing diabetes with diet',
              category: 'Diabetes',
              readTime: '8 min read',
              icon: Icons.restaurant_outlined,
              color: AppColors.cardGreenBg,
              iconColor: AppColors.cardGreenIcon,
            ),
            _ArticleItem(
              title: 'Understanding blood pressure',
              category: 'Hypertension',
              readTime: '7 min read',
              icon: Icons.monitor_heart_outlined,
              color: AppColors.cardBlueBg,
              iconColor: AppColors.cardBlueIcon,
            ),
          ]),
          const SizedBox(height: 24),
          _buildCategorySection(context, 'Wellness & Prevention', [
            _ArticleItem(
              title: 'Importance of regular exercise',
              category: 'Fitness',
              readTime: '5 min read',
              icon: Icons.directions_run,
              color: AppColors.cardPurpleBg,
              iconColor: AppColors.cardPurpleIcon,
            ),
            _ArticleItem(
              title: 'Nutrition for seniors',
              category: 'Nutrition',
              readTime: '10 min read',
              icon: Icons.local_dining_outlined,
              color: AppColors.cardGreenBg,
              iconColor: AppColors.cardGreenIcon,
            ),
            _ArticleItem(
              title: 'Mental health and aging',
              category: 'Mental Health',
              readTime: '9 min read',
              icon: Icons.psychology_outlined,
              color: AppColors.cardPurpleBg,
              iconColor: AppColors.cardPurpleIcon,
            ),
          ]),
        ],
      ),
    );
  }

  Widget _buildCategorySection(BuildContext context, String title, List<_ArticleItem> articles) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Padding(
          padding: const EdgeInsets.only(bottom: 12),
          child: Text(
            title,
            style: Theme.of(context).textTheme.titleMedium?.copyWith(fontWeight: FontWeight.bold),
          ),
        ),
        ...articles.map((article) => _buildArticleCard(context, article)),
      ],
    );
  }

  Widget _buildArticleCard(BuildContext context, _ArticleItem article) {
    return Container(
      margin: const EdgeInsets.only(bottom: 12),
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: Theme.of(context).cardTheme.color,
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: Theme.of(context).dividerColor),
      ),
      child: Row(
        children: [
          Container(
            width: 60,
            height: 60,
            decoration: BoxDecoration(
              color: article.color,
              borderRadius: BorderRadius.circular(8),
            ),
            child: Icon(article.icon, color: article.iconColor, size: 30),
          ),
          const SizedBox(width: 16),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  article.title,
                  style: Theme.of(context).textTheme.titleMedium?.copyWith(fontSize: 14),
                  maxLines: 2,
                  overflow: TextOverflow.ellipsis,
                ),
                const SizedBox(height: 4),
                Row(
                  children: [
                    Container(
                      padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 2),
                      decoration: BoxDecoration(
                        color: AppColors.primary.withOpacity(0.1),
                        borderRadius: BorderRadius.circular(4),
                      ),
                      child: Text(
                        article.category,
                        style: Theme.of(context).textTheme.bodySmall?.copyWith(
                          color: AppColors.primary,
                          fontSize: 10,
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                    ),
                    const SizedBox(width: 8),
                    Icon(Icons.access_time, size: 12, color: Theme.of(context).textTheme.bodySmall?.color),
                    const SizedBox(width: 4),
                    Text(
                      article.readTime,
                      style: Theme.of(context).textTheme.bodySmall?.copyWith(fontSize: 11),
                    ),
                  ],
                ),
              ],
            ),
          ),
          Icon(Icons.chevron_right, color: Theme.of(context).iconTheme.color),
        ],
      ),
    );
  }
}

class _ArticleItem {
  final String title;
  final String category;
  final String readTime;
  final IconData icon;
  final Color color;
  final Color iconColor;

  _ArticleItem({
    required this.title,
    required this.category,
    required this.readTime,
    required this.icon,
    required this.color,
    required this.iconColor,
  });
}
