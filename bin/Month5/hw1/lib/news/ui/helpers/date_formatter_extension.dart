extension DateFormatterExtension on String {
  String toFormattedNewsDate() {
    if (isEmpty) return '';
    final DateTime? date = DateTime.tryParse(this);
    if (date == null) return this;

    const List<String> months = [
      'января',
      'февраля',
      'марта',
      'апреля',
      'мая',
      'июня',
      'июля',
      'августа',
      'сентября',
      'октября',
      'ноября',
      'декабря',
    ];

    return '${date.day} ${months[date.month - 1]} ${date.year}';
  }
}
