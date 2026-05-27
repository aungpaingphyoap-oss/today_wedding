import '../models/service_model.dart';

abstract final class MockData {
  static const List<ServiceModel> services = [
    // Makeup & Hair
    ServiceModel(
      id: 'mh-001',
      name: 'Bridal Glam Package',
      description:
          'Complete bridal makeup with airbrush foundation, false lashes, '
          'contouring, and a flawless finish that lasts all day. Includes '
          'pre-wedding consultation and touch-up kit.',
      price: 450,
      category: ServiceCategory.makeupAndHair,
      imageUrl: '',
      features: [
        'Airbrush foundation',
        'False lashes included',
        'Touch-up kit',
        'Pre-wedding consultation',
        '8-hour wear guarantee',
      ],
      isPopular: true,
    ),
    ServiceModel(
      id: 'mh-002',
      name: 'Bridal Hair Styling',
      description:
          'Elegant updo or flowing style tailored to your gown and face shape. '
          'Includes hair trial, day-of styling, and premium hair accessories.',
      price: 300,
      category: ServiceCategory.makeupAndHair,
      imageUrl: '',
      features: [
        'Hair trial included',
        'Premium accessories',
        'Style consultation',
        'Heat-resistant finishing',
      ],
    ),
    ServiceModel(
      id: 'mh-003',
      name: 'Bridesmaid Makeup',
      description:
          'Professional makeup for bridesmaids with a cohesive look that '
          'complements the bridal party theme. Per person pricing.',
      price: 120,
      category: ServiceCategory.makeupAndHair,
      imageUrl: '',
      features: [
        'Cohesive party look',
        'Long-lasting formula',
        'Individual consultation',
      ],
    ),
    ServiceModel(
      id: 'mh-004',
      name: 'Groom Grooming',
      description:
          'Professional grooming for the groom including skin prep, light '
          'makeup for photography, and hair styling.',
      price: 150,
      category: ServiceCategory.makeupAndHair,
      imageUrl: '',
      features: [
        'Skin preparation',
        'Photo-ready finish',
        'Hair styling',
        'Beard grooming',
      ],
    ),
    ServiceModel(
      id: 'mh-005',
      name: 'Full Bridal Beauty',
      description:
          'The ultimate package combining bridal makeup, hair styling, '
          'and a spa treatment for the perfect wedding-day glow.',
      price: 700,
      discountPrice: 650,
      category: ServiceCategory.makeupAndHair,
      imageUrl: '',
      features: [
        'Complete makeup & hair',
        'Pre-wedding facial',
        'Relaxation massage',
        'Premium products',
        'All-day touch-ups',
      ],
      isPopular: true,
    ),

    // Wedding Costumes
    ServiceModel(
      id: 'wc-001',
      name: 'Classic Bridal Gown',
      description:
          'Timeless A-line bridal gown in premium silk with hand-sewn '
          'beading and lace detailing. Includes two fittings and alterations.',
      price: 1200,
      category: ServiceCategory.weddingCostumes,
      imageUrl: '',
      features: [
        'Premium silk fabric',
        'Hand-sewn beading',
        'Two fittings included',
        'Alterations included',
        'Garment preservation bag',
      ],
      isPopular: true,
    ),
    ServiceModel(
      id: 'wc-002',
      name: 'Modern Minimalist Gown',
      description:
          'Sleek, contemporary bridal gown with clean lines and luxurious '
          'crepe fabric. Perfect for the modern bride.',
      price: 950,
      category: ServiceCategory.weddingCostumes,
      imageUrl: '',
      features: [
        'Luxurious crepe',
        'Minimalist design',
        'Custom sizing',
        'Two fittings',
      ],
    ),
    ServiceModel(
      id: 'wc-003',
      name: 'Groom\'s Tailored Suit',
      description:
          'Bespoke wedding suit crafted from Italian wool with a perfect fit. '
          'Includes shirt, tie, and pocket square.',
      price: 800,
      category: ServiceCategory.weddingCostumes,
      imageUrl: '',
      features: [
        'Italian wool fabric',
        'Bespoke tailoring',
        'Shirt & accessories',
        'Three fittings',
      ],
    ),
    ServiceModel(
      id: 'wc-004',
      name: 'Reception Dress',
      description:
          'Elegant party dress for the reception – lighter and easier to dance in '
          'while maintaining bridal elegance.',
      price: 600,
      category: ServiceCategory.weddingCostumes,
      imageUrl: '',
      features: [
        'Lightweight design',
        'Dance-friendly',
        'Premium fabric',
        'Custom fitting',
      ],
    ),
    ServiceModel(
      id: 'wc-005',
      name: 'Complete Couple Package',
      description:
          'Full costume package for both bride and groom. Includes bridal gown, '
          'groom\'s suit, reception outfits, and all accessories.',
      price: 2800,
      discountPrice: 2500,
      category: ServiceCategory.weddingCostumes,
      imageUrl: '',
      features: [
        'Bridal gown',
        'Groom\'s suit',
        'Reception outfits',
        'All accessories',
        'Unlimited fittings',
        'Preservation service',
      ],
      isPopular: true,
    ),

    // Photo & Video
    ServiceModel(
      id: 'pv-001',
      name: 'Wedding Photography',
      description:
          'Full-day professional photography covering preparation, ceremony, '
          'and reception. Delivered as 500+ edited high-resolution images.',
      price: 1500,
      category: ServiceCategory.photoAndVideo,
      imageUrl: '',
      features: [
        'Full-day coverage',
        '500+ edited photos',
        'Two photographers',
        'Online gallery',
        'Print-ready files',
      ],
      isPopular: true,
    ),
    ServiceModel(
      id: 'pv-002',
      name: 'Cinematic Wedding Film',
      description:
          'A beautifully crafted cinematic wedding film capturing the emotion '
          'and beauty of your day. Includes highlight reel and full ceremony edit.',
      price: 2000,
      category: ServiceCategory.photoAndVideo,
      imageUrl: '',
      features: [
        '4K cinematic film',
        'Highlight reel (3-5 min)',
        'Full ceremony edit',
        'Drone footage',
        'Licensed music',
      ],
    ),
    ServiceModel(
      id: 'pv-003',
      name: 'Pre-Wedding Shoot',
      description:
          'Romantic engagement or pre-wedding photo session at a location '
          'of your choice. Perfect for save-the-dates and wedding displays.',
      price: 500,
      category: ServiceCategory.photoAndVideo,
      imageUrl: '',
      features: [
        '2-hour session',
        '100+ edited photos',
        'Location of choice',
        'Outfit changes',
      ],
    ),
    ServiceModel(
      id: 'pv-004',
      name: 'Photo Booth',
      description:
          'Premium photo booth with props, instant prints, and digital copies '
          'for all guests. A fun addition to any reception.',
      price: 400,
      category: ServiceCategory.photoAndVideo,
      imageUrl: '',
      features: [
        'Premium booth setup',
        'Custom backdrop',
        'Props collection',
        'Instant prints',
        'Digital gallery',
      ],
    ),
    ServiceModel(
      id: 'pv-005',
      name: 'Ultimate Media Package',
      description:
          'The complete media package: full-day photography, cinematic film, '
          'pre-wedding shoot, drone coverage, and same-day edit highlight reel.',
      price: 4200,
      discountPrice: 3800,
      category: ServiceCategory.photoAndVideo,
      imageUrl: '',
      features: [
        'Full-day photo & video',
        'Pre-wedding shoot',
        'Drone coverage',
        'Same-day highlight',
        'Premium album',
        'Online gallery (1 year)',
      ],
      isPopular: true,
    ),
  ];
}
