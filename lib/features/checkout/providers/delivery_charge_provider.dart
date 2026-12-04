
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../data/datasources/delivery_charge_remote_data_source.dart';

final deliveryChargeRemoteDataSourceProvider =
    Provider<DeliveryChargeRemoteDataSource>((ref) {
  return DeliveryChargeRemoteDataSource();
});

final deliveryChargeProvider = FutureProvider.autoDispose<double>((ref) {
  final dataSource = ref.watch(deliveryChargeRemoteDataSourceProvider);

  return dataSource.getDeliveryCharge();
});
