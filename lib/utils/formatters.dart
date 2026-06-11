import 'package:intl/intl.dart';

/// Shared formatters used across the app.
final NumberFormat currency = NumberFormat.currency(symbol: '\$', decimalDigits: 2);
final DateFormat dateFmt = DateFormat('dd MMM yyyy, hh:mm a');
