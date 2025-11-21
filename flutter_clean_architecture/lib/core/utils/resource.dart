import 'package:flutter_clean_architecture/core/error/failures.dart';

abstract class Resource<T> {
  const Resource();
}

class Success<T> extends Resource<T> {
  final T data;
  const Success(this.data);
}

class Error<T> extends Resource<T> {
  final Failure failure;
  const Error(this.failure);
}

class Loading<T> extends Resource<T> {
  const Loading();
}