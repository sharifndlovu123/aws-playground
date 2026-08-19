import json
from faker import Faker

def handle(event, context):

    fake = Faker()
    message = f"Hello {fake.name()}!"  # Modern f-string formatting

    # Information message about the returned data format
    print(f"Returning a JSON response with the following message:\n{message}")

    return {
        'message': message
    }