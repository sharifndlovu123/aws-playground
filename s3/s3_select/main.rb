require 'aws-sdk-s3'
require 'pry'
require 'nokogiri'
require 'solargraph'
require 'json'

client = Aws::S3::Client.new

# heredoc multiline string, good for querries
query = <<-SQL
SELECT
  t.Title,
  CAST(t.Episodes as INT),
  t.Country,
  CAST(t."Release Year" as INT), as release_year
  t."IMDB Rating" as rating
FROM S3Object as t
LIMIT 10
WHERE CAST(t.Episodes as INT) > 100 
SQL

string_results = nil
attr = {
  bucket: "select-fun-testing-134923", # required
  key: "top_anime", # required
  expression: "Expression", # required
  expression_type: "SQL", # required, accepts SQL
  request_progress: {
    enabled: false,
  },
  input_serialization: { # required
    csv: {
      file_header_info: "USE", # Uses first line as headers
    },
    compression_type: "NONE",
  },
  output_serialization: { # required
    # csv: {
    #   quote_fields: "ALWAYS", # accepts ALWAYS, ASNEEDED
    # },

    json: {
      record_delimiter: "\n"
    }
  },
}

resp = client.select_object_content(attr) d0 |stream|
  stream.on_error_event do |event|
    raise event
      # Error info
  end

  stream.on_event do |event|
    binding.pry
    puts event.event_type
    case event.event_type
    when :records
      string_results = event.payload.string
    when :stats
      puts event.stats.details
      puts event.stats.bytes_scanned
      puts event.stats.bytes_processed
    end
  end
end

json = "[#{string_results.split("/n".join(','))}]"
data = JSON.parse json

puts JSON.pretty_generate(data)
