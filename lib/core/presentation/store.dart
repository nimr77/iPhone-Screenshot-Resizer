import 'package:nocterm/nocterm.dart';

/// A minimal observable state holder for the presentation layer.
///
/// Every feature exposes its UI state through a [Store], which implements
/// nocterm's own [ValueListenable] so pages can react to it with a plain
/// [ValueListenableBuilder] - no extra state-management package required.
abstract class Store<S> extends ValueListenable<S> {
  S _state;

  final Set<VoidCallback> _listeners = <VoidCallback>{};
  Store(this._state);

  /// Convenience alias for [value].
  S get state => _state;

  @override
  S get value => _state;

  @override
  void addListener(VoidCallback listener) => _listeners.add(listener);

  /// Releases all listeners. Call from the owning page's `dispose()`.
  void dispose() => _listeners.clear();

  /// Replaces the current state and notifies every listener.
  void emit(S next) {
    _state = next;
    for (final listener in Set<VoidCallback>.of(_listeners)) {
      listener();
    }
  }

  @override
  void removeListener(VoidCallback listener) => _listeners.remove(listener);
}
