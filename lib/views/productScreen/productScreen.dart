import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:saletrack/controllers/navBarScreenController/navBarScreenController.dart';
import 'package:saletrack/utils/themeColor.dart';
import 'package:saletrack/views/navBarScreen/navBarScreen.dart';
import 'package:shared_preferences/shared_preferences.dart';

// Dummy Category Model
class Category {
  final String id;
  final String name;
  final String addedById;

  Category({required this.id, required this.name, required this.addedById});
}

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
    this.createdAt,
  });

  // Convert Product to Map
  Map<String, dynamic> toMap() {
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
      'createdAt': createdAt?.toIso8601String(),
    };
  }

  // Create Product from Map
  factory Product.fromMap(Map<String, dynamic> data) {
    return Product(
      id: data['productId'] ?? '',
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
      addedById: data['addedById'] ?? '',
      addedByName: data['addedByName'] ?? '',
      addedByPhone: data['addedByPhone'] ?? '',
      createdAt: data['createdAt'] != null
          ? DateTime.parse(data['createdAt'])
          : null,
    );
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
      createdAt: createdAt ?? this.createdAt,
    );
  }
}

// Enhanced ProductProvider
class ProductProvider with ChangeNotifier {
  List<Product> _products = [];
  List<Category> _categories = [];
  bool _isLoading = false;
  String? _error;
  String? userId;
  String? userPhone;
  String? userName;

  // Dummy data
  ProductProvider() {
    loadUserCredentials();
    _initializeDummyData();
  }

  Future<void> loadUserCredentials() async {
    final prefs = await SharedPreferences.getInstance();
    userId = prefs.getString('userId') ?? 'admin123';
    userPhone = prefs.getString('userPhone') ?? '1234567890';
    userName = prefs.getString('userName') ?? 'Admin';
    print('User loaded - ID: $userId, Phone: $userPhone');
    notifyListeners();
  }

  void _initializeDummyData() {
    _categories = [
      Category(
        id: 'cat1',
        name: 'Electronics',
        addedById: userId ?? 'admin123',
      ),
      Category(id: 'cat2', name: 'Clothing', addedById: userId ?? 'admin123'),
      Category(id: 'cat3', name: 'Groceries', addedById: userId ?? 'admin123'),
    ];

    _products = [
      Product(
        id: '1',
        name: 'Laptop',
        nameInArabic: 'لاب توب',
        quantity: 10,
        purchaseRate: 1000.0,
        purchaseTaxRate: 150.0,
        productUnit: 'pcs',
        itemCode: 'LAP001',
        productCategoryId: 'cat1',
        productCategoryName: 'Electronics',
        barcode: '123456789012',
        description: 'High-performance laptop',
        minimumSaleRate: 1100.0,
        maximumSaleRate: 1300.0,
        saleTaxRate: 172.5,
        saleRate: 1150.0,
        minimumStock: 5,
        maximumStock: 20,
        totalAmount: 1322.5,
        addedById: userId ?? 'admin123',
        addedByName: userName ?? 'Admin',
        addedByPhone: userPhone ?? '1234567890',
        createdAt: DateTime.now().subtract(Duration(days: 10)),
      ),
      Product(
        id: '2',
        name: 'T-Shirt',
        nameInArabic: 'تي شيرت',
        quantity: 50,
        purchaseRate: 20.0,
        purchaseTaxRate: 3.0,
        productUnit: 'pcs',
        itemCode: 'TSH001',
        productCategoryId: 'cat2',
        productCategoryName: 'Clothing',
        barcode: '987654321098',
        description: 'Cotton T-Shirt',
        minimumSaleRate: 25.0,
        maximumSaleRate: 35.0,
        saleTaxRate: 4.5,
        saleRate: 30.0,
        minimumStock: 10,
        maximumStock: 100,
        totalAmount: 34.5,
        addedById: userId ?? 'admin123',
        addedByName: userName ?? 'Admin',
        addedByPhone: userPhone ?? '1234567890',
        createdAt: DateTime.now().subtract(Duration(days: 5)),
      ),
    ];
    notifyListeners();
  }

  // Getters
  List<Product> get products => _products;
  bool get isLoading => _isLoading;
  String? get error => _error;
  List<Category> get categories => _categories;

  // Initialize and fetch products
  Future<void> fetchProducts() async {
    try {
      _setLoading(true);
      _clearError();
      // Simulate network delay
      await Future.delayed(Duration(milliseconds: 500));
      // Products are already initialized in _initializeDummyData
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
    try {
      _setLoading(true);
      _clearError();
      String docId = DateTime.now().millisecondsSinceEpoch.toString();
      Product newProduct = Product.fromMap({
        ...productData,
        'productId': docId,
        'createdAt': DateTime.now().toIso8601String(),
      });
      _products.insert(0, newProduct); // Insert at beginning for latest first
      print('Product added: ${newProduct.name}');
      notifyListeners();
    } catch (e) {
      _setError('Failed to add product: $e');
      print('Error adding product: $e');
      rethrow;
    } finally {
      _setLoading(false);
    }
  }

  // Update product method
  Future<void> updateProduct(Product product) async {
    try {
      _setLoading(true);
      _clearError();
      print('Updating product: ${product.name}');
      final index = _products.indexWhere((p) => p.id == product.id);
      if (index != -1) {
        _products[index] = product;
        print('Product updated successfully');
        notifyListeners();
      } else {
        throw 'Product not found';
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
      _products.removeWhere((product) => product.id == productId);
      print('Product deleted successfully');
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
        .where(
          (product) => product.name.toLowerCase().contains(query.toLowerCase()),
        )
        .toList();
  }

  // Update stock method
  Future<void> updateStock(String productId, int additionalQuantity) async {
    try {
      _setLoading(true);
      _clearError();
      print('Updating stock for product ID: $productId');
      final index = _products.indexWhere((p) => p.id == productId);
      if (index == -1) {
        throw 'Product not found';
      }
      final newQuantity = _products[index].quantity + additionalQuantity;
      _products[index] = _products[index].copyWith(quantity: newQuantity);
      print('Stock updated successfully. New quantity: $newQuantity');
      notifyListeners();
    } catch (e) {
      print('Error updating stock: $e');
      _setError('Failed to update stock: $e');
      rethrow;
    } finally {
      _setLoading(false);
    }
  }

  // Add category method
  Future<void> addCategory(String name, String addedById) async {
    try {
      _setLoading(true);
      _clearError();
      String catId = DateTime.now().millisecondsSinceEpoch.toString();
      _categories.add(Category(id: catId, name: name, addedById: addedById));
      print('Category added: $name');
      notifyListeners();
    } catch (e) {
      _setError('Failed to add category: $e');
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
}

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
    final provider = Provider.of<ProductProvider>(context);
    return Scaffold(
      appBar: AppBar(
        title: Text(
          'Edit Product',
          style: GoogleFonts.poppins(
            color: Colors.green[900],
            fontWeight: FontWeight.w500,
          ),
        ),
        backgroundColor: Colors.white,
        centerTitle: true,
      ),
      backgroundColor: Colors.grey[50],
      body: SingleChildScrollView(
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
              const SizedBox(height: 12),
              Row(
                children: [
                  Expanded(
                    child: DropdownButtonFormField<String>(
                      dropdownColor: Colors.white,
                      borderRadius: BorderRadius.circular(12),
                      padding: EdgeInsets.only(left: 16),
                      value: selectedCategoryId,
                      items: provider.categories
                          .where((cat) => cat.addedById == provider.userId)
                          .map(
                            (d) => DropdownMenuItem<String>(
                              value: d.id,
                              child: Text(d.name, style: GoogleFonts.poppins()),
                            ),
                          )
                          .toList(),
                      onChanged: (val) =>
                          _updateSelectedCategory(val, provider.categories),
                      decoration: _getDropdownDecoration('Category'),
                      validator: (v) => v == null ? 'Select a category' : null,
                    ),
                  ),
                  const SizedBox(width: 12),
                  _buildAddCategoryButton(),
                ],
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
              DropdownButtonFormField<String>(
                value: selectedUnit,
                items:
                    [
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
                        ]
                        .map(
                          (u) => DropdownMenuItem<String>(
                            value: u,
                            child: Text(u, style: GoogleFonts.poppins()),
                          ),
                        )
                        .toList(),
                onChanged: (val) => setState(() => selectedUnit = val),
                decoration: _getDropdownDecoration('Product Unit'),
                validator: (v) => v == null ? 'Select a product unit' : null,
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
                      prefixText: '﷼ ',
                      keyboardType: TextInputType.numberWithOptions(
                        decimal: true,
                      ),
                      enabled: false,
                    ),
                  ),
                  const SizedBox(width: 12),
                  Expanded(
                    child: _buildTextField(
                      controller: TextEditingController(
                        text: widget.product.id,
                      ),
                      label: 'Product ID',
                      enabled: false,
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
                    child: OutlinedButton(
                      onPressed: () => Navigator.of(context).pop(),
                      style: OutlinedButton.styleFrom(
                        side: BorderSide(color: Colors.grey, width: 1.5),
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(30),
                        ),
                        padding: const EdgeInsets.symmetric(vertical: 12),
                        backgroundColor: Colors.white,
                      ),
                      child: Text(
                        'Cancel',
                        style: GoogleFonts.poppins(
                          color: Colors.grey[600],
                          fontSize: 16,
                          fontWeight: FontWeight.w500,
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

  Widget _buildAddCategoryButton() {
    return Container(
      width: 75,
      height: 48,
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: Colors.grey.shade400),
      ),
      child: Material(
        color: Colors.transparent,
        child: InkWell(
          borderRadius: BorderRadius.circular(12),
          onTap: () async {
            await Navigator.push(
              context,
              MaterialPageRoute(
                builder: (_) => const AddProductCategoryScreen(),
              ),
            );
            setState(() {});
          },
          child: Center(child: Text('Add', style: GoogleFonts.poppins())),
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
    return GlassContainer(borderRadius:12,padding: EdgeInsets.only(top :10),
      child: TextFormField(
        controller: controller,
        keyboardType: keyboardType,
        enabled: enabled,
        decoration: InputDecoration(
          labelText: label,
          prefixText: prefixText,
          labelStyle: GoogleFonts.poppins(color: Colors.grey[600]),
          enabledBorder: OutlineInputBorder(
            borderRadius: BorderRadius.circular(12),
            borderSide: BorderSide(color: const Color.fromARGB(0, 224, 224, 224)!),
          ),
          focusedBorder: OutlineInputBorder(
            borderRadius: BorderRadius.circular(12),
            borderSide: BorderSide(
              color: const Color.fromARGB(255, 224, 224, 224),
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
        style: GoogleFonts.poppins(color: Colors.black87),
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
        return ScaleTransition(
          scale: Tween<double>(begin: 0.8, end: 1.0).animate(
            CurvedAnimation(parent: animation, curve: Curves.easeOutBack),
          ),
          child: AlertDialog(
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(16),
          ),
          backgroundColor: Colors.white60,
          elevation: 8,
          content: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
            Text(
              'Add Stock',
              style: GoogleFonts.poppins(
              fontSize: 20,
              fontWeight: FontWeight.w600,
              color: ProductsScreenColors.teal,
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
                  color: Colors.black87,
                ),
                ),
                const SizedBox(height: 8),
                Text(
                'Current Stock: ${product.quantity}',
                style: GoogleFonts.poppins(color: Colors.grey[600]),
                ),
                const SizedBox(height: 12),
                _buildTextField(
                controller: quantityController,
                label: 'Additional Quantity',
                keyboardType: TextInputType.number,
                validator: (value) {
                  if (value == null || value.isEmpty) {
                  return 'Enter quantity';
                  }
                  if (int.tryParse(value) == null) {
                  return 'Enter valid number';
                  }
                  if (int.parse(value) <= 0) return 'Enter positive number';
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
              TextButton(
                onPressed: () => Navigator.pop(context),
                child: Text(
                'Cancel',
                style: GoogleFonts.poppins(color: Colors.grey[600]),
                ),
              ),
              const SizedBox(width: 8),
              ElevatedButton(
                style: ElevatedButton.styleFrom(
                backgroundColor: ProductsScreenColors.teal,
                foregroundColor: Colors.white,
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(8),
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
                      'Stock updated successfully',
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
                'Update',
                style: GoogleFonts.poppins(fontWeight: FontWeight.w500),
                ),
              ),
              ],
            ),
            ],
          ),
          ),
        );
      },
    );
  }

  Widget _buildTextField({
    TextEditingController? controller,
    String? label,
    String? initialValue,
    String? prefixText,
    TextInputType? keyboardType,
    bool readOnly = false,
    bool enabled = true,
    String? Function(String?)? validator,
  }) {
    return GlassContainer(
      child: TextFormField(
        controller: controller,
        initialValue: initialValue,
        readOnly: readOnly,
        enabled: enabled,
        keyboardType: keyboardType,
        decoration: InputDecoration(
          labelText: label,
          prefixText: prefixText,
          labelStyle: GoogleFonts.poppins(color: Colors.grey[600]),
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
                        MaterialPageRoute(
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
                            'Add Category',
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
                        MaterialPageRoute(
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
                            'Add Product',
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
                      hintText: 'Search products...',
                      hintStyle: TextStyle(color: Colors.white54),
                      prefixIcon: const Icon(Icons.search, color: Colors.white),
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
                    style: TextStyle(color: Colors.white),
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
                              'Delete',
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
                              'Delete Product',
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
                                    'Are you sure you want to delete "${product.name}"?',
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
                                            'Cancel',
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
                                            'Delete',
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
                                  'Product deleted successfully',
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
                                  'Error deleting product: $e',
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
                                                      color: Colors.white,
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
                                              color: Colors.white,
                                            ),
                                          ),
                                          subtitle: Column(
                                            crossAxisAlignment:
                                                CrossAxisAlignment.start,
                                            children: [
                                              const SizedBox(height: 4),
                                              Text(
                                                'Quantity: ${product.quantity}',
                                                style: GoogleFonts.poppins(
                                                  fontSize: 14,
                                                  color: Colors.white70,
                                                ),
                                              ),
                                              Text(
                                                'Price: ${product.totalAmount.toStringAsFixed(2)}﷼',
                                                style: GoogleFonts.poppins(
                                                  fontSize: 14,
                                                  color: Colors.white70,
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
                                                      'Delete Product',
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
                                                      'Are you sure you want to delete "${product.name}"?',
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
                                                          'Cancel',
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
                                                          'Delete',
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
                                                            'Product deleted successfully',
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
                                                            'Error deleting product: $e',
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
                                                    'Delete',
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
                                                    'Add Stock',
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
                                                        'Item Code: ${product.itemCode}',
                                                        style:
                                                            GoogleFonts.poppins(
                                                              fontSize: 14,
                                                              color: Colors
                                                                  .white,
                                                            ),
                                                      ),
                                                    ),
                                                    const SizedBox(width: 6),
                                                    Expanded(
                                                      child: Text(
                                                        textAlign:
                                                            TextAlign.right,
                                                        'Barcode: ${product.barcode}',
                                                        style:
                                                            GoogleFonts.poppins(
                                                              fontSize: 14,
                                                              color: Colors
                                                                  .white,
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
                                                        'Category: ${product.productCategoryName}',
                                                        style:
                                                            GoogleFonts.poppins(
                                                              fontSize: 14,
                                                              color: Colors
                                                                  .white,
                                                            ),
                                                      ),
                                                    ),
                                                    const SizedBox(width: 6),
                                                    Expanded(
                                                      child: Text(
                                                        textAlign:
                                                            TextAlign.right,
                                                        'Unit In: ${product.productUnit}',
                                                        style:
                                                            GoogleFonts.poppins(
                                                              fontSize: 14,
                                                              color: Colors
                                                                  .white,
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
                                                        'Purchase Rate: ${product.purchaseRate}',
                                                        style:
                                                            GoogleFonts.poppins(
                                                              fontSize: 14,
                                                              color: Colors
                                                                  .white,
                                                            ),
                                                      ),
                                                    ),
                                                    const SizedBox(width: 6),
                                                    Expanded(
                                                      child: Text(
                                                        textAlign:
                                                            TextAlign.right,
                                                        'Tax Rate: ${product.purchaseTaxRate}',
                                                        style:
                                                            GoogleFonts.poppins(
                                                              fontSize: 14,
                                                              color: Colors
                                                                  .white,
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
                                                        'Sale Rate: ${product.saleRate}',
                                                        style:
                                                            GoogleFonts.poppins(
                                                              fontSize: 14,
                                                              color: Colors
                                                                  .white,
                                                            ),
                                                      ),
                                                    ),
                                                    const SizedBox(width: 6),
                                                    Expanded(
                                                      child: Text(
                                                        textAlign:
                                                            TextAlign.right,
                                                        'Sale Tax Rate: ${product.saleTaxRate}',
                                                        style:
                                                            GoogleFonts.poppins(
                                                              fontSize: 14,
                                                              color: Colors
                                                                  .white,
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
                                                        'Min Sale Rate: ${product.minimumSaleRate}',
                                                        style:
                                                            GoogleFonts.poppins(
                                                              fontSize: 14,
                                                              color: Colors
                                                                  .white,
                                                            ),
                                                      ),
                                                    ),
                                                    const SizedBox(width: 6),
                                                    Expanded(
                                                      child: Text(
                                                        textAlign:
                                                            TextAlign.right,
                                                        'Max Sale Rate: ${product.maximumSaleRate}',
                                                        style:
                                                            GoogleFonts.poppins(
                                                              fontSize: 14,
                                                              color: Colors
                                                                  .white,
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
                                                        'Min Stock: ${product.minimumStock}',
                                                        style:
                                                            GoogleFonts.poppins(
                                                              fontSize: 14,
                                                              color: Colors
                                                                  .white,
                                                            ),
                                                      ),
                                                    ),
                                                    const SizedBox(width: 6),
                                                    Expanded(
                                                      child: Text(
                                                        textAlign:
                                                            TextAlign.right,
                                                        'Max Stock: ${product.maximumStock}',
                                                        style:
                                                            GoogleFonts.poppins(
                                                              fontSize: 14,
                                                              color: Colors
                                                                  .white,
                                                            ),
                                                      ),
                                                    ),
                                                  ],
                                                ),
                                                const SizedBox(height: 6),
                                                Text(
                                                  'Product ID: ${product.id}',
                                                  style: GoogleFonts.poppins(
                                                    fontSize: 13,
                                                    color: Colors.white,
                                                  ),
                                                ),
                                                const SizedBox(height: 6),
                                                Text(
                                                  'Added: ${product.createdAt != null ? product.createdAt!.toLocal().toString() : 'N/A'}',
                                                  style: GoogleFonts.poppins(
                                                    fontSize: 13,
                                                    color: Colors.white,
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
                                                        'Add Stock',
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
                                                          MaterialPageRoute(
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
                                                        'Edit',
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

class AddProductCategoryScreen extends StatelessWidget {
  const AddProductCategoryScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final TextEditingController _categoryNameController =
        TextEditingController();
    final formKey = GlobalKey<FormState>();

    return Scaffold(
      appBar: AppBar(
        title: Text(
          'Add Category',
          style: GoogleFonts.poppins(
            color: Colors.green[900],
            fontWeight: FontWeight.w500,
          ),
        ),
        backgroundColor: Colors.white,
        centerTitle: true,
      ),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Form(
          key: formKey,
          child: Column(
            children: [
              TextFormField(
                controller: _categoryNameController,
                decoration: InputDecoration(
                  labelText: 'Category Name',
                  labelStyle: GoogleFonts.poppins(color: Colors.grey[600]),
                  enabledBorder: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(12),
                    borderSide: BorderSide(color: Colors.grey[300]!),
                  ),
                  focusedBorder: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(12),
                    borderSide: const BorderSide(
                      color: Color.fromARGB(255, 224, 224, 224),
                      width: 1,
                    ),
                  ),
                  filled: true,
                  fillColor: Colors.white,
                ),
                validator: (value) => value == null || value.isEmpty
                    ? 'Enter category name'
                    : null,
              ),
              const SizedBox(height: 20),
              Row(
                children: [
                  Expanded(
                    child: OutlinedButton(
                      onPressed: () => Navigator.of(context).pop(),
                      style: OutlinedButton.styleFrom(
                        side: BorderSide(color: Colors.grey, width: 1.5),
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(30),
                        ),
                        padding: const EdgeInsets.symmetric(vertical: 12),
                        backgroundColor: Colors.white,
                      ),
                      child: Text(
                        'Cancel',
                        style: GoogleFonts.poppins(
                          color: Colors.grey[600],
                          fontSize: 16,
                          fontWeight: FontWeight.w500,
                        ),
                      ),
                    ),
                  ),
                  const SizedBox(width: 12),
                  Expanded(
                    child: InkWell(
                      onTap: () async {
                        if (formKey.currentState!.validate()) {
                          final provider = context.read<ProductProvider>();
                          final prefs = await SharedPreferences.getInstance();
                          final userId =
                              prefs.getString('userId') ?? 'admin123';
                          await provider.addCategory(
                            _categoryNameController.text.trim(),
                            userId,
                          );
                          if (context.mounted) {
                            Navigator.of(context).pop();
                            ScaffoldMessenger.of(context).showSnackBar(
                              SnackBar(
                                content: Text(
                                  'Category added successfully',
                                  style: GoogleFonts.poppins(),
                                ),
                                backgroundColor: Colors.green,
                              ),
                            );
                          }
                        }
                      },
                      child: Container(
                        decoration: BoxDecoration(
                          gradient: LinearGradient(
                            colors: [Colors.green[300]!, Colors.green[100]!],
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
    );
  }
}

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
        createdAt: DateTime.now(),
      );

      await provider.addProduct(product.toMap());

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
              color: const Color.fromARGB(0, 224, 224, 224)!,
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
    final productIdPreview = DateTime.now().millisecondsSinceEpoch.toString();
    final provider = Provider.of<ProductProvider>(context);

    return Scaffold(
      appBar: AppBar(leadingWidth: 75,
        leading: Container( padding: EdgeInsets.symmetric(vertical:  8,horizontal: 16), child: GlassContainer(padding: EdgeInsets.all(0), child: Center(child: Icon(Icons.keyboard_arrow_left_rounded,size: 28, color: Colors.white)))),
        title: Text(
          'Add Product',
          style: GoogleFonts.poppins(
            color: Colors.white,
            fontWeight: FontWeight.w500,
          ),
        ),
        backgroundColor: Colors.transparent,
        centerTitle: true,
      ),
      extendBodyBehindAppBar: true,
      extendBody: true,
      backgroundColor: Colors.transparent,
      body: Consumer<NavbarScreenController>(
        builder: (context, navBarProvider, _) {
          return Container(
            decoration: BoxDecoration(
              gradient: navBarProvider.isDarkMode == false
                  ? ThemeColors.blueRadialGradient
                  : const RadialGradient(
                      center: Alignment(0.0, -0.5),
                      radius: 1.5,
                      colors: [
                        Colors.black,
                        Colors.black,
                        Colors.black,
                        Colors.black,
                        // Color(0xFF1E3A8A),
                        // Color.fromARGB(255, 23, 50, 123),
                        // Color.fromARGB(255, 24, 44, 99),
                        // Color(0xFF0F172A),
                      ],
                      stops: [0.0, 0.5, 0.7, 1.0],
                    ),
            ),
            child: Padding(
              padding: const EdgeInsets.only(
                bottom: 16.0,
                left: 16.0,
                right: 16.0,
              ),
              child: Form(
                key: _formKey,
                child: ListView(
                  shrinkWrap: true,
                  children: [
                    const SizedBox(height: 16),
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
                    provider.isLoading && provider.categories.isEmpty
                        ? Container(
                            padding: const EdgeInsets.all(16),
                            decoration: BoxDecoration(
                              color: Colors.white,
                              borderRadius: BorderRadius.circular(12),
                              border: Border.all(color: Colors.grey.shade300),
                            ),
                            child: const Row(
                              children: [
                                SizedBox(
                                  width: 20,
                                  height: 20,
                                  child: CircularProgressIndicator(
                                    strokeWidth: 2,
                                  ),
                                ),
                                SizedBox(width: 12),
                                Text('Loading categories...'),
                              ],
                            ),
                          )
                        : provider.categories.isEmpty
                        ? Row(
                            children: [
                              Expanded(
                                child: TextFormField(
                                  readOnly: true,
                                  decoration: InputDecoration(
                                    labelText: 'Category',
                                    hintText: 'No categories found',
                                    labelStyle: GoogleFonts.poppins(
                                      color: Colors.grey[600],
                                    ),
                                    enabledBorder: OutlineInputBorder(
                                      borderRadius: BorderRadius.circular(12),
                                      borderSide: BorderSide.none,
                                    ),
                                    filled: true,
                                    fillColor: Colors.white,
                                  ),
                                  style: GoogleFonts.poppins(
                                    color: Colors.black87,
                                  ),
                                ),
                              ),
                              const SizedBox(width: 12),
                              Container(
                                width: 60,
                                height: 40,
                                decoration: BoxDecoration(
                                  color: Colors.white,
                                  borderRadius: BorderRadius.circular(12),
                                  border: Border.all(
                                    color: Colors.grey.shade400,
                                    width: .5,
                                  ),
                                ),
                                child: Material(
                                  color: Colors.transparent,
                                  child: InkWell(
                                    borderRadius: BorderRadius.circular(12),
                                    onTap: () async {
                                      await Navigator.push(
                                        context,
                                        MaterialPageRoute(
                                          builder: (_) =>
                                              const AddProductCategoryScreen(),
                                        ),
                                      );
                                    },
                                    child: Center(
                                      child: Text(
                                        'Add',
                                        style: GoogleFonts.poppins(),
                                      ),
                                    ),
                                  ),
                                ),
                              ),
                            ],
                          )
                        : Container(
                            decoration: BoxDecoration(
                              color: Colors.white,
                              borderRadius: BorderRadius.circular(12),
                              border: Border.all(color: Colors.grey[300]!),
                            ),
                            child: Row(
                              children: [
                                Expanded(
                                  child: DropdownButtonFormField<String>(
                                    dropdownColor: Colors.white,
                                    borderRadius: BorderRadius.circular(12),
                                    padding: const EdgeInsets.only(left: 0),
                                    value: selectedCategoryId,
                                    items: provider.categories
                                        .where(
                                          (cat) =>
                                              cat.addedById == provider.userId,
                                        )
                                        .map(
                                          (category) =>
                                              DropdownMenuItem<String>(
                                                value: category.id,
                                                child: Text(
                                                  category.name,
                                                  overflow:
                                                      TextOverflow.ellipsis,
                                                  style: GoogleFonts.poppins(),
                                                ),
                                              ),
                                        )
                                        .toList(),
                                    onChanged: (val) {
                                      setState(() {
                                        selectedCategoryId = val;
                                        if (val != null) {
                                          try {
                                            final selectedCategory = provider
                                                .categories
                                                .firstWhere(
                                                  (cat) => cat.id == val,
                                                );
                                            selectedCategoryName =
                                                selectedCategory.name;
                                            print(
                                              'Selected: $selectedCategoryId - $selectedCategoryName',
                                            );
                                          } catch (e) {
                                            print('Error: $e');
                                            selectedCategoryName = null;
                                          }
                                        } else {
                                          selectedCategoryName = null;
                                        }
                                      });
                                    },
                                    decoration: InputDecoration(
                                      labelText: 'Category',
                                      labelStyle: GoogleFonts.poppins(
                                        color: Colors.grey[600],
                                      ),
                                      enabledBorder: OutlineInputBorder(
                                        borderRadius: BorderRadius.circular(12),
                                        borderSide: BorderSide.none,
                                      ),
                                      focusedBorder: OutlineInputBorder(
                                        borderRadius: BorderRadius.circular(12),
                                        borderSide: BorderSide.none,
                                      ),
                                      fillColor: Colors.white,
                                      contentPadding:
                                          const EdgeInsets.symmetric(
                                            horizontal: 10,
                                            vertical: 6,
                                          ),
                                    ),
                                    validator: (v) => v == null || v.isEmpty
                                        ? 'Select a category'
                                        : null,
                                  ),
                                ),
                                Container(
                                  width: 50,
                                  height: 40,
                                  decoration: BoxDecoration(
                                    color: Colors.white,
                                    borderRadius: BorderRadius.circular(10),
                                    border: Border.all(
                                      color: Colors.grey.shade400,
                                      width: .5,
                                    ),
                                  ),
                                  child: Material(
                                    color: Colors.transparent,
                                    child: InkWell(
                                      borderRadius: BorderRadius.circular(10),
                                      onTap: () async {
                                        await Navigator.push(
                                          context,
                                          MaterialPageRoute(
                                            builder: (_) =>
                                                const AddProductCategoryScreen(),
                                          ),
                                        );
                                      },
                                      child: Center(
                                        child: Text(
                                          'Add',
                                          style: GoogleFonts.poppins(),
                                        ),
                                      ),
                                    ),
                                  ),
                                ),
                                const SizedBox(width: 4),
                              ],
                            ),
                          ),
                    const SizedBox(height: 12),
                    Row(
                      children: [
                        Expanded(
                          child: DropdownButtonFormField<String>(
                            dropdownColor: Colors.white,
                            borderRadius: BorderRadius.circular(12),
                            value: selectedUnit,
                            items:
                                [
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
                                    ]
                                    .map(
                                      (u) => DropdownMenuItem<String>(
                                        value: u,
                                        child: Text(
                                          u,
                                          style: GoogleFonts.poppins(),
                                        ),
                                      ),
                                    )
                                    .toList(),
                            onChanged: (val) {
                              setState(() {
                                selectedUnit = val;
                              });
                            },
                            decoration: InputDecoration(
                              labelText: 'Unit',
                              labelStyle: GoogleFonts.poppins(
                                color: Colors.grey[600],
                              ),
                              enabledBorder: OutlineInputBorder(
                                borderRadius: BorderRadius.circular(12),
                                borderSide: BorderSide(
                                  color: Colors.grey[300]!,
                                ),
                              ),
                              focusedBorder: OutlineInputBorder(
                                borderRadius: BorderRadius.circular(12),
                                borderSide: const BorderSide(
                                  color: Color.fromARGB(255, 224, 224, 224),
                                  width: 1,
                                ),
                              ),
                              filled: true,
                              fillColor: Colors.white,
                              contentPadding: const EdgeInsets.symmetric(
                                horizontal: 12,
                                vertical: 6,
                              ),
                            ),
                            validator: (v) => v == null ? 'Select a product unit' : null,
                          ),
                        ),
                        const SizedBox(width: 12),
                        Expanded(
                          child: _buildTextField(
                            controller: _quantityController,
                            label: 'Opening Stock',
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
                            prefixText: '﷼ ',
                            keyboardType: const TextInputType.numberWithOptions(
                              decimal: true,
                            ),
                            validator: _validateNumber,
                          ),
                        ),
                        const SizedBox(width: 12),
                        Expanded(
                          child: TextFormField(
                            initialValue: productIdPreview,
                            readOnly: true,
                            enabled: false,
                            decoration: InputDecoration(
                              labelText: 'Product ID',
                              labelStyle: GoogleFonts.poppins(
                                color: Colors.grey[600],
                              ),
                              disabledBorder: OutlineInputBorder(
                                borderRadius: BorderRadius.circular(12),
                                borderSide: BorderSide(
                                  color: Colors.grey[300]!,
                                ),
                              ),
                              filled: true,
                              fillColor: Colors.grey[100],
                              contentPadding: const EdgeInsets.symmetric(
                                horizontal: 16,
                                vertical: 12,
                              ),
                            ),
                            style: GoogleFonts.poppins(color: Colors.black87),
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
                          child: OutlinedButton(
                            onPressed: () => Navigator.of(context).pop(),
                            style: OutlinedButton.styleFrom(
                              side: BorderSide(color: Colors.grey, width: 1.5),
                              shape: RoundedRectangleBorder(
                                borderRadius: BorderRadius.circular(30),
                              ),
                              padding: const EdgeInsets.symmetric(vertical: 12),
                              backgroundColor: Colors.white,
                            ),
                            child: Text(
                              'Cancel',
                              style: GoogleFonts.poppins(
                                color: Colors.grey[600],
                                fontSize: 16,
                                fontWeight: FontWeight.w500,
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
          );
        },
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
