import 'package:gestop/app/features/home/domain/params/user/update_player_id_param.dart';

extension UserPlayerIdMapper on UpdatePlayerIdParam {
  Map<String, dynamic> toMap() => {'player_id': playerId};
}