
# DOcumentation https://www.mongodb.com/docs/ruby-driver/current/tutorials/quick-start/

# db.collections # returns a list of collection objects
# db.collection_names # returns a list of collection names
# db.list_collections # returns a list of collection metadata hashes

require "pry"
require "ox"
require "mongo"

# client = Mongo::Client.new([ '127.0.0.1:27017' ], :database => 'test')

# client = Mongo::Client.new([ 'mongodb://127.0.0.1:27017/test' ], :database => 'test')


def insert(collection)
  doc = {
    name: 'Steve',
    hobbies: [ 'hiking', 'tennis', 'fly fishing' ],
    siblings: {
      brothers: 0,
      sisters: 1
    }
  }
  result = collection.insert_one(doc)
  puts result.n
end

def insert_many(collection)
  docs = [ 
    { _id: 1, name: 'Steve',
      hobbies: [ 'hiking', 'tennis', 'fly fishing' ],
      siblings: { brothers: 0, sisters: 1 }
    },
    { _id: 2, name: 'Sally',
      hobbies: ['skiing', 'stamp collecting' ],
      siblings: { brothers: 1, sisters: 0 } 
    } 
  ]

  result = collection.insert_many(docs)
  result.inserted_count
end

def query(collection)
  collection = client[:people]
  collection.find.each do |document|
    #=> Yields a BSON::Document.
  end
end


def update
  result = collection.update_one({ 'name' => 'Sally' }, { '$set' => { 'phone_number' => "555-555-5555" } })
  puts collection.find({ 'name' => 'Sally' }).first
end

client = Mongo::Client.new([ 'mongodb://sharifndlovu:ChangeMe123!@test-cluster-rdb-123456789012.us-east-1.docdb-elastic.amazonaws.com:27017' ], 
  :ssl => true, 
  :ssl_verify => false # You may want to set this to true with the proper certificate chain
)

collection = client[:people]
binding.pry

# if it fials try 
  # mongosh mongodb://sharifndlovu:ChangeMe123!@-ssl 


# Use this connection rather

# client = Mongo::Client.new(
#   ['test-cluster-rdb-123456789012.us-east-1.docdb-elastic.amazonaws.com:27017'],
#   user: 'docadmin',
#   password: 'password',
#   database: 'test',
#   retry_rewrites: false,
#   ssl: true;
#   )