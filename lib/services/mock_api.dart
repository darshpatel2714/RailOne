import '../models/models.dart';
import 'json_data_service.dart';

class MockApiService {
  final JSONDataService jsonService;
  const MockApiService({this.jsonService = const JSONDataService()});

  Future<List<TrainInfo>> getTrains() async {
    final list = await jsonService.loadList('assets/data/trains.json');
    return list.map((e) => TrainInfo.fromJson(e)).toList();
  }

  Future<PnrInfo?> getPnr(String pnr) async {
    final list = await jsonService.loadList('assets/data/pnr.json');
    for (final e in list) {
      if (e['pnr'] == pnr) return PnrInfo.fromJson(e);
    }
    return null;
  }

  Future<List<FoodVendor>> getFoodVendors() async {
    final list = await jsonService.loadList('assets/data/food.json');
    return list.map((e) => FoodVendor.fromJson(e)).toList();
  }

  Future<List<RefundInfo>> getRefunds() async {
    final list = await jsonService.loadList('assets/data/refunds.json');
    return list.map((e) => RefundInfo.fromJson(e)).toList();
  }

  Future<List<GrievanceInfo>> getGrievances() async {
    final list = await jsonService.loadList('assets/data/grievances.json');
    return list.map((e) => GrievanceInfo.fromJson(e)).toList();
  }
}