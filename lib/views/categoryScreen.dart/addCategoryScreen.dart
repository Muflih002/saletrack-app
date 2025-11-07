import 'package:flutter/material.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:provider/provider.dart';
import 'package:shared_preferences/shared_preferences.dart';
// Add this dependency for better ID generation

// Enhanced Category model with better validation and serialization
class Category {
  final String id;
  final String name;
  final DateTime? createdAt;
  final DateTime? editedAt;
  final String addedById;
  final String addedByName;
  final String addedByPhone;
  final String addedByCompanyId;
  final String addedByCompanyName;

  const Category({
    required this.id,
    required this.name,
    this.createdAt,
    this.editedAt,
    required this.addedById,
    required this.addedByName,
    required this.addedByPhone,
    required this.addedByCompanyId,
    required this.addedByCompanyName,
    
  });

  factory Category.fromFirestore(DocumentSnapshot doc) {
    final data = doc.data() as Map<String, dynamic>?;
    if (data == null) {
      throw ArgumentError('Document data is null for category: ${doc.id}');
    }
    
    return Category(
      id: data['categoryId'] as String? ?? doc.id,
      name: (data['name'] as String? ?? '').trim(),
      createdAt: (data['createdAt'] as Timestamp?)?.toDate(),
      editedAt: (data['editedAt'] as Timestamp?)?.toDate(),
      addedById: (data['addedById']as String),
      addedByName: (data['addedByName']as String),
      addedByPhone: (data['addedByPhone']as String),
      addedByCompanyId: (data['addedByCompanyId']as String? ?? ''),
      addedByCompanyName: (data['addedByCompanyName']as String? ?? ''),

    );
  }

  Map<String, dynamic> toFirestore({bool isUpdate = false}) {
    final data = <String, dynamic>{
      'categoryId': id,
      'name': name.trim(),
      'addedById':addedById,
      'addedByName':addedByName,
      'addedByPhone':addedByPhone,
      'addedByCompanyId':addedByCompanyId,
      'addedByCompanyName':addedByCompanyName,
    };

    if (isUpdate) {
      data['editedAt'] = FieldValue.serverTimestamp();
    } else {
      data['createdAt'] = FieldValue.serverTimestamp();
      data['editedAt'] = FieldValue.serverTimestamp();
    }

    return data;
  }

  Category copyWith({
    String? id,
    String? name,
    DateTime? createdAt,
    DateTime? updatedAt,
    String? addedById,
    String? addedByName,
    String? addedByPhone,
  }) {
    return Category(
      id: id ?? this.id,
      name: name ?? this.name,
      createdAt: createdAt ?? this.createdAt,
      editedAt: updatedAt ?? this.editedAt,
      addedById: addedById?? this.addedById,
      addedByName: addedByName?? this.addedByName,
      addedByPhone: addedByPhone?? this.addedByPhone,
      addedByCompanyId: addedByCompanyId?? this.addedByCompanyId,
      addedByCompanyName: addedByCompanyName?? this.addedByCompanyName,


    );
  }

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      other is Category &&
          runtimeType == other.runtimeType &&
          id == other.id &&
          name == other.name;

  @override
  int get hashCode => id.hashCode ^ name.hashCode;

  @override
  String toString() => 'Category(id: $id, name: $name)';
}

// Enhanced CategoryProvider with better error handling and state management
class CategoryProvider with ChangeNotifier {
  static const String _collectionName = 'CATEGORIES';
  static const int _cacheTimeout = 300000;
  
  final CollectionReference _categoriesRef =
      FirebaseFirestore.instance.collection(_collectionName);
  
  // userId-യും userDetails-ഉം store ചെയ്യുന്നു
  String? userId;
  String? userName;
  String? userPhone;
  String? companyId;
  String? companyName;
  
  List<Category> _categories = [];
  bool _isLoading = false;
  String? _error;
  DateTime? _lastFetch;
  
  List<Category> get categories => List.unmodifiable(_categories);
  bool get isLoading => _isLoading;
  String? get error => _error;
  bool get hasData => _categories.isNotEmpty;
  int get categoryCount => _categories.length;

  // Constructor-ൽ userId initialize ചെയ്യുന്നു
  CategoryProvider() {
    loadUserData();
  }

  // SharedPreferences-ൽ നിന്ന് user data load ചെയ്യുന്നു
  Future<void> loadUserData() async {
    try {
      final prefs = await SharedPreferences.getInstance();
      userId = prefs.getString('userId');
      userName = prefs.getString('userName');
      userPhone = prefs.getString('userPhone');
      companyId= prefs.getString('companyId');
      companyName= prefs.getString('companyName');
      print("CategoryProvider - Loaded companyId: $companyId"); // Debug
      print('CategoryProvider - Loaded userId: $userId'); // Debug
      
      if (userId != null) {
        _initializeProvider();
      } else {
        print('CategoryProvider - Warning: userId is null!');
      }
    } catch (e) {
      print('CategoryProvider - Error loading user data: $e');
      _setError('Failed to load user data: $e');
    }
  }

  // Real-time stream - userId ഉണ്ടെങ്കിൽ മാത്രം
  Stream<QuerySnapshot>? get categoriesStream {
    if (userId == null) {
      print('CategoryProvider - Cannot create stream: userId is null');
      return null;
    }
    
    return _categoriesRef
        .where('addedByCompanyId', isEqualTo: companyId)
        .orderBy('createdAt', descending: true)
        .limit(100)
        .snapshots();
  }

  void _initializeProvider() {
    final stream = categoriesStream;
    if (stream != null) {
      stream.listen(
        _handleCategoriesSnapshot,
        onError: (error) {
          print('CategoryProvider - Stream error: $error');
          _setError('Real-time sync error: $error');
        },
      );
    }
  }

  void _handleCategoriesSnapshot(QuerySnapshot snapshot) {
    try {
      final categories = snapshot.docs
          .map((doc) => Category.fromFirestore(doc))
          .where((category) => category.name.isNotEmpty)
          .toList();
      
      print('CategoryProvider - Loaded ${categories.length} categories'); // Debug
      
      _categories = categories;
      _lastFetch = DateTime.now();
      _clearError();
      notifyListeners();
    } catch (e) {
      print('CategoryProvider - Error processing snapshot: $e');
      _setError('Failed to process categories: $e');
    }
  }

  Future<void> fetchCategories({bool forceRefresh = false}) async {
    if (userId == null) {
      print('CategoryProvider - Cannot fetch: userId is null');
      _setError('User ID not found. Please login again.');
      return;
    }

    if (!forceRefresh && _shouldUseCache()) {
      return;
    }

    if (_isLoading) return;

    try {
      _setLoading(true);
      _clearError();
      
      print('CategoryProvider - Fetching categories for companyId: $companyId'); // Debug
 
      final snapshot = await _categoriesRef
          .where('addedByCompanyId', isEqualTo: companyId)
          .orderBy('createdAt', descending: true)
          .limit(100)
          .get();
      
      print('CategoryProvider - Fetched ${snapshot.docs.length} documents'); // Debug
      
      _handleCategoriesSnapshot(snapshot);
    } catch (e) {
      print('CategoryProvider - Fetch error: $e');
      _setError('Failed to fetch categories: $e');
      rethrow;
    } finally {
      _setLoading(false);
    }
  }

  bool _shouldUseCache() {
    if (_lastFetch == null || _categories.isEmpty) return false;
    final timeDiff = DateTime.now().millisecondsSinceEpoch - 
                     _lastFetch!.millisecondsSinceEpoch;
    return timeDiff < _cacheTimeout;
  }

  Future<String> addCategory(String name) async {
    if (userId == null) {
      throw StateError('User ID not found. Please login again.');
    }

    final trimmedName = name.trim();
    
    if (trimmedName.isEmpty) {
      throw ArgumentError('Category name cannot be empty');
    }
    
    if (trimmedName.length > 50) {
      throw ArgumentError('Category name cannot exceed 50 characters');
    }

    if (_isDuplicateName(trimmedName)) {
      throw ArgumentError('Category with this name already exists');
    }

    if (_isLoading) {
      throw StateError('Another operation is in progress');
    }

    final categoryId = DateTime.now().millisecondsSinceEpoch.toString();
    
    try {
      _setLoading(true);
      _clearError();
      
      final category = Category(
        id: categoryId,
        name: trimmedName,
        createdAt: DateTime.now(),
        addedById: userId!,
        addedByName: userName ?? 'Unknown',
        addedByPhone: userPhone ?? '',
        addedByCompanyId: companyId ?? '',
        addedByCompanyName: companyName ?? '',
      );
      
      print('CategoryProvider - Adding category: ${category.name}'); // Debug
      
      await _categoriesRef.doc(categoryId).set(category.toFirestore());
      
      _categories.insert(0, category);
      notifyListeners();
      
      return categoryId;
    } catch (e) {
      print('CategoryProvider - Add error: $e');
      _categories.removeWhere((c) => c.id == categoryId);
      _setError('Failed to add category: $e');
      rethrow;
    } finally {
      _setLoading(false);
    }
  }

  Future<void> updateCategory(String categoryId, String newName) async {
    final trimmedName = newName.trim();
    
    if (trimmedName.isEmpty) {
      throw ArgumentError('Category name cannot be empty');
    }

    if (_isDuplicateName(trimmedName, excludeId: categoryId)) {
      throw ArgumentError('Category with this name already exists');
    }

    try {
      _setLoading(true);
      _clearError();
      
      final updateData = {
        'name': trimmedName,
        'editedAt': FieldValue.serverTimestamp(),
      };
      
      await _categoriesRef.doc(categoryId).update(updateData);
      
      final index = _categories.indexWhere((c) => c.id == categoryId);
      if (index != -1) {
        _categories[index] = _categories[index].copyWith(
          name: trimmedName,
          updatedAt: DateTime.now(),
        );
        notifyListeners();
      }
    } catch (e) {
      _setError('Failed to update category: $e');
      rethrow;
    } finally {
      _setLoading(false);
    }
  }

  Future<void> deleteCategory(String categoryId) async {
    final categoryIndex = _categories.indexWhere((c) => c.id == categoryId);
    if (categoryIndex == -1) {
      throw ArgumentError('Category not found');
    }

    final categoryToDelete = _categories[categoryIndex];

    try {
      _setLoading(true);
      _clearError();
      
      await _categoriesRef.doc(categoryId).delete();
      
      _categories.removeAt(categoryIndex);
      notifyListeners();
    } catch (e) {
      _categories.insert(categoryIndex, categoryToDelete);
      _setError('Failed to delete category: $e');
      rethrow;
    } finally {
      _setLoading(false);
    }
  }

  List<Category> search(String query, {bool caseSensitive = false}) {
    if (query.isEmpty) return categories;
    
    final searchTerm = caseSensitive ? query : query.toLowerCase();
    
    return _categories.where((category) {
      final categoryName = caseSensitive ? category.name : category.name.toLowerCase();
      return categoryName.contains(searchTerm);
    }).toList();
  }

  Category? getById(String id) {
    try {
      return _categories.firstWhere((c) => c.id == id);
    } on StateError {
      return null;
    }
  }

  bool _isDuplicateName(String name, {String? excludeId}) {
    final lowerName = name.toLowerCase();
    return _categories.any((category) => 
        category.id != excludeId && 
        category.name.toLowerCase() == lowerName);
  }

  Future<void> refresh() => fetchCategories(forceRefresh: true);

  void clear() {
    _categories.clear();
    _clearError();
    _lastFetch = null;
    notifyListeners();
  }

  void _setLoading(bool value) {
    if (_isLoading != value) {
      _isLoading = value;
      notifyListeners();
    }
  }

  void _setError(String error) {
    _error = error;
    notifyListeners();
  }

  void _clearError() {
    if (_error != null) {
      _error = null;
      notifyListeners();
    }
  }

  @override
  void dispose() {
    clear();
    super.dispose();
  }
}


// Enhanced AddProductCategoryScreen with better UX
class AddProductCategoryScreen extends StatefulWidget {
  final String? initialName;
  final VoidCallback? onCategoryAdded;

  const AddProductCategoryScreen({
    super.key,
    this.initialName,
    this.onCategoryAdded,
  });

  @override
  State<AddProductCategoryScreen> createState() =>
      _AddProductCategoryScreenState();
}

class _AddProductCategoryScreenState extends State<AddProductCategoryScreen> {
  static const int _maxNameLength = 50;
  
  final _formKey = GlobalKey<FormState>();
  final _nameController = TextEditingController();
  final _nameFocusNode = FocusNode();
  
  bool _isSubmitting = false;
  String? _lastError;

  @override
  void initState() {
    super.initState();
    if (widget.initialName != null) {
      _nameController.text = widget.initialName!;
    }
    _nameFocusNode.requestFocus();
  }

  // Add category name validation
  String? _validateCategoryName(String? value, BuildContext context) {
    if (value == null || value.trim().isEmpty) {
      return 'Category name is required';
    }
    
    final trimmedName = value.trim();
    
    if (trimmedName.length > _maxNameLength) {
      return 'Name cannot exceed $_maxNameLength characters';
    }

    // Check for duplicate names
    try {
      final provider = context.read<CategoryProvider>();
      if (provider.categories.any((c) => 
          c.name.toLowerCase() == trimmedName.toLowerCase())) {
        return 'Category with this name already exists';
      }
    } catch (e) {
      print('Error checking duplicate category: $e');
    }

    return null;
  }

  Future<void> _submitCategory() async {
    if (_isSubmitting) return;

    final formState = _formKey.currentState;
    if (formState == null || !formState.validate()) return;

    setState(() {
      _isSubmitting = true;
      _lastError = null;
    });
    
    try {
      final provider = context.read<CategoryProvider>();
      final categoryId = await provider.addCategory(_nameController.text.trim());
      
      if (mounted) {
        _showSuccessMessage('Category added successfully');
        widget.onCategoryAdded?.call();
        
        // Use Navigator.pop with result
        Navigator.of(context).pop(categoryId);
      }
    } catch (e) {
      setState(() => _lastError = e.toString());
      _showErrorMessage(e.toString());
    } finally {
      if (mounted) {
        setState(() => _isSubmitting = false);
      }
    }
  }

  void _showSuccessMessage(String message) {
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text(message),
        backgroundColor: Colors.green,
        duration: const Duration(seconds: 2),
      ),
    );
  }

  void _showErrorMessage(String error) {
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text('Error: $error'),
        backgroundColor: Colors.red,
        duration: const Duration(seconds: 3),
        action: SnackBarAction(
          label: 'Retry',
          textColor: Colors.white,
          onPressed: _submitCategory,
        ),
      ),
    );
  }

  Future<void> _deleteCategory(String categoryId, String categoryName) async {
    try {
      await FirebaseFirestore.instance
          .collection('CATEGORIES')
          .doc(categoryId)
          .delete();
      
      if (mounted) {
        Navigator.pop(context); // Close confirmation dialog
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text('Category "$categoryName" deleted'),
            backgroundColor: Colors.red,
            behavior: SnackBarBehavior.floating,
          ),
        );
      }
    } catch (e) {
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text('Error deleting category: $e'),
            backgroundColor: Colors.red,
            behavior: SnackBarBehavior.floating,
          ),
        );
      }
    }
  }

  Future<void> _editCategory(String categoryId, String currentName) async {
    final TextEditingController editController = TextEditingController(text: currentName);
    final formKey = GlobalKey<FormState>();

    final bool? result = await showDialog<bool>(
      context: context,
      builder: (context) => AlertDialog(
        title: Text('Edit Category'),
        content: Form(
          key: formKey,
          child: TextFormField(
            controller: editController,
            decoration: const InputDecoration(
              labelText: 'Category Name',
              border: OutlineInputBorder(),
            ),
            validator: (value) {
              if (value == null || value.trim().isEmpty) {
                return 'Category name is required';
              }
              return null;
            },
          ),
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context, false),
            child: Text('Cancel'),
          ),
          ElevatedButton(
            onPressed: () {
              if (formKey.currentState?.validate() ?? false) {
                Navigator.pop(context, true);
              }
            },
            child: Text('Save'),
          ),
        ],
      ),
    );

    if (result == true) {
      try {
        await FirebaseFirestore.instance
            .collection('CATEGORIES')
            .doc(categoryId)
            .update({
          'name': editController.text.trim(),
          'updatedAt': FieldValue.serverTimestamp(),
        });

        if (mounted) {
          ScaffoldMessenger.of(context).showSnackBar(
            SnackBar(
              content: Text('Category updated successfully'),
              backgroundColor: Colors.green,
              behavior: SnackBarBehavior.floating,
            ),
          );
        }
      } catch (e) {
        if (mounted) {
          ScaffoldMessenger.of(context).showSnackBar(
            SnackBar(
              content: Text('Error updating category: $e'),
              backgroundColor: Colors.red,
              behavior: SnackBarBehavior.floating,
            ),
          );
        }
      }
    }
    editController.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return WillPopScope(
      onWillPop: () async {
        if (_isSubmitting) return false;
        return true;
      },
      child: Scaffold(backgroundColor: Colors.grey[50],
        appBar: AppBar(
          title: const Text('Add Category',style: TextStyle(fontWeight: FontWeight.w500),),
          centerTitle: true,
          backgroundColor: Colors.white,
          leading: _isSubmitting ? null : const BackButton(),
        ),
        body: SafeArea(
          child: Padding(
            padding: const EdgeInsets.all(16.0),
            child: Column(
              children: [
                Form(
                  key: _formKey,
                  child: Row(
                    // crossAxisAlignment: CrossAxisAlignment.stretch,
                    children: [
                      Expanded(
                        child: TextFormField(
                          controller: _nameController,
                          focusNode: _nameFocusNode,
                          enabled: !_isSubmitting,
                          decoration: InputDecoration(
                            border: OutlineInputBorder(
                              borderRadius: BorderRadius.circular(10),
                              borderSide: BorderSide(color: Colors.grey.shade300),
                            ),
                            enabledBorder: OutlineInputBorder(
                              borderRadius: BorderRadius.circular(10),
                              borderSide: BorderSide(color: Colors.grey.shade300),
                            ),
                            focusedBorder: OutlineInputBorder(
                              borderRadius: BorderRadius.circular(10),
                              borderSide:  BorderSide(color: Colors.grey.shade300, width: 2),
                            ),
                            errorBorder: OutlineInputBorder(
                              borderRadius: BorderRadius.circular(10),
                              borderSide: const BorderSide(color: Colors.red),
                            ),
                            focusedErrorBorder: OutlineInputBorder(
                              borderRadius: BorderRadius.circular(10),
                              borderSide: const BorderSide(color: Colors.red, width: 2),
                            ),
                            filled: true,
                            fillColor: Colors.white,
                            contentPadding: const EdgeInsets.symmetric(vertical: 14, horizontal: 12),
                          
                            // labelText: 'Category Name *',
                            hintText: 'Enter Category Name',
                            // counterText: '${_nameController.text.length}/$_maxNameLength',
                            errorText: _lastError,
                            // prefixIcon: const Icon(Icons.category),
                          ),
                          // maxLength: _maxNameLength,
                          textCapitalization: TextCapitalization.words,
                          validator: (value) => _validateCategoryName(value, context),
                          onChanged: (_) => setState(() => _lastError = null),
                          onFieldSubmitted: (_) => _submitCategory(),
                        ),
                      ),
                      const SizedBox(width: 10),
                      InkWell(onTap: _isSubmitting ? null : _submitCategory, child: Container(decoration: BoxDecoration(gradient: LinearGradient(
                            colors: [Colors.green[300]!, Colors.green[100]!],
                            begin: Alignment.topLeft,
                            end: Alignment.bottomRight,
                          ),borderRadius: BorderRadius.circular(10),border: Border.all(color: Colors.grey.shade300)),height: 50, width:80, child: Center(child: Text(_isSubmitting ? 'Adding...' : 'Add',style: TextStyle(color: Colors.green[900],fontWeight:FontWeight.w500,fontSize: 16 ),),),)),
                      // ElevatedButton.icon(
                      //   onPressed: _isSubmitting ? null : _submitCategory,
                      //   // icon: _isSubmitting
                      //   //     ? const SizedBox(
                      //   //         width: 16,
                      //   //         height: 16,
                      //   //         child: CircularProgressIndicator(strokeWidth: 2),
                      //   //       )
                      //   //     : const Icon(Icons.add),
                      //   label: Text(_isSubmitting ? 'Adding...' : 'Add'),
                      // ),
                    ],
                  ),
                ),
             
            Expanded(
              child: Consumer<CategoryProvider>(
                builder: (context, provider, _) {
                  if (provider.isLoading && !provider.hasData) {
                    return const Center(child: CircularProgressIndicator());
                  }

                  if (provider.error != null && !provider.hasData) {
                    return Center(
                      child: Column(
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          Text(provider.error!, textAlign: TextAlign.center),
                          const SizedBox(height: 12),
                          ElevatedButton(
                            onPressed: () => provider.fetchCategories(forceRefresh: true),
                            child: const Text('Retry'),
                          ),
                        ],
                      ),
                    );
                  }

                  final categories = provider.categories;
                  if (categories.isEmpty) {
                    return Center(
                      child: Column(
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          const Text('No categories found.'),
                          const SizedBox(height: 12),
                          ElevatedButton(
                            onPressed: () => provider.fetchCategories(forceRefresh: true),
                            child: const Text('Refresh'),
                          ),
                        ],
                      ),
                    );
                  }

                  return RefreshIndicator(
                    onRefresh: () => provider.refresh(),
                    child: GridView.builder(
                      padding: const EdgeInsets.symmetric(horizontal: 0, vertical: 10),
                      physics: const AlwaysScrollableScrollPhysics(),
                      itemCount: categories.length,
                      gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                      crossAxisCount: MediaQuery.of(context).size.width > 800
                        ? 4
                        : MediaQuery.of(context).size.width > 600
                          ? 3
                          : 2,
                      mainAxisSpacing: 8,
                      crossAxisSpacing: 8,
                      mainAxisExtent: 100
                      ),
                      itemBuilder: (context, index) {
                      final cat = categories[index];
                      return Container(
                        decoration: BoxDecoration(
                          color: Colors.white,
                          borderRadius: BorderRadius.circular(10),
                          border: Border.all(color: Colors.grey.shade300),
                          boxShadow: const [
                            BoxShadow(
                              color: Colors.black12,
                              blurRadius: 1,
                              offset: Offset(0, 1),
                            ),
                          ],
                        ),
                        child: Material(
                          color: Colors.transparent,
                          borderRadius: BorderRadius.circular(10),
                          child: InkWell(
                            borderRadius: BorderRadius.circular(10),
                            onTap: () {},
                            child: Padding(
                              padding: const EdgeInsets.symmetric(horizontal: 8.0),
                              child: Column(
                                mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                                children: [
                                  Row(
                                    children: [
                                      Expanded(
                                        child: Text(
                                          cat.name,
                                          style: const TextStyle(
                                            fontSize: 16,
                                            fontWeight: FontWeight.w600,
                                          ),
                                          maxLines: 2,
                                          overflow: TextOverflow.ellipsis,
                                        ),
                                      ),
                                      ],
                                  ),
                                  // const SizedBox(height: 4),
                                  if (cat.createdAt != null)
                                    Text(
                                      'Created: ${cat.createdAt!.toLocal().toString().split('.').first}',
                                      style: TextStyle(fontSize: 12, color: Colors.grey[600]),
                                    ),


                                    Row(
                         
                            children: [
                              // Edit button
                              
                              // Delete button
                                Expanded(
                                  child: InkWell(onTap: (){


                                    showDialog(context: context, builder: (context)=> AlertDialog(
                                      title: Text('Delete Category'),
                                      content: Text('Are you sure you want to delete the category "${cat.name}"? This action cannot be undone.'),
                                      actions: [
                                        TextButton(onPressed: (){Navigator.pop(context);}, child: Text('Cancel')),
                                        ElevatedButton(onPressed: (){
                                          _deleteCategory(cat.id, cat.name);
                                        }, child: Text('Delete')),
                                      ],
                                    ));
                                  },
                                    child: Container(
                                                                     padding: EdgeInsets.symmetric(vertical: 6),
                                    decoration: BoxDecoration(
                                      color: Colors.white,
                                      borderRadius: BorderRadius.circular(8),
                                      border: Border.all(color: Colors.red.shade900),
                                      boxShadow: const [
                                      BoxShadow(color: Colors.black12, blurRadius: 1, offset: Offset(0, 1)),
                                      ],
                                    ),
                                    child: Row(
                                    mainAxisAlignment: MainAxisAlignment.center,
                                    children: [
                                      Icon(Icons.delete_outline, color: Colors.red[700]),
                                      const SizedBox(width: 2),
                                      Text('Delete', style: TextStyle(color: Colors.red[700], fontWeight: FontWeight.w500)),
                                    ],
                                    ),
                                    ),
                                  ),
                                ),
                                SizedBox(width: 6),
                                Expanded(
                                child: InkWell(onTap: (){ _editCategory(cat.id, cat.name);},
                                  child: Container(
                                    
                                     padding: EdgeInsets.symmetric(vertical: 6),
                                    decoration: BoxDecoration(
                                      color: Colors.white,
                                      borderRadius: BorderRadius.circular(8),
                                      border: Border.all(color: Colors.blue.shade900),
                                      boxShadow: const [
                                        BoxShadow(color: Colors.black12, blurRadius: 1, offset: Offset(0, 1)),
                                      ],
                                    ),
                                    child: Row(mainAxisAlignment: MainAxisAlignment.center, children: [Icon(Icons.edit_outlined,color: Colors.blue[900],),const SizedBox(width: 2),Text('Edit',style:TextStyle(color: Colors.blue[900]))],)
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
                      );},
                    ),);
                },
              ),
            ),
             
              ],
            ),
          ),
        ),
      ),
    );
  }

  @override
  void dispose() {
    _nameController.dispose();
    _nameFocusNode.dispose();
    super.dispose();
  }
}