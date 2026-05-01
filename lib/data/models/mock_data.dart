// mock_data.dart
// Provides mock data to render the new UI designs exactly as shown in the screenshots.

class MockItem {
  final String title;
  final String category;
  final String style;
  final String imageUrl;
  final String websiteUrl;

  const MockItem({
    required this.title,
    required this.category,
    required this.style,
    required this.imageUrl,
    required this.websiteUrl,
  });
}

class MockOutfit {
  final String title;
  final String category;
  final double matchScore; // out of 5
  final MockItem top;
  final MockItem bottom;
  final MockItem shoes;
  final MockItem accessory;

  const MockOutfit({
    required this.title,
    required this.category,
    required this.matchScore,
    required this.top,
    required this.bottom,
    required this.shoes,
    required this.accessory,
  });
}

class MockBrand {
  final String name;
  final String subtitle;
  final String description;
  final String missingPiece;
  final String category;
  final String imageUrl;
  final String websiteUrl;

  const MockBrand({
    required this.name,
    required this.subtitle,
    required this.description,
    required this.missingPiece,
    required this.category,
    required this.imageUrl,
    required this.websiteUrl,
  });
}

class MockData {
  // Wardrobe Items
  static const List<MockItem> wardrobeItems = [
    MockItem(
      title: 'White Oxford Shirt',
      category: 'SHIRTS',
      style: 'FORMAL',
      imageUrl: 'https://images.unsplash.com/photo-1596755094514-f87e32f85e2c?w=500&auto=format&fit=crop&q=60',
      websiteUrl: 'https://unsplash.com/photos/1596755094514-f87e32f85e2c',
    ),
    MockItem(
      title: 'Sage Linen Blouse',
      category: 'SHIRTS',
      style: 'FORMAL',
      imageUrl: 'https://images.unsplash.com/photo-1564222256577-45e728f2c611?w=500&auto=format&fit=crop&q=60',
      websiteUrl: 'https://unsplash.com/photos/1564222256577-45e728f2c611',
    ),
    MockItem(
      title: 'Cream Knit Sweater',
      category: 'SWEATERS',
      style: 'CASUAL',
      imageUrl: 'https://images.unsplash.com/photo-1620799140408-edc6dcb6d633?w=500&auto=format&fit=crop&q=60',
      websiteUrl: 'https://unsplash.com/photos/1620799140408-edc6dcb6d633',
    ),
    MockItem(
      title: 'Blue Wrap Dress',
      category: 'DRESSES',
      style: 'CASUAL',
      imageUrl: 'https://images.unsplash.com/photo-1618932260643-eee4a2f652a6?w=500&auto=format&fit=crop&q=60',
      websiteUrl: 'https://unsplash.com/photos/1618932260643-eee4a2f652a6',
    ),
  ];

  // Outfits
  static const List<MockOutfit> outfits = [
    MockOutfit(
      title: 'Power Dressing',
      category: 'FORMAL',
      matchScore: 4.0,
      top: MockItem(
        title: 'White Oxford Shirt',
        category: 'TOP',
        style: '',
        imageUrl: 'https://images.unsplash.com/photo-1596755094514-f87e32f85e2c?w=500&auto=format&fit=crop&q=60',
        websiteUrl: 'https://unsplash.com/photos/1596755094514-f87e32f85e2c',
      ),
      bottom: MockItem(
        title: 'Tailored Wide Trousers',
        category: 'BOTTOM',
        style: '',
        imageUrl: 'https://images.unsplash.com/photo-1594633312681-425c7b97ccd1?w=500&auto=format&fit=crop&q=60',
        websiteUrl: 'https://unsplash.com/photos/1594633312681-425c7b97ccd1',
      ),
      shoes: MockItem(
        title: 'Tan Leather Loafers',
        category: 'SHOES',
        style: '',
        imageUrl: 'https://images.unsplash.com/photo-1549298916-b41d501d3772?w=500&auto=format&fit=crop&q=60',
        websiteUrl: 'https://unsplash.com/photos/1549298916-b41d501d3772',
      ),
      accessory: MockItem(
        title: 'Delicate Gold Necklace',
        category: 'ACCESSORY',
        style: '',
        imageUrl: 'https://images.unsplash.com/photo-1599643478524-fb66f7ca265b?w=500&auto=format&fit=crop&q=60',
        websiteUrl: 'https://unsplash.com/photos/1599643478524-fb66f7ca265b',
      ),
    ),
    MockOutfit(
      title: 'Weekend Edit',
      category: 'CASUAL',
      matchScore: 5.0,
      top: MockItem(
        title: 'Cream Knit Sweater',
        category: 'TOP',
        style: '',
        imageUrl: 'https://images.unsplash.com/photo-1620799140408-edc6dcb6d633?w=500&auto=format&fit=crop&q=60',
        websiteUrl: 'https://unsplash.com/photos/1620799140408-edc6dcb6d633',
      ),
      bottom: MockItem(
        title: 'Black Denim Jeans',
        category: 'BOTTOM',
        style: '',
        imageUrl: 'https://images.unsplash.com/photo-1541099649105-f69ad21f3246?w=500&auto=format&fit=crop&q=60',
        websiteUrl: 'https://unsplash.com/photos/1541099649105-f69ad21f3246',
      ),
      shoes: MockItem(
        title: 'White Sneakers',
        category: 'SHOES',
        style: '',
        imageUrl: 'https://images.unsplash.com/photo-1460353581641-37baddab0fa2?w=500&auto=format&fit=crop&q=60',
        websiteUrl: 'https://unsplash.com/photos/1460353581641-37baddab0fa2',
      ),
      accessory: MockItem(
        title: 'Leather Tote Bag',
        category: 'ACCESSORY',
        style: '',
        imageUrl: 'https://images.unsplash.com/photo-1590874103328-eac38a683ce7?w=500&auto=format&fit=crop&q=60',
        websiteUrl: 'https://unsplash.com/photos/1590874103328-eac38a683ce7',
      ),
    ),
  ];

  // Brands
  static const List<MockBrand> brands = [
    MockBrand(
      name: 'ZARA',
      subtitle: 'FORMAL SHIRTS',
      description: 'Tailored essentials for the modern wardrobe',
      missingPiece: 'SHIRTS',
      category: 'FORMAL',
      imageUrl: 'https://images.unsplash.com/photo-1581338834647-b0fb40704e21?w=800&auto=format&fit=crop&q=80',
      websiteUrl: 'https://www.zara.com',
    ),
    MockBrand(
      name: 'H&M',
      subtitle: 'CASUAL WEAR',
      description: 'Everyday styles for a relaxed look',
      missingPiece: 'TROUSERS',
      category: 'OFFICE',
      imageUrl: 'https://images.unsplash.com/photo-1441984904996-e0b6ba687e04?w=800&auto=format&fit=crop&q=80',
      websiteUrl: 'https://www2.hm.com',
    ),
    MockBrand(
      name: 'MANGO',
      subtitle: 'ELEVATED BASICS',
      description: 'Chic Mediterranean style for every occasion',
      missingPiece: 'BLAZERS',
      category: 'SMART CASUAL',
      imageUrl: 'https://images.unsplash.com/photo-1558769132-cb1fac0840c2?w=800&auto=format&fit=crop&q=80',
      websiteUrl: 'https://shop.mango.com',
    ),
    MockBrand(
      name: 'ASOS',
      subtitle: 'STREETWEAR',
      description: 'Fresh trends directly from the runway to the streets',
      missingPiece: 'SNEAKERS',
      category: 'STREET',
      imageUrl: 'https://images.unsplash.com/photo-1523381210434-271e8be1f52b?w=800&auto=format&fit=crop&q=80',
      websiteUrl: 'https://www.asos.com',
    ),
  ];
}
