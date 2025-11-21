import 'dart:async';
import 'package:flutter_clean_architecture/core/utils/resource.dart';
import 'package:flutter_clean_architecture/core/error/failures.dart';

abstract class NetworkBoundResource<T, U> {
  Future<Resource<T>> build() async {
    final cacheResult = await fetchFromCache();
    
    if (shouldFetch(cacheResult)) {
      return await _fetchFromNetwork(cacheResult);
    } else {
      return Success(cacheResult!);
    }
  }

  Future<T?> fetchFromCache();
  Future<U> fetchFromNetwork();
  bool shouldFetch(T? data);
  T convertNetworkResult(U networkResult);
  Future<void> saveToCache(T data);

  Future<Resource<T>> _fetchFromNetwork(T? cacheData) async {
    try {
      final networkResult = await fetchFromNetwork();
      final convertedData = convertNetworkResult(networkResult);
      await saveToCache(convertedData);
      return Success(convertedData);
    } catch (error) {
      if (cacheData != null) {
        return Success(cacheData);
      } else {
        return Error(ServerFailure(error.toString()));
      }
    }
  }
}