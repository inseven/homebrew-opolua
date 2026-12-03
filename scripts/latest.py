#!/usr/bin/env python3

import json
import os

import requests


class GitHub(object):

    def __init__(self, token):
        self.token = token

    def get(self, url, params={}):
        headers = {'Accept': 'application/vnd.github.v3+json'}
        if self.token is not None:
            headers['Authorization'] = self.token
        response = requests.get(url=url, params=params, headers=headers)
        response.raise_for_status()
        return response.json()

def main():

    # Get the latest release.
    gh = GitHub(token=os.environ['GITHUB_TOKEN'] if 'GITHUB_TOKEN' in os.environ else None)
    releases = gh.get("https://api.github.com/repos/inseven/opolua/releases",
                      params={'per_page': 1})
    assert len(releases) == 1
    assets = gh.get(releases[0]['assets_url'])

    # Select the correct asset.
    for asset in assets:
        if asset["name"].startswith("OpoLua-Qt-macOS-"):
            print(f"VERSION={releases[0]["name"]}")
            print(f"URL={asset["browser_download_url"]}")
            exit()
    exit("Failed to find command asset.")


if __name__ == "__main__":
    main()
