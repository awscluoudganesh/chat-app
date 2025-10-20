import React, { useEffect, useState } from "react";
import client from "../../services/websocketService";

const ChatWindow = () => {
  const [messages, setMessages] = useState([]);
  const [input, setInput] = useState("");

  useEffect(() => {
    client.activate();
    client.subscribe("/topic/public", ({ body }) => {
      setMessages((prev) => [...prev, JSON.parse(body)]);
    });
    return () => client.deactivate();
  }, []);

  const sendMessage = () => {
    client.publish({ destination: "/app/chat.sendMessage",
                     body: JSON.stringify({ sender: "User", content: input, timestamp: new Date() }) });
    setInput("");
  };

  return (
    <div className="flex flex-col h-full">
      <div className="flex-1 overflow-auto p-4">
        {messages.map((msg, idx) => (
          <div key={idx} className="mb-2"><strong>{msg.sender}:</strong> {msg.content}</div>
        ))}
      </div>
      <div className="p-4 bg-gray-100 flex">
        <input
          className="flex-1 border rounded p-2"
          value={input}
          onChange={(e) => setInput(e.target.value)}
        />
        <button className="ml-2 px-4 py-2 bg-blue-500 text-white rounded" onClick={sendMessage}>
          Send
        </button>
      </div>
    </div>
  );
};

export default ChatWindow;
