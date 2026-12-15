import 'package:riverpod_annotation/riverpod_annotation.dart';
import 'package:shared_preferences/shared_preferences.dart';

import '../../../../src/constants/keys.dart';

part 'auth_service.g.dart';

@Riverpod(keepAlive: true)
Future<SharedPreferences> sharedPreferences(Ref ref) =>
    SharedPreferences.getInstance();

/// Saved session: `(token, userName, userId)`, or `null` when logged out.
@Riverpod(keepAlive: true)
class UserData extends _$UserData {
  @override
  (String, String, int)? build() {
    final sharedPrefs = ref.watch(sharedPreferencesProvider).requireValue;
    final token = sharedPrefs.getString(Keys.token);
    final userName = sharedPrefs.getString(Keys.userName);
    final userId = sharedPrefs.getInt(Keys.userId);
    if (token == null || userId == null) return null;
    return (token, userName ?? '', userId);
  }

  Future<void> setData(String token, String userName, int userId) async {
    final sharedPrefs = ref.read(sharedPreferencesProvider).requireValue;
    await sharedPrefs.setString(Keys.token, token);
    await sharedPrefs.setString(Keys.userName, userName);
    await sharedPrefs.setInt(Keys.userId, userId);
    if (!ref.mounted) return;
    state = (token, userName, userId);
  }

  /// Known behavior kept on purpose: `user_name` is not removed.
  Future<void> removeData() async {
    final sharedPrefs = ref.read(sharedPreferencesProvider).requireValue;
    await sharedPrefs.remove(Keys.token);
    await sharedPrefs.remove(Keys.userId);
    if (!ref.mounted) return;
    state = null;
  }
}

@riverpod
bool isAuthinticated(Ref ref) => ref.watch(userDataProvider) != null;
