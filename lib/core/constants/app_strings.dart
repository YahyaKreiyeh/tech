class AppStrings {
  AppStrings._();

  static const String appName = 'Grocery Shops';
  static const String shopsTitle = 'Grocery Stores';
  static const String searchHint = 'Search by name or description';
  static const String sortBy = 'Sort by';
  static const String sortNone = 'Default';
  static const String sortEta = 'ETA (asc)';
  static const String sortMinimumOrder = 'Minimum order (asc)';
  static const String filterAll = 'All';
  static const String filterOpenOnly = 'Open only';
  static const String clear = 'Clear';
  static const String filtersLabel = 'Filters';
  static const String filterAndSortTitle = 'Filter & sort';
  static const String availabilityLabel = 'Availability';
  static const String apply = 'Apply';
  static const String retry = 'Retry';
  static const String noResultsTitle = 'No results found';
  static const String noResultsSubtitle =
      'Try changing search, sort, or filter settings.';
  static const String emptyTitle = 'No shops available';
  static const String emptySubtitle = 'The API returned an empty list.';
  static const String open = 'Open';
  static const String closed = 'Closed';
  static const String etaLabel = 'ETA';
  static const String minOrderLabel = 'Min order';
  static const String locationLabel = 'Location';
  static const String unknownShop = 'Unknown shop';
  static const String noDescription = 'No description available';
  static const String unknownLocation = 'Unknown location';
  static const String unknownError = 'Unexpected Error';
  static const String loading = 'Loading shops...';
  static const String configurationError = 'Configuration Error';
  static const String configurationErrorDescription =
      'Secure configuration is missing. Please restart the app with the '
      'required secret key.';

  static const String errorTimeoutTitle = 'Timeout';
  static const String errorTimeoutDescription =
      'Request timed out. Please try again.';

  static const String errorConnectionTitle = 'Connection Error';
  static const String errorConnectionDescription =
      'Please check your network connection and retry.';

  static const String errorBadCertificateTitle = 'Bad Certificate';
  static const String errorBadCertificateDescription =
      'Could not establish a trusted secure connection.';

  static const String errorBadResponseTitle = 'Request Failed';

  static const String errorCancelledTitle = 'Cancelled';
  static const String errorCancelledDescription = 'Request was cancelled.';

  static const String errorUnexpectedTitle = 'Unexpected Error';
  static const String errorUnexpectedDescription = 'Unexpected network error.';

  static const String errorBadRequest =
      'Invalid request. Please verify configuration and try again.';
  static const String errorUnauthorized = 'Unauthorized request.';
  static const String errorNotFound = 'Resource not found.';
  static const String errorServer = 'Server error. Please try again later.';

  static const String clearAll = 'Clear all';
}
