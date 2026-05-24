from faker import Faker

fake = Faker()


def generate_post_payload():

    return {
        "title": fake.sentence(),
        "body": fake.text(),
        "userId": fake.random_int(min=1, max=10)
    }


def generate_invalid_payload():

    return {
        "title": 12345
    }