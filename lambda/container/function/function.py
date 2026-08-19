import json
from faker import Faker

def handle(event, context):
    """
    Generates a personalized greeting message and returns it as a JSON response.

    Args:
        event (dict): AWS Lambda event object (usually empty).
        context (LambdaContext): AWS Lambda context object.

    Returns:
        dict: JSON response containing the personalized message.
    """

    fake = Faker()
    message = f"Hello {fake.name()}!"  # Modern f-string formatting

    # Information message about the returned data format
    print(f"Returning a JSON response with the following message:\n{message}")

    return {
        'message': message
    }