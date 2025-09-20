# Exploring Vapor

## Resources

- https://github.com/vapor/toolbox 
- https://docs.vapor.codes
- https://github.com/vapor/vapor
- https://github.com/vapor-community

## Notes 

- built-in test framework
- first class citizen ORM
- first class citizen templating

## Bugs

- Default vapor template contains a security flaw
- docker-compose.yml file from the initialization template was broken

## Instructions

### With docker

Fill environment variables

```bash
cp .env.example .env
```

```bash
docker compose up
```

## Testing

Tests are in ./Tests/exploring_vaporTests/exploring_vaporTests.swift

To run tests:

```bash
docker compose -f docker-compose-test.yml up
```

### Manual testing

Get all ninja scrolls

```bash
curl --request GET \
  --url http://localhost:8080/scroll -v | jq
```

Create a ninja scroll

```bash
curl --request POST \
  --url http://localhost:8080/scroll \
  --header 'Content-Type: application/json' \
  --data '{
	"jutsu": "Rasengan",
	"rank": "JONIN",
	"usage": "All purpose physical attack, suited as 0HKO move"
}' \
  -v | jq
```
