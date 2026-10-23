/// Result of a repository fetch that may fall back to local mock data.
class RepositoryResult<T> {
  const RepositoryResult({required this.data, this.usedMock = false});

  final T data;
  final bool usedMock;
}
