class Resep {
  final String id;
  final String kategori;
  final String imagePath;
  final String name;
  final String description;
  final List<String> ingredients;
  final List<String> bumbu;
  final List<String> pelengkap;
  final List<String> steps;

  Resep({
    required this.id,
    required this.kategori,
    required this.imagePath,
    required this.name,
    required this.description,
    required this.ingredients,
    required this.bumbu,
    required this.pelengkap,
    required this.steps,
  });
}
