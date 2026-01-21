import 'package:get/get.dart';
import 'package:hive/hive.dart';
import '../models/analysis_result_model.dart';

class StorageService extends GetxService {
  late Box<Map> _box;

  Future<StorageService> init() async {
    _box = await Hive.openBox<Map>('analysis_history');
    return this;
  }

  Future<void> saveAnalysis(AnalysisResultModel result) async {
    await _box.put(result.id, result.toJson());
  }

  List<AnalysisResultModel> getHistory() {
    return _box.values.map((e) => AnalysisResultModel.fromJson(Map<String, dynamic>.from(e))).toList();
  }

  Future<void> deleteAnalysis(String id) async {
    await _box.delete(id);
  }

  Future<void> clearHistory() async {
    await _box.clear();
  }
}
