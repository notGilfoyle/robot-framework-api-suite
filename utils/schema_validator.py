import json
from jsonschema import validate


def validate_json_schema(response_json, schema_path):

    with open(schema_path) as file:

        schema = json.load(file)

    validate(
        instance=response_json,
        schema=schema
    )

    return True