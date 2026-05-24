# Robot Framework API Automation Suite

## Features

- API automation
- schema validation
- dynamic payload generation
- retry handling
- logging
- tagging
- Docker support
- parallel execution ready

## Run Tests

robot tests/

## Run Smoke Tests

robot --include smoke tests/

## Parallel Execution

pabot tests/

## Docker

docker build -t robot-suite .
docker run robot-suite