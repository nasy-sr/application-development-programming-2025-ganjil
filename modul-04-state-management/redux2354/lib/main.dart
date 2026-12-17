import 'package:flutter/material.dart';
import 'package:flutter_redux/flutter_redux.dart';
import 'package:redux/redux.dart';

import 'models/app_state.dart';
import 'reducers/module_reducer.dart';
import 'actions/module_actions.dart';

void main() {
  final store = Store<AppState>(
    appReducer,
    initialState: AppState.initial(),
  );

  runApp(MyApp(store: store));
}

class MyApp extends StatelessWidget {
  final Store<AppState> store;
  const MyApp({Key? key, required this.store}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return StoreProvider<AppState>(
      store: store,
      child: MaterialApp(
        title: 'Flutter Redux Demo',
        theme: ThemeData(
          primarySwatch: Colors.blue,
          visualDensity: VisualDensity.adaptivePlatformDensity,
        ),
        home: const ModulePage(),
      ),
    );
  }
}

class ModulePage extends StatelessWidget {
  const ModulePage({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return StoreConnector<AppState, _ViewModel>(
      converter: (store) => _ViewModel.fromStore(store),
      builder: (context, vm) {
        return Scaffold(
          appBar: AppBar(
            title: const Text('Memulai Pemrograman Dengan Dart'),
            actions: [
              IconButton(
                icon: const Icon(Icons.done),
                onPressed: () {
                  Navigator.push(
                    context,
                    MaterialPageRoute(
                      builder: (context) => const DoneModuleList(),
                    ),
                  );
                },
              ),
            ],
          ),
          body: ListView.builder(
            itemCount: vm.moduleList.length,
            itemBuilder: (context, index) {
              final module = vm.moduleList[index];
              final isDone = vm.doneModuleList.contains(module);

              return ListTile(
                title: Text(module),
                trailing: isDone
                    ? const Icon(Icons.done)
                    : ElevatedButton(
                        onPressed: () => vm.onComplete(module),
                        child: const Text('Done'),
                      ),
              );
            },
          ),
        );
      },
    );
  }
}

class _ViewModel {
  final List<String> moduleList;
  final List<String> doneModuleList;
  final Function(String) onComplete;

  _ViewModel({
    required this.moduleList,
    required this.doneModuleList,
    required this.onComplete,
  });

  factory _ViewModel.fromStore(Store<AppState> store) {
    return _ViewModel(
      moduleList: store.state.moduleList,
      doneModuleList: store.state.doneModuleList,
      onComplete: (module) => store.dispatch(CompleteModuleAction(module)),
    );
  }
}

class DoneModuleList extends StatelessWidget {
  const DoneModuleList({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return StoreConnector<AppState, List<String>>(
      converter: (store) => store.state.doneModuleList,
      builder: (context, doneModules) {
        return Scaffold(
          appBar: AppBar(title: const Text('Done Module List')),
          body: ListView.builder(
            itemCount: doneModules.length,
            itemBuilder: (context, index) {
              return ListTile(
                title: Text(doneModules[index]),
              );
            },
          ),
        );
      },
    );
  }
}
