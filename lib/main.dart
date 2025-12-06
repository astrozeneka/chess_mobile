import 'package:chess_mobile/components/animation_tutorial.dart';
import 'package:chess_mobile/notifiers/game_server.dart';
import 'package:chess_mobile/pages/animation_page.dart';
import 'package:chess_mobile/pages/game.dart';
import 'package:chess_mobile/pages/puzzle_master_page.dart';
import 'package:chess_mobile/utils/game.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

void main() {
  runApp(
    ProviderScope(child: const MyApp())
  );
}

class MyApp extends ConsumerWidget {
  const MyApp({super.key});

  // This widget is the root of your application.
  @override
  Widget build(BuildContext context, WidgetRef ref) {
    return MaterialApp(
      title: 'Flutter Demo',
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.deepPurple),
      ),
      home: const MyHomePage(title: 'Flutter Demo Home Page'),
    );
  }
}

class MyHomePage extends ConsumerStatefulWidget {
  const MyHomePage({super.key, required this.title});

  // This widget is the home page of your application. It is stateful, meaning
  // that it has a State object (defined below) that contains fields that affect
  // how it looks.

  // This class is the configuration for the state. It holds the values (in this
  // case the title) provided by the parent (in this case the App widget) and
  // used by the build method of the State. Fields in a Widget subclass are
  // always marked "final".

  final String title;

  @override
  ConsumerState<MyHomePage> createState() => _MyHomePageState();
}

class _MyHomePageState extends ConsumerState<MyHomePage> {
  int _counter = 0;

  void _incrementCounter() {
    setState(() {
      // This call to setState tells the Flutter framework that something has
      // changed in this State, which causes it to rerun the build method below
      // so that the display can reflect the updated values. If we changed
      // _counter without calling setState(), then the build method would not be
      // called again, and so nothing would appear to happen.
      _counter++;
    });
  }

  @override
  Widget build(BuildContext context) {

    final isLoading = ref.watch(gameServerNotifierProvider.select((state) => state.isLoading));

    // 'read' instead of 'watch' to avoid rebuild loop
    var onlineGames = ref.watch(gameServerNotifierProvider.select((state) => state.onlineGames));
    if (onlineGames == null) {
      ref.read(gameServerNotifierProvider.notifier).loadOnlineGameList();
    }


    return Scaffold(
      appBar: AppBar(
        backgroundColor: Theme.of(context).colorScheme.inversePrimary,
        title: Text(widget.title),
      ),
      body: Column(
        children: [
          Padding(
            padding: const EdgeInsets.all(16.0),
            child: Row(
              children: [
                ElevatedButton(
                  onPressed: ()=>{
                    // Navigate to chessboard
                    Navigator.push(context,
                      MaterialPageRoute(
                        builder: (context) => Game(gameType: GameType(mode: GameMode.USER_VS_ONLINE_USER, gameId: null)),
                      ),
                    )
                  },
                  child: const Text('Play'),
                ),
                // new-debug/test-castle
                ElevatedButton(
                  onPressed: ()=>{
                    // Navigate to chessboard
                    Navigator.push(context,
                      MaterialPageRoute(
                        builder: (context) => Game(gameType: GameType(mode: GameMode.USER_VS_ONLINE_USER, gameId: null, debugSlug: 'test-castle')),
                      ),
                    )
                  },
                  child: const Text('[D] test-castle'),
                ),
                const SizedBox(width: 16),
                ElevatedButton(
                  onPressed: ()=>{
                    ref.read(gameServerNotifierProvider.notifier).loadOnlineGameList()
                  },
                  child: const Text('Refresh Online Games'),
                ),
              ],
            ),
          ),
          Padding(
            padding: const EdgeInsets.all(16.0),
            child: Row(
              children: [
                ElevatedButton(
                  onPressed: ()=>{
                    // Navigate to chessboard
                    Navigator.push(context,
                      MaterialPageRoute(
                        builder: (context) => AnimationPage(),
                      ),
                    )
                  },
                  child: const Text('AnimationTuto'),
                ),
                ElevatedButton(
                  onPressed: ()=>{
                    // Navigate to chessboard
                    Navigator.push(context,
                      MaterialPageRoute(
                        builder: (context) => const AnimationTutorial(),
                      ),
                    )
                  },
                  child: const Text('Boardv2'),
                ),
                // new-debug/test-enpassant
                ElevatedButton(
                  onPressed: ()=>{
                    // Navigate to chessboard
                    Navigator.push(context,
                      MaterialPageRoute(
                        builder: (context) => Game(gameType: GameType(mode: GameMode.USER_VS_ONLINE_USER, gameId: null, debugSlug: 'test-enpassant')),
                      ),
                    )
                  },
                  child: const Text('[D] test-enpassant'),
                ),
                // new-debug/test-promotion
                ElevatedButton(
                  onPressed: ()=>{
                    // Navigate to chessboard
                    Navigator.push(context,
                      MaterialPageRoute(
                        builder: (context) => Game(gameType: GameType(mode: GameMode.USER_VS_ONLINE_USER, gameId: null, debugSlug: 'test-promotion')),
                      ),
                    )
                  },
                  child: const Text('[D] test-promotion'),
                ),
              ]
            )
          ),
          Padding(
            padding: const EdgeInsets.all(16.0),
            child: Row(
              children: [
                // new-debug/test-threats
                ElevatedButton(
                  onPressed: ()=>{
                    // Navigate to chessboard
                    Navigator.push(context,
                      MaterialPageRoute(
                        builder: (context) => Game(gameType: GameType(mode: GameMode.USER_VS_ONLINE_USER, gameId: null, debugSlug: 'test-threats')),
                      ),
                    )
                  },
                  child: const Text('[D] test-threats'),
                ),
                // new-debug/test-checkmate
                ElevatedButton(
                  onPressed: ()=>{
                    // Navigate to chessboard
                    Navigator.push(context,
                      MaterialPageRoute(
                        builder: (context) => Game(gameType: GameType(mode: GameMode.USER_VS_ONLINE_USER, gameId: null, debugSlug: 'test-checkmate')),
                      ),
                    )
                  },
                  child: const Text('[D] test-checkmate'),
                ),
                // Go to puzzles
                ElevatedButton(
                  onPressed: ()=>{
                    // Navigate to chessboard
                    Navigator.push(context,
                      MaterialPageRoute(
                        builder: (context) => const PuzzleMasterPage(),
                      ),
                    )
                  },
                  child: const Text('Go to Puzzles'),
                ),
              ]
            )
          ),
          Expanded(
            child: isLoading
              ? const Center(child: CircularProgressIndicator())
              : onlineGames == null || onlineGames.isEmpty
                ? const Center(child: Text('No games available'))
                : ListView.builder(
                    itemCount: onlineGames.length,
                    itemBuilder: (context, index) => ListTile(
                      title: Text('Game ${onlineGames[index].id}'),
                      subtitle: Text('Created: ${onlineGames[index].createdAt}'),
                      onTap: () => {
                        // Navigate to chessboard with gameId
                        Navigator.push(context,
                          MaterialPageRoute(
                            builder: (context) => Game(gameType: GameType(mode: GameMode.USER_VS_ONLINE_USER, gameId: onlineGames[index].id)),
                          ),
                        )
                      }
                    ),
                  ),
          )
        ],
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: _incrementCounter,
        tooltip: 'Increment',
        child: const Icon(Icons.add),
      ), // This trailing comma makes auto-formatting nicer for build methods.
    );
  }
}
