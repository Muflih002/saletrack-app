import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';

class LanguageProvider extends ChangeNotifier {
  String _currentLanguage = 'en'; // 'en' for English, 'ar' for Arabic

  String get currentLanguage => _currentLanguage;
  bool get isArabic => _currentLanguage == 'ar';

  LanguageProvider() {
    _loadLanguage();
  }

  Future<void> _loadLanguage() async {
    final prefs = await SharedPreferences.getInstance();
    _currentLanguage = prefs.getString('language') ?? 'en';
    notifyListeners();
  }

  Future<void> setLanguage(String languageCode) async {
    _currentLanguage = languageCode;
    final prefs = await SharedPreferences.getInstance();
    await prefs.setString('language', languageCode);
    notifyListeners();
  }

  // Get translated text
  String translate(String key) {
    return _translations[_currentLanguage]?[key] ?? key;
  }

  // Get text direction for RTL/LTR support
  TextDirection getTextDirection() {
    return _currentLanguage == 'ar' ? TextDirection.rtl : TextDirection.ltr;
  }

  // Translations map
  static const Map<String, Map<String, String>> _translations = {
    'en': {
      // Navigation Bar
      'home': 'Home',
      'sales': 'Sales',
      'products': 'Products',
      'reports': 'Reports',
      'settings': 'Settings',
      // Header
      'business_summary': 'Business Summary',
      'date_range': 'Date Range',
      'today': 'Today',
      'todays_deliveries': "Today's Deliveries",
      // Summary Section
      'customers': 'Customers',
      'vendors': 'Vendors',
      'enquiries': 'Enquiries',
      's_returns': 'S. Returns',
      'purchases': 'Purchases',
      'p_returns': 'P. Returns',
      // Top Customers
      'top_3_customers': 'Top 3 Customers',
      'no_customers_found': 'No customers found for selected date range',
      'orders': 'orders',
      // Customer Details Dialog
      'customer_details': 'Customer Details',
      'total_amount': 'Total Amount',
      'order_count': 'Order Count',
      'phone_number': 'Phone Number',
      'last_order_date': 'Last Order Date',
      'close': 'Close',
      // Sales Overview
      'sales_overview': 'Sales Overview',
      'amount_in_thousands': 'Amount (in thousands)',
      // Delivery Dashboard
      'total': 'Total',
      'completed': 'Completed',
      'pending': 'Pending',
      // Days of week (full form)
      'monday': 'Monday',
      'tuesday': 'Tuesday',
      'wednesday': 'Wednesday',
      'thursday': 'Thursday',
      'friday': 'Friday',
      'saturday': 'Saturday',
      'sunday': 'Sunday',
      // Short days (for calendar)
      'mon': 'Mon',
      'tue': 'Tue',
      'wed': 'Wed',
      'thu': 'Thu',
      'fri': 'Fri',
      'sat': 'Sat',
      'sun': 'Sun',
      // Quick filters
      '7d': '7D',
      '30d': '30D',
      'start': 'Start',
      'end': 'End',
      // Buttons
      'add_customer': 'Add Customer',
      'add_vendor': 'Add Vendor',
      'add_sale': 'Add Sale',
      'add_purchase': 'Add Purchase',
      'add_s_return': 'Add S.Return',
      'add_p_return': 'Add P.Return',
      'add_product': 'Add Product',
      // Loading & Errors
      'loading_data': 'Loading data...',
      'error_loading_data': 'Error loading data',
      'retry': 'Retry',
      'no_data_available': 'No data available',
      // Language Dialog
      'select_language': 'Select Language',
      'cancel': 'Cancel',
      'language_set_english': 'Language set to English',
      'language_set_arabic': 'Language set to Arabic',
      // Settings Screen
      'General Settings': 'General Settings',
      'Language': 'Language',
      'Change app language': 'Change app language',
      'Theme': 'Theme',
      'Switch between light/dark mode': 'Switch between light/dark mode',
      'Account Settings': 'Account Settings',
      'Profile': 'Profile',
      'Update account details': 'Update account details',
      'Change Password': 'Change Password',
      'Update account password': 'Update account password',
      'Navigating to': 'Navigating to',
      // ProductsScreen Translations
      'add_stock': 'Add Stock',
      'current_stock': 'Current Stock',
      'additional_quantity': 'Additional Quantity',
      'enter_quantity': 'Enter quantity',
      'enter_valid_number': 'Enter valid number',
      'enter_positive_number': 'Enter positive number',
      'update': 'Update',
      'stock_updated_successfully': 'Stock updated successfully',
      'add_category': 'Add Category',
      'search_products': 'Search products...',
      'error': 'Error',
      'no_products_found': 'No products found for',
      'delete': 'Delete',
      'delete_product': 'Delete Product',
      'confirm_delete_product': 'Are you sure you want to delete',
      'product_deleted_successfully': 'Product deleted successfully',
      'error_deleting_product': 'Error deleting product',
      'quantity': 'Quantity',
      'price': 'Price',
      'item_code': 'Item Code',
      'barcode': 'Barcode',
      'category': 'Category',
      'unit': 'Unit',
      'purchase_rate': 'Purchase Rate',
      'purchase_tax_rate': 'Purchase Tax Rate',
      'sale_rate': 'Sale Rate',
      'sale_tax_rate': 'Sale Tax Rate',
      'min_sale_rate': 'Min Sale Rate',
      'max_sale_rate': 'Max Sale Rate',
      'min_stock': 'Min Stock',
      'max_stock': 'Max Stock',
      'product_id': 'Product ID',
      'added': 'Added',
      'edit': 'Edit',
    },
    'ar': {
      // Navigation Bar
      'home': 'الصفحة الرئيسية',
      'sales': 'المبيعات',
      'products': 'المنتجات',
      'reports': 'التقارير',
      'settings': 'الإعدادات',
      // Header
      'business_summary': 'ملخص الأعمال',
      'date_range': 'نطاق التاريخ',
      'today': 'اليوم',
      'todays_deliveries': 'تسليمات اليوم',
      // Summary Section
      'customers': 'العملاء',
      'vendors': 'الموردون',
      'enquiries': 'الاستفسارات',
      's_returns': 'مرتجعات المبيعات',
      'purchases': 'المشتريات',
      'p_returns': 'مرتجعات المشتريات',
      // Top Customers
      'top_3_customers': 'أفضل 3 عملاء',
      'no_customers_found': 'لم يتم العثور على عملاء للنطاق الزمني المحدد',
      'orders': 'طلبات',
      // Customer Details Dialog
      'customer_details': 'تفاصيل العميل',
      'total_amount': 'المبلغ الإجمالي',
      'order_count': 'عدد الطلبات',
      'phone_number': 'رقم الهاتف',
      'last_order_date': 'تاريخ آخر طلب',
      'close': 'إغلاق',
      // Sales Overview
      'sales_overview': 'نظرة عامة على المبيعات',
      'amount_in_thousands': 'المبلغ (بالآلاف)',
      // Delivery Dashboard
      'total': 'الإجمالي',
      'completed': 'مكتمل',
      'pending': 'قيد الانتظار',
      // Days of week (full form)
      'monday': 'الإثنين',
      'tuesday': 'الثلاثاء',
      'wednesday': 'الأربعاء',
      'thursday': 'الخميس',
      'friday': 'الجمعة',
      'saturday': 'السبت',
      'sunday': 'الأحد',
      // Short days (for calendar)
      'mon': 'إثنين',
      'tue': 'ثلاثاء',
      'wed': 'أربعاء',
      'thu': 'خميس',
      'fri': 'جمعة',
      'sat': 'سبت',
      'sun': 'أحد',
      // Quick filters
      '7d': '٧ أيام',
      '30d': '٣٠ يوم',
      'start': 'بداية',
      'end': 'نهاية',
      // Buttons
      'add_customer': 'إضافة عميل',
      'add_vendor': 'إضافة مورد',
      'add_sale': 'إضافة بيع',
      'add_purchase': 'إضافة شراء',
      'add_s_return': 'إضافة مرتجع مبيعات',
      'add_p_return': 'إضافة مرتجع مشتريات',
      'add_product': 'إضافة منتج',
      // Loading & Errors
      'loading_data': 'جاري تحميل البيانات...',
      'error_loading_data': 'خطأ في تحميل البيانات',
      'retry': 'إعادة المحاولة',
      'no_data_available': 'لا توجد بيانات متاحة',
      // Language Dialog
      'select_language': 'اختر اللغة',
      'cancel': 'إلغاء',
      'language_set_english': 'تم تعيين اللغة إلى الإنجليزية',
      'language_set_arabic': 'تم تعيين اللغة إلى العربية',
      // Settings Screen
      'General Settings': 'الإعدادات العامة',
      'Language': 'اللغة',
      'Change app language': 'تغيير لغة التطبيق',
      'Theme': 'الثيم',
      'Switch between light/dark mode': 'التبديل بين الوضع الفاتح/الداكن',
      'Account Settings': 'إعدادات الحساب',
      'Profile': 'الملف الشخصي',
      'Update account details': 'تحديث تفاصيل الحساب',
      'Change Password': 'تغيير كلمة المرور',
      'Update account password': 'تحديث كلمة مرور الحساب',
      'Navigating to': 'الانتقال إلى',
      // ProductsScreen Translations
      'add_stock': 'إضافة مخزون',
      'current_stock': 'المخزون الحالي',
      'additional_quantity': 'الكمية الإضافية',
      'enter_quantity': 'أدخل الكمية',
      'enter_valid_number': 'أدخل رقمًا صحيحًا',
      'enter_positive_number': 'أدخل رقمًا موجبا',
      'update': 'تحديث',
      'stock_updated_successfully': 'تم تحديث المخزون بنجاح',
      'add_category': 'إضافة فئة',
      'search_products': 'البحث عن المنتجات...',
      'error': 'خطأ',
      'no_products_found': 'لم يتم العثور على منتجات لـ',
      'delete': 'حذف',
      'delete_product': 'حذف المنتج',
      'confirm_delete_product': 'هل أنت متأكد أنك تريد حذف',
      'product_deleted_successfully': 'تم حذف المنتج بنجاح',
      'error_deleting_product': 'خطأ أثناء حذف المنتج',
      'quantity': 'الكمية',
      'price': 'السعر',
      'item_code': 'كود الصنف',
      'barcode': 'الباركود',
      'category': 'الفئة',
      'unit': 'الوحدة',
      'purchase_rate': 'سعر الشراء',
      'purchase_tax_rate': 'معدل ضريبة الشراء',
      'sale_rate': 'سعر البيع',
      'sale_tax_rate': 'معدل ضريبة البيع',
      'min_sale_rate': 'الحد الأدنى لسعر البيع',
      'max_sale_rate': 'الحد الأقصى لسعر البيع',
      'min_stock': 'الحد الأدنى للمخزون',
      'max_stock': 'الحد الأقصى للمخزون',
      'product_id': 'معرف المنتج',
      'added': 'تمت الإضافة',
      'edit': 'تعديل',
    },
  };
}