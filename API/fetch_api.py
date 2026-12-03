"""
fetch_api.py - calls the GitHub REST API and saves the JSON response.

Usage:
    python3 fetch_api.py <github_username>

Uses only the Python standard library, so nothing needs installing.
"""

import json
import sys
import urllib.error
import urllib.request

API_URL = "https://api.github.com/users/{}"


def fetch_user(username):
    """Request the public profile of a GitHub user and return it as a dict."""
    request = urllib.request.Request(
        API_URL.format(username),
        headers={"Accept": "application/vnd.github+json", "User-Agent": "DeveloperPortfolio"},
    )
    with urllib.request.urlopen(request, timeout=10) as response:
        print(f"Status code: {response.status}")
        return json.loads(response.read().decode("utf-8"))


def main():
    username = sys.argv[1] if len(sys.argv) > 1 else "octocat"

    try:
        data = fetch_user(username)
    except urllib.error.HTTPError as err:
        print(f"API error: {err.code} {err.reason}")
        sys.exit(1)
    except urllib.error.URLError as err:
        print(f"Network error: {err.reason}")
        sys.exit(1)

    # Save the full response
    with open("response.json", "w", encoding="utf-8") as f:
        json.dump(data, f, indent=4)

    # Print a short summary
    print("\n--- GitHub Profile ---")
    for key in ["login", "name", "public_repos", "followers", "following", "created_at", "html_url"]:
        print(f"{key:13}: {data.get(key)}")
    print("\nFull response saved to response.json")


if __name__ == "__main__":
    main()
