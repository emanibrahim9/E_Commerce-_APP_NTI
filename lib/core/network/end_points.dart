abstract class EndPoints {
  static const String baseUrl =
      "https://nti-ecommerce-api-production-21f8.up.railway.app/api/";

  static const String register = "register";
  static const String login = "login";
  static const String refreshToken = "refresh_token";
  static const String updateProfile = "update_profile";
  static const String getUserData = "get_user_data";
  static const String deleteUser = "delete_user";

  static const String newSlider = "new_slider";
  static const String editSlider = "edit_slider";
  static const String deleteSlider = "delete_slider";
  static const String getSliders = "get_sliders";

  static const String newCategory = "new_category";
  static const String editCategory = "edit_category";
  static const String deleteCategory = "delete_category";
  static const String getCategories = "get_categories";

  static const String placeOrder = "place_order";
  static const String cancelOrder = "cancel_order";
  static const String completeOrder = "complete_order";
  static const String getOrders = "get_orders";

  static const String newProduct = "new_product";
  static const String addToFavorite = "add_to_favorite";
  static const String editProduct = "edit_product";
  static const String deleteProduct = "delete_product";
  static const String getProducts = "get_products";
  static const String search = "search";
  static const String bestSellerProducts = "best_seller_products";
  static const String topRatedProducts = "top_rated_products";
}
