import 'package:flutter/material.dart';

/// 1. Custom Manager to synchronize multiple horizontal scroll controllers
class ScrollSyncManager {
  double _offset = 0.0;
  bool _isSyncing = false;
  final Set<ScrollController> _controllers = {};

  double get initialOffset => _offset;

  void register(ScrollController controller) {
    _controllers.add(controller);
    controller.addListener(() => _handleScroll(controller));
  }

  void unregister(ScrollController controller) {
    _controllers.remove(controller);
  }

  void _handleScroll(ScrollController source) {
    if (_isSyncing || !source.hasClients) return;

    final newOffset = source.offset;
    if (newOffset == _offset) return;

    _isSyncing = true;
    _offset = newOffset;

    for (final c in _controllers) {
      if (c != source && c.hasClients && c.offset != _offset) {
        c.position.jumpTo(_offset); // Fast jump to avoid lag
      }
    }

    _isSyncing = false;
  }
}