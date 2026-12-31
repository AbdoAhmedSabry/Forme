import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:forme/core/cache/file_cache.dart';
import 'package:model_viewer_plus/model_viewer_plus.dart';

class ModelView extends StatelessWidget {
  const ModelView(this.url, {super.key});

  final String url;

  Future<String> source() async {
    if (kIsWeb) return url;
    final file = await fileCache.getSingleFile(url);
    return Uri.file(file.path).toString();
  }

  @override
  Widget build(BuildContext context) => FutureBuilder<String>(
        future: source(),
        builder: (context, snapshot) {
          if (snapshot.hasError) return const Center(child: Text('Could not load the 3D model'));
          if (!snapshot.hasData) return const Center(child: CircularProgressIndicator());
          return ModelViewer(src: snapshot.data!, cameraControls: true, autoRotate: true);
        },
      );
}
