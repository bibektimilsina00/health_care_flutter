import 'dart:async';
import 'dart:convert';
import 'package:web_socket_channel/web_socket_channel.dart';
import 'package:web_socket_channel/status.dart' as status;
import 'package:health_care/app/routes/api_routes.dart';

class WebSocketService {
  WebSocketChannel? _channel;
  StreamController<Map<String, dynamic>>? _messageController;
  StreamController<Map<String, dynamic>>? _typingController;
  String? _currentConsultationId;
  String? _authToken;

  Stream<Map<String, dynamic>> get messageStream =>
      _messageController?.stream ?? const Stream.empty();
  Stream<Map<String, dynamic>>? get typingStream => _typingController?.stream;

  bool get isConnected => _channel != null;

  Future<void> connect({
    required String consultationId,
    required String token,
  }) async {
    try {
      await disconnect();

      _currentConsultationId = consultationId;
      _authToken = token;
      _messageController = StreamController<Map<String, dynamic>>.broadcast();
      _typingController = StreamController<Map<String, dynamic>>.broadcast();

      final wsUrl =
          'ws://localhost:8000${ApiRoutes.chatWebSocket(consultationId)}?token=$token';
      _channel = WebSocketChannel.connect(Uri.parse(wsUrl));

      _channel!.stream.listen(
        (message) {
          try {
            final data = jsonDecode(message);

            // Route messages to appropriate streams based on type
            if (data['type'] == 'typing') {
              _typingController?.add(data);
            } else {
              _messageController?.add(data);
            }
          } catch (e) {
            print('Error parsing WebSocket message: $e');
          }
        },
        onError: (error) {
          print('WebSocket error: $error');
          _handleConnectionError();
        },
        onDone: () {
          print('WebSocket connection closed');
          _handleConnectionClosed();
        },
      );
    } catch (e) {
      print('Failed to connect WebSocket: $e');
      throw Exception('Failed to connect to chat server');
    }
  }

  Future<void> sendMessage({
    required String message,
    String messageType = 'text',
  }) async {
    if (_channel == null) {
      throw Exception('WebSocket not connected');
    }

    try {
      final messageData = {
        'message': message,
        'message_type': messageType,
        'timestamp': DateTime.now().toIso8601String(),
      };

      _channel!.sink.add(jsonEncode(messageData));
    } catch (e) {
      print('Failed to send message: $e');
      throw Exception('Failed to send message');
    }
  }

  Future<void> disconnect() async {
    try {
      await _channel?.sink.close(status.goingAway);
      _channel = null;

      await _messageController?.close();
      _messageController = null;

      await _typingController?.close();
      _typingController = null;

      _currentConsultationId = null;
      _authToken = null;
    } catch (e) {
      print('Error disconnecting WebSocket: $e');
    }
  }

  Future<void> sendTypingIndicator(String chatId, bool isTyping) async {
    if (_channel == null) {
      print('WebSocket not connected - cannot send typing indicator');
      return;
    }

    try {
      final typingData = {
        'type': 'typing',
        'chat_id': chatId,
        'is_typing': isTyping,
        'timestamp': DateTime.now().toIso8601String(),
      };

      _channel!.sink.add(jsonEncode(typingData));
    } catch (e) {
      print('Failed to send typing indicator: $e');
    }
  }

  Future<void> reconnect() async {
    if (_currentConsultationId != null && _authToken != null) {
      await connect(
        consultationId: _currentConsultationId!,
        token: _authToken!,
      );
    }
  }

  void _handleConnectionError() {
    // Implement reconnection logic here
    Future.delayed(const Duration(seconds: 3), () {
      if (_currentConsultationId != null && _authToken != null) {
        reconnect();
      }
    });
  }

  void _handleConnectionClosed() {
    _channel = null;
  }

  void dispose() {
    disconnect();
  }
}
