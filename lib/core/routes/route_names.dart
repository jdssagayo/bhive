class RouteNames {
  // --- General ---
  static const String splash = '/';
  static const String onboarding = '/onboarding';

  // --- Auth ---
  static const String login = '/login';
  static const String register = '/register';
  static const String roleSelection = '/role-selection';
  static const String forgotPassword = '/forgot-password';

  // --- Tenant ---
  static const String tenantHome = '/tenant/home';
  static const String tenantExplore = '/tenant/explore';
  static const String tenantMap = '/tenant/map';
  static const String tenantListingDetail = '/tenant/listing/:id'; // Use with id
  static const String tenantFavorites = '/tenant/favorites';
  static const String tenantInquire = '/tenant/inquire/:listingId'; // Use with listingId

  // --- Landlord ---
  static const String landlordDashboard = '/landlord/dashboard';
  static const String landlordPostListing = '/landlord/post-listing';
  static const String landlordEditListing = '/landlord/edit-listing/:id'; // Use with id
  static const String landlordInquiries = '/landlord/inquiries';

  // --- Admin ---
  static const String adminLogin = '/admin/login';
  static const String adminDashboard = '/admin/dashboard';
  static const String adminManageListings = '/admin/manage-listings';
  static const String adminManageUsers = '/admin/manage-users';
  static const String adminReports = '/admin/reports';
  static const String adminReviewReports = '/admin/review-reports/:reportId'; // Use with reportId
  static const String adminAnalytics = '/admin/analytics';
  static const String adminAnnouncements = '/admin/announcements';

  // --- Shared ---
  static const String profile = '/profile';
  static const String settings = '/settings';
  static const String notifications = '/notifications';
}