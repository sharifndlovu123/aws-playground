
require 'opensearch-aws-sigv4'
require 'aws-sigv4'

signer = Aws::Sigv4::Signer.new(service: 'es',
                                region: 'us-west-2', # signing service region
                                access_key_id: 'key_id',
                                secret_access_key: 'secret')

                            
# create OpenSearch. add domain ipv4 url
client = OpenSearch::Aws::Sigv4Client.new({
    host: 'https://your.amz-managed-opensearch.domain',
    log: true
}, signer)

# create an index and document
index = 'prime'
client.indices.create(index: index)
client.index(index: index, id: '1', body: { name: 'Amazon Echo', 
                                            msrp: '5999', 
                                            year: 2011 })
binding.pry

# search for the document
client.search(body: { query: { match: { name: 'Echo' } } })
binding.pry

# delete the document
client.delete(index: index, id: '1')
binding.pry

# delete the index
client.indices.delete(index: index)
binding.pry