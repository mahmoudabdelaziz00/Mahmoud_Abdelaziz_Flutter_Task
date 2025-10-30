import 'package:mahmoud_abdelaziz_flutter_task/data/models/package_model.dart';
import 'package:mahmoud_abdelaziz_flutter_task/data/models/product_model.dart';
import 'package:sqflite/sqflite.dart';
import 'package:path/path.dart';

class DatabaseHelper {
  static final DatabaseHelper instance = DatabaseHelper._init();
  static Database? _database;

  DatabaseHelper._init();

  Future<Database> get database async {
    if (_database != null) return _database!;
    _database = await _initDB('ecommerce.db');
    return _database!;
  }

  Future<Database> _initDB(String filePath) async {
    final dbPath = await getDatabasesPath();
    final path = join(dbPath, filePath);

    return await openDatabase(path, version: 1, onCreate: _createDB);
  }

  Future<void> _createDB(Database db, int version) async {
    // Products Table
    await db.execute('''
      CREATE TABLE products (
        id INTEGER PRIMARY KEY AUTOINCREMENT,
        name TEXT NOT NULL,
        price REAL NOT NULL,
        originalPrice REAL,
        image TEXT NOT NULL,
        category TEXT NOT NULL,
        isFavorite INTEGER DEFAULT 0,
        rating REAL DEFAULT 0,
        reviewCount INTEGER DEFAULT 0
      )
    ''');

    // Packages Table
    await db.execute('''
      CREATE TABLE packages (
        id INTEGER PRIMARY KEY AUTOINCREMENT,
        name TEXT NOT NULL,
        price REAL NOT NULL,
        duration INTEGER NOT NULL,
        features TEXT NOT NULL,
        isPopular INTEGER DEFAULT 0,
        discount REAL DEFAULT 0
      )
    ''');

    // Categories Table
    await db.execute('''
      CREATE TABLE categories (
        id INTEGER PRIMARY KEY AUTOINCREMENT,
        name TEXT NOT NULL,
        icon TEXT NOT NULL
      )
    ''');

    // Insert initial data
    await _insertInitialData(db);
  }

  Future<void> _insertInitialData(Database db) async {
    // Insert Categories
    final categories = [
      {'name': 'الكل', 'icon': 'all'},
      {'name': 'هوديز', 'icon': 'hoodie'},
      {'name': 'باقات', 'icon': 'package'},
      {'name': 'إكسسوارات', 'icon': 'accessories'},
    ];

    for (var category in categories) {
      await db.insert('categories', category);
    }

    // Insert Products
    final products = [
      {
        'name': 'جاكت من الصوف مبطن من الداخل',
        'price': 1000.0,
        'originalPrice': 1500.0,
        'image': 'assets/images/hodee.png',
        'category': 'الكل',
        'isFavorite': 0,
        'rating': 4.5,
        'reviewCount': 120,
      },
      {
        'name': 'جاكيت من الصوف مبطن من الداخل',
        'price': 2500.0,
        'originalPrice': 3000.0,
        'image': 'assets/images/hodee.png',
        'category': 'هوديز',
        'isFavorite': 0,
        'rating': 4.8,
        'reviewCount': 89,
      },
      {
        'name': 'جاكيت من الصوف مبطن من الداخل',
        'price': 3500.0,
        'originalPrice': 4000.0,
        'image': 'assets/images/hodee.png',
        'category': 'إكسسوارات',
        'isFavorite': 0,
        'rating': 4.7,
        'reviewCount': 156,
      },
      {
        'name': 'جاكيت من الصوف مبطن من الداخل',
        'price': 1000.0,
        'originalPrice': 1500.0,
        'image': 'assets/images/hodee.png',
        'category': 'الكل',
        'isFavorite': 0,
        'rating': 4.5,
        'reviewCount': 120,
      },
      {
        'name': 'جاكيت من الصوف مبطن من الداخل',
        'price': 3500.0,
        'originalPrice': 4000.0,
        'image': 'assets/images/hodee.png',
        'category': 'إكسسوارات',
        'isFavorite': 0,
        'rating': 4.7,
        'reviewCount': 156,
      },
    ];

    for (var product in products) {
      await db.insert('products', product);
    }

    // Insert Packages
    final packages = [
      {
        'name': 'أساسية',
        'price': 1000.0,
        'duration': 30,
        'features': 'صلاحية الاعلان 30 يوم|الوصول الى التفاعلات بالكامل',
        'isPopular': 0,
        'discount': 0.0,
      },
      {
        'name': 'احترافي',
        'price': 1000.0,
        'duration': 30,
        'features':
            'صلاحية الاعلان 30 يوم|الوصول الى التفاعلات بالكامل|الظهور في اول الصفحات مضمون|الظهور في قسم المنتجات الاقتصادية|الظهور في قسم المقابل صحي',
        'isPopular': 1,
        'discount': 0.0,
      },
      {
        'name': 'بلس',
        'price': 1000.0,
        'duration': 30,
        'features':
            'صلاحية الاعلان 30 يوم|الوصول الى التفاعلات بالكامل|الظهور في اول الصفحات مضمون|الظهور في قسم المنتجات الاقتصادية|الظهور في قسم المقابل صحي|الظهور في قسم المقابل صحي',
        'isPopular': 0,
        'discount': 0.0,
      },
      {
        'name': 'سوبر',
        'price': 3000.0,
        'duration': 30,
        'features':
            'صلاحية الاعلان 30 يوم|الوصول الى التفاعلات بالكامل|الظهور في اول الصفحات مضمون|باقات مخصصة لك',
        'isPopular': 0,
        'discount': 0.0,
      },
    ];

    for (var package in packages) {
      await db.insert('packages', package);
    }
  }

  // Products CRUD
  Future<List<Product>> getProducts({String? category}) async {
    final db = await database;
    final List<Map<String, dynamic>> maps =
        category != null && category != 'الكل'
        ? await db.query(
            'products',
            where: 'category = ?',
            whereArgs: [category],
          )
        : await db.query('products');

    return List.generate(maps.length, (i) => Product.fromMap(maps[i]));
  }

  Future<void> toggleFavorite(int id, bool isFavorite) async {
    final db = await database;
    await db.update(
      'products',
      {'isFavorite': isFavorite ? 1 : 0},
      where: 'id = ?',
      whereArgs: [id],
    );
  }

  // Packages CRUD
  Future<List<Package>> getPackages() async {
    final db = await database;
    final List<Map<String, dynamic>> maps = await db.query('packages');
    return List.generate(maps.length, (i) => Package.fromMap(maps[i]));
  }

  // Categories CRUD
  Future<List<Map<String, dynamic>>> getCategories() async {
    final db = await database;
    return await db.query('categories');
  }

  Future<void> close() async {
    final db = await database;
    db.close();
  }
}
