import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:saletrack/controllers/languageProvider/laguageProvider.dart';
import 'package:saletrack/controllers/navBarScreenController/navBarScreenController.dart';
import 'package:saletrack/controllers/themeProvider.dart/themeProvider.dart';
import 'package:saletrack/utils/themeColor.dart';
import 'package:saletrack/views/categoryScreen.dart/addCategoryScreen.dart';
import 'package:saletrack/views/navBarScreen/navBarScreen.dart';
import 'package:shared_preferences/shared_preferences.dart';

// Dummy Category Model


// Dummy Product Model
class Product {
  final String id;
  final String name;
  final String nameInArabic;
  final int quantity;
  final double purchaseRate;
  final double purchaseTaxRate;
  final String productUnit;
  final String itemCode;
  final String? productCategoryId;
  final String? productCategoryName;
  final String barcode;
  final String description;
  final double minimumSaleRate;
  final double maximumSaleRate;
  final double saleTaxRate;
  final double saleRate;
  final int minimumStock;
  final int maximumStock;
  final double totalAmount;
  final String addedById;
  final String addedByName;
  final String addedByPhone;
  final String addedByCompanyId;
  final String addedByCompanyName;
  final String editedById;
  final String editedByName;
  final String editedByPhone;
  final Timestamp editedAt;

  final DateTime? createdAt;

  Product({
    required this.id,
    required this.name,
    required this.nameInArabic,
    required this.quantity,
    required this.purchaseRate,
    required this.purchaseTaxRate,
    required this.productUnit,
    required this.itemCode,
    this.productCategoryId,
    this.productCategoryName,
    required this.barcode,
    required this.description,
    required this.minimumSaleRate,
    required this.maximumSaleRate,
    required this.saleTaxRate,
    required this.saleRate,
    required this.minimumStock,
    required this.maximumStock,
    required this.totalAmount,
    required this.addedById,
    required this.addedByName,
    required this.addedByPhone,
    required this.addedByCompanyId,
    required this.addedByCompanyName,
    required this.editedById,
    required this.editedByName,
    required this.editedByPhone,
    required this.editedAt,
    this.createdAt,
  });

  // Factory constructor to create Product from Firestore document
  factory Product.fromFirestore(DocumentSnapshot doc) {
    final data = doc.data() as Map<String, dynamic>;
    return Product(
      id: data['productId'] ?? doc.id,
      name: data['name'] ?? '',
      nameInArabic: data['nameInArabic'] ?? '',
      quantity: data['quantity'] ?? 0,
      purchaseRate: (data['purchaseRate'] ?? 0.0).toDouble(),
      purchaseTaxRate: (data['purchaseTaxRate'] ?? 0.0).toDouble(),
      productUnit: data['productUnit'] ?? '',
      itemCode: data['itemCode'] ?? '',
      productCategoryId: data['productCategoryId'],
      productCategoryName: data['productCategoryName'],
      barcode: data['barcode'] ?? '',
      description: data['description'] ?? '',
      minimumSaleRate: (data['minimumSaleRate'] ?? 0.0).toDouble(),
      maximumSaleRate: (data['maximumSaleRate'] ?? 0.0).toDouble(),
      saleTaxRate: (data['saleTaxRate'] ?? 0.0).toDouble(),
      saleRate: (data['saleRate'] ?? 0.0).toDouble(),
      minimumStock: data['minimumStock'] ?? 0,
      maximumStock: data['maximumStock'] ?? 0,
      totalAmount: (data['totalAmount'] ?? 0.0).toDouble(),
      addedById: (data['addedById']),
      addedByName: (data['addedByName']),
      addedByPhone: (data['addedByPhone']),
      addedByCompanyId: (data['addedByCompanyId']),
      addedByCompanyName: (data['addedByCompanyName']),
      editedById: (data['editedById']),
      editedByName: (data['editedByName']),
      editedByPhone: (data['editedByPhone']),
      editedAt: (data['editedAt'] as Timestamp?) ?? Timestamp.now(),
      createdAt: (data['createdAt'] as Timestamp?)?.toDate(),
    );
  }

  // Convert Product to Map for Firestore
  Map<String, dynamic> toFirestore() {
    return {
      'productId': id,
      'name': name,
      'nameInArabic': nameInArabic,
      'quantity': quantity,
      'purchaseRate': purchaseRate,
      'purchaseTaxRate': purchaseTaxRate,
      'productUnit': productUnit,
      'itemCode': itemCode,
      'productCategoryId': productCategoryId,
      'productCategoryName': productCategoryName,
      'barcode': barcode,
      'description': description,
      'minimumSaleRate': minimumSaleRate,
      'maximumSaleRate': maximumSaleRate,
      'saleTaxRate': saleTaxRate,
      'saleRate': saleRate,
      'minimumStock': minimumStock,
      'maximumStock': maximumStock,
      'totalAmount': totalAmount,
      'addedById': addedById,
      'addedByName': addedByName,
      'addedByPhone': addedByPhone,
      'addedByCompanyId': addedByCompanyId,
      'addedByCompanyName': addedByCompanyName,
      'editedById': editedById,
      'editedByName': editedByName,
      'editedByPhone': editedByPhone,
      'editedAt': editedAt,
      'createdAt': FieldValue.serverTimestamp(),
    };
  }

  // Create a copy of Product with updated values
  Product copyWith({
    String? id,
    String? name,
    String? nameInArabic,
    int? quantity,
    double? purchaseRate,
    double? purchaseTaxRate,
    String? productUnit,
    String? itemCode,
    String? productCategoryId,
    String? productCategoryName,
    String? barcode,
    String? description,
    double? minimumSaleRate,
    double? maximumSaleRate,
    double? saleTaxRate,
    double? saleRate,
    int? minimumStock,
    int? maximumStock,
    double? totalAmount,
    String? addedById,
    String? addedByName,
    String? addedByPhone,
    String? addedByCompanyId,
    String? addedByCompanyName,
    String? editedById,
    String? editedByName,
    String? editedByPhone,
    Timestamp? editedAt, 
    DateTime? createdAt,
  }) {
    return Product(
      id: id ?? this.id,
      name: name ?? this.name,
      nameInArabic: nameInArabic ?? this.nameInArabic,
      quantity: quantity ?? this.quantity,
      purchaseRate: purchaseRate ?? this.purchaseRate,
      purchaseTaxRate: purchaseTaxRate ?? this.purchaseTaxRate,
      productUnit: productUnit ?? this.productUnit,
      itemCode: itemCode ?? this.itemCode,
      productCategoryId: productCategoryId ?? this.productCategoryId,
      productCategoryName: productCategoryName ?? this.productCategoryName,
      barcode: barcode ?? this.barcode,
      description: description ?? this.description,
      minimumSaleRate: minimumSaleRate ?? this.minimumSaleRate,
      maximumSaleRate: maximumSaleRate ?? this.maximumSaleRate,
      saleTaxRate: saleTaxRate ?? this.saleTaxRate,
      saleRate: saleRate ?? this.saleRate,
      minimumStock: minimumStock ?? this.minimumStock,
      maximumStock: maximumStock ?? this.maximumStock,
      totalAmount: totalAmount ?? this.totalAmount,
      addedById: addedById ?? this.addedById,
      addedByName: addedByName ?? this.addedByName,
      addedByPhone: addedByPhone ?? this.addedByPhone,
      addedByCompanyId: addedByCompanyId ?? this.addedByCompanyId,
      addedByCompanyName: addedByCompanyName ?? this.addedByCompanyName,
      editedById: editedById ?? this.editedById,
      editedByName: editedByName ?? this.editedByName,
      editedByPhone: editedByPhone ?? this.editedByPhone,
      editedAt: editedAt ?? this.editedAt,
      createdAt: createdAt ?? this.createdAt,
    );
  }
}


// Enhanced ProductProvider
class ProductProvider with ChangeNotifier {
  final CollectionReference _productsRef =
      FirebaseFirestore.instance.collection('PRODUCTS');
  String? userId;
  String? userPhone;
  String? userName;
  String? companyId;  
  ProductProvider() {
    // Initialize and fetch products on creation
    loadUserCredentials();
    fetchProducts();
  }
  Future<void> loadUserCredentials() async {
    final prefs = await SharedPreferences.getInstance();
    userId = prefs.getString('userId');
    userPhone = prefs.getString('userPhone');
    userName = prefs.getString('userName');
    companyId = prefs.getString('companyId');

    print('User loaded - ID: $userId, Phone: $userPhone');
    notifyListeners();

    // Credentials load ആയതിനു ശേഷം products fetch ചെയ്യുക
    fetchProducts();
  }

  List<Product> _products = [];
  bool _isLoading = false;
  String? _error;

  // Getters
  List<Product> get products => _products;
  bool get isLoading => _isLoading;
  String? get error => _error;
  Stream<QuerySnapshot> get productsStream {
    // if (userId == null && userPhone == null) {
    //   print('Warning: User credentials ഇല്ല!');
    //   return Stream.empty(); // ഒന്നും കാണിക്കില്ല
    // }

    // userId ഉണ്ടെങ്കിൽ അത് use ചെയ്യുക, ഇല്ലെങ്കിൽ userPhone use ചെയ്യുക
    if (userId != null) {
      return _productsRef
          .where('addedByCompanyId', isEqualTo: companyId)
          .orderBy('createdAt', descending: true)
          .snapshots();
    } else {
      return _productsRef
          .where('addedByPhone', isEqualTo: userPhone)
          .orderBy('createdAt', descending: true)
          .snapshots();
    }
  }

  // Initialize and fetch products
  Future<void> fetchProducts() async {
    try {
      _setLoading(true);
      _clearError();

      // Check if user credentials exist
      if (userId == null && userPhone == null) {
        await loadUserCredentials();

        if (userId == null && userPhone == null) {
          _setError('User credentials could not be found');
          return;
        }
      }

      Query query = _productsRef;

      // Filter using userId or userPhone
      if (userId != null) {
        query = query.where('addedByCompanyId', isEqualTo: companyId);
      } else if (userPhone != null) {
        query = query.where('addedByPhone', isEqualTo: userPhone);
      }

      final querySnapshot =
          await query.orderBy('createdAt', descending: true).get();
      _products =
          querySnapshot.docs.map((doc) => Product.fromFirestore(doc)).toList();

      print('${_products.length} products loaded for current user');
      notifyListeners();
    } catch (e) {
      _setError('Failed to load products: $e');
      print('Error: $e');
    } finally {
      _setLoading(false);
    }
  }

  // Add product method
  Future<void> addProduct(Map<String, dynamic> productData) async {
    // try{
    // Create a document reference with the timestamp as ID
    String docId = DateTime.now().millisecondsSinceEpoch.toString();

    // Add product with specific error handling
    await _productsRef.doc(docId).set({
      ...productData,
      'productId': docId,
      'createdAt': FieldValue.serverTimestamp(),
    });

    // Add to local list immediately for better UX
    _products.insert(
        0,
        Product(
          id: docId,
          name: productData['name'],
          nameInArabic: productData['nameInArabic'],
          quantity: productData['quantity'],
          purchaseRate: productData['purchaseRate'],
          purchaseTaxRate: productData['purchaseTaxRate'],
          productUnit: productData['productUnit'],
          itemCode: productData['itemCode'],
          productCategoryId: productData['productCategoryId'],
          productCategoryName: productData['productCategoryName'],
          barcode: productData['barcode'],
          description: productData['description'],
          minimumSaleRate: productData['minimumSaleRate'],
          maximumSaleRate: productData['maximumSaleRate'],
          saleTaxRate: productData['saleTaxRate'],
          saleRate: productData['saleRate'],
          minimumStock: productData['minimumStock'],
          maximumStock: productData['maximumStock'],
          totalAmount: productData['totalAmount'],
          addedById: productData['addedById'],
          addedByName: productData['addedByName'],
          addedByPhone: productData['addedByPhone'],
          addedByCompanyId: productData['addedByCompanyId'],
          addedByCompanyName: productData['addedByCompanyName'],
          editedById: productData['editedById'],
          editedByName: productData['editedByName'],

          editedByPhone: productData['editedByPhone'],
          editedAt: productData['editedAt'],
          createdAt: DateTime.now(),
        ));
    // Insert at beginning for latest first
    notifyListeners();
    // } catch (e) {
    //   print('Error adding product to Firestore: $e');
    //   if (e.toString().contains('permission-denied')) {
    //     throw 'Permission denied. Please check Firestore rules or contact support.';
    //   } else if (e.toString().contains('not-found')) {
    //     throw 'Database connection error. Please check your connection.';
    //   } else {
    //     throw 'Failed to add product: ${e.toString()}';
    //   }
    // } finally {
    //   _setLoading(false);
    // }
  }

  // Update product method
  Future<void> updateProduct(Product product) async {
    try {
      _setLoading(true);
      _clearError();

      print('Updating product: ${product.name}');

      // Create update data without server timestamp for updates
      final updateData = {
        'name': product.name,
        'quantity': product.quantity,
        'purchaseRate': product.purchaseRate,
        'purchaseTaxRate': product.purchaseTaxRate,
        'productUnit': product.productUnit,
        'itemCode': product.itemCode,
        'productCategoryId': product.productCategoryId,
        'productCategoryName': product.productCategoryName,
        'barcode': product.barcode,
        'description': product.description,
        'minimumSaleRate': product.minimumSaleRate,
        'maximumSaleRate': product.maximumSaleRate,
        'saleTaxRate': product.saleTaxRate,
        'saleRate': product.saleRate,
        'minimumStock': product.minimumStock,
        'maximumStock': product.maximumStock,
        'totalAmount': product.totalAmount,
        'editedById': product.addedById,
        'editedByName': product.addedByName,
        'editedByPhone': product.addedByPhone,
        'editedAt': Timestamp.now(),
      };

      await _productsRef.doc(product.id).update(updateData);

      print('Product updated successfully');

      // Update local list
      final index = _products.indexWhere((p) => p.id == product.id);
      if (index != -1) {
        _products[index] = product;
        notifyListeners();
      }
    } catch (e) {
      print('Error updating product: $e');
      _setError('Failed to update product: $e');
      rethrow;
    } finally {
      _setLoading(false);
    }
  }

  // Delete product method
  Future<void> deleteProduct(String productId) async {
    try {
      _setLoading(true);
      _clearError();

      print('Deleting product with ID: $productId');

      await _productsRef.doc(productId).delete();

      print('Product deleted from Firestore successfully');

      // Remove from local list
      _products.removeWhere((product) => product.id == productId);
      notifyListeners();
    } catch (e) {
      print('Error deleting product: $e');
      _setError('Failed to delete product: $e');
      rethrow;
    } finally {
      _setLoading(false);
    }
  }

  // Get product by ID
  Product? getProductById(String id) {
    try {
      return _products.firstWhere((product) => product.id == id);
    } catch (e) {
      return null;
    }
  }

  // Search products by name
  List<Product> searchProducts(String query) {
    if (query.isEmpty) return _products;
    return _products
        .where((product) =>
            product.name.toLowerCase().contains(query.toLowerCase()))
        .toList();
  }

  // Update stock method
  Future<void> updateStock(String productId, int additionalQuantity) async {
    try {
      _setLoading(true);
      _clearError();

      print('Updating stock for product ID: $productId');

      // Get current product from Firestore
      final docSnapshot = await _productsRef.doc(productId).get();
      if (!docSnapshot.exists) {
        throw 'Product not found';
      }

      final currentQuantity = docSnapshot.get('quantity') ?? 0;
      final newQuantity = currentQuantity + additionalQuantity;

      // Update in Firestore
      await _productsRef.doc(productId).update({
        'quantity': newQuantity,
        'updatedAt': FieldValue.serverTimestamp(),
      });

      // Update local list
      final index = _products.indexWhere((p) => p.id == productId);
      if (index != -1) {
        _products[index] = _products[index].copyWith(quantity: newQuantity);
        notifyListeners();
      }

      print('Stock updated successfully. New quantity: $newQuantity');
    } catch (e) {
      print('Error updating stock: $e');
      _setError('Failed to update stock: $e');
      rethrow;
    } finally {
      _setLoading(false);
    }
  }

  // Helper methods
  void _setLoading(bool loading) {
    _isLoading = loading;
    notifyListeners();
  }

  void _setError(String error) {
    _error = error;
    notifyListeners();
  }

  void _clearError() {
    _error = null;
  }

  // Convert QuerySnapshot to List<Product>
  void _updateProductsFromSnapshot(QuerySnapshot snapshot) {
    _products = snapshot.docs.map((doc) => Product.fromFirestore(doc)).toList();
    notifyListeners();
  }
}
// Assume this is your ProductProvider

// EditProductScreen
class EditProductScreen extends StatefulWidget {
  final Product product;

  const EditProductScreen({super.key, required this.product});

  @override
  _EditProductScreenState createState() => _EditProductScreenState();
}

class _EditProductScreenState extends State<EditProductScreen> {
  final _formKey = GlobalKey<FormState>();
  late TextEditingController _nameController;
  late TextEditingController _nameInArabicController;
  late TextEditingController _quantityController;
  late TextEditingController _purchaseRateController;
  late TextEditingController _purchaseTaxRateController;
  late TextEditingController _itemCodeController;
  late TextEditingController _barCodeController;
  late TextEditingController _descriptionController;
  late TextEditingController _saleRateController;
  late TextEditingController _maximumSaleRateController;
  late TextEditingController _minimumSaleRateController;
  late TextEditingController _saleTaxRateController;
  late TextEditingController _totalAmountController;
  late TextEditingController _minimumStockController;
  late TextEditingController _maximumStockController;

  String? selectedCategoryId;
  String? selectedCategoryName;
  String? selectedUnit;

  @override
  void initState() {
    super.initState();
    _initializeControllers();
    _saleRateController.addListener(_onSaleRateChanged);
    _totalAmountController.addListener(_onTotalAmountChanged);
  }

  void _initializeControllers() {
    _nameController = TextEditingController(text: widget.product.name);
    _nameInArabicController = TextEditingController(
      text: widget.product.nameInArabic,
    );
    _quantityController = TextEditingController(
      text: widget.product.quantity.toString(),
    );
    _purchaseRateController = TextEditingController(
      text: widget.product.purchaseRate.toString(),
    );
    _purchaseTaxRateController = TextEditingController(
      text: widget.product.purchaseTaxRate.toString(),
    );
    _itemCodeController = TextEditingController(text: widget.product.itemCode);
    _barCodeController = TextEditingController(text: widget.product.barcode);
    _descriptionController = TextEditingController(
      text: widget.product.description,
    );
    _saleRateController = TextEditingController(
      text: widget.product.saleRate.toString(),
    );
    _maximumSaleRateController = TextEditingController(
      text: widget.product.maximumSaleRate.toString(),
    );
    _minimumSaleRateController = TextEditingController(
      text: widget.product.minimumSaleRate.toString(),
    );
    _saleTaxRateController = TextEditingController(
      text: widget.product.saleTaxRate.toString(),
    );
    _totalAmountController = TextEditingController(
      text: widget.product.totalAmount.toString(),
    );
    _minimumStockController = TextEditingController(
      text: widget.product.minimumStock.toString(),
    );
    _maximumStockController = TextEditingController(
      text: widget.product.maximumStock.toString(),
    );

    selectedCategoryId = widget.product.productCategoryId;
    selectedCategoryName = widget.product.productCategoryName;
    selectedUnit = widget.product.productUnit;
  }

  bool _isCalculating = false;
  String _lastSaleRateText = '';
  String _lastTotalAmountText = '';

  void _onSaleRateChanged() {
    final currentSaleText = _saleRateController.text;
    if (currentSaleText == _lastSaleRateText) return;
    _lastSaleRateText = currentSaleText;
    _calculateFromSaleRate(currentSaleText);
  }

  void _onTotalAmountChanged() {
    final currentTotalText = _totalAmountController.text;
    if (currentTotalText == _lastTotalAmountText) return;
    _lastTotalAmountText = currentTotalText;
    _calculateFromTotalAmount(currentTotalText);
  }

  void _calculateFromSaleRate(String saleText) {
    if (_isCalculating) return;
    const double taxPercent = 15;
    try {
      _isCalculating = true;
      final saleRate = double.tryParse(saleText) ?? 0.0;
      final taxAmount = (saleRate * taxPercent) / 100;
      final totalAmount = saleRate + taxAmount;

      final newTaxText = taxAmount.toStringAsFixed(2);
      final newTotalText = totalAmount.toStringAsFixed(2);

      if (_saleTaxRateController.text != newTaxText) {
        _saleTaxRateController.text = newTaxText;
      }
      if (_totalAmountController.text != newTotalText) {
        _totalAmountController.text = newTotalText;
      }
    } catch (e) {
      print('Error calculating from sale rate: $e');
    } finally {
      _isCalculating = false;
    }
  }

  void _calculateFromTotalAmount(String totalText) {
    if (_isCalculating) return;
    const double taxPercent = 15;
    try {
      _isCalculating = true;
      final total = double.tryParse(totalText) ?? 0.0;
      final saleRate = taxPercent >= -100
          ? total / (1 + taxPercent / 100)
          : total;
      final taxAmount = total - saleRate;

      final newSaleText = saleRate.toStringAsFixed(2);
      final newTaxText = taxAmount.toStringAsFixed(2);

      if (_saleRateController.text != newSaleText) {
        _saleRateController.text = newSaleText;
      }
      if (_saleTaxRateController.text != newTaxText) {
        _saleTaxRateController.text = newTaxText;
      }
    } catch (e) {
      print('Error calculating from total amount: $e');
    } finally {
      _isCalculating = false;
    }
  }

  Future<void> _submitUpdate() async {
    if (!_formKey.currentState!.validate()) return;

    try {
      final prefs = await SharedPreferences.getInstance();
      final userPhone = prefs.getString('userPhone') ?? '1234567890';
      final userName = prefs.getString('userName') ?? 'Admin';
      final userId = prefs.getString('userId') ?? 'admin123';
      final companyId = prefs.getString('companyId') ?? 'company123';
      final companyName =
          prefs.getString('companyName') ?? 'Default Company';
      final provider = context.read<ProductProvider>();

      final updatedProduct = Product(
        id: widget.product.id,
        name: _nameController.text.trim(),
        nameInArabic: _nameInArabicController.text.trim(),
        quantity: int.parse(_quantityController.text.trim()),
        purchaseRate: double.parse(_purchaseRateController.text.trim()),
        purchaseTaxRate: double.parse(_purchaseTaxRateController.text.trim()),
        productUnit: selectedUnit ?? widget.product.productUnit,
        itemCode: _itemCodeController.text.trim(),
        productCategoryId: selectedCategoryId,
        productCategoryName: selectedCategoryName,
        barcode: _barCodeController.text.trim(),
        description: _descriptionController.text.trim(),
        minimumSaleRate: double.parse(_minimumSaleRateController.text.trim()),
        maximumSaleRate: double.parse(_maximumSaleRateController.text.trim()),
        saleTaxRate: double.parse(_saleTaxRateController.text.trim()),
        saleRate: double.parse(_saleRateController.text.trim()),
        minimumStock: int.parse(_minimumStockController.text.trim()),
        maximumStock: int.parse(_maximumStockController.text.trim()),
        totalAmount: double.parse(_totalAmountController.text.trim()),
        addedById: userId,
        addedByName: userName,
        addedByPhone: userPhone,
        addedByCompanyId: companyId,
        addedByCompanyName: companyName,
        editedById: userId,
        editedByName: userName,
        editedByPhone: userPhone,
        editedAt: Timestamp.now(),
        createdAt: widget.product.createdAt,
      );

      await provider.updateProduct(updatedProduct);

      if (mounted) {
        Navigator.of(context).pop();
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text(
              'Product updated successfully',
              style: GoogleFonts.poppins(),
            ),
            backgroundColor: Colors.green,
          ),
        );
      }
    } catch (e) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text(
            'Error updating product: $e',
            style: GoogleFonts.poppins(),
          ),
          backgroundColor: Colors.red,
        ),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    final themeProvider = Provider.of<ThemeProvider>(context);  
    final provider = Provider.of<ProductProvider>(context);
    final categoryProvider=Provider.of<CategoryProvider>(context);
    return Scaffold(
      // appBar: AppBar(
      //   title: Text(
      //     'Edit Product',
      //     style: GoogleFonts.poppins(
      //       color: Colors.white,
      //       fontWeight: FontWeight.w500,
      //     ),
      //   ),
      //   // backgroundColor: Colors.transparent,
        
      //   centerTitle: true,
      // ),
      extendBody: true,
    
      backgroundColor: Colors.transparent,
      body: Container(decoration: BoxDecoration(gradient: ThemeColors.blueRadialGradient),
        child: SafeArea(
          child: Column(
            children: [GlassContainer(padding: EdgeInsets.all(16),margin: EdgeInsets.all(12),child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                GestureDetector(
                  onTap: () => Navigator.of(context).pop(),
                  child: Container(child: Icon(Icons.arrow_back, color: Colors.white)),
                ),
                Text(
                  'Edit Product',
                  style: GoogleFonts.poppins(
                    color: Colors.white,
                    fontWeight: FontWeight.w500,
                    fontSize: 20,
                  ),
                ),
                SizedBox(width: 24), // Placeholder for alignment
              ],
            ),),
              Expanded(
                child: SingleChildScrollView(
                  padding: const EdgeInsets.all(16.0),
                  child: Form(
                    key: _formKey,
                    child: Column(
                      children: [
                        _buildTextField(
                          controller: _nameController,
                          label: 'Product Name In English',
                          validator: (v) =>
                              v?.isEmpty ?? true ? 'Enter product name' : null,
                        ),
                        const SizedBox(height: 12),
                        _buildTextField(
                          controller: _nameInArabicController,
                          label: 'Product Name In Arabic',
                          validator: (v) =>
                              v?.isEmpty ?? true ? 'Enter product name' : null,
                        ),
                        const SizedBox(height: 0),  Align(alignment: Alignment.centerLeft, child: Text('   Category', style: TextStyle(color: themeProvider.themeTextColor),)),
                        Row(crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Expanded(
                              child:
                              GlassContainer(
                                padding: EdgeInsets.all(0),
                                borderRadius: 12,
                                child: FormField<String>(
                                  initialValue: selectedCategoryId,
                                  validator: (v) => v == null ? 'Select a category' : null,
                                  builder: (field) {
                                    final available = categoryProvider.categories
                                        .where((cat) => cat.addedById == provider.userId)
                                        .toList();
                                    return Column(
                                      crossAxisAlignment: CrossAxisAlignment.start,
                                      children: [
                                        Theme(
                                          data: Theme.of(context).copyWith(dividerColor: Colors.transparent),
                                          child: ExpansionTile(iconColor: themeProvider.themeTextColor,
                                            tilePadding: const EdgeInsets.symmetric(horizontal: 12, vertical: 0),
                                            childrenPadding: const EdgeInsets.symmetric(horizontal: 8),
                                            title: Text(
                                              selectedCategoryName ?? 'Select Category',
                                              style: GoogleFonts.poppins(
                                                color: themeProvider.themeTextColor,
                                                fontSize: 14,
                                              ),
                                            ),
                                            trailing:  Icon(Icons.keyboard_arrow_down ,color: themeProvider.themeTextColor),
                                            children: available.isEmpty
                                                ? [
                                                    Padding(
                                                      padding: const EdgeInsets.symmetric(vertical: 8.0),
                                                      child: Text(
                                                        'No categories found',
                                                        style: GoogleFonts.poppins(color: Colors.white),
                                                      ),
                                                    )
                                                  ]
                                                : available.map((cat) {
                                                    return ListTile(
                                                      dense: true,
                                                      title: Text(cat.name, style: GoogleFonts.poppins(color: themeProvider.themeTextColor)),
                                                      onTap: () {
                                                        // update form field and local selection
                                                        field.didChange(cat.id);
                                                        _updateSelectedCategory(cat.id, categoryProvider.categories);
                                                        // close the tile by unfocusing (ExpansionTile will collapse on rebuild)
                                                        FocusScope.of(context).unfocus();
                                                      },
                                                    );
                                                  }).toList(),
                                          ),
                                        ),
                                        if (field.hasError)
                                          Padding(
                                            padding: const EdgeInsets.only(left: 12.0, top: 6.0),
                                            child: Text(
                                              field.errorText ?? '',
                                              style: GoogleFonts.poppins(color: Colors.red, fontSize: 12),
                                            ),
                                          ),
                                      ],
                                    );
                                  },
                                ),
                              ),),
                            const SizedBox(width: 12),
                            _buildAddCategoryButton(),
                          ],
                        ),
                        const SizedBox(height: 0),Align(alignment: Alignment.centerLeft, child: Text('   Unit', style: TextStyle(color: themeProvider.themeTextColor),)),
                        GlassContainer(
                          padding: EdgeInsets.all(0),
                          borderRadius: 12,
                          child: FormField<String>(
                          initialValue: selectedUnit,
                          validator: (v) =>
                            v == null ? 'Select a product unit' : null,
                          builder: (field) {
                            final units = [
                            'pcs',
                            'piece',
                            'unit',
                            'kg',
                            'g',
                            'mg',
                            'ton',
                            'tonne',
                            'lb',
                            'oz',
                            'ltr',
                            'l',
                            'ml',
                            'cl',
                            'm3',
                            'cm3',
                            'm',
                            'cm',
                            'mm',
                            'inch',
                            'ft',
                            'yard',
                            'dozen',
                            'pair',
                            'set',
                            'box',
                            'carton',
                            'case',
                            'pack',
                            'packet',
                            'sachet',
                            'bag',
                            'bottle',
                            'can',
                            'jar',
                            'tube',
                            'roll',
                            'sheet',
                            'tray',
                            'pallet',
                            'reel',
                            'spool',
                            'bundle',
                            'stick',
                            'bar',
                            'tablet',
                            'capsule',
                            'ampoule',
                            'vial',
                            'strip',
                            'cup',
                            'serving',
                            ];
                            return Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Theme(
                              data: Theme.of(context)
                                .copyWith(dividerColor: Colors.transparent),
                              child: ExpansionTile(
                                iconColor: themeProvider.themeTextColor,
                                tilePadding: const EdgeInsets.symmetric(
                                  horizontal: 12, vertical: 0),
                                childrenPadding:
                                  const EdgeInsets.symmetric(horizontal: 8),
                                title: Text(
                                selectedUnit ?? 'Select Product Unit',
                                style: GoogleFonts.poppins(
                                  color: themeProvider.themeTextColor,
                                  fontSize: 14,
                                ),
                                ),
                                trailing:  Icon(Icons.keyboard_arrow_down,color: themeProvider.themeTextColor),
                                children: units.isEmpty
                                  ? [
                                    Padding(
                                    padding:
                                      const EdgeInsets.symmetric(vertical: 8.0),
                                    child: Text(
                                      'No units available',
                                      style: GoogleFonts.poppins(
                                        color: themeProvider.themeTextColor ),
                                    ),
                                    )
                                  ]
                                  : units.map((u) {
                                    return ListTile(
                                    dense: true,
                                    title: Text(u,
                                      style: GoogleFonts.poppins(
                                        color: themeProvider.themeTextColor)),
                                    onTap: () {
                                      field.didChange(u);
                                      setState(() {
                                      selectedUnit = u;
                                      });
                                      FocusScope.of(context).unfocus();
                                    },
                                    );
                                  }).toList(),
                              ),
                              ),
                              if (field.hasError)
                              Padding(
                                padding:
                                  const EdgeInsets.only(left: 12.0, top: 6.0),
                                child: Text(
                                field.errorText ?? '',
                                style: GoogleFonts.poppins(
                                  color: Colors.red, fontSize: 12),
                                ),
                              ),
                            ],
                            );
                          },
                          ),
                        ),
                        const SizedBox(height: 12),
                        Row(
                          children: [
                            Expanded(
                              child: _buildTextField(
                                controller: _quantityController,
                                label: 'Quantity',
                                keyboardType: TextInputType.number,
                                validator: (v) => _validateNumber(v, isInt: true),
                              ),
                            ),
                            const SizedBox(width: 12),
                            Expanded(
                              child: _buildTextField(
                                controller: _minimumStockController,
                                label: 'Min Stock',
                                keyboardType: TextInputType.number,
                                validator: (v) => _validateNumber(v, isInt: true),
                              ),
                            ),
                            const SizedBox(width: 12),
                            Expanded(
                              child: _buildTextField(
                                controller: _maximumStockController,
                                label: 'Max Stock',
                                keyboardType: TextInputType.number,
                                validator: (v) => _validateNumber(v, isInt: true),
                              ),
                            ),
                          ],
                        ),
                        const SizedBox(height: 12),
                        Row(
                          children: [
                            Expanded(
                              child: _buildTextField(
                                controller: _purchaseRateController,
                                label: 'Purchase Rate',
                                prefixText: '﷼ ',
                                keyboardType: TextInputType.numberWithOptions(
                                  decimal: true,
                                ),
                                validator: (v) => _validateNumber(v),
                              ),
                            ),
                            const SizedBox(width: 12),
                            Expanded(
                              child: _buildTextField(
                                controller: _purchaseTaxRateController,
                                label: 'Purchase Tax Rate',
                                prefixText: '﷼ ',
                                keyboardType: TextInputType.numberWithOptions(
                                  decimal: true,
                                ),
                                validator: (v) => _validateNumber(v),
                              ),
                            ),
                          ],
                        ),
                        const SizedBox(height: 12),
                        
                        Row(
                          children: [
                            Expanded(
                              child: _buildTextField(
                                controller: _saleRateController,
                                label: 'Sale Rate',
                                prefixText: '﷼ ',
                                keyboardType: TextInputType.numberWithOptions(
                                  decimal: true,
                                ),
                                validator: (v) => _validateNumber(v),
                              ),
                            ),
                            const SizedBox(width: 12),
                            Expanded(
                              child: _buildTextField(
                                controller: _saleTaxRateController,
                                label: 'Sale Tax Rate',
                                prefixText: '﷼ ',
                                keyboardType: TextInputType.numberWithOptions(
                                  decimal: true,
                                ),
                                validator: (v) => _validateNumber(v),
                              ),
                            ),
                          ],
                        ),
                        const SizedBox(height: 12),
                        Row(
                          children: [
                            Expanded(
                              child: _buildTextField(
                                controller: _minimumSaleRateController,
                                label: 'Min Sale Rate',
                                prefixText: '﷼ ',
                                keyboardType: TextInputType.numberWithOptions(
                                  decimal: true,
                                ),
                                validator: (v) => _validateNumber(v),
                              ),
                            ),
                            const SizedBox(width: 12),
                            Expanded(
                              child: _buildTextField(
                                controller: _maximumSaleRateController,
                                label: 'Max Sale Rate',
                                prefixText: '﷼ ',
                                keyboardType: TextInputType.numberWithOptions(
                                  decimal: true,
                                ),
                                validator: (v) => _validateNumber(v),
                              ),
                            ),
                          ],
                        ),
                        const SizedBox(height: 12),
                        Row(
                          children: [
                            Expanded(
                              child: _buildTextField(
                                controller: _totalAmountController,
                                label: 'Total Amount',
                                prefixText: '',
                                keyboardType: TextInputType.numberWithOptions(
                                  decimal: true,
                                ),
                                enabled: true,
                              ),
                            ),
                            const SizedBox(width: 12),
                            Expanded(
                              child: _buildTextField(
                                controller: TextEditingController(
                                  text: widget.product.id,
                                ),
                                label: 'Product ID',
                                enabled: true,
                              ),
                            ),
                          ],
                        ),
                        const SizedBox(height: 12),
                        Row(
                          children: [
                            Expanded(
                              child: _buildTextField(
                                controller: _itemCodeController,
                                label: 'Item Code',
                                validator: (v) =>
                                    v?.isEmpty ?? true ? 'Enter Item code' : null,
                              ),
                            ),
                            const SizedBox(width: 12),
                            Expanded(
                              child: _buildTextField(
                                controller: _barCodeController,
                                label: 'Barcode',
                                validator: (v) =>
                                    v?.isEmpty ?? true ? 'Enter barcode' : null,
                              ),
                            ),
                          ],
                        ),
                        const SizedBox(height: 12),
                        _buildTextField(
                          controller: _descriptionController,
                          label: 'Description',
                          validator: (v) =>
                              v?.isEmpty ?? true ? 'Enter a description' : null,
                        ),
                        const SizedBox(height: 20),
                        Row(
                          children: [
                            Expanded(
                              child: GlassContainer(padding: EdgeInsets.all(0),borderRadius: 30 ,
                                child: Center(
                                  child: OutlinedButton(
                                    onPressed: () => Navigator.of(context).pop(),
                                    style: OutlinedButton.styleFrom(
                                       side: BorderSide(color: Colors.transparent, width: 1.5),
                                      shape: RoundedRectangleBorder(
                                        borderRadius: BorderRadius.circular(30),
                                      ),
                                      padding: const EdgeInsets.symmetric(vertical: 12),
                                      backgroundColor: Colors.transparent,
                                    ),
                                    child: Text(
                                      'Cancel',
                                      style: GoogleFonts.poppins(
                                        color: themeProvider.themeTextColor ,
                                        fontSize: 16,
                                        fontWeight: FontWeight.w500,
                                      ),
                                    ),
                                  ),
                                ),
                              ),
                            ),
                            const SizedBox(width: 12),
                            Expanded(
                              child: InkWell(
                                onTap: _submitUpdate,
                                child: Container(
                                  decoration: BoxDecoration(
                                    gradient: LinearGradient(
                                      colors: [Colors.blue[300]!, Colors.blue[100]!],
                                      begin: Alignment.topLeft,
                                      end: Alignment.bottomRight,
                                    ),
                                    borderRadius: BorderRadius.circular(30),
                                  ),
                                  padding: const EdgeInsets.symmetric(vertical: 12),
                                  alignment: Alignment.center,
                                  child: Text(
                                    'Update',
                                    style: GoogleFonts.poppins(
                                      fontSize: 16,
                                      fontWeight: FontWeight.w600,
                                      color: Colors.blue[900],
                                    ),
                                  ),
                                ),
                              ),
                            ),
                          ],
                        ),
                      ],
                    ),
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildAddCategoryRow(BuildContext context) {
    return Row(
      children: [
        Expanded(
          child: TextFormField(
            readOnly: true,
            decoration: _getDropdownDecoration(
              'Category',
              hintText: 'No categories found',
            ),
          ),
        ),
        const SizedBox(width: 12),
        _buildAddCategoryButton(),
      ],
    );
  }

  Widget _buildAddCategoryButton() {final themeProvider=Provider.of<ThemeProvider>(context);
    return GlassContainer(padding: EdgeInsets.symmetric(vertical: 5),borderRadius: 12,
      child: Container(
        width: 75,
        height: 48,
        decoration: BoxDecoration(
          color: Colors.transparent,
          borderRadius: BorderRadius.circular(12),
          // border: Border.all(color: Colors.grey.shade400),
        ),
        child: Material(
          color: Colors.transparent,
          child: InkWell(
            borderRadius: BorderRadius.circular(12),
            onTap: () async {
              await Navigator.push(
                context,
                CupertinoPageRoute(
                  builder: (_) => const AddProductCategoryScreen(),
                ),
              );
              setState(() {});
            },
            child: Center(child: Text('Add', style: GoogleFonts.poppins(color: themeProvider.themeTextColor))),
          ),
        ),
      ),
    );
  }

  InputDecoration _getDropdownDecoration(String label, {String? hintText}) {
    return InputDecoration(
      labelText: label,
      hintText: hintText,
      labelStyle: GoogleFonts.poppins(color: Colors.grey[600]),
      enabledBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(12),
        borderSide: BorderSide(color: Colors.grey[300]!),
      ),
      focusedBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(12),
        borderSide: BorderSide(color: Colors.grey[400]!, width: 1),
      ),
      filled: true,
      fillColor: Colors.white,
      contentPadding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
    );
  }

  void _updateSelectedCategory(String? val, List<Category> categories) {
    setState(() {
      selectedCategoryId = val;
      if (val != null) {
        try {
          final selectedDoc = categories.firstWhere((cat) => cat.id == val);
          selectedCategoryName = selectedDoc.name;
        } catch (e) {
          print('Error finding category: $e');
          selectedCategoryName = null;
        }
      } else {
        selectedCategoryName = null;
      }
    });
  }

  String? _validateNumber(String? value, {bool isInt = false}) {
    if (value == null || value.isEmpty) {
      return 'Required';
    }
    final number = double.tryParse(value);
    if (number == null) {
      return 'Invalid number';
    }
    if (isInt && number != number.toInt()) {
      return 'Must be an integer';
    }
    return null;
  }

  Widget _buildTextField({
    required TextEditingController controller,
    required String label,
    String? prefixText,
    TextInputType? keyboardType,
    String? Function(String?)? validator,
    bool enabled = true,
  }) {
    final themeProvider=Provider.of<ThemeProvider>(context);
    return GlassContainer(borderRadius:12,padding: EdgeInsets.only(top :10),
      child: TextFormField(
        controller: controller,
        keyboardType: keyboardType,
        enabled: enabled,
        decoration: InputDecoration(
          labelText: label,
          prefixText: prefixText,prefixStyle: TextStyle(color: themeProvider.themeTextColor),
         
          labelStyle: GoogleFonts.poppins(color: themeProvider.themeTextColor),
          enabledBorder: OutlineInputBorder(
            borderRadius: BorderRadius.circular(12),
            borderSide: BorderSide(color: const Color.fromARGB(0, 224, 224, 224)),
          ),
          focusedBorder: OutlineInputBorder(
            borderRadius: BorderRadius.circular(12),
            borderSide: BorderSide(
              color: const Color.fromARGB(0, 224, 224, 224),
              width: 1,
            ),
          ),
          // filled: true,
          // fillColor: Colors.white,
          contentPadding: const EdgeInsets.symmetric(
            horizontal: 16,
            vertical: 12,
          ),
        ),
        style: GoogleFonts.poppins(color: themeProvider.themeTextColor),
        validator: validator,
      ),
    );
  }

  @override
  void dispose() {
    _saleRateController.removeListener(_onSaleRateChanged);
    _totalAmountController.removeListener(_onTotalAmountChanged);
    _nameController.dispose();
    _nameInArabicController.dispose();
    _quantityController.dispose();
    _purchaseRateController.dispose();
    _purchaseTaxRateController.dispose();
    _itemCodeController.dispose();
    _barCodeController.dispose();
    _descriptionController.dispose();
    _saleRateController.dispose();
    _maximumSaleRateController.dispose();
    _minimumSaleRateController.dispose();
    _saleTaxRateController.dispose();
    _totalAmountController.dispose();
    _minimumStockController.dispose();
    _maximumStockController.dispose();
    super.dispose();
  }
}

// ProductsScreen
class ProductsScreen extends StatelessWidget {
  ProductsScreen({super.key});

  final TextEditingController _searchController = TextEditingController();

  void _showAddStockDialog(BuildContext context, Product product) {
    final formKey = GlobalKey<FormState>();
    final TextEditingController quantityController = TextEditingController();

    showGeneralDialog(
      context: context,
      barrierDismissible: true,
      barrierLabel: MaterialLocalizations.of(context).modalBarrierDismissLabel,
      pageBuilder: (context, animation, secondaryAnimation) {
        final themeProvider=Provider.of<ThemeProvider>(context);
        final languageProvider=Provider.of<LanguageProvider>(context);  
        return ScaleTransition(
          scale: Tween<double>(begin: 0.8, end: 1.0).animate(
            CurvedAnimation(parent: animation, curve: Curves.easeOutBack),
          ),
          child: AlertDialog(
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(16),
          ),
          backgroundColor: Colors.transparent,
          elevation: 8,
          content: SizedBox(height: 300,width: 300,
            child: GlassContainer(blurStrength: 10,reflectionIntensity: 0.3,surfaceOpacity: 0,
              child: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                Text(
                 languageProvider.translate('add_stock'),
                  style: GoogleFonts.poppins(
                  fontSize: 20,
                  fontWeight: FontWeight.w600,
                  color: themeProvider.themeTextColor,
                  ),
                ),
                const SizedBox(height: 16),
                Form(
                  key: formKey,
                  child: Column(
                  mainAxisSize: MainAxisSize.min,
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                    product.name,
                    style: GoogleFonts.poppins(
                      fontWeight: FontWeight.w600,
                      fontSize: 16,
                      color: themeProvider.themeTextColor,
                    ),
                    ),
                    const SizedBox(height: 8),
                    Text(
                    '${languageProvider.translate('current_stock')}: ${product.quantity}',
                    style: GoogleFonts.poppins(color: themeProvider.themeTextColor.withOpacity(0.8)),
                    ),
                    const SizedBox(height: 12),
                    _buildTextField(context,
                    controller: quantityController,
                    label: languageProvider.translate('additional_quantity'),
                    keyboardType: TextInputType.number,
                    validator: (value) {
                      if (value == null || value.isEmpty) {
                      return languageProvider.translate('enter_quantity');
                      }
                      if (int.tryParse(value) == null) {
                      return languageProvider.translate('enter_valid_number');
                      }
                      if (int.parse(value) <= 0) return languageProvider.translate('enter_positive_number');
                      return null;
                    },
                    ),
                  ],
                  ),
                ),
                const SizedBox(height: 24),
                Row(
                  mainAxisAlignment: MainAxisAlignment.end,
                  children: [
                  Expanded(
                    child: GlassContainer(padding: EdgeInsets.all(0),borderRadius: 30, 
                      child: Center(
                        child: TextButton(
                          onPressed: () => Navigator.pop(context),
                          child: Text(
                          languageProvider.translate('cancel'),
                          style: GoogleFonts.poppins(color: themeProvider.themeTextColor.withOpacity(0.8)),
                          ),
                        ),
                      ),
                    ),
                  ),
                  const SizedBox(width: 8),
                  Expanded(
                    child: ElevatedButton(
                      style: ElevatedButton.styleFrom(
                      backgroundColor: Colors.blue.withOpacity(0.7),
                      foregroundColor: Colors.white,
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(30),
                      ),
                      padding: const EdgeInsets.symmetric(
                        horizontal: 24,
                        vertical: 12,
                      ),
                      ),
                      onPressed: () async {
                      if (formKey.currentState!.validate()) {
                        await context.read<ProductProvider>().updateStock(
                        product.id,
                        int.parse(quantityController.text),
                        );
                        Navigator.pop(context);
                        if (context.mounted) {
                        ScaffoldMessenger.of(context).showSnackBar(
                          SnackBar(
                          content: Text(
                            languageProvider.translate('stock_updated_successfully'),
                            style: GoogleFonts.poppins(),
                          ),
                          backgroundColor: ProductsScreenColors.teal,
                          behavior: SnackBarBehavior.floating,
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(8),
                          ),
                          ),
                        );
                        }
                      }
                      },
                      child: Text(
                      languageProvider.translate('update'),
                      style: GoogleFonts.poppins(fontWeight: FontWeight.w500),
                      ),
                    ),
                  ),
                  ],
                ),
                ],
              ),
            ),
          ),
          ),
        );
      },
    );
  }

  Widget _buildTextField(BuildContext context,{
    TextEditingController? controller,
    String? label,
    String? initialValue,
    String? prefixText,
    TextInputType? keyboardType,
    bool readOnly = false,
    bool enabled = true,
    String? Function(String?)? validator,
  }) {
    final themeProvider=Provider.of<ThemeProvider>(context);
    return GlassContainer(padding: EdgeInsets.all(10),borderRadius: 12,
      child: TextFormField(cursorColor: themeProvider.themeTextColor  ,
        controller: controller,
        initialValue: initialValue,
        readOnly: readOnly,
        enabled: enabled,
        keyboardType: keyboardType,
        decoration: InputDecoration(
          hintText: label,
          prefixText: prefixText,
          hintStyle: GoogleFonts.poppins(color: themeProvider.themeTextColor),
          enabledBorder: OutlineInputBorder(
            borderRadius: BorderRadius.circular(12),
            borderSide: BorderSide(color: Colors.transparent),
          ),
          focusedBorder: OutlineInputBorder(
            borderRadius: BorderRadius.circular(12),
            borderSide: const BorderSide(
              color: ProductsScreenColors.teal,
              width: 2,
            ),
          ),
          disabledBorder: OutlineInputBorder(
            borderRadius: BorderRadius.circular(12),
            borderSide: BorderSide(color: Colors.grey[300]!),
          ),
          errorBorder: OutlineInputBorder(
            borderRadius: BorderRadius.circular(12),
            borderSide: const BorderSide(color: Colors.red, width: 2),
          ),
          focusedErrorBorder: OutlineInputBorder(
            borderRadius: BorderRadius.circular(12),
            borderSide: const BorderSide(color: Colors.red, width: 2),
          ),
          filled: true,
          fillColor: Colors.transparent,
          contentPadding: const EdgeInsets.symmetric(
            horizontal: 16,
            vertical: 12,
          ),
        ),
        style: GoogleFonts.poppins(color: Colors.black87),
        validator: validator,
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final themeProvider=Provider.of<ThemeProvider>(context);
    final languageProvider=Provider.of<LanguageProvider>(context);
    return Scaffold(
      backgroundColor: Colors.transparent,
      body: Column(
        children: [
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 16.0, vertical: 16),
            child: Row(
              children: [
                Expanded(
                  child: GestureDetector(
                    onTap: () {
                      Navigator.push(
                        context,
                        CupertinoPageRoute(
                          builder: (context) =>
                              const AddProductCategoryScreen(),
                        ),
                      );
                    },
                    child: Container(
                      height: 70,
                      decoration: BoxDecoration(
                        gradient: LinearGradient(
                          colors: [Colors.blue[300]!, Colors.blue[100]!],
                          begin: Alignment.topLeft,
                          end: Alignment.bottomRight,
                        ),
                        borderRadius: BorderRadius.circular(16),
                        boxShadow: [
                          BoxShadow(
                            color: Colors.blue.withOpacity(0.15),
                            blurRadius: 8,
                            offset: const Offset(0, 4),
                          ),
                        ],
                      ),
                      child: Row(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          Icon(
                            Icons.category,
                            color: Colors.blue[800],
                            size: 36,
                          ),
                          const SizedBox(width: 10),
                          Text(
                            languageProvider.translate('add_category'),
                            style: TextStyle(
                              fontWeight: FontWeight.bold,
                              fontSize: 16,
                              color: Colors.blue[900],
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),
                ),
                const SizedBox(width: 20),
                Expanded(
                  child: GestureDetector(
                    onTap: () {
                      Navigator.push(
                        context,
                        CupertinoPageRoute(
                          builder: (context) => const AddProductScreen(),
                        ),
                      );
                    },
                    child: Container(
                      height: 70,
                      decoration: BoxDecoration(
                        gradient: LinearGradient(
                          colors: [Colors.green[300]!, Colors.green[100]!],
                          begin: Alignment.topLeft,
                          end: Alignment.bottomRight,
                        ),
                        borderRadius: BorderRadius.circular(16),
                        boxShadow: [
                          BoxShadow(
                            color: Colors.green.withOpacity(0.15),
                            blurRadius: 8,
                            offset: const Offset(0, 4),
                          ),
                        ],
                      ),
                      child: Row(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          Icon(
                            Icons.add_shopping_cart,
                            color: Colors.green[800],
                            size: 36,
                          ),
                          const SizedBox(width: 10),
                          Text(
                            languageProvider.translate('add_product'),
                            style: TextStyle(
                              fontWeight: FontWeight.bold,
                              fontSize: 16,
                              color: Colors.green[900],
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),
                ),
              ],
            ),
          ),
          Padding(
            padding: const EdgeInsets.fromLTRB(12, 0, 16, 4),
            child: Consumer<ProductProvider>(
              builder: (context, provider, _) {
                return GlassContainer(
                  borderRadius: 15,
                  reflectionIntensity: 0.15,
                  padding: const EdgeInsets.all(0),
                  margin: EdgeInsets.zero,
                  child: TextField(
                    controller: _searchController,
                    decoration: InputDecoration(
                      hintText: languageProvider.translate('search_products'),
                      hintStyle: TextStyle(color: themeProvider.themeTextColor.withOpacity(0.7)),
                      prefixIcon:  Icon(Icons.search, color: themeProvider.themeTextColor),
                      border: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(12),
                        borderSide: BorderSide(color: Colors.transparent),
                      ),
                      enabledBorder: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(12),
                        borderSide: BorderSide(color: Colors.transparent),
                      ),
                      focusedBorder: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(12),
                        borderSide: BorderSide(color: Colors.transparent),
                      ),
                      filled: true,
                      fillColor: Colors.transparent,
                      contentPadding: const EdgeInsets.symmetric(
                        horizontal: 16,
                        vertical: 12,
                      ),
                    ),
                    style: TextStyle(color: themeProvider.themeTextColor),
                    cursorColor: themeProvider.themeTextColor ,
                    onChanged: (value) {
                      provider.notifyListeners();
                    },
                  ),
                );
              },
            ),
          ),
          Expanded(
            child: Consumer<ProductProvider>(
              builder: (context, provider, _) {
                if (provider.error != null) {
                  return Center(child: Text('Error: ${provider.error}'));
                }

                final searchQuery = _searchController.text;
                final products = searchQuery.isEmpty
                    ? provider.products
                    : provider.searchProducts(searchQuery);

                if (products.isEmpty) {
                  return Center(
                    child: Text('No products found for "$searchQuery"'),
                  );
                }

                return ListView.builder(
                  padding: const EdgeInsets.all(12.0),
                  itemCount: products.length,
                  itemBuilder: (context, index) {
                    final product = products[index];
                    return Dismissible(
                      key: ValueKey(product.id),
                      direction: DismissDirection.startToEnd,
                      background: Container(
                        decoration: BoxDecoration(
                          color: Colors.red,
                          borderRadius: BorderRadius.circular(12),
                        ),
                        padding: const EdgeInsets.symmetric(horizontal: 16),
                        alignment: Alignment.centerLeft,
                        child: Row(
                          children: [
                            const Icon(Icons.delete, color: Colors.white),
                            const SizedBox(width: 12),
                            Text(
                              languageProvider.translate('delete'),
                              style: GoogleFonts.poppins(
                                color: Colors.white,
                                fontWeight: FontWeight.w600,
                              ),
                            ),
                          ],
                        ),
                      ),
                      confirmDismiss: (direction) async {
                        final confirmed = await showDialog<bool>(
                          context: context,
                          builder: (context) => AlertDialog(
                            insetPadding: EdgeInsets.all(16),
                            backgroundColor: Colors.white,
                            shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(12),
                            ),
                            title: Text(
                              languageProvider.translate('delete_product'),
                              style: GoogleFonts.poppins(
                                fontWeight: FontWeight.w600,
                              ),
                            ),
                            content: SizedBox(
                              width: MediaQuery.of(context).size.width,
                              child: Column(
                                mainAxisSize: MainAxisSize.min,
                                children: [
                                  Text(
                                    '${languageProvider.translate('confirm_delete_product')} "${product.name}"?',
                                    style: GoogleFonts.poppins(),
                                  ),
                                  SizedBox(height: 20),
                                  Row(
                                    children: [
                                      Expanded(
                                        child: OutlinedButton(
                                          onPressed: () =>
                                              Navigator.of(context).pop(false),
                                          style: OutlinedButton.styleFrom(
                                            side: BorderSide(
                                              color: Colors.grey.shade400,
                                              width: 1.5,
                                            ),
                                            shape: RoundedRectangleBorder(
                                              borderRadius:
                                                  BorderRadius.circular(30),
                                            ),
                                            padding: const EdgeInsets.symmetric(
                                              horizontal: 16,
                                              vertical: 10,
                                            ),
                                            backgroundColor: Colors.white,
                                          ),
                                          child: Text(
                                            languageProvider.translate('cancel'),
                                            style: GoogleFonts.poppins(
                                              color: Colors.grey[600],
                                            ),
                                          ),
                                        ),
                                      ),
                                      SizedBox(width: 12),
                                      Expanded(
                                        child: ElevatedButton(
                                          style: ElevatedButton.styleFrom(
                                            backgroundColor: Colors.red,
                                          ),
                                          onPressed: () =>
                                              Navigator.of(context).pop(true),
                                          child: Text(
                                            languageProvider.translate('delete'),
                                            style: GoogleFonts.poppins(
                                              color: Colors.white,
                                            ),
                                          ),
                                        ),
                                      ),
                                    ],
                                  ),
                                ],
                              ),
                            ),
                          ),
                        );

                        if (confirmed != true) return false;

                        try {
                          await provider.deleteProduct(product.id);
                          if (context.mounted) {
                            ScaffoldMessenger.of(context).showSnackBar(
                              SnackBar(
                                content: Text(
                                  languageProvider.translate('product_deleted_successfully'),
                                  style: GoogleFonts.poppins(),
                                ),
                                backgroundColor: ProductsScreenColors.teal,
                                behavior: SnackBarBehavior.floating,
                                shape: RoundedRectangleBorder(
                                  borderRadius: BorderRadius.circular(8),
                                ),
                              ),
                            );
                          }
                          return true;
                        } catch (e) {
                          if (context.mounted) {
                            ScaffoldMessenger.of(context).showSnackBar(
                              SnackBar(
                                content: Text(
                                  '${languageProvider.translate('error_deleting_product')}: $e',
                                  style: GoogleFonts.poppins(),
                                ),
                                backgroundColor: Colors.red,
                                behavior: SnackBarBehavior.floating,
                                shape: RoundedRectangleBorder(
                                  borderRadius: BorderRadius.circular(8),
                                ),
                              ),
                            );
                          }
                          return false;
                        }
                      },
                      child: Builder(
                        builder: (context) {
                          bool isExpanded = false;
                          return StatefulBuilder(
                            builder: (context, setState) {
                              return GestureDetector(
                                onDoubleTap: () {
                                  setState(() => isExpanded = !isExpanded);
                                },
                                child: AnimatedSize(
                                  duration: const Duration(milliseconds: 250),
                                  curve: Curves.easeInOut,
                                  child: Column(
                                    mainAxisSize: MainAxisSize.min,
                                    children: [
                                      GlassContainer(
                                        borderRadius: 15,
                                        reflectionIntensity: 0.15,
                                        margin: EdgeInsets.only(bottom: 10),
                                        padding: const EdgeInsets.all(0),
                                        child: ListTile(
                                          contentPadding:
                                              const EdgeInsets.symmetric(
                                                horizontal: 16,
                                                vertical: 4,
                                              ),
                                          leading: Row(mainAxisSize: MainAxisSize.min,
                                            children: [
                                              GlassContainer(borderRadius: 12,padding: EdgeInsets.symmetric(horizontal: 16),margin: EdgeInsets.all(0)    ,
                                                // decoration: BoxDecoration(
                                                //   borderRadius:
                                                //       BorderRadius.circular(12),
                                                //   color: Colors.grey[200],
                                                // ),
                                                child: Center(
                                                  child: Text(
                                                    product.name.isNotEmpty
                                                        ? product.name[0]
                                                              .toUpperCase()
                                                        : 'P',
                                                    style: GoogleFonts.poppins(
                                                      color: themeProvider.themeTextColor,
                                                      fontWeight: FontWeight.bold,
                                                      fontSize: 20,
                                                    ),
                                                  ),
                                                ),
                                              ),
                                            ],
                                          ),
                                          title: Text(
                                            product.name,
                                            style: GoogleFonts.poppins(
                                              fontWeight: FontWeight.w600,
                                              fontSize: 16,
                                              color: themeProvider.themeTextColor,
                                            ),
                                          ),
                                          subtitle: Column(
                                            crossAxisAlignment:
                                                CrossAxisAlignment.start,
                                            children: [
                                              const SizedBox(height: 4),
                                              Text(
                                              '${languageProvider.translate('quantity')}: ${product.quantity}',
                                                style: GoogleFonts.poppins(
                                                  fontSize: 14,
                                                  color: themeProvider.themeTextColor.withOpacity(0.7),
                                                ),
                                              ),
                                              Text(
                                                '${languageProvider.translate('price')}: ${product.totalAmount.toStringAsFixed(2)}',
                                                style: GoogleFonts.poppins(
                                                  fontSize: 14,
                                                  color: themeProvider.themeTextColor.withOpacity(0.7),
                                                ),
                                              ),
                                            ],
                                          ),
                                          trailing: PopupMenuButton<String>(
                                            icon: const Icon(
                                              Icons.more_vert,
                                              color: Colors.grey,
                                            ),
                                            onSelected: (value) async {
                                              if (value == 'delete') {
                                                final confirm = await showDialog<bool>(
                                                  context: context,
                                                  builder: (context) => AlertDialog(
                                                    shape: RoundedRectangleBorder(
                                                      borderRadius:
                                                          BorderRadius.circular(
                                                            16,
                                                          ),
                                                    ),
                                                    title: Text(
                                                      languageProvider.translate('delete_product'),
                                                      style: GoogleFonts.poppins(
                                                        fontSize: 20,
                                                        fontWeight:
                                                            FontWeight.w600,
                                                        color:
                                                            ProductsScreenColors
                                                                .teal,
                                                      ),
                                                    ),
                                                    content: Text(
                                                      '${languageProvider.translate('confirm_delete_product')} "${product.name}"?',
                                                      style:
                                                          GoogleFonts.poppins(
                                                            fontSize: 14,
                                                          ),
                                                    ),
                                                    actions: [
                                                      TextButton(
                                                        onPressed: () =>
                                                            Navigator.of(
                                                              context,
                                                            ).pop(false),
                                                        child: Text(
                                                          languageProvider.translate('cancel'),
                                                          style:
                                                              GoogleFonts.poppins(
                                                                color: Colors
                                                                    .grey[600],
                                                              ),
                                                        ),
                                                      ),
                                                      ElevatedButton(
                                                        style: ElevatedButton.styleFrom(
                                                          backgroundColor:
                                                              Colors.red,
                                                          foregroundColor:
                                                              Colors.white,
                                                          shape: RoundedRectangleBorder(
                                                            borderRadius:
                                                                BorderRadius.circular(
                                                                  8,
                                                                ),
                                                          ),
                                                        ),
                                                        onPressed: () =>
                                                            Navigator.of(
                                                              context,
                                                            ).pop(true),
                                                        child: Text(
                                                          languageProvider.translate('delete'),
                                                          style:
                                                              GoogleFonts.poppins(
                                                                fontWeight:
                                                                    FontWeight
                                                                        .w500,
                                                              ),
                                                        ),
                                                      ),
                                                    ],
                                                  ),
                                                );

                                                if (confirm == true &&
                                                    context.mounted) {
                                                  try {
                                                    await provider
                                                        .deleteProduct(
                                                          product.id,
                                                        );
                                                    if (context.mounted) {
                                                      ScaffoldMessenger.of(
                                                        context,
                                                      ).showSnackBar(
                                                        SnackBar(
                                                          content: Text(
                                                            languageProvider.translate('product_deleted_successfully'),
                                                            style:
                                                                GoogleFonts.poppins(),
                                                          ),
                                                          backgroundColor:
                                                              ProductsScreenColors
                                                                  .teal,
                                                          behavior:
                                                              SnackBarBehavior
                                                                  .floating,
                                                          shape: RoundedRectangleBorder(
                                                            borderRadius:
                                                                BorderRadius.circular(
                                                                  8,
                                                                ),
                                                          ),
                                                        ),
                                                      );
                                                    }
                                                  } catch (e) {
                                                    if (context.mounted) {
                                                      ScaffoldMessenger.of(
                                                        context,
                                                      ).showSnackBar(
                                                        SnackBar(
                                                          content: Text(
                                                            '${languageProvider.translate('error_deleting_product')}: $e',
                                                            style:
                                                                GoogleFonts.poppins(),
                                                          ),
                                                          backgroundColor:
                                                              Colors.red,
                                                          behavior:
                                                              SnackBarBehavior
                                                                  .floating,
                                                          shape: RoundedRectangleBorder(
                                                            borderRadius:
                                                                BorderRadius.circular(
                                                                  8,
                                                                ),
                                                          ),
                                                        ),
                                                      );
                                                    }
                                                  }
                                                }
                                              } else if (value == 'add_stock') {
                                                _showAddStockDialog(
                                                  context,
                                                  product,
                                                );
                                              }
                                            },
                                            itemBuilder: (context) => [
                                              PopupMenuItem(
                                                value: 'delete',
                                                child: ListTile(
                                                  leading: const Icon(
                                                    Icons.delete,
                                                    color: Colors.red,
                                                  ),
                                                  title: Text(
                                                    languageProvider.translate('delete'),
                                                    style: GoogleFonts.poppins(
                                                      fontSize: 14,
                                                    ),
                                                  ),
                                                  dense: true,
                                                ),
                                              ),
                                              PopupMenuItem(
                                                value: 'add_stock',
                                                child: ListTile(
                                                  leading: const Icon(
                                                    Icons.add_shopping_cart,
                                                    color: ProductsScreenColors
                                                        .teal,
                                                  ),
                                                  title: Text(
                                                    languageProvider.translate('add_stock'),
                                                    style: GoogleFonts.poppins(
                                                      fontSize: 14,
                                                    ),
                                                  ),
                                                  dense: true,
                                                ),
                                              ),
                                            ],
                                          ),
                                        ),
                                      ),
                                      if (isExpanded)
                                        GlassContainer(borderRadius: 15,padding: EdgeInsets.all(0),margin: EdgeInsets.only(bottom: 10),
                                          child: Container(
                                            width: double.infinity,
                                            padding: const EdgeInsets.symmetric(
                                              horizontal: 16,
                                              vertical: 12,
                                            ),
                                            margin: const EdgeInsets.only(
                                              bottom: 8,
                                              right: 4,
                                              left: 4,
                                            ),
                                            decoration: BoxDecoration(
                                              // color: Colors.white,
                                              borderRadius: BorderRadius.circular(
                                                12,
                                              ),
                                              // boxShadow: [
                                              //   BoxShadow(
                                              //     color: Colors.grey.withOpacity(
                                              //       0.06,
                                              //     ),
                                              //     blurRadius: 6,
                                              //     offset: const Offset(0, 2),
                                              //   ),
                                              // ],
                                            ),
                                            child: Column(mainAxisSize: MainAxisSize.min,
                                              crossAxisAlignment:
                                                  CrossAxisAlignment.start,
                                              children: [
                                                Row(
                                                  children: [
                                                    Expanded(
                                                      child: Text(
                                                        '${languageProvider.translate('item_code')}: ${product.itemCode}',
                                                        style:
                                                            GoogleFonts.poppins(
                                                              fontSize: 14,
                                                              color: themeProvider.themeTextColor,
                                                            ),
                                                      ),
                                                    ),
                                                    const SizedBox(width: 6),
                                                    Expanded(
                                                      child: Text(
                                                        textAlign:
                                                            TextAlign.right,
                                                        '${languageProvider.translate('barcode')}: ${product.barcode}',
                                                        style:
                                                            GoogleFonts.poppins(
                                                              fontSize: 14,
                                                              color: themeProvider.themeTextColor,
                                                            ),
                                                      ),
                                                    ),
                                                  ],
                                                ),
                                                const SizedBox(height: 6),
                                                Row(
                                                  children: [
                                                    Expanded(
                                                      child: Text(
                                                        '${languageProvider.translate('category')}: ${product.productCategoryName}',
                                                        style:
                                                            GoogleFonts.poppins(
                                                              fontSize: 14,
                                                              color: themeProvider.themeTextColor,
                                                            ),
                                                      ),
                                                    ),
                                                    const SizedBox(width: 6),
                                                    Expanded(
                                                      child: Text(
                                                        textAlign:
                                                            TextAlign.right,
                                                        '${languageProvider.translate('unit')}: ${product.productUnit}',
                                                        style:
                                                            GoogleFonts.poppins(
                                                              fontSize: 14,
                                                              color: themeProvider.themeTextColor,
                                                            ),
                                                      ),
                                                    ),
                                                  ],
                                                ),
                                                const SizedBox(height: 6),
                                                Row(
                                                  children: [
                                                    Expanded(
                                                      child: Text(
                                                        '${languageProvider.translate('purchase_rate')}: ${product.purchaseRate}',
                                                        style:
                                                            GoogleFonts.poppins(
                                                              fontSize: 14,
                                                              color: themeProvider.themeTextColor,
                                                            ),
                                                      ),
                                                    ),
                                                    const SizedBox(width: 6),
                                                    Expanded(
                                                      child: Text(
                                                        textAlign:
                                                            TextAlign.right,
                                                        '${languageProvider.translate('purchase_tax_rate')}: ${product.purchaseTaxRate}',
                                                        style:
                                                            GoogleFonts.poppins(
                                                              fontSize: 14,
                                                              color: themeProvider.themeTextColor 
                                                                  ,
                                                            ),
                                                      ),
                                                    ),
                                                  ],
                                                ),
                                                const SizedBox(height: 6),
                                                Row(
                                                  children: [
                                                    Expanded(
                                                      child: Text(
                                                        '${languageProvider.translate('sale_rate')}: ${product.saleRate}',
                                                        style:
                                                            GoogleFonts.poppins(
                                                              fontSize: 14,
                                                              color: themeProvider.themeTextColor,
                                                            ),
                                                      ),
                                                    ),
                                                    const SizedBox(width: 6),
                                                    Expanded(
                                                      child: Text(
                                                        textAlign:
                                                            TextAlign.right,
                                                        '${languageProvider.translate('sale_tax_rate')}: ${product.saleTaxRate}',
                                                        style:
                                                            GoogleFonts.poppins(
                                                              fontSize: 14,
                                                              color: themeProvider.themeTextColor,
                                                            ),
                                                      ),
                                                    ),
                                                  ],
                                                ),
                                                const SizedBox(height: 6),
                                                Row(
                                                  children: [
                                                    Expanded(
                                                      child: Text(
                                                        '${languageProvider.translate('min_sale_rate')}: ${product.minimumSaleRate}',
                                                        style:
                                                            GoogleFonts.poppins(
                                                              fontSize: 14,
                                                              color: themeProvider.themeTextColor,
                                                            ),
                                                      ),
                                                    ),
                                                    const SizedBox(width: 6),
                                                    Expanded(
                                                      child: Text(
                                                        textAlign:
                                                            TextAlign.right,
                                                        '${languageProvider.translate('max_sale_rate')}: ${product.maximumSaleRate}',
                                                        style:
                                                            GoogleFonts.poppins(
                                                              fontSize: 14,
                                                              color: themeProvider.themeTextColor,
                                                            ),
                                                      ),
                                                    ),
                                                  ],
                                                ),
                                                const SizedBox(height: 6),
                                                Row(
                                                  children: [
                                                    Expanded(
                                                      child: Text(
                                                        '${languageProvider.translate('min_stock')}: ${product.minimumStock}',
                                                        style:
                                                            GoogleFonts.poppins(
                                                              fontSize: 14,
                                                              color: themeProvider.themeTextColor,
                                                            ),
                                                      ),
                                                    ),
                                                    const SizedBox(width: 6),
                                                    Expanded(
                                                      child: Text(
                                                        textAlign:
                                                            TextAlign.right,
                                                        '${languageProvider.translate('max_stock')}: ${product.maximumStock}',
                                                        style:
                                                            GoogleFonts.poppins(
                                                              fontSize: 14,
                                                              color: themeProvider.themeTextColor,
                                                            ),
                                                      ),
                                                    ),
                                                  ],
                                                ),
                                                const SizedBox(height: 6),
                                                Text(
                                                  '${languageProvider.translate('product_id')}: ${product.id}',
                                                  style: GoogleFonts.poppins(
                                                    fontSize: 13,
                                                    color: themeProvider.themeTextColor ,
                                                  ),
                                                ),
                                                const SizedBox(height: 6),
                                                Text(
                                                  '${languageProvider.translate('added')}: ${product.createdAt != null ? product.createdAt!.toLocal().toString() : 'N/A'}',
                                                  style: GoogleFonts.poppins(
                                                    fontSize: 13,
                                                    color: themeProvider.themeTextColor,
                                                  ),
                                                ),
                                                const SizedBox(height: 10),
                                                Row(
                                                  children: [
                                                    ElevatedButton.icon(
                                                      onPressed: () =>
                                                          _showAddStockDialog(
                                                            context,
                                                            product,
                                                          ),
                                                      icon: const Icon(
                                                        Icons.add_shopping_cart,
                                                      ),
                                                      label: Text(
                                                        languageProvider.translate('add_stock'),
                                                        style:
                                                            GoogleFonts.poppins(),
                                                      ),
                                                      style: ElevatedButton.styleFrom(
                                                        backgroundColor:
                                                            ProductsScreenColors
                                                                .teal,
                                                        foregroundColor:
                                                            Colors.white,
                                                        shape: RoundedRectangleBorder(
                                                          borderRadius:
                                                              BorderRadius.circular(
                                                                8,
                                                              ),
                                                        ),
                                                      ),
                                                    ),
                                                    const SizedBox(width: 12),
                                                    OutlinedButton.icon(
                                                      onPressed: () {
                                                        Navigator.push(
                                                          context,
                                                          CupertinoPageRoute(
                                                            builder: (context) =>
                                                                EditProductScreen(
                                                                  product:
                                                                      product,
                                                                ),
                                                          ),
                                                        );
                                                      },
                                                      icon: const Icon(
                                                        Icons.edit,
                                                        color: Colors.grey,
                                                      ),
                                                      label: Text(
                                                        languageProvider.translate('edit'),
                                                        style:
                                                            GoogleFonts.poppins(
                                                              color: Colors
                                                                  .white,
                                                            ),
                                                      ),
                                                      style: OutlinedButton.styleFrom(
                                                        side: BorderSide(
                                                          color: Colors
                                                              .white
                                                          ,
                                                        ),
                                                        shape: RoundedRectangleBorder(
                                                          borderRadius:
                                                              BorderRadius.circular(
                                                                8,
                                                              ),
                                                        ),
                                                      ),
                                                    ),
                                                  ],
                                                ),
                                              ],
                                            ),
                                          ),
                                        ),
                                    ],
                                  ),
                                ),
                              );
                            },
                          );
                        },
                      ),
                    );
                  },
                );
              },
            ),
          ),
        ],
      ),
    );
  }
}

class ProductsScreenColors {
  static const teal = Color.fromARGB(255, 100, 181, 246);
  static const lightTeal = Color.fromARGB(255, 187, 222, 251);
}

// class AddProductCategoryScreen extends StatelessWidget {
//   const AddProductCategoryScreen({super.key});

//   @override
//   Widget build(BuildContext context) {
//     final TextEditingController _categoryNameController =
//         TextEditingController();
//     final formKey = GlobalKey<FormState>();

//     return Scaffold(
//       appBar: AppBar(
//         title: Text(
//           'Add Category',
//           style: GoogleFonts.poppins(
//             color: Colors.green[900],
//             fontWeight: FontWeight.w500,
//           ),
//         ),
//         backgroundColor: Colors.white,
//         centerTitle: true,
//       ),
//       body: Padding(
//         padding: const EdgeInsets.all(16.0),
//         child: Form(
//           key: formKey,
//           child: Column(
//             children: [
//               TextFormField(
//                 controller: _categoryNameController,
//                 decoration: InputDecoration(
//                   labelText: 'Category Name',
//                   labelStyle: GoogleFonts.poppins(color: Colors.grey[600]),
//                   enabledBorder: OutlineInputBorder(
//                     borderRadius: BorderRadius.circular(12),
//                     borderSide: BorderSide(color: Colors.grey[300]!),
//                   ),
//                   focusedBorder: OutlineInputBorder(
//                     borderRadius: BorderRadius.circular(12),
//                     borderSide: const BorderSide(
//                       color: Color.fromARGB(255, 224, 224, 224),
//                       width: 1,
//                     ),
//                   ),
//                   filled: true,
//                   fillColor: Colors.white,
//                 ),
//                 validator: (value) => value == null || value.isEmpty
//                     ? 'Enter category name'
//                     : null,
//               ),
//               const SizedBox(height: 20),
//               Row(
//                 children: [
//                   Expanded(
//                     child: OutlinedButton(
//                       onPressed: () => Navigator.of(context).pop(),
//                       style: OutlinedButton.styleFrom(
//                         side: BorderSide(color: Colors.grey, width: 1.5),
//                         shape: RoundedRectangleBorder(
//                           borderRadius: BorderRadius.circular(30),
//                         ),
//                         padding: const EdgeInsets.symmetric(vertical: 12),
//                         backgroundColor: Colors.white,
//                       ),
//                       child: Text(
//                         'Cancel',
//                         style: GoogleFonts.poppins(
//                           color: Colors.grey[600],
//                           fontSize: 16,
//                           fontWeight: FontWeight.w500,
//                         ),
//                       ),
//                     ),
//                   ),
//                   const SizedBox(width: 12),
//                   Expanded(
//                     child: InkWell(
//                       onTap: () async {
//                         if (formKey.currentState!.validate()) {
//                           final provider = context.read<ProductProvider>();
//                           final prefs = await SharedPreferences.getInstance();
//                           final userId =
//                               prefs.getString('userId') ?? 'admin123';
//                           await provider.addCategory(
//                             _categoryNameController.text.trim(),
//                             userId,
//                           );
//                           if (context.mounted) {
//                             Navigator.of(context).pop();
//                             ScaffoldMessenger.of(context).showSnackBar(
//                               SnackBar(
//                                 content: Text(
//                                   'Category added successfully',
//                                   style: GoogleFonts.poppins(),
//                                 ),
//                                 backgroundColor: Colors.green,
//                               ),
//                             );
//                           }
//                         }
//                       },
//                       child: Container(
//                         decoration: BoxDecoration(
//                           gradient: LinearGradient(
//                             colors: [Colors.green[300]!, Colors.green[100]!],
//                             begin: Alignment.topLeft,
//                             end: Alignment.bottomRight,
//                           ),
//                           borderRadius: BorderRadius.circular(30),
//                         ),
//                         padding: const EdgeInsets.symmetric(vertical: 12),
//                         alignment: Alignment.center,
//                         child: Text(
//                           'Add',
//                           style: GoogleFonts.poppins(
//                             fontSize: 16,
//                             fontWeight: FontWeight.w600,
//                             color: Colors.green[900],
//                           ),
//                         ),
//                       ),
//                     ),
//                   ),
//                 ],
//               ),
//             ],
//           ),
//         ),
//       ),
//     );
//   }
// }

class AddProductScreen extends StatefulWidget {
  const AddProductScreen({super.key});

  @override
  _AddProductScreenState createState() => _AddProductScreenState();
}

class _AddProductScreenState extends State<AddProductScreen> {
  final _formKey = GlobalKey<FormState>();
  final TextEditingController _nameController = TextEditingController();
  final TextEditingController _nameInArabicController = TextEditingController();
  final TextEditingController _quantityController = TextEditingController();
  final TextEditingController _purchaseRateController = TextEditingController();
  final TextEditingController _purchaseTaxRateController =
      TextEditingController();
  final TextEditingController _itemCodeController = TextEditingController();
  final TextEditingController _barCodeController = TextEditingController();
  final TextEditingController _descriptionController = TextEditingController();
  final TextEditingController _saleRateController = TextEditingController();
  final TextEditingController _maximumSaleRateController =
      TextEditingController();
  final TextEditingController _minimumSaleRateController =
      TextEditingController();
  final TextEditingController _saleTaxRateController = TextEditingController();
  final TextEditingController _totalAmountController = TextEditingController();
  final TextEditingController _minimumStockController = TextEditingController();
  final TextEditingController _maximumStockController = TextEditingController();

  // Category variables
  String? selectedCategoryId;
  String? selectedCategoryName;
  String? selectedUnit;

  // Helper fields for calculation control
  bool _isCalculating = false;
  String _lastSaleRateText = '';
  String _lastTotalAmountText = '';
  String _lastPurchaseRateText = '';
  String _lastMinSaleRateText = '';
  String _lastMaxSaleRateText = '';
  bool _showLowPriceWarning = false;
  bool _showMinSaleRateWarning = false;
  bool _showMaxSaleRateWarning = false;

  @override
  void initState() {
    super.initState();
    // Use separate listeners that delegate to dedicated handlers
    _saleRateController.addListener(_onSaleRateChanged);
    _totalAmountController.addListener(_onTotalAmountChanged);
    _purchaseRateController.addListener(_onPurchaseRateChanged);
    _minimumSaleRateController.addListener(_onMinSaleRateChanged);
    _maximumSaleRateController.addListener(_onMaxSaleRateChanged);
  }

  void _onMinSaleRateChanged() {
    final currentMinSaleText = _minimumSaleRateController.text;
    if (currentMinSaleText == _lastMinSaleRateText) return;
    _lastMinSaleRateText = currentMinSaleText;
    _checkSaleRateValidations();
  }

  void _onMaxSaleRateChanged() {
    final currentMaxSaleText = _maximumSaleRateController.text;
    if (currentMaxSaleText == _lastMaxSaleRateText) return;
    _lastMaxSaleRateText = currentMaxSaleText;
    _checkSaleRateValidations();
  }

  void _checkSaleRateValidations() {
    final saleRate = double.tryParse(_saleRateController.text.trim()) ?? 0.0;
    final purchaseRate =
        double.tryParse(_purchaseRateController.text.trim()) ?? 0.0;
    final minSaleRate =
        double.tryParse(_minimumSaleRateController.text.trim()) ?? 0.0;
    final maxSaleRate =
        double.tryParse(_maximumSaleRateController.text.trim()) ?? 0.0;

    setState(() {
      // Warning: Sale rate is less than purchase rate
      _showLowPriceWarning =
          saleRate > 0 && purchaseRate > 0 && saleRate < purchaseRate;
      // Warning: Min sale rate is less than purchase rate
      _showMinSaleRateWarning =
          minSaleRate > 0 && purchaseRate > 0 && minSaleRate < purchaseRate;
      // Warning: Max sale rate is less than sale rate or min sale rate
      _showMaxSaleRateWarning =
          maxSaleRate > 0 &&
          ((saleRate > 0 && maxSaleRate < saleRate) ||
              (minSaleRate > 0 && maxSaleRate < minSaleRate));
    });
  }

  void _onPurchaseRateChanged() {
    final currentPurchaseText = _purchaseRateController.text;
    if (currentPurchaseText == _lastPurchaseRateText) return;
    _lastPurchaseRateText = currentPurchaseText;
    // Calculate purchase tax when purchase rate changes
    _calculatePurchaseTax(currentPurchaseText);
    _checkSaleRateValidations();
  }

  void _calculatePurchaseTax(String purchaseText) {
    if (_isCalculating) return;
    const double taxPercent = 15; // VAT rate
    try {
      _isCalculating = true;
      final purchaseRate = double.tryParse(purchaseText) ?? 0.0;
      final taxAmount = (purchaseRate * taxPercent) / 100;

      final newTaxText = taxAmount.toStringAsFixed(2);

      if (_purchaseTaxRateController.text != newTaxText) {
        _purchaseTaxRateController.text = newTaxText;
      }
    } catch (e) {
      print('Error calculating purchase tax: $e');
    } finally {
      _isCalculating = false;
    }
  }

  void _onSaleRateChanged() {
    final currentSaleText = _saleRateController.text;
    // avoid unnecessary work
    if (currentSaleText == _lastSaleRateText) return;
    _lastSaleRateText = currentSaleText;
    // If user edited sale rate, compute tax and total
    _calculateFromSaleRate(currentSaleText);
    _checkSaleRateValidations();
  }

  void _onTotalAmountChanged() {
    final currentTotalText = _totalAmountController.text;
    if (currentTotalText == _lastTotalAmountText) return;
    _lastTotalAmountText = currentTotalText;
    // If user edited total amount, compute saleRate and tax
    _calculateFromTotalAmount(currentTotalText);
  }

  void _calculateFromSaleRate(String saleText) {
    if (_isCalculating) return;
    const double taxPercent = 15;
    try {
      _isCalculating = true;
      final saleRate = double.tryParse(saleText) ?? 0.0;
      final taxAmount = (saleRate * taxPercent) / 100;
      final totalAmount = saleRate + taxAmount;

      final newTaxText = taxAmount.toStringAsFixed(2);
      final newTotalText = totalAmount.toStringAsFixed(2);

      if (_saleTaxRateController.text != newTaxText) {
        _saleTaxRateController.text = newTaxText;
      }
      if (_totalAmountController.text != newTotalText) {
        _totalAmountController.text = newTotalText;
      }
    } catch (e) {
      print('Error calculating from sale rate: $e');
    } finally {
      _isCalculating = false;
    }
  }

  void _calculateFromTotalAmount(String totalText) {
    if (_isCalculating) return;
    const double taxPercent = 15;
    try {
      _isCalculating = true;
      final total = double.tryParse(totalText) ?? 0.0;
      // saleRate = total / (1 + taxPercent/100)
      final saleRate = taxPercent >= -100
          ? total / (1 + taxPercent / 100)
          : total;
      final taxAmount = total - saleRate;

      final newSaleText = saleRate.toStringAsFixed(2);
      final newTaxText = taxAmount.toStringAsFixed(2);

      if (_saleRateController.text != newSaleText) {
        _saleRateController.text = newSaleText;
      }
      if (_saleTaxRateController.text != newTaxText) {
        _saleTaxRateController.text = newTaxText;
      }
    } catch (e) {
      print('Error calculating from total amount: $e');
    } finally {
      _isCalculating = false;
    }
  }

  Future<void> _submit() async {
    if (!_formKey.currentState!.validate() || !mounted) return;

    try {
      final prefs = await SharedPreferences.getInstance();
      final userPhone = prefs.getString('userPhone') ?? '1234567890';
      final userName = prefs.getString('userName') ?? 'Admin';
      final userId = prefs.getString('userId') ?? 'admin123';
      final companyId = prefs.getString('companyId') ?? 'company123';
      final companyName =
          prefs.getString('companyName') ?? 'Default Company';

      // Validate and parse numeric values with error handling
      final quantity = int.tryParse(_quantityController.text.trim()) ?? 0;
      final purchaseRate =
          double.tryParse(_purchaseRateController.text.trim()) ?? 0.0;
      final purchaseTaxRate =
          double.tryParse(_purchaseTaxRateController.text.trim()) ?? 0.0;
      final saleRate = double.tryParse(_saleRateController.text.trim()) ?? 0.0;
      final saleTaxRate =
          double.tryParse(_saleTaxRateController.text.trim()) ?? 0.0;
      final minimumSaleRate =
          double.tryParse(_minimumSaleRateController.text.trim()) ?? 0.0;
      final maximumSaleRate =
          double.tryParse(_maximumSaleRateController.text.trim()) ?? 0.0;
      final minimumStock =
          int.tryParse(_minimumStockController.text.trim()) ?? 0;
      final maximumStock =
          int.tryParse(_maximumStockController.text.trim()) ?? 0;
      final totalAmount =
          double.tryParse(_totalAmountController.text.trim()) ?? 0.0;

      if (!mounted) return;

      final provider = context.read<ProductProvider>();
      final productId = DateTime.now().millisecondsSinceEpoch.toString();

      final product = Product(
        id: productId,
        name: _nameController.text.trim(),
        nameInArabic: _nameInArabicController.text.trim(),
        quantity: quantity,
        purchaseRate: purchaseRate,
        purchaseTaxRate: purchaseTaxRate,
        productUnit: selectedUnit ?? 'pcs',
        itemCode: _itemCodeController.text.trim(),
        productCategoryId: selectedCategoryId,
        productCategoryName: selectedCategoryName,
        barcode: _barCodeController.text.trim(),
        description: _descriptionController.text.trim(),
        minimumSaleRate: minimumSaleRate,
        maximumSaleRate: maximumSaleRate,
        saleTaxRate: saleTaxRate,
        saleRate: saleRate,
        minimumStock: minimumStock,
        maximumStock: maximumStock,
        totalAmount: totalAmount,
        addedById: userId,
        addedByName: userName,
        addedByPhone: userPhone,
        addedByCompanyId: companyId,
        addedByCompanyName: companyName,
        editedById: userId,
        editedByName: userName,
        editedByPhone: userPhone,
        editedAt: Timestamp.now(),
        createdAt: DateTime.now(),
      );

      await provider.addProduct(product.toFirestore());

      if (mounted) {
        Navigator.of(context).pop();
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text(
              'Product added successfully',
              style: GoogleFonts.poppins(),
            ),
            backgroundColor: ProductsScreenColors.teal,
          ),
        );
      }
    } catch (e) {
      if (!mounted) return;
      
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text(
            'Error: Invalid number format. Please check all numeric fields.',
            style: GoogleFonts.poppins(),
          ),
          backgroundColor: Colors.red,
        ),
      );
    }
  }

  // Update validator for numeric fields
  String? _validateNumber(String? value, {bool isInt = false}) {
    if (value == null || value.trim().isEmpty) {
      return 'This field is required';
    }

    final trimmed = value.trim();
    if (isInt) {
      if (int.tryParse(trimmed) == null) {
        return 'Please enter a valid whole number';
      }
    } else {
      if (double.tryParse(trimmed) == null) {
        return 'Please enter a valid number';
      }
    }
    return null;
  }

  Widget _buildTextField({
    required TextEditingController controller,
    required String label,
    String? prefixText,
    TextInputType? keyboardType,
    String? Function(String?)? validator,
    bool enabled = true,
  }) {
    return GlassContainer(
      reflectionIntensity: 0.15,
      borderRadius: 12,
      margin: EdgeInsets.zero,
      padding: const EdgeInsets.all(0),
      child: TextFormField(
        controller: controller,
        keyboardType: keyboardType,
        enabled: enabled,
        decoration: InputDecoration(
          hintText: label,
          prefixStyle: TextStyle(color: Colors.white70),
          // prefix: 
          //      Image.asset('assets/Saudi_Riyal_Symbol.png',height: 18,width:18),
                 
          hintStyle: GoogleFonts.poppins(color: Colors.white70),
          enabledBorder: OutlineInputBorder(
            borderRadius: BorderRadius.circular(12),
            borderSide: BorderSide(
              color: const Color.fromARGB(0, 224, 224, 224),
            ),
          ),
          focusedBorder: OutlineInputBorder(
            borderRadius: BorderRadius.circular(12),
            borderSide: const BorderSide(
              color: Color.fromARGB(0, 224, 224, 224),
              width: 1,
            ),
          ),
          // filled: true,
          // fillColor: Colors.white,
          contentPadding: const EdgeInsets.symmetric(
            horizontal: 16,
            vertical: 12,
          ),
        ),
        style: GoogleFonts.poppins(color: Colors.white),
        validator: validator,
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final themeProvider=Provider.of<ThemeProvider>(context);  
    final productIdPreview = DateTime.now().millisecondsSinceEpoch.toString();
    final provider = Provider.of<ProductProvider>(context);
final categoryProvider=Provider.of<CategoryProvider>(context);

    return Scaffold(
      // appBar: AppBar(leadingWidth: 75,
      //   leading: Container( padding: EdgeInsets.symmetric(vertical:  8,horizontal: 16), child: GlassContainer(padding: EdgeInsets.all(0), child: Center(child: Icon(Icons.keyboard_arrow_left_rounded,size: 28, color: themeProvider.themeTextColor)))),
      //   title: Text(
      //     'Add Product',
      //     style: GoogleFonts.poppins(
      //       color: themeProvider.themeTextColor,
      //       fontWeight: FontWeight.w500,
      //     ),
      //   ),
      //   backgroundColor: Colors.transparent,
      //   centerTitle: true,
      // ),
      // extendBodyBehindAppBar: true,
     extendBody: true,
      backgroundColor: Colors.transparent,
      body: Consumer<NavbarScreenController>(
        builder: (context, navBarProvider, _) {
          return Container(
            decoration: BoxDecoration(
              gradient: themeProvider.themeGradientBGColor
            ),
            child: SafeArea(
              child: Column(
                children: [
                  GlassContainer(padding: EdgeInsets.all(16),margin: EdgeInsets.all(12),child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                GestureDetector(
                  onTap: () => Navigator.of(context).pop(),
                  child: Container(child: Icon(Icons.arrow_back, color: Colors.white)),
                ),
                Text(
                  'Add Product',
                  style: GoogleFonts.poppins(
                    color: Colors.white,
                    fontWeight: FontWeight.w500,
                    fontSize: 20,
                  ),
                ),
                SizedBox(width: 24), // Placeholder for alignment
              ],
            ),),
                  Expanded(
                    child: Padding(
                      padding: const EdgeInsets.only(
                        bottom: 16.0,
                        left: 16.0,
                        right: 16.0,
                      ),
                      child: Form(
                        key: _formKey,
                        child: SingleChildScrollView(
                          child: Column(
                                       
                            children: [
                              // const SizedBox(height: 16),
                              _buildTextField(
                                controller: _nameController,
                                label: 'Product Name In English',
                                validator: (v) =>
                                    v == null || v.isEmpty ? 'Enter product name' : null,
                              ),
                              const SizedBox(height: 12),
                              _buildTextField(
                                controller: _nameInArabicController,
                                label: 'Product Name In Arabic',
                                validator: (v) =>
                                    v == null || v.isEmpty ? 'Enter product name' : null,
                              ),
                              const SizedBox(height: 12),
                              // Category selector
                              Row(crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Expanded(
                              child:
                              GlassContainer(
                                padding: EdgeInsets.all(0),
                                borderRadius: 12,
                                child: FormField<String>(
                                  initialValue: selectedCategoryId,
                                  validator: (v) => v == null ? 'Select a category' : null,
                                  builder: (field) {
                                    final available = categoryProvider.categories
                                        .where((cat) => cat.addedById == provider.userId)
                                        .toList();
                                    return Column(
                                      crossAxisAlignment: CrossAxisAlignment.start,
                                      children: [
                                        Theme(
                                          data: Theme.of(context).copyWith(dividerColor: Colors.transparent),
                                          child: ExpansionTile(iconColor: themeProvider.themeTextColor,
                                            tilePadding: const EdgeInsets.symmetric(horizontal: 12, vertical: 0),
                                            childrenPadding: const EdgeInsets.symmetric(horizontal: 8),
                                            title: Text(
                                              selectedCategoryName ?? 'Select Category',
                                              style: GoogleFonts.poppins(
                                                color: themeProvider.themeTextColor,
                                                fontSize: 14,
                                              ),
                                            ),
                                            trailing:  Icon(Icons.keyboard_arrow_down ,color: themeProvider.themeTextColor),
                                            children: available.isEmpty
                                                ? [
                                                    Padding(
                                                      padding: const EdgeInsets.symmetric(vertical: 8.0),
                                                      child: Text(
                                                        'No categories found',
                                                        style: GoogleFonts.poppins(color: Colors.white),
                                                      ),
                                                    )
                                                  ]
                                                : available.map((cat) {
                                                    return ListTile(
                                                      dense: true,
                                                      title: Text(cat.name, style: GoogleFonts.poppins(color: themeProvider.themeTextColor)),
                                                      onTap: () {
                                                        // update form field and local selection
                                                        field.didChange(cat.id);
                                                        selectedCategoryId=cat.id;
                                                        selectedCategoryName=cat.name;
                                                        // updateSelectedCategory(cat.id, categoryProvider.categories);
                                                        // close the tile by unfocusing (ExpansionTile will collapse on rebuild)
                                                        FocusScope.of(context).unfocus();
                                                      },
                                                    );
                                                  }).toList(),
                                          ),
                                        ),
                                        if (field.hasError)
                                          Padding(
                                            padding: const EdgeInsets.only(left: 12.0, top: 6.0),
                                            child: Text(
                                              field.errorText ?? '',
                                              style: GoogleFonts.poppins(color: Colors.red, fontSize: 12),
                                            ),
                                          ),
                                      ],
                                    );
                                  },
                                ),
                              ),),
                            const SizedBox(width: 12),
                            _buildAddCategoryButton(),
                          ],
                        ),
                        
                              const SizedBox(height: 12), 
                              Row(
                                children: [
                                  
                                    Expanded(
                                      child: GlassContainer(
                                        padding: EdgeInsets.all(0),
                                        borderRadius: 12,
                                        child: FormField<String>(
                                          initialValue: selectedUnit,
                                          validator: (v) => v == null ? 'Select a product unit' : null,
                                          builder: (field) {
                                            final units = [
                                              'pcs',
                                              'piece',
                                              'unit',
                                              'kg',
                                              'g',
                                              'mg',
                                              'ton',
                                              'tonne',
                                              'lb',
                                              'oz',
                                              'ltr',
                                              'l',
                                              'ml',
                                              'cl',
                                              'm3',
                                              'cm3',
                                              'm',
                                              'cm',
                                              'mm',
                                              'inch',
                                              'ft',
                                              'yard',
                                              'dozen',
                                              'pair',
                                              'set',
                                              'box',
                                              'carton',
                                              'case',
                                              'pack',
                                              'packet',
                                              'sachet',
                                              'bag',
                                              'bottle',
                                              'can',
                                              'jar',
                                              'tube',
                                              'roll',
                                              'sheet',
                                              'tray',
                                              'pallet',
                                              'reel',
                                              'spool',
                                              'bundle',
                                              'stick',
                                              'bar',
                                              'tablet',
                                              'capsule',
                                              'ampoule',
                                              'vial',
                                              'strip',
                                              'cup',
                                              'serving',
                                            ];
                                            return Column(
                                              crossAxisAlignment: CrossAxisAlignment.start,
                                              children: [
                                                Theme(
                                                  data: Theme.of(context).copyWith(dividerColor: Colors.transparent),
                                                  child: ExpansionTile(
                                                    iconColor: themeProvider.themeTextColor,
                                                    tilePadding: const EdgeInsets.symmetric(horizontal: 12, vertical: 0),
                                                    childrenPadding: const EdgeInsets.symmetric(horizontal: 8),
                                                    title: Text(
                                                      selectedUnit ?? 'Select Product Unit',
                                                      style: GoogleFonts.poppins(
                                                        color: themeProvider.themeTextColor,
                                                        fontSize: 14,
                                                      ),
                                                    ),
                                                    trailing: Icon(Icons.keyboard_arrow_down, color: themeProvider.themeTextColor),
                                                    children: units.isEmpty
                                                        ? [
                                                            Padding(
                                                              padding: const EdgeInsets.symmetric(vertical: 8.0),
                                                              child: Text(
                                                                'No units available',
                                                                style: GoogleFonts.poppins(color: themeProvider.themeTextColor),
                                                              ),
                                                            )
                                                          ]
                                                        : units.map((u) {
                                                            return ListTile(
                                                              dense: true,
                                                              title: Text(u, style: GoogleFonts.poppins(color: themeProvider.themeTextColor)),
                                                              onTap: () {
                                                                field.didChange(u);
                                                                setState(() {
                                                                  selectedUnit = u;
                                                                });
                                                                FocusScope.of(context).unfocus();
                                                              },
                                                            );
                                                          }).toList(),
                                                  ),
                                                ),
                                                if (field.hasError)
                                                  Padding(
                                                    padding: const EdgeInsets.only(left: 12.0, top: 6.0),
                                                    child: Text(
                                                      field.errorText ?? '',
                                                      style: GoogleFonts.poppins(color: Colors.red, fontSize: 12),
                                                    ),
                                                  ),
                                              ],
                                            );
                                          },
                                        ),
                                      ),
                                    ),
                                  // const SizedBox(width: 12),
                                  // Expanded(
                                  //   child: _buildTextField(
                                  //     controller: _quantityController,
                                  //     label: 'Opening Stock',
                                  //     keyboardType: TextInputType.number,
                                  //     validator: (value) =>
                                  //         _validateNumber(value, isInt: true),
                                  //   ),
                                  // ),
                                ],
                              ),
                              const SizedBox(height: 12),
                              Row(
                                children: [
                                  Expanded(
                                    child: _buildTextField(
                                      controller: _quantityController,
                                      label: 'Opening Stock',
                                      keyboardType: TextInputType.number,
                                      validator: (value) =>
                                          _validateNumber(value, isInt: true),
                                    ),
                                  ),
                                  const SizedBox(width: 12),
                                  Expanded(
                                    child: _buildTextField(
                                      controller: _minimumStockController,
                                      label: 'Min Stock',
                                      keyboardType: TextInputType.number,
                                      validator: (value) =>
                                          _validateNumber(value, isInt: true),
                                    ),
                                  ),
                                  const SizedBox(width: 12),
                                  Expanded(
                                    child: _buildTextField(
                                      controller: _maximumStockController,
                                      label: 'Max Stock',
                                      keyboardType: TextInputType.number,
                                      validator: (value) =>
                                          _validateNumber(value, isInt: true),
                                    ),
                                  ),
                                ],
                              ),
                              const SizedBox(height: 12),
                              Row(
                                children: [
                                  Expanded(
                                    child: _buildTextField(
                                      controller: _purchaseRateController,
                                      label: 'Purchase Rate',
                                      prefixText: '﷼ ',
                                      keyboardType: const TextInputType.numberWithOptions(
                                        decimal: true,
                                      ),
                                      validator: _validateNumber,
                                    ),
                                  ),
                                  const SizedBox(width: 12),
                                  Expanded(
                                    child: _buildTextField(
                                      controller: _purchaseTaxRateController,
                                      label: 'Purchase Tax Rate',
                                      prefixText: '﷼ ',
                                      keyboardType: const TextInputType.numberWithOptions(
                                        decimal: true,
                                      ),
                                      validator: _validateNumber,
                                    ),
                                  ),
                                ],
                              ),
                              const SizedBox(height: 12),
                              Row(
                                children: [
                                  Expanded(
                                    child: _buildTextField(
                                      controller: _saleRateController,
                                      label: 'Sale Rate',
                                      prefixText: '﷼ ',
                                      keyboardType: const TextInputType.numberWithOptions(
                                        decimal: true,
                                      ),
                                      validator: _validateNumber,
                                    ),
                                  ),
                                  const SizedBox(width: 12),
                                  Expanded(
                                    child: _buildTextField(
                                      controller: _saleTaxRateController,
                                      label: 'Sale Tax Rate',
                                      prefixText: '﷼ ',
                                      keyboardType: const TextInputType.numberWithOptions(
                                        decimal: true,
                                      ),
                                      validator: _validateNumber,
                                    ),
                                  ),
                                ],
                              ),
                              // Warning message when sale rate is less than purchase rate
                              if (_showLowPriceWarning)
                                Container(
                                  margin: const EdgeInsets.only(top: 12),
                                  padding: const EdgeInsets.all(12),
                                  decoration: BoxDecoration(
                                    color: Colors.orange[50],
                                    borderRadius: BorderRadius.circular(12),
                                    border: Border.all(
                                      color: Colors.orange[300]!,
                                      width: 1.5,
                                    ),
                                  ),
                                  child: Row(
                                    children: [
                                      Icon(
                                        Icons.warning_amber_rounded,
                                        color: Colors.orange[700],
                                        size: 24,
                                      ),
                                      const SizedBox(width: 12),
                                      Expanded(
                                        child: Text(
                                          'Warning: Sale rate is lower than purchase rate. You may be selling at a loss!',
                                          style: GoogleFonts.poppins(
                                            color: Colors.orange[900],
                                            fontSize: 13,
                                            fontWeight: FontWeight.w500,
                                          ),
                                        ),
                                      ),
                                    ],
                                  ),
                                ),
                              const SizedBox(height: 12),
                              Row(
                                children: [
                                  Expanded(
                                    child: _buildTextField(
                                      controller: _minimumSaleRateController,
                                      label: 'Min Sale Rate',
                                      prefixText: 'SAR',
                                      keyboardType: const TextInputType.numberWithOptions(
                                        decimal: true,
                                      ),
                                      validator: _validateNumber,
                                    ),
                                  ),
                                  const SizedBox(width: 12),
                                  Expanded(
                                    child: _buildTextField(
                                      controller: _maximumSaleRateController,
                                      label: 'Max Sale Rate',
                                      prefixText: '﷼ ',
                                      keyboardType: const TextInputType.numberWithOptions(
                                        decimal: true,
                                      ),
                                      validator: _validateNumber,
                                    ),
                                  ),
                                ],
                              ),
                              // Warning for minimum sale rate less than purchase rate
                              if (_showMinSaleRateWarning)
                                Container(
                                  margin: const EdgeInsets.only(top: 12),
                                  padding: const EdgeInsets.all(12),
                                  decoration: BoxDecoration(
                                    color: Colors.orange[50],
                                    borderRadius: BorderRadius.circular(12),
                                    border: Border.all(
                                      color: Colors.orange[300]!,
                                      width: 1.5,
                                    ),
                                  ),
                                  child: Row(
                                    children: [
                                      Icon(
                                        Icons.warning_amber_rounded,
                                        color: Colors.orange[700],
                                        size: 24,
                                      ),
                                      const SizedBox(width: 12),
                                      Expanded(
                                        child: Text(
                                          'Warning: Minimum sale rate is lower than purchase rate!',
                                          style: GoogleFonts.poppins(
                                            color: Colors.orange[900],
                                            fontSize: 13,
                                            fontWeight: FontWeight.w500,
                                          ),
                                        ),
                                      ),
                                    ],
                                  ),
                                ),
                              // Warning for maximum sale rate issues
                              if (_showMaxSaleRateWarning)
                                Container(
                                  margin: const EdgeInsets.only(top: 12),
                                  padding: const EdgeInsets.all(12),
                                  decoration: BoxDecoration(
                                    color: Colors.red[50],
                                    borderRadius: BorderRadius.circular(12),
                                    border: Border.all(
                                      color: Colors.red[300]!,
                                      width: 1.5,
                                    ),
                                  ),
                                  child: Row(
                                    children: [
                                      Icon(
                                        Icons.error_outline,
                                        color: Colors.red[700],
                                        size: 24,
                                      ),
                                      const SizedBox(width: 12),
                                      Expanded(
                                        child: Text(
                                          'Error: Maximum sale rate cannot be less than sale rate or minimum sale rate!',
                                          style: GoogleFonts.poppins(
                                            color: Colors.red[900],
                                            fontSize: 13,
                                            fontWeight: FontWeight.w500,
                                          ),
                                        ),
                                      ),
                                    ],
                                  ),
                                ),
                              const SizedBox(height: 12),
                              Row(
                                children: [
                                  Expanded(
                                    child: _buildTextField(
                                      controller: _totalAmountController,
                                      label: 'Total Amount',
                                      prefixText: '',
                                      keyboardType: const TextInputType.numberWithOptions(
                                        decimal: true,
                                      ),
                                      validator: _validateNumber,
                                    ),
                                  ),
                                  const SizedBox(width: 12),
                                  Expanded(
                                    child: GlassContainer(borderRadius: 12,padding: EdgeInsets.all(0) ,
                                      child: TextFormField(
                                        initialValue: productIdPreview,
                                        readOnly: true,
                                        enabled: false,
                                        decoration: InputDecoration(
                                          hintText: 'Product ID',
                                          labelStyle: GoogleFonts.poppins(
                                            color: Colors.grey[600],
                                          ),
                                          disabledBorder: OutlineInputBorder(
                                            borderRadius: BorderRadius.circular(12),
                                            borderSide: BorderSide(
                                              color: const Color.fromARGB(0, 224, 224, 224),
                                            ),
                                          ),
                                          // filled: true,
                                          // fillColor: Colors.grey[100],
                                          contentPadding: const EdgeInsets.symmetric(
                                            horizontal: 16,
                                            vertical: 12,
                                          ),
                                        ),
                                        style: GoogleFonts.poppins(color: themeProvider.themeTextColor.withOpacity(0.8)),
                                      ),
                                    ),
                                  ),
                                ],
                              ),
                              const SizedBox(height: 12),
                              Row(
                                children: [
                                  Expanded(
                                    child: _buildTextField(
                                      controller: _itemCodeController,
                                      label: 'Item Code',
                                      validator: (value) => value == null || value.isEmpty
                                          ? 'Enter Item code'
                                          : null,
                                    ),
                                  ),
                                  const SizedBox(width: 12),
                                  Expanded(
                                    child: _buildTextField(
                                      controller: _barCodeController,
                                      label: 'Barcode',
                                      validator: (value) => value == null || value.isEmpty
                                          ? 'Enter barcode'
                                          : null,
                                    ),
                                  ),
                                ],
                              ),
                              const SizedBox(height: 12),
                              _buildTextField(
                                controller: _descriptionController,
                                label: 'Description',
                                validator: (value) => value == null || value.isEmpty
                                    ? 'Enter a description'
                                    : null,
                              ),
                              const SizedBox(height: 20),
                              Row(
                                children: [
                                  Expanded(
                                    child: GlassContainer(padding: EdgeInsets.all(0),
                                      child: Center(
                                        child: OutlinedButton(
                                          onPressed: () => Navigator.of(context).pop(),
                                          style: OutlinedButton.styleFrom(
                                            side: BorderSide(color: Colors.transparent, width: 1.5),
                                            shape: RoundedRectangleBorder(
                                              borderRadius: BorderRadius.circular(30),
                                            ),
                                            padding: const EdgeInsets.symmetric(vertical: 12),
                                            backgroundColor: Colors.transparent,
                                          ),
                                          child: Text(
                                            'Cancel',
                                            style: GoogleFonts.poppins(
                                              color: themeProvider.themeTextColor,
                                              fontSize: 16,
                                              fontWeight: FontWeight.w500,
                                            ),
                                          ),
                                        ),
                                      ),
                                    ),
                                  ),
                                  const SizedBox(width: 12),
                                  Expanded(
                                    child: InkWell(
                                      onTap: _submit,
                                      child: Container(
                                        decoration: BoxDecoration(
                                          gradient: LinearGradient(
                                            colors: [
                                              Colors.green[300]!,
                                              Colors.green[100]!,
                                            ],
                                            begin: Alignment.topLeft,
                                            end: Alignment.bottomRight,
                                          ),
                                          borderRadius: BorderRadius.circular(30),
                                        ),
                                        padding: const EdgeInsets.symmetric(vertical: 12),
                                        alignment: Alignment.center,
                                        child: Text(
                                          'Add',
                                          style: GoogleFonts.poppins(
                                            fontSize: 16,
                                            fontWeight: FontWeight.w600,
                                            color: Colors.green[900],
                                          ),
                                        ),
                                      ),
                                    ),
                                  ),
                                ],
                              ),
                            ],
                          ),
                        ),
                      ),
                    ),
                  ),
                ],
              ),
            ),
          );
        },
      ),
    );
  }
Widget _buildAddCategoryButton() {final themeProvider=Provider.of<ThemeProvider>(context);
    return GlassContainer(padding: EdgeInsets.symmetric(vertical: 5),borderRadius: 12,
      child: Container(
        width: 75,
        height: 48,
        decoration: BoxDecoration(
          color: Colors.transparent,
          borderRadius: BorderRadius.circular(12),
          // border: Border.all(color: Colors.grey.shade400),
        ),
        child: Material(
          color: Colors.transparent,
          child: InkWell(
            borderRadius: BorderRadius.circular(12),
            onTap: () async {
              await Navigator.push(
                context,
                CupertinoPageRoute(
                  builder: (_) => const AddProductCategoryScreen(),
                ),
              );
              setState(() {});
            },
            child: Center(child: Text('Add', style: GoogleFonts.poppins(color: themeProvider.themeTextColor))),
          ),
        ),
      ),
    );
  }
  @override
  void dispose() {
    _saleRateController.removeListener(_onSaleRateChanged);
    _totalAmountController.removeListener(_onTotalAmountChanged);
    _purchaseRateController.removeListener(_onPurchaseRateChanged);
    _minimumSaleRateController.removeListener(_onMinSaleRateChanged);
    _maximumSaleRateController.removeListener(_onMaxSaleRateChanged);
    _nameController.dispose();
    _nameInArabicController.dispose();
    _quantityController.dispose();
    _purchaseRateController.dispose();
    _purchaseTaxRateController.dispose();
    _itemCodeController.dispose();
    _barCodeController.dispose();
    _descriptionController.dispose();
    _saleRateController.dispose();
    _maximumSaleRateController.dispose();
    _minimumSaleRateController.dispose();
    _saleTaxRateController.dispose();
    _totalAmountController.dispose();
    _minimumStockController.dispose();
    _maximumStockController.dispose();
    super.dispose();
  }
}

