// In this class, we will define the paths to the svgs in assets.
// Do not forget to add the paths to the files that contain the svgs in "pubspec.yaml" in line 63.
//
// Adding a new path to the class will be done using the following method
// static const String svgName = '$_baseSvgsPath/svg_name.svg';
//
// Using [SvgsPaths] with flutter_svg library
// by set path to [SvgPicture] widget
//
// Ex: SvgPicture.asset(_path),

// TODO: add svgs assets paths here

class SvgsPaths {
  static const String _baseSvgsPath = 'assets/svgs';
  static const String svg = '$_baseSvgsPath/svg.svg';
  static const String loginIcon = '$_baseSvgsPath/loginIcon.svg';
  static const String login = '$_baseSvgsPath/login.svg';
  static const String userName = '$_baseSvgsPath/userName.svg';
  static const String lock = '$_baseSvgsPath/lock.svg';
  static const String mobile = '$_baseSvgsPath/mobile.svg';
  static const String categories  = '$_baseSvgsPath/categories.svg';
}
