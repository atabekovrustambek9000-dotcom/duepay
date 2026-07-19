import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import '../../../utils/constants/image_string.dart';
import 'provider_details_shimmer.dart';

class ProviderBackground extends StatelessWidget {
  const ProviderBackground({
    super.key,
    required this.coverImageUrl,
    required this.isLoading,
  });

  final String coverImageUrl;
  final bool isLoading;

  @override
  Widget build(BuildContext context) {
    if (isLoading && coverImageUrl.isEmpty) {
      return const Expanded(child: ProviderDetailsShimmer());
    }

    if (coverImageUrl.isEmpty) {
      return _buildFallbackImage(const ValueKey('provider-bg-asset'));
    }

    return Image.network(
      coverImageUrl,
      key: ValueKey(coverImageUrl),
      height: 383.h,
      width: double.infinity,
      fit: BoxFit.cover,
      loadingBuilder: (context, child, loadingProgress) {
        if (loadingProgress == null) return child;
        return const Expanded(child: ProviderDetailsShimmer());
      },
      errorBuilder: (context, error, stackTrace) {
        return _buildFallbackImage(
          const ValueKey('provider-bg-error-fallback'),
        );
      },
    );
  }

  Widget _buildFallbackImage(Key key) {
    return Image.asset(
      AppImages.providerBg,
      key: key,
      height: 383.h,
      width: double.infinity,
      fit: BoxFit.cover,
    );
  }
}
