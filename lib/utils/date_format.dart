const List<String> _months = [
  'Jan', 'Feb', 'Mar', 'Apr', 'May', 'Jun',
  'Jul', 'Aug', 'Sep', 'Oct', 'Nov', 'Dec',
];

/// Formats a deadline like "Dec 9, 2026" without needing the intl package.
String formatDeadline(DateTime date) =>
    '${_months[date.month - 1]} ${date.day}, ${date.year}';
