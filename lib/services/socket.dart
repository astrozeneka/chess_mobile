
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:socket_io_client/socket_io_client.dart' as IO;

enum SocketChannelType {
  // To implement
  nil,
  onlineGame
}

class SocketChannel {
  late String _name;
  late String _event;
  SocketChannel(SocketChannelType type, String id) {
    switch (type) {
      case SocketChannelType.onlineGame:
        _name = 'online-game.$id';
        _event = 'game-updated';
        break;
      case SocketChannelType.nil:
        _name = 'nil.$id';
        _event = 'nil-updated';
        break;
    }
    /*switch (type) {
      case SocketChannelType.conversation:
        _name = 'conversation.$id';
        _event = 'message-updated';
        break;
      case SocketChannelType.userConversations:
        _name = 'user.$id.conversations';
        _event = 'conversation-updated';
        break;
      case SocketChannelType.external:
        _name = 'user.$id.external';
        _event = 'external-updated';
        break;
    }*/
  }
  String get name => _name;
}

abstract class AbstractSocketService {
  Future<void> connect();
  Future<void> disconnect();
  void on(String event, Function(dynamic) handler);
  void emit(String event, [dynamic data]);
  void joinChannel(SocketChannel channel, void Function(dynamic) handler);
  void leaveChannel(SocketChannel channel);
  void offEvent(String event);
}

class SocketService implements AbstractSocketService {
  late String _url;
  late final IO.Socket _socket;
  bool _listenersRegistered = false;
  late List<SocketChannel> _channels; // Very experimental, need to take care
  
  SocketService(this._url, this._channels) {
    // Initialize socket
    _socket = IO.io(_url, <String, dynamic>{
      'transports': ['websocket'],
      'autoConnect': false,
    });
    _socket.onConnect((_) {
      print('Connected to Socket.IO server at $_url');
      // Join channels
      for (var channel in _channels) {
        _socket.emit('join', {'channel': channel.name});
        print('Joined channel: ${channel.name}');
      }
    });
    _socket.onDisconnect((_) {
      print('Disconnected from Socket.IO server at $_url');
    });
    // Connect
    _socket.connect();
  }

  @override
  Future<void> connect() async {
    if (_socket.connected) return;
    await _socket.connect();
  }

  @override
  Future<void> disconnect() async {
    if (!_socket.connected) return;
    _socket.disconnect();
  }

  @override
  void on(String event, Function(dynamic) handler) {
    _socket.on(event, handler);
  }

  @override
  void emit(String event, [dynamic data]) {
    _socket.emit(event, data);
  }

  @override
  void joinChannel(SocketChannel channel, void Function(dynamic) handler) {
    print("Joining channel: ${channel.name}, listening to event: ${channel._event}");
    _socket.emit('join', {'channel': channel.name});
    _socket.on(channel._event, handler);
  }

  @override
  void leaveChannel(SocketChannel channel) {
    _socket.emit('leave', {'channel': channel.name});
    print('Left channel: ${channel.name}');
  }

  @override
  void offEvent(String event) {
    _socket.off(event);
  }
}

final socketServiceProvider = Provider<SocketService>((ref) {
  return SocketService('https://sponge-light-manually.ngrok-free.app', []);
});
