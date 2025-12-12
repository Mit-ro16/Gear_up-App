class ApiConstants {
  static const String baseUrl =
      "https://bannered-odilia-unwastefully.ngrok-free.dev";
  static const String signin = "/api/auth/signin";
  static const String signup = "/api/auth/signup/distributor";

  // !FACTORY
  static const String createFactories = "/api/factories/create";
  static const String updateFactory = "/api/factories/update/{id}";
  static const String getAllFactories = "/api/factories/getAll";
  static const String deleteFactory = "/api/factories/delete/{id}";
  static const String searchFactory = "/api/factories/search";

  //!TOOLS
  static const String addTools = "/api/tools/add";
  static const String getAllTools = "/api/tools/getAll";
  static const String updateTools = "/api/tools/update/{id}";
  static const String deleteTools = "/api/tools/delete/{id}";
  static const String searchTools = "/api/tools/search";

  // !PRODUCTS
  static const String addproducts = "/api/products/add";
  static const String getAllProducts = "/api/products/getAll";
  static const String updateProducts = "/api/products/update/{id}";
  static const String deleteProducts = "/api/products/delete/{id}";
  static const String getProductById = "/api/products/getById/{id}";
  static const String searchProducts = "/api/products/search";

  //! STAFF
  static const String getAllStaff = "/api/staff/getAll";
  static const String searchStaff = "/api/staff/search";
  static const String deleteStaff = "/api/staff/delete/{id}";
  static const String addStaff = "/api/staff/add";
  static const String updateStaff = "/api/staff/update/{id}";

  //!Rewards
  static const getAllMembers = "/api/members/getAll";
  static const getAllMerchandise = "/api/merchandise/getAll";
  static const addMerchandise = "/api/merchandise/add";
  static const updateMerchandise = "/api/merchandise/update/";
  static const deleteMerchandise = "/api/merchandise/delete/";

  //!ORDER REQUESTS
  static const String getAllOrders = "/api/orders/getAllOrders";
  static const String placeOrders = "/api/orders/placeOrder";

  //!PROFILE
  static const String updateProfile = "/api/users/profile/update/{id}";
  static const String logout = "/api/auth/logout";
}
