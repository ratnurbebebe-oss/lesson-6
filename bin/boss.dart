import 'game_character.dart';
import 'heroes.dart';
import 'rpg_game.dart';
import 'super_ability.dart';

class Boss extends GameCharacter {
  SuperAbility? defence;
  bool isStunned = false; 

  Boss(super.health, super.damage, super.name);

  void chooseDefence() {
    List<SuperAbility> variants = SuperAbility.values;
    int randomIndex = RpgGame.random.nextInt(variants.length);
    defence = variants[randomIndex];
  }

  void attack(List<Hero> heroes) {
    if (isStunned) {
      print('Boss is stunned and skips this round!');
      isStunned = false;
      return;
    }

    for (Hero hero in heroes) {
      if (!hero.isAlive()) continue;

      
      if (hero is Lucky) {
        if (RpgGame.random.nextInt(100) < 25) {
          print("Lucky ${hero.name} dodged the attack!");
          continue;
        }
      }

     
      Golem? golem;
      for (var h in heroes) {
        if (h is Golem && h.isAlive()) {
          golem = h;
          break;
        }
      }

      int finalDamage = damage;

      if (golem != null && hero != golem) {
        int damageToGolem = (damage / 5).floor();
        int damageToHero = damage - damageToGolem;
        golem.health -= damageToGolem;
        finalDamage = damageToHero;
      }

    
      if (hero is Berserk && defence != SuperAbility.blockRevert) {
        int blocked = (RpgGame.random.nextInt(2) + 1) * 5;
        hero.health -= (finalDamage - blocked);
        hero.blockedDamage = blocked;
      } else {
   
        hero.health -= finalDamage;
      }
    }
  }

  @override
  String toString() {
    return '${super.toString()} Defence: $defence';
  }
  
}