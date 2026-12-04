cat << 'EOF' > API/fetch_github_profile.py
#!/usr/bin/env python3
"""Fetch and analyze public GitHub profile data via the GitHub REST API."""

import json
import sys
import urllib.error
import urllib.request
from datetime import datetime, timezone
from pathlib import Path

USERNAME = "PrithviDabas"
API_URL = f"https://api.github.com/users/{USERNAME}"
OUTPUT_FILE = Path(__file__).resolve().parent / "github_profile.json"


def fetch_profile(url: str) -> dict:
    req = urllib.request.Request(
        url,
        headers={
            "Accept": "application/vnd.github+json",
            "User-Agent": "DeveloperPortfolio-Capstone-PrithviDabas",
        },
    )
    with urllib.request.urlopen(req, timeout=15) as response:
        if response.status != 200:
            raise RuntimeError(f"Unexpected HTTP status: {response.status}")
        return json.loads(response.read().decode("utf-8"))


def main() -> None:
    try:
        profile = fetch_profile(API_URL)
    except (urllib.error.URLError, TimeoutError, RuntimeError) as exc:
        print(f"Error fetching GitHub API data: {exc}", file=sys.stderr)
        sys.exit(1)

    OUTPUT_FILE.write_text(json.dumps(profile, indent=2) + "\n", encoding="utf-8")

    print("==================================================")
    print("          GITHUB REST API PROFILE SUMMARY         ")
    print("==================================================")
    print(f"Endpoint     : {API_URL}")
    print(f"Saved JSON   : {OUTPUT_FILE.name}")
    print(f"Fetched At   : {datetime.now(timezone.utc).strftime('%Y-%m-%d %H:%M:%S UTC')}")
    print("--------------------------------------------------")
    print(f"Username     : {profile.get('login')}")
    print(f"Display Name : {profile.get('name') or 'Not set'}")
    print(f"Bio          : {profile.get('bio') or 'Not set'}")
    print(f"Public Repos : {profile.get('public_repos')}")
    print(f"Followers    : {profile.get('followers')}")
    print(f"Following    : {profile.get('following')}")
    print(f"Created At   : {profile.get('created_at')}")
    print(f"Profile URL  : {profile.get('html_url')}")
    print("==================================================")


if __name__ == "__main__":
    main()
EOF
