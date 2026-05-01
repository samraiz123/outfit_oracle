import 'package:get/get.dart';
import '../../data/models/mock_data.dart';

class ContentController extends GetxController {
  // Observable lists initialized from MockData
  final brandList = <MockBrand>[].obs;
  final outfitList = <MockOutfit>[].obs;
  final totalUsers = 1240.obs; // Mocked live users count

  @override
  void onInit() {
    super.onInit();
    // Load initial data
    brandList.assignAll(MockData.brands);
    outfitList.assignAll(MockData.outfits);
    _fetchUserCount();
  }

  void _fetchUserCount() {
    // In a real app, this would be:
    // final count = await supabase.from('users').count();
    // totalUsers.value = count;
  }

  void updateBrand(int index, MockBrand newBrand) {
    brandList[index] = newBrand;
  }

  void addBrand(MockBrand brand) {
    brandList.add(brand);
  }

  void removeBrand(int index) {
    brandList.removeAt(index);
  }

  void updateOutfit(int index, MockOutfit newOutfit) {
    outfitList[index] = newOutfit;
  }
}
