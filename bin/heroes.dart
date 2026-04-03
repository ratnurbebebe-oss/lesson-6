import 'super_ability.dart';
import 'game_character.dart';
import 'boss.dart';
import 'rpg_game.dart';

abstract class Hero extends GameCharacter {
  SuperAbility ability;
  Hero(super.health, super.damage, super.name, this.ability);

  void attack(Boss boss) {
    boss.health -= damage;
  }

  void applySuperPower(Boss boss, List<Hero> heroes);
  
}

class Warrior extends Hero {
  Warrior(int health, int damage, String name)
    : super(health, damage, name, SuperAbility.criticalDamage);

  @override
  void applySuperPower(Boss boss, List<Hero> heroes) {
    int crit = damage * (RpgGame.random.nextInt(4) + 2); // 2,3,4,5
    boss.health -= crit;
    print('Warrior $name crited: $crit');
  }
}

class Magic extends Hero {
  Magic(int health, int damage, String name)
    : super(health, damage, name, SuperAbility.boosting);

  @override
  void applySuperPower(Boss boss, List<Hero> heroes) {
    // TODO: Here will be implementation of Boosting
  }
}

class Berserk extends Hero {
  int blockedDamage = 0;
  Berserk(int health, int damage, String name)
    : super(health, damage, name, SuperAbility.blockRevert);

  @override
  void applySuperPower(Boss boss, List<Hero> heroes) {
    boss.health -= blockedDamage;
    print('Berserk $name reverted: $blockedDamage');
  }
}

class Medic extends Hero {
  int healPoints;
  Medic(int health, int damage, String name, this.healPoints)
    : super(health, damage, name, SuperAbility.healing);

  @override
  void applySuperPower(Boss boss, List<Hero> heroes) {
    if (RpgGame.roundNumber <= 4) {
    for (Hero hero in heroes) {
      if (hero.isAlive() && hero != this) {
        hero.health += healPoints;
      }
    }
  }
}
}
class Golem extends Hero {
  Golem(int health, int damage, String name)
      : super(health, damage, name, SuperAbility.blockRevert);

  @override
  void applySuperPower(Boss boss, List<Hero> heroes) {
   
  }
}
class Lucky extends Hero {
  Lucky(int health, int damage, String name)
      : super(health, damage, name, SuperAbility.evasion);

  @override
  void applySuperPower(Boss boss, List<Hero> heroes) {
  }
}
class Witcher extends Hero {
  bool hasResurrected = false;

  Witcher(int health, int damage, String name)
      : super(health, damage, name, SuperAbility.resurrect);

  @override
  void applySuperPower(Boss boss, List<Hero> heroes) {
    if (hasResurrected) return; 
    if (!isAlive()) return;

   Hero? deadHero;
for (var hero in heroes) {
  if (!hero.isAlive() && hero != this) {
    deadHero = hero;
    break;
  }
}
    if (deadHero != null) {
      deadHero.health = this.health; 
      this.health = 0; 
      hasResurrected = true;
      print('Witcher $name sacrificed himself to resurrect ${deadHero.name}');
    }
  }
}


class Reaper extends Hero {
  Reaper(int health, int damage, String name)
      : super(health, damage, name, SuperAbility.none); // можно использовать none, если нет отдельной суперспособности

  @override
  void applySuperPower(Boss boss, List<Hero> heroes) {
    if (!isAlive()) return;

    double healthPercent = health / 1000; // если хочешь, можно хранить maxHealth в Hero

    int multiplier = 1;
    if (healthPercent < 0.15) {
      multiplier = 3;
    } else if (healthPercent < 0.3) {
      multiplier = 2;
    }

    int damageToBoss = damage * multiplier;
    boss.health -= damageToBoss;
    print('Reaper $name hits $damageToBoss damage (x$multiplier multiplier)!');
  }
}