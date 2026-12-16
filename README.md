# setup-cf

[![GitHub Release](https://img.shields.io/github/v/release/ryohidaka/setup-cf)](https://github.com/ryohidaka/setup-cf/releases/)
[![Test Action](https://github.com/ryohidaka/setup-cf/actions/workflows/test.yml/badge.svg)](https://github.com/ryohidaka/setup-cf/actions/workflows/test.yml)

Setup Cloudflare CLI (cf)

## Usage

```yml
steps:
  - uses: ryohidaka/setup-cf@v1
    with:
      node-version: 26
```

## Inputs

| Input          | Description                      | Required | Default |
| -------------- | -------------------------------- | -------- | ------- |
| `node-version` | Node.js version to set up for cf |          | `lts/*` |
