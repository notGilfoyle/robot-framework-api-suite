from tenacity import retry, stop_after_attempt, wait_fixed


@retry(
    stop=stop_after_attempt(3),
    wait=wait_fixed(2)
)
def flaky_validation(status_code):

    if status_code != 200:
        raise Exception("API failed")

    return True