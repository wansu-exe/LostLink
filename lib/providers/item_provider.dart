
import 'dart:async';

import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/foundation.dart';

import '../models/item_model.dart';
import '../data/services/auth_service.dart';
import '../data/services/item_service.dart';

class ItemProvider extends ChangeNotifier {
  final ItemService _itemService = ItemService();
  final AuthService _authService = AuthService();

  StreamSubscription<User?>? _authSubscription;
  StreamSubscription<List<ItemModel>>? _itemSubscription;

  List<ItemModel> _items = [];
  bool _isLoading = true;
  String? _error;
  ItemStatus? _filter;

  int _subscriptionGeneration = 0;

  List<ItemModel> get items => List.unmodifiable(_items);
  bool get isLoading => _isLoading;
  String? get error => _error;
  ItemStatus? get filter => _filter;

  List<ItemModel> get filteredItems {
    if (_filter == null) return items;

    return _items
        .where((item) => item.status == _filter)
        .toList();
  }

  ItemProvider() {
    _authSubscription = _authService.authStateChanges.listen(
      _handleAuthState,
      onError: (error) {
        _error = error.toString();
        _isLoading = false;
        notifyListeners();
      },
    );
  }

  void _handleAuthState(User? user) {
    if (user == null) {
      _subscriptionGeneration++;
      _itemSubscription?.cancel();
      _itemSubscription = null;

      _items = [];
      _isLoading = false;
      _error = null;

      notifyListeners();
      return;
    }

    loadItems();
  }

  void setFilter(ItemStatus? status) {
    _filter = status;
    notifyListeners();
  }

  void loadItems() {
    _itemSubscription?.cancel();

    final generation = ++_subscriptionGeneration;

    _isLoading = true;
    _error = null;
    notifyListeners();

    _itemSubscription = _itemService.watchAllItems().listen(
      (items) {
        if (generation != _subscriptionGeneration) return;

        _items = items;
        _isLoading = false;
        _error = null;
        notifyListeners();
      },
      onError: (error) {
        if (generation != _subscriptionGeneration) return;

        _error = error.toString();
        _isLoading = false;
        notifyListeners();
      },
    );
  }

  @override
  void dispose() {
    _authSubscription?.cancel();
    _itemSubscription?.cancel();
    super.dispose();
  }
}
