import { Client } from "@stomp/stompjs";
import SockJS from "sockjs-client";

const client = new Client({
  webSocketFactory: () => new SockJS("http://localhost:8080/ws-chat"),
  onConnect: () => console.log("WebSocket connected"),
  onStompError: (err) => console.error(err),
});
export default client;

