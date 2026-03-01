import 'package:flutter/material.dart';

class BuildPhotoGallery extends StatelessWidget{
  final String imagePath;
  final double height;
  final double borderRadius;
  final BoxFit fit;

  const BuildPhotoGallery({
    super.key,
    required this.imagePath,
    required this.height,
    this.borderRadius = 0,
    this.fit = BoxFit.cover
  });

  @override
  Widget build(BuildContext context){
    return ClipRRect(
      borderRadius: BorderRadius.circular(borderRadius),
      child: Image.asset(
        imagePath,
        height: height,
        width: double.infinity,
        fit: fit,
        errorBuilder: (context, error, stackTrace){
          return Container(
            height: height,
            color: Colors.grey,
            child: const Icon(Icons.broken_image, color: Colors.grey),
          );
        },
      ),
    );
  }
}