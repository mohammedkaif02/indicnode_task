import 'dart:collection';

import 'package:flutter/foundation.dart';

import 'service_module.dart';

/// Central registry managing all active and available [DashboardServiceModule]s.
///
/// Handles visibility toggles, custom ordering, priority sorting, and
/// category filtering so the dashboard remains decoupled from concrete services.
class ServiceRegistry extends ChangeNotifier {
  ServiceRegistry({List<DashboardServiceModule>? initialModules}) {
    if (initialModules != null) {
      for (final module in initialModules) {
        register(module);
      }
    }
  }

  final List<DashboardServiceModule> _modules = [];
  final Set<String> _hiddenModuleIds = {};
  String? _selectedFilterId;
  bool _prioritizeLiveUpdates = true;

  UnmodifiableListView<DashboardServiceModule> get allModules =>
      UnmodifiableListView(_modules);

  String? get selectedFilterId => _selectedFilterId;
  bool get prioritizeLiveUpdates => _prioritizeLiveUpdates;

  bool isVisible(String moduleId) => !_hiddenModuleIds.contains(moduleId);

  /// Returns visible modules ordered either by live priority first or by
  /// user-defined order, filtered by [selectedFilterId] if set.
  List<DashboardServiceModule> get visibleModules {
    final filtered = _modules.where((m) {
      if (_hiddenModuleIds.contains(m.id)) return false;
      if (_selectedFilterId != null && m.id != _selectedFilterId) return false;
      return true;
    }).toList();

    if (_prioritizeLiveUpdates && _selectedFilterId == null) {
      filtered.sort((a, b) => a.priority.rank.compareTo(b.priority.rank));
    }
    return filtered;
  }

  /// Modules that currently have time-sensitive or urgent updates.
  List<DashboardServiceModule> get timeSensitiveModules => _modules
      .where((m) => isVisible(m.id) && m.hasTimeSensitiveUpdate)
      .toList()
    ..sort((a, b) => a.priority.rank.compareTo(b.priority.rank));

  void register(DashboardServiceModule module) {
    if (_modules.any((m) => m.id == module.id)) return;
    _modules.add(module);
    module.addListener(notifyListeners);
    notifyListeners();
  }

  void setFilter(String? moduleId) {
    if (_selectedFilterId == moduleId) return;
    _selectedFilterId = moduleId;
    notifyListeners();
  }

  void togglePrioritizeLiveUpdates(bool value) {
    if (_prioritizeLiveUpdates == value) return;
    _prioritizeLiveUpdates = value;
    notifyListeners();
  }

  void setModuleVisibility(String moduleId, bool visible) {
    final changed = visible
        ? _hiddenModuleIds.remove(moduleId)
        : _hiddenModuleIds.add(moduleId);
    if (changed) {
      if (!visible && _selectedFilterId == moduleId) {
        _selectedFilterId = null;
      }
      notifyListeners();
    }
  }

  void reorderModule(int oldIndex, int newIndex) {
    if (oldIndex < 0 ||
        oldIndex >= _modules.length ||
        newIndex < 0 ||
        newIndex >= _modules.length) {
      return;
    }
    final item = _modules.removeAt(oldIndex);
    _modules.insert(newIndex, item);
    notifyListeners();
  }

  Future<void> refreshAll() async {
    await Future.wait(_modules.map((m) => m.refresh()));
  }

  @override
  void dispose() {
    for (final module in _modules) {
      module.removeListener(notifyListeners);
      module.dispose();
    }
    super.dispose();
  }
}
