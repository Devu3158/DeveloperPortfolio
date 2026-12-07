# API Summary

## 1. What is a REST API?

A REST API allows different applications to communicate with each other over the internet using HTTP methods. It helps retrieve, send, update and delete data between a client and a server.

## 2. HTTP Status Codes

- 200 OK: The request was successful and the server returned the requested data.
- 404 Not Found: The requested resource could not be found on the server.

## 3. GitHub API and jq

The GitHub REST API was used to fetch public profile information.

The following jq filter was used:

`jq '{name:.name, repos:.public_repos, followers:.followers, joined:.created_at}'`

It extracts four fields:
- name: GitHub user's name
- repos: Number of public repositories
- followers: Number of followers
- joined: Account creation date

## 4. JSONPlaceholder API

The JSONPlaceholder API was used to download sample posts.

Command:

`curl https://jsonplaceholder.typicode.com/posts`

The `jq length` command was used to count the posts.

Total posts retrieved: 100.
