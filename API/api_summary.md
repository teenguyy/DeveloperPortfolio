# API Summary

## What is a REST API?

A REST API is a way for two programs to talk over the web using normal HTTP requests. The server exposes data as resources at URLs (for example `/users/teenguyy`), and the client uses methods like GET, POST, PUT and DELETE to read or change them. The reply usually comes back as JSON, which any language can read.

## HTTP status codes observed

| Code | Meaning |
|------|---------|
| **200 OK** | The request worked and the server sent back the data I asked for. Both `api.github.com/users/teenguyy` and `jsonplaceholder.typicode.com/posts` returned 200. |
| **404 Not Found** | The server is reachable but nothing exists at that URL, for example a GitHub username that does not exist (`api.github.com/users/<a-name-that-does-not-exist>`). |

The status code can be checked with:

```bash
curl -s -o /dev/null -w "%{http_code}\n" https://api.github.com/users/teenguyy
```

## The jq filter I used

```bash
cat API/github_profile.json | jq '{name:.name, repos:.public_repos, followers:.followers, joined:.created_at}'
```

| Part | What it does |
|------|--------------|
| `cat API/github_profile.json \|` | Prints the saved JSON and pipes it into jq |
| `'...'` | Single quotes stop the shell from changing the filter |
| `{ ... }` | Builds a new JSON object containing only the fields listed |
| `name:.name` | Creates a key `name` with the value of the `name` field |
| `repos:.public_repos` | Renames `public_repos` to `repos` |
| `followers:.followers` | Copies the follower count |
| `joined:.created_at` | Renames `created_at` (account creation date) to `joined` |

I also used `jq length` on `sample_posts.json`. Because the file is a JSON array, `length` returns the number of posts (100).

## Files in this folder

| File | Contents |
|------|----------|
| `github_profile.json` | Full GitHub API reply for my profile (saved with curl) |
| `github_profile_fields.txt` | Output of the jq filter above |
| `sample_posts.json` | 100 sample posts from JSONPlaceholder |
| `fetch_api.py` | Extra: the same GitHub request written in Python |
