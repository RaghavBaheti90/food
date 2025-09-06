import 'package:flutter/foundation.dart';
import '../core/models.dart';

class ProfileState extends ChangeNotifier {
  final ScreenDef profileCfg;
  String fullName = 'Amy';
  String email = 'amy@example.com';
  String phone = '';
  String address = '';

  ProfileState(this.profileCfg);

  void update({String? name, String? em, String? ph, String? ad}) {
    if (name != null) fullName = name;
    if (em != null) email = em;
    if (ph != null) phone = ph;
    if (ad != null) address = ad;
    notifyListeners();
  }
}
