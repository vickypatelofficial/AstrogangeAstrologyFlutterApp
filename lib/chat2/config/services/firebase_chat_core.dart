import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:firebase_core/firebase_core.dart';
import 'package:flutter_chat_types/flutter_chat_types.dart' as types;
import 'package:sjdvs/chat2/config/services/firebase_caht_core_config.dart';
import 'package:sjdvs/chat2/config/services/util.dart';
import 'package:sjdvs/chat2/config/widgets/helpers.dart';
import 'package:sjdvs/chat2/auth/data/datasources/local/auth_local_data_source.dart';
import 'package:sjdvs/chat2/auth/domain/entities/user_entity.dart';
import 'package:sjdvs/chat2/features/home/domain/entities/astrologer_enitity.dart';

/// Provides access to Firebase chat data. Singleton, use
/// FirebaseChatCore.instance to aceess methods.
class FirebaseChatCore {
  FirebaseChatCore._privateConstructor() {
    initialize();
  }
  final userBox = UserEntityDataSource();
  UserEntity? userEntity;
  Future<void> initialize() async {
    await userBox.init();
    userEntity = userBox.getUserEntity();
    if (userEntity != null) {
      firebaseUser = await getFirestoreUser(userData: userEntity);
    }
  }

  /// Config to set custom names for rooms and users collections. Also
  /// see [FirebaseChatCoreConfig].
  FirebaseChatCoreConfig config = const FirebaseChatCoreConfig(
    null,
    'rooms',
    'users',
  );

  /// Current logged in user in Firebase. Does not update automatically.
  /// Use [FirebaseAuth.authStateChanges] to listen to the state changes.
  types.User? firebaseUser;

  /// Singleton instance.
  static final FirebaseChatCore instance =
      FirebaseChatCore._privateConstructor();

  /// Gets proper [FirebaseFirestore] instance.
  FirebaseFirestore getFirebaseFirestore() => config.firebaseAppName != null
      ? FirebaseFirestore.instanceFor(
          app: Firebase.app(config.firebaseAppName!),
        )
      : FirebaseFirestore.instance;

  /// Sets custom config to change default names for rooms
  /// and users collections. Also see [FirebaseChatCoreConfig].
  void setConfig(FirebaseChatCoreConfig firebaseChatCoreConfig) {
    config = firebaseChatCoreConfig;
  }

  /// Creates a chat group room with [users]. Creator is automatically
  /// added to the group. [name] is required and will be used as
  /// a group name. Add an optional [imageUrl] that will be a group avatar
  /// and [metadata] for any additional custom data.
  Future<types.Room> createGroupRoom({
    types.Role creatorRole = types.Role.admin,
    String? imageUrl,
    Map<String, dynamic>? metadata,
    required String name,
    required List<types.User> users,
  }) async {
    if (firebaseUser == null) return Future.error('User does not exist');

    final currentUser = await fetchUser(
      getFirebaseFirestore(),
      firebaseUser!.id,
      config.usersCollectionName,
      role: creatorRole.toShortString(),
    );

    final roomUsers = [types.User.fromJson(currentUser)] + users;

    final room = await getFirebaseFirestore()
        .collection(config.roomsCollectionName)
        .add({
      'createdAt': FieldValue.serverTimestamp(),
      'imageUrl': imageUrl,
      'metadata': metadata,
      'name': name,
      'type': types.RoomType.group.toShortString(),
      'updatedAt': FieldValue.serverTimestamp(),
      'userIds': roomUsers.map((u) => u.id).toList(),
      'userRoles': roomUsers.fold<Map<String, String?>>(
        {},
        (previousValue, user) => {
          ...previousValue,
          user.id: user.role?.toShortString(),
        },
      ),
    });

    return types.Room(
      id: room.id,
      imageUrl: imageUrl,
      metadata: metadata,
      name: name,
      type: types.RoomType.group,
      users: roomUsers,
    );
  }

  /// Creates a direct chat for 2 people. Add [metadata] for any additional
  /// custom data.
  Future<types.Room> createRoom(
    types.User otherUser, {
    required UserEntity? userEntity,
    Map<String, dynamic>? metadata,
  }) async {
    final fu = await getFirestoreUser(userData: userEntity);
    if (fu == null) return Future.error('User does not exist');
    // Sort two user ids array to always have the same array for both users,
    // this will make it easy to find the room if exist and make one read only.
    final userIds = [fu.id.toString().replaceAll("+", ""), otherUser.id]
      ..sort();

    final roomQuery = await getFirebaseFirestore()
        .collection(config.roomsCollectionName)
        .where('type', isEqualTo: types.RoomType.direct.toShortString())
        .where('userIds', isEqualTo: userIds)
        .limit(1)
        .get();
    // Check if room already exist.
    if (roomQuery.docs.isNotEmpty) {
      final room = (await processRoomsQuery(
        fu,
        getFirebaseFirestore(),
        roomQuery,
        config.usersCollectionName,
      ))
          .first;

      return room;
    }

    // To support old chats created without sorted array,
    // try to check the room by reversing user ids array.
    final oldRoomQuery = await getFirebaseFirestore()
        .collection(config.roomsCollectionName)
        .where('type', isEqualTo: types.RoomType.direct.toShortString())
        .where('userIds', isEqualTo: userIds.reversed.toList())
        .limit(1)
        .get();

    // Check if room already exist.
    if (oldRoomQuery.docs.isNotEmpty) {
      final room = (await processRoomsQuery(
        fu,
        getFirebaseFirestore(),
        oldRoomQuery,
        config.usersCollectionName,
      ))
          .first;

      return room;
    }

    final currentUser = await fetchUser(
      getFirebaseFirestore(),
      fu.id.toString().replaceAll("+", ""),
      config.usersCollectionName,
    );

    final users = [types.User.fromJson(currentUser), otherUser];

    // Create new room with sorted user ids array.
    final room = await getFirebaseFirestore()
        .collection(config.roomsCollectionName)
        .add({
      'createdAt': FieldValue.serverTimestamp(),
      'lastMessageAstrologer': null,
      'seenByUser': false,
      'seenByAstrologer': false,
      'imageUrl': null,
      'metadata': metadata,
      'name': null,
      'type': types.RoomType.direct.toShortString(),
      'updatedAt': FieldValue.serverTimestamp(),
      'userIds': userIds,
      'userRoles': null,
    });

    return types.Room(
      id: room.id,
      metadata: metadata,
      type: types.RoomType.direct,
      users: users,
    );
  }

  Future<void> updateSeenByUser(String roomId, bool newValue) async {
    final roomRef = FirebaseFirestore.instance.collection('rooms').doc(roomId);

    try {
      await roomRef.update({
        'seenByUser': newValue,
      });
    } catch (e) {}
  }

// Update the seenByAstrologer field for a specific room document
  Future<void> updateSeenByAstrologer(String roomId, bool newValue) async {
    final roomRef = FirebaseFirestore.instance.collection('rooms').doc(roomId);

    try {
      await roomRef.update({
        'seenByAstrologer': newValue,
      });
    } catch (e) {}
  }

  Future<void> updateUserTyping(String roomId, bool newValue) async {
    final roomRef = FirebaseFirestore.instance.collection('rooms').doc(roomId);

    try {
      await roomRef.update({
        'isUserTyping': newValue,
      });
    } catch (e) {}
  }

  Future<void> updateAstrologerTyping(String roomId, bool newValue) async {
    final roomRef = FirebaseFirestore.instance.collection('rooms').doc(roomId);

    try {
      await roomRef.update({
        'isAstrologerTyping': newValue,
      });
    } catch (e) {}
  }

  Future<bool?> getUserTyping(String roomId) async {
    final roomRef = FirebaseFirestore.instance.collection('rooms').doc(roomId);
    try {
      final snapshot = await roomRef.get();
      final seenByUser = snapshot.data()?['isUserTyping'];
      return seenByUser as bool?;
    } catch (e) {
      return null;
    }
  }

  Future<bool?> getAstrologerTyping(String roomId) async {
    final roomRef = FirebaseFirestore.instance.collection('rooms').doc(roomId);
    try {
      final snapshot = await roomRef.get();
      final seenByUser = snapshot.data()?['isAstrologerTyping'];
      return seenByUser as bool?;
    } catch (e) {
      return null;
    }
  }

// Retrieve the seenByUser field value for a specific room document
  Future<bool?> getSeenByUser(String roomId) async {
    final roomRef = FirebaseFirestore.instance.collection('rooms').doc(roomId);
    try {
      final snapshot = await roomRef.get();
      final seenByUser = snapshot.data()?['seenByUser'];
      return seenByUser as bool?;
    } catch (e) {
      return null;
    }
  }

// Retrieve the seenByAstrologer field value for a specific room document
  Future<bool?> getSeenByAstrologer(String roomId) async {
    final roomRef = FirebaseFirestore.instance.collection('rooms').doc(roomId);

    try {
      final snapshot = await roomRef.get();
      final seenByAstrologer = snapshot.data()?['seenByAstrologer'];
      return seenByAstrologer as bool?;
    } catch (e) {
      return null;
    }
  }

  /// Creates [types.User] in Firebase to store name and avatar used on
  /// rooms list
  Future<void> createUserInFirestore(types.User user) async {
    await getFirebaseFirestore()
        .collection(config.usersCollectionName)
        .doc(user.id)
        .set({
      'createdAt': FieldValue.serverTimestamp(),
      'firstName': user.firstName,
      'imageUrl': user.imageUrl,
      'lastName': user.lastName,
      'lastSeen': FieldValue.serverTimestamp(),
      'metadata': user.metadata,
      'role': user.role?.toShortString(),
      'updatedAt': FieldValue.serverTimestamp(),
    });
  }

  /// Removes message document.
  Future<void> deleteMessage(String roomId, String messageId) async {
    await getFirebaseFirestore()
        .collection('${config.roomsCollectionName}/$roomId/messages')
        .doc(messageId)
        .delete();
  }

  Future<String> getUserId(String docId) async {
    var querySnapshot =
        await getFirebaseFirestore().collection("users").doc(docId).get();

    String id = querySnapshot.exists ? querySnapshot.data()!["userId"] : "";

    return id;
  }

  Future<int?> getLastMessageAstrologerDiff(String roomId) async {
    var querySnapshot = await getFirebaseFirestore()
        .collection(config.roomsCollectionName)
        .doc(roomId)
        .get();

    Timestamp lastMessageAstrologer = querySnapshot.exists
        ? querySnapshot.data()!["lastMessageAstrologer"] ?? Timestamp(0, 0)
        : null;
    DateTime dateTime = DateTime.fromMicrosecondsSinceEpoch(
      lastMessageAstrologer.microsecondsSinceEpoch,
    );
    Duration difference = DateTime.now().difference(dateTime);
    int hourDifference = difference.inHours;
    return hourDifference;
  }

  /// Removes [types.User] from `users` collection in Firebase.
  Future<void> deleteUserFromFirestore(String userId) async {
    await getFirebaseFirestore()
        .collection(config.usersCollectionName)
        .doc(userId)
        .delete();
  }

  /// Returns a stream of messages from Firebase for a given room.
  Stream<List<types.Message>> messages(
    types.Room room, {
    List<Object?>? endAt,
    List<Object?>? endBefore,
    int? limit,
    List<Object?>? startAfter,
    List<Object?>? startAt,
  }) {
    var query = getFirebaseFirestore()
        .collection('${config.roomsCollectionName}/${room.id}/messages')
        .orderBy('createdAt', descending: true);

    if (endAt != null) {
      query = query.endAt(endAt);
    }

    if (endBefore != null) {
      query = query.endBefore(endBefore);
    }

    if (limit != null) {
      query = query.limit(limit);
    }

    if (startAfter != null) {
      query = query.startAfter(startAfter);
    }

    if (startAt != null) {
      query = query.startAt(startAt);
    }

    return query.snapshots().map(
          (snapshot) => snapshot.docs.fold<List<types.Message>>(
            [],
            (previousValue, doc) {
              final data = doc.data();
              final author = room.users.firstWhere(
                (u) => u.id == data['authorId'],
                orElse: () => types.User(id: data['authorId'] as String),
              );

              data['author'] = author.toJson();
              data['createdAt'] = data['createdAt']?.millisecondsSinceEpoch;
              data['id'] = doc.id;
              data['updatedAt'] = data['updatedAt']?.millisecondsSinceEpoch;

              return [...previousValue, types.Message.fromJson(data)];
            },
          ),
        );
  }

  /// Returns a stream of changes in a room from Firebase.
  Stream<types.Room> room(String roomId, UserEntity? userEntity) async* {
    final fu = await getFirestoreUser(userData: userEntity);

    if (fu == null) {
      yield* Stream.empty();
    } else {
      yield* getFirebaseFirestore()
          .collection(config.roomsCollectionName)
          .doc(roomId)
          .snapshots()
          .asyncMap(
            (doc) => processRoomDocument(
              doc,
              fu,
              getFirebaseFirestore(),
              config.usersCollectionName,
            ),
          );
    }
  }

  /// Returns a stream of rooms from Firebase. Only rooms where current
  /// logged in user exist are returned. [orderByUpdatedAt] is used in case
  /// you want to have last modified rooms on top, there are a couple
  /// of things you will need to do though:
  /// 1) Make sure `updatedAt` exists on all rooms
  /// 2) Write a Cloud Function which will update `updatedAt` of the room
  /// when the room changes or new messages come in
  /// 3) Create an Index (Firestore Database -> Indexes tab) where collection ID
  /// is `rooms`, field indexed are `userIds` (type Arrays) and `updatedAt`
  /// (type Descending), query scope is `Collection`
  Stream<List<types.Room>> rooms(
      {bool orderByUpdatedAt = false,
      UserEntity? userEntity,
      AstrologerEntity? astrologerEntity}) async* {
    final fu = await getFirestoreUser(
        userData: userEntity, astrologer: astrologerEntity);

    if (fu == null) yield* const Stream.empty();
    final collection = orderByUpdatedAt
        ? getFirebaseFirestore()
            .collection(config.roomsCollectionName)
            .where('userIds',
                arrayContains: fu.id.replaceAll("+", "").toString())
            .orderBy('updatedAt', descending: true)
        : getFirebaseFirestore().collection(config.roomsCollectionName).where(
            'userIds',
            arrayContains: fu.id.replaceAll("+", "").toString());

    yield* collection.snapshots().asyncMap(
          (query) => processRoomsQuery(
            fu,
            getFirebaseFirestore(),
            query,
            config.usersCollectionName,
          ),
        );
  }

  /// Sends a message to the Firestore. Accepts any partial message and a
  /// room ID. If arbitraty data is provided in the [partialMessage]
  /// does nothing.
  void sendMessage(dynamic partialMessage, String roomId,
      {String? authorId}) async {
    if (firebaseUser == null) return;

    types.Message? message;

    if (partialMessage is types.PartialCustom) {
      message = types.CustomMessage.fromPartial(
        author: types.User(id: firebaseUser!.id.toString().replaceAll("+", "")),
        id: '',
        partialCustom: partialMessage,
      );
    } else if (partialMessage is types.PartialFile) {
      message = types.FileMessage.fromPartial(
        author: types.User(id: firebaseUser!.id.toString().replaceAll("+", "")),
        id: '',
        partialFile: partialMessage,
      );
    } else if (partialMessage is types.PartialImage) {
      message = types.ImageMessage.fromPartial(
        author: types.User(id: firebaseUser!.id.toString().replaceAll("+", "")),
        id: '',
        partialImage: partialMessage,
      );
    } else if (partialMessage is types.PartialText) {
      message = types.TextMessage.fromPartial(
        author: types.User(
            id: authorId ?? firebaseUser!.id.toString().replaceAll("+", "")),
        id: '',
        partialText: partialMessage,
      );
    }
    if (message != null) {
      final messageMap = message.toJson();
      messageMap.removeWhere((key, value) => key == 'author' || key == 'id');
      messageMap['authorId'] =
          authorId ?? firebaseUser!.id.toString().replaceAll("+", "");
      final currentTime = DateTime.now();
      messageMap['createdAt'] = currentTime;
      messageMap['updatedAt'] = currentTime;
      await getFirebaseFirestore()
          .collection('${config.roomsCollectionName}/$roomId/messages')
          .add(messageMap);
      await getFirebaseFirestore()
          .collection(config.roomsCollectionName)
          .doc(roomId)
          .update({'updatedAt': FieldValue.serverTimestamp()});
    }
  }

  /// Updates a message in the Firestore. Accepts any message and a
  /// room ID. Message will probably be taken from the [messages] stream.
  void updateMessage(types.Message message, String roomId) async {
    if (firebaseUser == null) return;
    if (message.author.id != firebaseUser!.id) return;

    final messageMap = message.toJson();
    messageMap.removeWhere(
      (key, value) => key == 'author' || key == 'createdAt' || key == 'id',
    );
    messageMap['authorId'] = message.author.id;
    messageMap['updatedAt'] = FieldValue.serverTimestamp();

    await getFirebaseFirestore()
        .collection('${config.roomsCollectionName}/$roomId/messages')
        .doc(message.id)
        .update(messageMap);
  }

  /// Updates a room in the Firestore. Accepts any room.
  /// Room will probably be taken from the [rooms] stream.
  void updateRoom(types.Room room, {DateTime? lastMessageAstrologer}) async {
    if (firebaseUser == null) return;

    final roomMap = room.toJson();
    roomMap.removeWhere((key, value) =>
        key == 'createdAt' ||
        key == 'id' ||
        key == 'lastMessages' ||
        key == 'users');

    if (room.type == types.RoomType.direct) {
      roomMap['imageUrl'] = null;
      roomMap['name'] = null;
    }

    roomMap['lastMessages'] = room.lastMessages?.map((m) {
      final messageMap = m.toJson();

      messageMap.removeWhere((key, value) =>
          key == 'author' ||
          key == 'createdAt' ||
          key == 'id' ||
          key == 'updatedAt');

      messageMap['authorId'] = m.author.id;

      return messageMap;
    }).toList();
    roomMap['updatedAt'] = FieldValue.serverTimestamp();
    roomMap['updatedAt'] = FieldValue.serverTimestamp();
    if (lastMessageAstrologer != null) {
      roomMap['lastMessageAstrologer'] = lastMessageAstrologer;
    }
    await getFirebaseFirestore()
        .collection(config.roomsCollectionName)
        .doc(room.id)
        .update(roomMap);
  }

  /// Returns a stream of all users from Firebase.
  Stream<List<types.User>> users() {
    if (firebaseUser == null) return const Stream.empty();
    return getFirebaseFirestore()
        .collection(config.usersCollectionName)
        .snapshots()
        .map(
          (snapshot) => snapshot.docs.fold<List<types.User>>(
            [],
            (previousValue, doc) {
              if (firebaseUser!.id == doc.id) return previousValue;

              final data = doc.data();

              data['createdAt'] = data['createdAt']?.millisecondsSinceEpoch;
              data['id'] = doc.id;
              data['lastSeen'] = data['lastSeen']?.millisecondsSinceEpoch;
              data['updatedAt'] = data['updatedAt']?.millisecondsSinceEpoch;

              return [...previousValue, types.User.fromJson(data)];
            },
          ),
        );
  }
}
