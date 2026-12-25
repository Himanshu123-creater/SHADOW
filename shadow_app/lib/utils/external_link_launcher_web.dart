import 'package:web/web.dart' as web;

bool launchExternalTargetImpl(String target) {
  web.window.open(target, '_blank');
  return true;
}
