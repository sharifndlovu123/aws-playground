# app.py
from flask import Flask, jsonify, request

app = Flask(__name__)

@app.route('/')
def home():
    return "Hello, Flask!"

@app.route('/api/hello/<string:name>', methods=['GET'])
def hello_name(name):
    if name.lower() == 'sharif':
        return jsonify(msg='Hello Sharif! Welcome back!')
    else:
        return jsonify(msg=f'Hello {name}, we are no longer strangers.')
    
@app.route('/api/hello2', methods=['GET'])
def hello_name_advanced():
    model = {'errors' : None}
    name = request.args.get('name')
   
    if not name:
        model['errors'] = 'No name provided'
        return jsonify(model), 400
    else:
        
        if name.lower() == 'sharif':
            response = jsonify(msg=f'Hello Sharif! Welcome back!')
            
        else:
            response = jsonify(msg=f'Hello {name}, we are no longer strangers.')
        
        model['data'] = {"msg": f"Hello {name}"}
        return response, 200

if __name__ == '__main__':
    app.run(host='0.0.0.0', port=5000, debug=True)