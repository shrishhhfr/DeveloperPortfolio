# API Summary

## What is a REST API?
A REST API lets one program request or update information from another program over HTTP. It uses URLs to identify resources and standard HTTP methods and status codes to describe each request.

## HTTP status codes
The GitHub profile and JSONPlaceholder requests returned **200**, which means the requests succeeded. The request for a non-existent GitHub user returned **404**, which means the requested resource was not found.

## jq filter
Filter used:

`{name:.name, repos:.public_repos, followers:.followers, joined:.created_at}`

The braces create an output object. Each name before the colon is an output label, and the field after the dot reads that value from the GitHub JSON response.
