import '../models/comment_model.dart';
import 'mock_users.dart';

final mockCommentsByPostId = <String, List<CommentModel>>{
  'post_1': <CommentModel>[
    CommentModel(
      id: 'comment_1',
      user: currentUser,
      content: 'That squat tempo looked ridiculously controlled.',
      createdAt: DateTime.utc(2026, 6, 21, 0, 40),
    ),
    CommentModel(
      id: 'comment_2',
      user: novaLifts,
      content: 'Saving this session for my next lower-body day.',
      createdAt: DateTime.utc(2026, 6, 21, 0, 48),
    ),
    CommentModel(
      id: 'comment_3',
      user: sanaFlow,
      content: 'Warm-up focus is the underrated part here.',
      createdAt: DateTime.utc(2026, 6, 21, 1, 10),
    ),
  ],
  'post_2': <CommentModel>[
    CommentModel(
      id: 'comment_4',
      user: coachMila,
      content: 'Early miles and hill work is a serious combo.',
      createdAt: DateTime.utc(2026, 6, 21, 0, 22),
    ),
    CommentModel(
      id: 'comment_5',
      user: marcoIron,
      content: 'This is the kind of discipline I need more of.',
      createdAt: DateTime.utc(2026, 6, 21, 0, 37),
    ),
    CommentModel(
      id: 'comment_6',
      user: currentUser,
      content: 'That final sprint looked brutal in the best way.',
      createdAt: DateTime.utc(2026, 6, 21, 0, 58),
    ),
  ],
  'post_3': <CommentModel>[
    CommentModel(
      id: 'comment_7',
      user: kaiRunner,
      content: 'Those presses moved smoothly. Strong session.',
      createdAt: DateTime.utc(2026, 6, 21, 1, 32),
    ),
    CommentModel(
      id: 'comment_8',
      user: coachMila,
      content: 'You kept the reps honest all the way through.',
      createdAt: DateTime.utc(2026, 6, 21, 1, 44),
    ),
    CommentModel(
      id: 'comment_9',
      user: sanaFlow,
      content: 'Clean setup and pacing. Nicely done.',
      createdAt: DateTime.utc(2026, 6, 21, 2, 0),
    ),
  ],
  'post_4': <CommentModel>[
    CommentModel(
      id: 'comment_10',
      user: currentUser,
      content: 'That whole circuit looked efficient and tough.',
      createdAt: DateTime.utc(2026, 6, 20, 13, 42),
    ),
    CommentModel(
      id: 'comment_11',
      user: coachMila,
      content: 'The RDL form is exactly what people need to study.',
      createdAt: DateTime.utc(2026, 6, 20, 14, 6),
    ),
    CommentModel(
      id: 'comment_12',
      user: marcoIron,
      content: 'Volume like this adds up fast.',
      createdAt: DateTime.utc(2026, 6, 20, 14, 35),
    ),
  ],
  'post_5': <CommentModel>[
    CommentModel(
      id: 'comment_13',
      user: novaLifts,
      content: 'Need this after every leg day from now on.',
      createdAt: DateTime.utc(2026, 6, 20, 15, 34),
    ),
    CommentModel(
      id: 'comment_14',
      user: currentUser,
      content: 'Mobility clips like this make recovery easier to stick to.',
      createdAt: DateTime.utc(2026, 6, 20, 15, 48),
    ),
    CommentModel(
      id: 'comment_15',
      user: kaiRunner,
      content: 'Ankles and hips both needed this. Bookmarking it.',
      createdAt: DateTime.utc(2026, 6, 20, 16, 13),
    ),
  ],
  'post_6': <CommentModel>[
    CommentModel(
      id: 'comment_16',
      user: currentUser,
      content: 'That bar path cleanup is really noticeable.',
      createdAt: DateTime.utc(2026, 6, 20, 13, 25),
    ),
    CommentModel(
      id: 'comment_17',
      user: coachMila,
      content: 'Technique day done right.',
      createdAt: DateTime.utc(2026, 6, 20, 13, 39),
    ),
    CommentModel(
      id: 'comment_18',
      user: sanaFlow,
      content: 'Smooth reps and no wasted motion.',
      createdAt: DateTime.utc(2026, 6, 20, 14, 1),
    ),
  ],
};
