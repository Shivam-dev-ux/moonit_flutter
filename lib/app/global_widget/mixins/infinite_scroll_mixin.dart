mixin InfiniteScrollMixin<T> {
  int perPage = 20;
  int currentPage = 1;
  bool hasNextPage = true;
  bool isLoading = false;

  Future<void> fetchNextPage(int index);

  bool shouldFetchNextPage(int index, bool hasNextPage);
}
