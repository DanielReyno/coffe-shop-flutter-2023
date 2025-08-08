import 'dart:typed_data';
import 'package:sqflite/sqflite.dart';
import 'package:path/path.dart';

class DatabaseHelper {
  Future<Database> _openConnection() async {
    final databasepath = await getDatabasesPath();
    final path = join(databasepath,'coffeDatabase.db');

    return openDatabase(
      path,
      onCreate: (db, version) async {
        await db.execute('CREATE TABLE productStock (id INTEGER PRIMARY KEY, title TEXT, subtitle TEXT, description TEXT, price REAL, rate INTEGER, image BLOB)');
        await db.execute('CREATE TABLE users (id INTEGER PRIMARY KEY, username TEXT, password TEXT, admin_level INTEGER)');
        await db.execute('CREATE TABLE orders (id INTEGER PRIMARY KEY, user TEXT, order TEXT, total_amount REAL)');
      },
      version: 1
    );
  }

   Future<int> addData(String title, String subtitle, String description, double price, int rate, Uint8List image) async {

    final database = await _openConnection();
    return await database.insert(
      'productStock',
      {'title':title,
       'subtitle':subtitle,
       'description':description,
       'price':price,
       'rate':rate,
       'image':image},
       conflictAlgorithm: ConflictAlgorithm.replace,
    );
  }

  Future<void> addUser(String username, String password, int adminLevel) async {
    final database = await _openConnection();
    await database.insert(
      'users',
      {
        'username':username,
        'password':password,
        'admin_level':adminLevel
      },
      conflictAlgorithm: ConflictAlgorithm.replace,
      );
  }

  Future<void> addOrder(String user, String order, double totalAmount) async {
    final database = await _openConnection();
    await database.insert(
      'orders', 
      {
        'user':user,
        'order':order,
        'total_amount':totalAmount
      },
      conflictAlgorithm: ConflictAlgorithm.replace,
      );
  }



  Future<int> updateData(int id, String title, String subtitle, String descripcion, double price, int rate, Uint8List image) async {
    final database = await _openConnection();
    return await database.rawUpdate('UPDATE productStock SET title = ?, subtitle = ?, description = ?, price = ?, rate = ?, image = ? WHERE id = ?',[title ,subtitle, descripcion, price, rate, image, id]);
  }

  Future<int> deleteData(int id) async {
    final database = await _openConnection();
    return await database.delete('productStock', where: 'id = ?', whereArgs: [id]);
    
  }

  Future<List<Map>> getData() async {
    final database = await _openConnection();
    return await database.query('productStock');
  }

  Future<List<Map>> getOrdersData() async {
    final database = await _openConnection();
    return await database.query('orders');
  }

  Future<List<Map>> getTop5Data() async {
    final database = await _openConnection();
    return await database.rawQuery('SELECT * FROM productStock ORDER BY rate DESC');
  }

  Future<List<Map>?> confirmUserLogin(username, password) async {
    final database = await _openConnection();
    final resultSet = await database.rawQuery('SELECT id, username, admin_level FROM users WHERE (username = ? AND password = ?)', [username, password]);
    if(resultSet.isEmpty){
      return null;
    }
    else{
      return resultSet;
    }
    

  }
}
  
