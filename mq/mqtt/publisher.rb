require 'mqtt'


host = 'connectionstring'
topic = 'test/topic'
message = "Hello world MQTT"

begin
  MQTT::Client.connect(host) do |sqs_client|
    sqs_client.publish(topic,message)
  end

rescue => e
  puts e.inspect
end