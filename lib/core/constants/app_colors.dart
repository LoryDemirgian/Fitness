import 'package:flutter/material.dart';

/// Define this class for all colors that can be used in the application
/// You can define [Color] in the following way:
///
/// static const Color colorName = Color(colorHex);
///
///
/// You can also define [MaterialColor] in the same class in the following way:
///
/// static const MaterialColor materialColor = MaterialColor(
///     colorHex,
///     <int, Color>{
///       50: Color(colorHex50),
///       100: Color(colorHex100),
///       200: Color(colorHex200),
///       300: Color(colorHex300),
///       400: Color(colorHex400),
///       500: Color(colorHex500),
///       600: Color(colorHex600),
///       700: Color(colorHex700),
///       800: Color(colorHex800),
///       900: Color(colorHex900),
///     },
///   );

class AppColors {
  // TODO: customize your Colors

  static const primary = Color(0XFF612567);
  static const borderLiquidCircularProgressIndicatorColor = Color(0XFFB6DEFF);
  static const accountsComponentColor = Color(0XFFF3F3F3);
  static const yellow = Colors.yellow;
  static const grey3 = Color(0xff7D848D);
  static const helloFontColor = Color(0xff90A5B4);
  static const serviceFontTypeColor = Color(0xff707B81);
  static const Color serviceTypeColor = Color(0xffE9EDEF);
  static const Color favoriteRedColor = Color(0xffF40101);
  static const Color blackWithOpacity15 = Color(0x21000000);
  static const phoneNumberInAccountsComponentColor = Color(0xFF37353A);
  static const activatedComponentColor = Color(0xFF4AC064);
  static const Color blackWithOpacity5 = Color(0x0D000000);
  static const Color tabBarColor = Color(0xffF4F4F4);
  static const Color blackWithOpacity25 = Color(0x40000000);

  static const blackGradientColor = Color(0x00939393);
  static const blueForConsumedBalance = Color(0xFFB6DEFF);
  static const blueForFontBalanceComponent = Color(0xFF108EF6);
  static const blueForBalanceComponent = Color(0xFFB6DEFF);
  static const whiteForConsumedBalanceColor = Color(0xFFD9D9D9);
  static const needleDaysColor = Color(0xFF06BD62);

  static const Color keyBoardButtonColor = Color(0x0D000000);
  static const Color fontGray = Color(0xff6E6E6E);
  static const Color subscriptionStatusComponentColor = Color(0xffF8F8F8);
  static const Color speedMetroFontBalanceColor = Color(0xFFB1B1B1);
  static const Color servicesItemFontColor = Color(0xFF454545);
  static const Color servicesItemDescriptionFontColor = Color(0x80454545);
  static const Color sawaServiceComponentColor = Color(0xFFF3F3F3);
  static const Color sawaServiceDividerColor = Color(0xFFFF7600);
  static const Color financialStatementFontColor = Color(0x80454545);
  static const Color fontLiteBlackColor = Color(0xFF444444);
  static const Color nextButtonColor = Color(0xFFD9D9D9);
  static const Color buttonDesActivateColor = Color(0xFFF3F3F3);
  static const Color financialStatementBillColor = Color(0xFFE45A5A);
  static const Color financialStatementRefundColor = Color(0xffFFAE32);
  static const Color financialStatementPaymentColor = Color(0xff06BD62);
  static const Color financialStatementCreditColor = Color(0xFF3191FF);
  static const Color attachColor = Color(0xFF979797);
  static const dropDownColor = Color(0xffE4E3E3);
  static const Color green = Color(0xFF4CAF50);
  static const Color darkGrey = Color(0xFFB1B1B1);

  static const Color greyAccent = Color(0xFFF5F5F5);
  static const Color grey = Color(0xFFC7C7C7);
  static const Color black = Color(0xff000000);
  static const Color blue = Color(0xFF0978F2);
  static const Color red = Color(0xFFFF5757);
  static const Color white = Color(0xFFFFFFFF);
  static const Color transparent = Colors.transparent;
  static const Color blackAccent = Color(0xFF333333);
  static const Color darkGray = Color(0xFFDDDDDD);
  static const Color darkGray1 = Color(0xFF626262);
  static const Color blackLite = Color(0xFF777777);
  static const Color hintColor = Color(0x80454545);
  static const Color navigationIconBarColor = Color(0xFFACACAC);
  static const Color closeColor = Color(0Xff29282f);
  static const Color underLineOtpColor = Color(0Xffbfbfbf);
  static const Color loginFontColor = Color(0Xff454545);
  static const Color subscribeNow = Color(0XffFF7600);
  static const Color changeSpeedDescription = Color(0x7F454545);
  static const Color subscriptionManagementColor = Color(0xFFF3F3F3);
  static const Color textGradientColor1 = Color(0xff6997C6);
  static const Color textGradientColor2 = Color(0xff300B23);
  static const Color aboutUsAndBioComponentColor = Color(0xffF0F0F0);
  static const Color grayWhite = Color(0xffB4BCC9);
  static const Color primaryOpacity = Color(0xff612567);
  static const Color verifyShadowColor = Color.fromRGBO(148, 148, 148, 0.1);

  static const Color gradientColor1 = Color.fromRGBO(0, 0, 0, 0.2);
  static const Color gradientColor2 = Color.fromRGBO(177, 183, 205, 0.27);
  static const Color gradientColor3 = Color.fromRGBO(123, 135, 178, 0.35);
  static const Color gradientColor4 = Color.fromRGBO(114, 102, 153, 0.4);
  static const Color gradientColor5 = Color.fromRGBO(106, 70, 128, 0.64);
  static const Color gradientColor6 = Color.fromRGBO(97, 37, 103, 0.79);
  static const Color textFormFiledBorder = Color.fromRGBO(0, 0, 0, 0.47);

  static const Color textGrey = Color(0xFFA89E9E);

  static MaterialColor _createMaterialColor(Color color) {
    Map<int, Color> swatch = {
      37: color.withOpacity(0.37),
      35: color.withOpacity(0.35),
      50: color.withOpacity(0.05),
      100: color.withOpacity(0.1),
      200: color.withOpacity(0.2),
      300: color.withOpacity(0.3),
      400: color.withOpacity(0.4),
      500: color.withOpacity(0.5),
      600: color.withOpacity(0.6),
      700: color.withOpacity(0.7),
      800: color.withOpacity(0.8),
      900: color.withOpacity(0.9),
    };
    return MaterialColor(color.value, swatch);
  }

  static final MaterialColor aboutUsAndBioComponent = _createMaterialColor(
    aboutUsAndBioComponentColor,
  );
  static final MaterialColor lightMaterialColor = _createMaterialColor(black);
  static final MaterialColor darkMaterialColor = _createMaterialColor(white);
  static final MaterialColor primaryOpacityColor= _createMaterialColor(
    primaryOpacity,
  );
  static final MaterialColor grayWhiteMaterialColor = _createMaterialColor(
    grayWhite,
  );
}
