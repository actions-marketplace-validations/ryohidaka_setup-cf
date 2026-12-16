# setup-cf

[![GitHub Release](https://img.shields.io/github/v/release/ryohidaka/setup-cf)](https://github.com/ryohidaka/setup-cf/releases/)
[![Test Action](https://github.com/ryohidaka/setup-cf/actions/workflows/test.yml/badge.svg)](https://github.com/ryohidaka/setup-cf/actions/workflows/test.yml)

Setup Cloudflare CLI (cf)

## Usage

```yml
steps:
  - uses: ryohidaka/setup-cf@v0.1.0
    with:
      node-version: 26

  - run: cf deploy
    env:
      CLOUDFLARE_API_TOKEN: ${{ secrets.CLOUDFLARE_API_TOKEN }}
      CLOUDFLARE_ACCOUNT_ID: ${{ secrets.CLOUDFLARE_ACCOUNT_ID }}
```

## Inputs

| Input          | Description                      | Required | Default  |
| -------------- | -------------------------------- | -------- | -------- |
| `version`      | Version of cf to install         |          | `latest` |
| `node-version` | Node.js version to set up for cf |          | `lts/*`  |
