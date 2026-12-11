import 'package:flutter/material.dart';

Widget foodImage(String url, {double? height, BoxFit fit = BoxFit.cover}) {
  return Image.network(
    url,
    height: height,
    width: double.infinity,
    fit: fit,
    loadingBuilder: (context, child, progress) {
      if (progress == null) return child;
      return Container(
        height: height,
        color: Colors.orange.shade50,
        child: const Center(child: CircularProgressIndicator()),
      );
    },
    errorBuilder: (_, __, ___) => Container(
      height: height,
      color: Colors.orange.shade100,
      child: const Center(
        child: Icon(Icons.restaurant, size: 48, color: Colors.deepOrange),
      ),
    ),
  );
}
