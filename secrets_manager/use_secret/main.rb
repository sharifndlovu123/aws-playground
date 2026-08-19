require 'aws-sdk-secretsmanager'
require 'json'

def get_secret
  client = Aws::SecretsManager::Client.new(region: 'us-east-1')
  begin
    get_secret_value_response = client.get_secret_value(secret_id: 'my-postgres-secret')
  rescue StandardError => e
    raise e
  end
  secret = JSON.parse(get_secret_value_response.secret_string)
  return secret
end

# Usage
db_credentials = get_secret
puts "Username: #{db_credentials['username']}"
puts "Password: #{db_credentials['password']}"
