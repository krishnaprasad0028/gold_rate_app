class NotificationTexts {
  // 📉 Price drop
  static const String dropTitle = "Gold Price Down 📉 | സ്വർണ്ണ വില കുറഞ്ഞു";

  static String dropBody(double amount) =>
      "Gold down ₹${amount.toStringAsFixed(0)} today\n"
      "ഇന്ന് സ്വർണ്ണം ₹${amount.toStringAsFixed(0)} കുറഞ്ഞു";

  // 📈 Price up
  static const String riseTitle = "Gold Price Up 📈 | സ്വർണ്ണ വില കൂടി";

  static String riseBody(double amount) =>
      "Gold up ₹${amount.toStringAsFixed(0)} today\n"
      "ഇന്ന് സ്വർണ്ണം ₹${amount.toStringAsFixed(0)} കൂടി";

  // 🎯 Target hit
  static const String targetTitle = "Target Reached 🎯 | ലക്ഷ്യം എത്തി";

  static String targetBody(double price) =>
      "Gold reached ₹${price.toStringAsFixed(0)}\n"
      "സ്വർണ്ണം ₹${price.toStringAsFixed(0)} ആയി";

  // ⏰ Daily reminder
  static const String dailyTitle =
      "Today’s Gold Rate 💛 | ഇന്നത്തെ സ്വർണ്ണ വില";

  static const String dailyBody = "Check today’s gold price now\n"
      "ഇന്നത്തെ സ്വർണ്ണ വില കാണൂ";
}
