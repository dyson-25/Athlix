import '../models/user_model.dart';

const currentUser = UserModel(
  id: 'user_0',
  username: 'dysond',
  displayName: 'Dyson D',
  bio: 'Hybrid athlete building strength, speed, and consistency.',
  avatarUrl: 'https://i.pravatar.cc/300?img=12',
);

const coachMila = UserModel(
  id: 'user_1',
  username: 'coachmila',
  displayName: 'Mila Carter',
  bio: 'Performance coach sharing smarter training blocks.',
  avatarUrl: 'https://i.pravatar.cc/300?img=32',
);

const kaiRunner = UserModel(
  id: 'user_2',
  username: 'runwithkai',
  displayName: 'Kai Mercer',
  bio: 'Road miles, hill sprints, and a little caffeine.',
  avatarUrl: 'https://i.pravatar.cc/300?img=15',
);

const novaLifts = UserModel(
  id: 'user_3',
  username: 'novalifts',
  displayName: 'Nova Reed',
  bio: 'Strength sessions, glute work, and gym confidence.',
  avatarUrl: 'https://i.pravatar.cc/300?img=47',
);

const marcoIron = UserModel(
  id: 'user_4',
  username: 'marcoiron',
  displayName: 'Marco Alvarez',
  bio: 'Powerbuilding clips and clean execution only.',
  avatarUrl: 'https://i.pravatar.cc/300?img=59',
);

const sanaFlow = UserModel(
  id: 'user_5',
  username: 'sanaflow',
  displayName: 'Sana Patel',
  bio: 'Mobility, recovery, and movement that lasts.',
  avatarUrl: 'https://i.pravatar.cc/300?img=24',
);

final mockUsers = <UserModel>[
  currentUser,
  coachMila,
  kaiRunner,
  novaLifts,
  marcoIron,
  sanaFlow,
];
