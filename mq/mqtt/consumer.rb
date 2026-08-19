require 'mqtt'

host = 'connectionstring'
topic = 'test/topic'
message = 'Hello world MQTT'

begin
  MQTT::Client.connect(host) do |sqs_client|
    sqs_client.get(topic) do |topic,message|
      puts topic
      puts message
    end
  end

  puts "message sent" 
  puts message
rescue => e
  puts e.inspect
end