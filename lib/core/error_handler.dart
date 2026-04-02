class ErrorHandler {
  static String getHumanMessage(Object error) {
    // Здесь можно добавить логику: если ошибка сети — один текст, если базы — другой
    return "Произошла ошибка: ${error.toString()}";
  }
}