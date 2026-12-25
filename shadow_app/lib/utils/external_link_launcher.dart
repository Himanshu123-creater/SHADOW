import 'external_link_launcher_stub.dart'
    if (dart.library.js_interop) 'external_link_launcher_web.dart';

/// Opens an official portal URL or `tel:` link where supported (e.g. Web),
/// returning `false` if the platform requires manual dialing/copying.
bool launchExternalTarget(String target) {
  return launchExternalTargetImpl(target);
}
