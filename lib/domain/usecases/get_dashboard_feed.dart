import '../entities/dashboard_feed.dart';
import '../repositories/feed_repository.dart';

class GetDashboardFeed {
  final FeedRepository repository;

  GetDashboardFeed(this.repository);

  Future<DashboardFeed> call() {
    return repository.getDashboardFeed();
  }
}
