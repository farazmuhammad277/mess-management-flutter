class SuggestionBookEntity {
  final String id;
  final String menuId;
  final String rank;
  final String name;
  final String pakNo;
  final String unit;
  final String comment;
  final DateTime date;

  SuggestionBookEntity({
    required this.id, required this.rank, required this.name,
    required this.pakNo, required this.unit, required this.comment, required this.date,required this.menuId});
}