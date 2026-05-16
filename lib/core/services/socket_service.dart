import 'package:socket_io_client/socket_io_client.dart'
    as io;

class SocketService {
  late io.Socket socket;

  void connect() {
    socket = io.io(
      "https://your-api-url.com",
      io.OptionBuilder()
          .setTransports(['websocket'])
          .build(),
    );

    socket.connect();
  }
}