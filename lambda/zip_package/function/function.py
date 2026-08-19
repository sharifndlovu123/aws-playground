import json

def handle(event, context):
    message = 'Hello {} {}!'.format(event['first_name'], event['last_name'])  
    
    x = {
        "Type" : "Zip package",
        "Version" : 1
    }
    
    y=json.dumps(x)
    print(y)
    return { 
        'message' : message
    }