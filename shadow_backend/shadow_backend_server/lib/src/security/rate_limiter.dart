/// Simple server-side sliding-window rate limiter keyed by user/action.
class SlidingWindowRateLimiter {
  final int maxRequests;
  final Duration window;
  final Map<String, List<DateTime>> _hits = {};

  SlidingWindowRateLimiter({
    required this.maxRequests,
    required this.window,
  });

  /// Returns `true` if allowed, `false` if rate limit exceeded.
  bool allow(String key, {DateTime? now}) {
    final current = now ?? DateTime.now().toUtc();
    final cutoff = current.subtract(window);
    final timestamps = _hits.putIfAbsent(key, () => []);
    timestamps.removeWhere((t) => t.isBefore(cutoff));
    if (timestamps.length >= maxRequests) {
      return false;
    }
    timestamps.add(current);
    return true;
  }

  void clear() {
    _hits.clear();
  }
}
