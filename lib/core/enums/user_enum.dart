enum UserEnum { trainer, coach, nutritionist, physiotherapist }

extension UserRole on UserEnum {
  String get role {
    switch (this) {
      case UserEnum.trainer:
        return "Trainee";
      case UserEnum.coach:
        return "Coach";
      case UserEnum.nutritionist:
        return "Nutritionist";
      case UserEnum.physiotherapist:
        return "Physiotherapist";
    }
  }
}
