require 'stomp'

login = ''
passcode = ''
host = 'stomp://'
port = 61614 

config = ({
  hosts: [
    login: login, passcode: passcode, host:host, port: port, ssl:false
  ]
})

sqs_client = Stomp::Client.new(config)
 
sqs_client.subscribe(dest) do |message|
  puts message
  sqs_client.acknowledge(message)
end
sqs_client.join