import random
import string


def random_email():

    name = ''.join(
        random.choices(string.ascii_lowercase, k=7)
    )

    return f"{name}@test.com"


def random_string():

    return ''.join(
        random.choices(string.ascii_letters, k=10)
    )