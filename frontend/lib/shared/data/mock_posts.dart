import '../models/post_model.dart';
import 'mock_users.dart';

const mockPosts = <PostModel>[
  PostModel(
    id: 'post_1',
    user: coachMila,
    caption:
        'Strength block opener: tempo squats, split squats, and no skipped warm-up.',
    likeCount: 1482,
    commentCount: 3,
    videoUrl: 'https://athlix.app/mock/post_1.mp4',
  ),
  PostModel(
    id: 'post_2',
    user: kaiRunner,
    caption:
        'Sunrise hill repeats before work. Consistency beats motivation every time.',
    likeCount: 932,
    commentCount: 3,
    videoUrl: 'https://athlix.app/mock/post_2.mp4',
  ),
  PostModel(
    id: 'post_3',
    user: currentUser,
    caption:
        'Push session locked in. Controlled reps, clean form, and one more set.',
    likeCount: 604,
    commentCount: 3,
    isLiked: true,
    videoUrl: 'https://athlix.app/mock/post_3.mp4',
  ),
  PostModel(
    id: 'post_4',
    user: novaLifts,
    caption: 'Glute day circuit: hip thrusts, RDLs, cable kickbacks, repeat.',
    likeCount: 1288,
    commentCount: 3,
    videoUrl: 'https://athlix.app/mock/post_4.mp4',
  ),
  PostModel(
    id: 'post_5',
    user: sanaFlow,
    caption:
        'Ten-minute mobility reset after heavy training. Recovery is part of the plan.',
    likeCount: 517,
    commentCount: 3,
    videoUrl: 'https://athlix.app/mock/post_5.mp4',
  ),
  PostModel(
    id: 'post_6',
    user: marcoIron,
    caption:
        'Bench technique work today. Slower descent, stronger drive, better bar path.',
    likeCount: 1104,
    commentCount: 3,
    videoUrl: 'https://athlix.app/mock/post_6.mp4',
  ),
];
