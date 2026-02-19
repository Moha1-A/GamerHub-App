import 'package:supabase_flutter/supabase_flutter.dart';
import 'package:gaming_app/models/game_model.dart';

class SupabaseService {
  
  final client = Supabase.instance.client; 
  
  signUp({required String email, required String password}) async {
    await client.auth.signUp(email: email, password: password);
  }
  
  login({required String email, required String password}) async {
    await client.auth.signInWithPassword(email: email, password: password);
  }
  
  Future<List<GameModel>> getGames() async {
    final data = await client.from("games").select();
    List<GameModel> gamesList = [];
    for (var element in data) {
      gamesList.add(GameModel.fromJson(element));
    }
    return gamesList;
  }
}
