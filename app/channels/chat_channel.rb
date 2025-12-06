class ChatChannel < ApplicationCable::Channel
  def subscribed
    @room = params[:room]

    # same as: socket.join(room)
    stream_for @room
    puts "User #{current_user.id} joined room: #{@room}"
  end

  def send_message(data)
    message = {
      sender_id: current_user.id,
      body: data["message"],
      time: Time.now.strftime("%H:%M")
    }

    # same as: chat.to(room).emit("new_message", message)
    ChatChannel.broadcast_to(@room, message)
  end

  def unsubscribed
    puts "User left room: #{@room}"
  end
end
