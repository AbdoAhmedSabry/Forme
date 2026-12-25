import 'dart:async';

class SplashController {
  Timer? _timer;

  void start(void Function() onDone) => _timer = Timer(const Duration(seconds: 2), onDone);

  void dispose() => _timer?.cancel();
}
