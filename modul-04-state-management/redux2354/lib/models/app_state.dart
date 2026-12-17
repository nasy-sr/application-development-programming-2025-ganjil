class AppState {
  final List<String> moduleList;
  final List<String> doneModuleList;

  AppState({
    required this.moduleList,
    required this.doneModuleList,
  });

  // State awal (initial state)
  factory AppState.initial() {
    return AppState(
      moduleList: const [
        'Modul 1 - Pengenalan Dart',
        'Modul 2 - Program Dart Pertamamu',
        'Modul 3 - Dart Fundamental',
        'Modul 4 - Control Flow',
        'Modul 5 - Collections',
        'Modul 6 - Object Oriented Programming',
        'Modul 7 - Functional Styles',
        'Modul 8 - Dart Type System',
        'Modul 9 - Dart Futures',
        'Modul 10 - Effective Dart',
      ],
      doneModuleList: [],
    );
  }

  AppState copyWith({
    List<String>? moduleList,
    List<String>? doneModuleList,
  }) {
    return AppState(
      moduleList: moduleList ?? this.moduleList,
      doneModuleList: doneModuleList ?? this.doneModuleList,
    );
  }
}
