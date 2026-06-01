class ApiEndpoints {
  static const String baseUrl = 'https://asia-southeast1-agrigo-farm.cloudfunctions.net';
  
  // Auth
  static const String signUp = '/api/auth/signup';
  static const String login = '/api/auth/login';
  static const String logout = '/api/auth/logout';
  static const String refreshToken = '/api/auth/refresh';
  
  // User
  static const String getUser = '/api/user/profile';
  static const String updateUser = '/api/user/profile';
  
  // Dashboard
  static const String getDashboardStats = '/api/dashboard/stats';
  
  // Livestock
  static const String getLivestock = '/api/livestock/list';
  static const String addLivestock = '/api/livestock/add';
  static const String updateLivestock = '/api/livestock/update';
  static const String deleteLivestock = '/api/livestock/delete';
  
  // Crops
  static const String getCrops = '/api/crops/list';
  static const String addCrop = '/api/crops/add';
  static const String updateCrop = '/api/crops/update';
  static const String deleteCrop = '/api/crops/delete';
  
  // Tasks
  static const String getTasks = '/api/tasks/list';
  static const String addTask = '/api/tasks/add';
  static const String updateTask = '/api/tasks/update';
  static const String completeTask = '/api/tasks/complete';
  
  // Transactions
  static const String getTransactions = '/api/transactions/list';
  static const String addTransaction = '/api/transactions/add';
  static const String updateTransaction = '/api/transactions/update';
  static const String deleteTransaction = '/api/transactions/delete';
  
  // Farm Health
  static const String getHealthIncidents = '/api/farm-health/incidents';
  static const String addHealthIncident = '/api/farm-health/add-incident';
  
  // Bulk Upload
  static const String uploadCsv = '/api/bulk-upload/csv';
  
  // Subscription
  static const String getSubscription = '/api/subscription/plan';
  static const String updateSubscription = '/api/subscription/update';
  
  // Timeouts
  static const Duration connectTimeout = Duration(seconds: 10);
  static const Duration receiveTimeout = Duration(seconds: 30);
  static const Duration sendTimeout = Duration(seconds: 30);
}
