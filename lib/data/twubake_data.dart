class TwubakeJob {
  final String id;
  final String titleFr;
  final String titleRn;
  final String employer;
  final String location;
  final String category;
  bool applied;

  TwubakeJob({
    required this.id,
    required this.titleFr,
    required this.titleRn,
    required this.employer,
    required this.location,
    required this.category,
    this.applied = false,
  });
}

class TwubakeTraining {
  final String id;
  final String titleFr;
  final String titleRn;
  final String center;
  final String duration;
  bool requested;

  TwubakeTraining({
    required this.id,
    required this.titleFr,
    required this.titleRn,
    required this.center,
    required this.duration,
    this.requested = false,
  });
}

class TwubakeProduct {
  final String id;
  final String nameFr;
  final String nameRn;
  final String seller;
  final String price;
  final String location;

  const TwubakeProduct({
    required this.id,
    required this.nameFr,
    required this.nameRn,
    required this.seller,
    required this.price,
    required this.location,
  });
}

class TwubakeRightGuide {
  final String id;
  final String icon;
  final String titleFr;
  final String titleRn;
  final List<String> pointsFr;
  final List<String> pointsRn;

  const TwubakeRightGuide({
    required this.id,
    required this.icon,
    required this.titleFr,
    required this.titleRn,
    required this.pointsFr,
    required this.pointsRn,
  });
}

final List<TwubakeJob> initialTwubakeJobs = [
  TwubakeJob(
    id: 'J1',
    titleFr: 'Aide-maçon sur chantier communautaire',
    titleRn: 'Umufasha w’umwubatsi ku nyubako',
    employer: 'Coopérative Bâtir Ensemble (Démo)',
    location: 'Gitega',
    category: 'Construction',
  ),
  TwubakeJob(
    id: 'J2',
    titleFr: 'Production & tri de légumes locaux',
    titleRn: 'Uburimyi n’ugutoranya imboga',
    employer: 'Ferme Solidaire (Démo)',
    location: 'Ngozi',
    category: 'Agriculture',
  ),
  TwubakeJob(
    id: 'J3',
    titleFr: 'Fabrication d’objets en poterie & artisanat',
    titleRn: 'Guhingura inkono n’ibikoresho vy’ubuhinga',
    employer: 'Atelier des Artisans (Démo)',
    location: 'Bujumbura Rural',
    category: 'Artisanat',
  ),
];

final List<TwubakeTraining> initialTwubakeTrainings = [
  TwubakeTraining(
    id: 'T1',
    titleFr: 'Agriculture moderne & maraîchage',
    titleRn: 'Uburimyi bwa kijambere',
    center: 'Centre Partenaire Rural (Démo)',
    duration: '6 semaines',
  ),
  TwubakeTraining(
    id: 'T2',
    titleFr: 'Menuiserie & fabrication de foyers améliorés',
    titleRn: 'Ububaji n’amashiga ya kijambere',
    center: 'École Technique Communautaire (Démo)',
    duration: '8 semaines',
  ),
  TwubakeTraining(
    id: 'T3',
    titleFr: 'Couture & gestion d’une petite activité',
    titleRn: 'Ukudoda n’ugutunganya ubudandaji buto',
    center: 'Maison des Métiers (Démo)',
    duration: '6 semaines',
  ),
];

final List<TwubakeProduct> initialTwubakeProducts = [
  const TwubakeProduct(
    id: 'P1',
    nameFr: 'Poterie traditionnelle décorative',
    nameRn: 'Inkono y’ubuhinga bwa kavukire',
    seller: 'Coopérative d’artisans (Démo)',
    price: '15 000 FBU',
    location: 'Gitega',
  ),
  const TwubakeProduct(
    id: 'P2',
    nameFr: 'Paniers tressés en vannerie locale',
    nameRn: 'Ibiseke vy’ubuhinga bwa hano iwacu',
    seller: 'Groupe des femmes créatrices (Démo)',
    price: '10 000 FBU',
    location: 'Kayanza',
  ),
  const TwubakeProduct(
    id: 'P3',
    nameFr: 'Foyers améliorés économes en charbon',
    nameRn: 'Amashiga ya kijambere aziganya amakara',
    seller: 'Atelier Éco-Énergie (Démo)',
    price: '12 000 FBU',
    location: 'Bujumbura',
  ),
];

const List<TwubakeRightGuide> twubakeRightsList = [
  TwubakeRightGuide(
    id: 'R1',
    icon: '⚖️',
    titleFr: 'Droit à la non-discrimination',
    titleRn: 'Uburenganzira bwo kutavangurwa',
    pointsFr: [
      'Toute personne a droit au respect et à l’égalité d’accès à l’emploi et aux services.',
      'Aucun frais ne doit être exigé pour obtenir un emploi ou une bourse annoncée.',
      'Les signalements de discrimination sont traités de façon confidentielle.',
    ],
    pointsRn: [
      'Umuntu wese arafise uburenganzira bwo kwubahwa no kuronka akazi ata vangura.',
      'Nta mafaranga ategerezwa gusabwa kugira umuntu aronke akazi canke bourse.',
      'Ivyamenyeshejwe vy’ivangura bitunganywa mu ibanga.',
    ],
  ),
  TwubakeRightGuide(
    id: 'R2',
    icon: '📄',
    titleFr: 'Documents administratifs & éducation',
    titleRn: 'Impapuro z’ubutunzi n’ishure',
    pointsFr: [
      'S’informer auprès de la commune pour les actes de naissance et la carte d’identité.',
      'Les enfants ont droit à l’inscription scolaire et à l’accompagnement éducatif.',
      'Demander l’appui d’un facilitateur ou d’une association locale si besoin.',
    ],
    pointsRn: [
      'Baza muri komine ivyerekeye icete c’amavuko n’ikarata karangamuntu.',
      'Abana bafise uburenganzira bwo kwandikwa mw’ishure no kwiga.',
      'Saba imfashanyo y’umuhuza canke ishirahamwe mu gihe bikenewe.',
    ],
  ),
  TwubakeRightGuide(
    id: 'R3',
    icon: '🏥',
    titleFr: 'Santé & accompagnement social',
    titleRn: 'Amagara n’ugufashanya',
    pointsFr: [
      'S’orienter vers le centre de santé le plus proche pour les soins maternels et infantiles.',
      'Ne jamais hésiter à solliciter les services sociaux communaux en cas de difficulté.',
    ],
    pointsRn: [
      'Genda kw’ivuriro riri hafi ku bw’amagara y’abavyeyi n’abana.',
      'Ntutinye kwitura abajejwe imibano muri komine mu gihe ufise ikibazo.',
    ],
  ),
];
