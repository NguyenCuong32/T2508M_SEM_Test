import '../models/place.dart';

// Interface: Áp dụng ISP & DIP
abstract class IPlaceRepository {
  Future<List<Place>> getAllPlaces(); // Task 2: Create api getAllPlace
}

// Mock Implementation để test UI dễ dàng (Không cần Backend Spring Boot thật)
class MockPlaceRepository implements IPlaceRepository {
  @override
  Future<List<Place>> getAllPlaces() async {
    // Giả lập delay mạng
    await Future.delayed(const Duration(seconds: 1));
    return [
      Place(
        id: '1',
        name: 'Hoi An',
        imageUrl: 'https://images.unsplash.com/photo-1559592413-7cec4d0cae2b?w=500',
        rating: 4.0,
      ),
      Place(
        id: '2',
        name: 'Sai Gon',
        imageUrl: 'https://images.unsplash.com/photo-1583417319070-4a69db38a482?w=500',
        rating: 4.5,
      ),
      Place(
        id: '3',
        name: 'Da Nang',
        imageUrl: 'https://images.unsplash.com/photo-1559592413-7cec4d0cae2b?w=500',
        rating: 4.8,
      ),
      Place(
        id: '4',
        name: 'Ha Long',
        imageUrl: 'https://images.unsplash.com/photo-1583417319070-4a69db38a482?w=500',
        rating: 4.9,
      ),
    ];
  }
}

// Lớp gọi API Spring Boot thực tế (để chờ tích hợp sau)
class ApiPlaceRepository implements IPlaceRepository {
  @override
  Future<List<Place>> getAllPlaces() async {
    // Thực hiện http.get('http://localhost:8080/api/places') tại đây
    throw UnimplementedError("Chờ Backend Spring Boot hoàn thiện");
  }
}