class KindredCause {
  const KindredCause(
    this.title,
    this.category,
    this.description,
    this.image,
    this.raised,
    this.goal,
    this.progress,
    this.location, {
    this.favorite = false,
    this.fullDescription = '',
    this.organizerName = 'Community Organizer',
    this.organizerLead = 'Locally led initiative',
    this.supportersCount = 0,
    this.familiesServed = 0,
    this.daysRemaining = 0,
    this.isFeatured = false,
    this.gallery = const [],
  });

  final String title;
  final String category;
  final String description;
  final String image;
  final String raised;
  final String goal;
  final int progress;
  final String location;
  final bool favorite;
  final String fullDescription;
  final String organizerName;
  final String organizerLead;
  final int supportersCount;
  final int familiesServed;
  final int daysRemaining;
  final bool isFeatured;
  final List<String> gallery;

  KindredCause copyWith({
    String? title,
    String? category,
    String? description,
    String? image,
    String? raised,
    String? goal,
    int? progress,
    String? location,
    bool? favorite,
    String? fullDescription,
    String? organizerName,
    String? organizerLead,
    int? supportersCount,
    int? familiesServed,
    int? daysRemaining,
    bool? isFeatured,
    List<String>? gallery,
  }) => KindredCause(
    title ?? this.title,
    category ?? this.category,
    description ?? this.description,
    image ?? this.image,
    raised ?? this.raised,
    goal ?? this.goal,
    progress ?? this.progress,
    location ?? this.location,
    favorite: favorite ?? this.favorite,
    fullDescription: fullDescription ?? this.fullDescription,
    organizerName: organizerName ?? this.organizerName,
    organizerLead: organizerLead ?? this.organizerLead,
    supportersCount: supportersCount ?? this.supportersCount,
    familiesServed: familiesServed ?? this.familiesServed,
    daysRemaining: daysRemaining ?? this.daysRemaining,
    isFeatured: isFeatured ?? this.isFeatured,
    gallery: gallery ?? this.gallery,
  );
}

const waterImg = 'https://picsum.photos/seed/kindred-water/1000/700';
const schoolImg = 'https://picsum.photos/seed/kindred-classroom/1000/700';
const forestImg = 'https://picsum.photos/seed/kindred-forest/1000/700';
const clinicImg = 'https://picsum.photos/seed/kindred-clinic/1000/700';
const harvestImg = 'https://picsum.photos/seed/kindred-harvest/1000/700';

const kindredCauses = <KindredCause>[
  KindredCause(
    'Clean Water for Turkana',
    'Clean Water',
    'Solar-powered boreholes bringing safe drinking water to 1,400 pastoralist families.',
    waterImg,
    '18,450',
    '25,000',
    74,
    'Turkana County, Kenya',
    favorite: true,
    fullDescription:
        'Prolonged dry seasons in northern Turkana force families to walk up to four hours daily for water. This initiative installs three solar-powered deep boreholes paired with elevated storage tanks and community-managed tap stands.\n\nLocal technicians are trained on pump maintenance before handover, ensuring reliable clean water for 1,400 households and two neighboring primary schools.',
    organizerName: 'WaterWorks Kenya',
    organizerLead: 'Led by Samuel Ekiru • 6 completed wells',
    supportersCount: 312,
    familiesServed: 1400,
    daysRemaining: 18,
    isFeatured: true,
    gallery: [waterImg, schoolImg, clinicImg],
  ),
  KindredCause(
    'Solar Classrooms Initiative',
    'Education',
    'Off-grid solar lighting and digital learning kits for 12 rural primary schools.',
    schoolImg,
    '12,400',
    '20,000',
    62,
    'Oaxaca, Mexico',
    fullDescription:
        'Rural classrooms lose hours of study time without reliable electricity. This program equips 12 primary schools with solar micro-grids, LED lighting, and offline educational tablets.',
    organizerName: 'Luz Rural',
    organizerLead: 'Led by Elena Morales • 14 schools powered',
    supportersCount: 198,
    familiesServed: 640,
    daysRemaining: 24,
    isFeatured: true,
    gallery: [schoolImg],
  ),
  KindredCause(
    'Reforest Amazonia',
    'Climate',
    'Restoring 400 hectares of native rainforest corridors alongside indigenous land stewards.',
    forestImg,
    '44,000',
    '50,000',
    88,
    'Para, Brazil',
    favorite: true,
    fullDescription:
        'Partnering with local agroforestry cooperatives to plant native hardwood and fruit species that restore biodiversity and sustainable livelihoods.',
    organizerName: 'Canopy Commons',
    organizerLead: 'Led by Mateus Silva • 42,000 trees planted',
    supportersCount: 540,
    familiesServed: 820,
    daysRemaining: 9,
    gallery: [forestImg],
  ),
  KindredCause(
    'Mobile Maternal Clinics',
    'Healthcare',
    'Equipping rural midwives with portable ultrasound kits and safe delivery supplies.',
    clinicImg,
    '8,100',
    '18,000',
    45,
    'Cusco, Peru',
    fullDescription:
        'Delivering essential prenatal diagnostics and emergency transport vouchers to remote highland communities.',
    organizerName: 'Andes Health Collective',
    organizerLead: 'Led by Dr. Lucia Quispe',
    supportersCount: 114,
    familiesServed: 430,
    daysRemaining: 31,
    gallery: [clinicImg],
  ),
  KindredCause(
    'Urban Harvest Network',
    'Climate',
    'Transforming vacant city lots into neighborhood food forests and youth workshops.',
    harvestImg,
    '6,360',
    '12,000',
    53,
    'Detroit, USA',
    fullDescription:
        'Building raised organic beds, rainwater harvesting barrels, and weekend nutrition classes.',
    organizerName: 'GreenBlock Co-op',
    organizerLead: 'Led by Marcus Vance',
    supportersCount: 89,
    familiesServed: 310,
    daysRemaining: 20,
    gallery: [harvestImg],
  ),
];
