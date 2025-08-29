import 'package:flutter/material.dart';

import '../../app/exceptions/exceptions.dart';
import 'base_state.dart';

/// Enhanced base notifier implementing multiple interfaces for better separation of concerns
abstract class BaseNotifier<T extends BaseState> extends ChangeNotifier {
  T _state;

  BaseNotifier(this._state);

  T get state => _state;

  void updateState(T newState) {
    if (_state != newState) {
      _state = newState;
      notifyListeners();
    }
  }

  void setState(T newState) {
    updateState(newState);
  }

  Future<void> handleAsyncOperation(
    Future<void> Function() operation, {
    bool showLoading = true,
  }) async {
    try {
      if (showLoading) setLoading();
      await operation();
      setSuccess();
    } on AppExceptions catch (e) {
      setFailure(e.message);
    } catch (e) {
      setFailure("Something went wrong: ${e.toString()}");
    }
  }

  void setFailure(String error) {
    final newState = state.copyWith(status: Status.failure, error: error) as T;
    updateState(newState);
  }

  void setLoading() {
    final newState = state.copyWith(status: Status.loading, error: '') as T;
    updateState(newState);
  }

  void setSuccess() {
    final newState = state.copyWith(status: Status.success, error: '') as T;
    updateState(newState);
  }

  void setPartialSuccess() {
    final newState =
        state.copyWith(status: Status.partialSuccess, error: '') as T;
    updateState(newState);
  }

  void setCancelled() {
    final newState = state.copyWith(status: Status.cancelled, error: '') as T;
    updateState(newState);
  }

  bool canPerformOperation() {
    return !state.isLoading;
  }

  bool validateBeforeOperation() {
    return true;
  }
}
