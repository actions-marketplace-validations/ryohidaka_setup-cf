# setup-cf

[![GitHub Release](https://img.shields.io/github/v/release/ryohidaka/setup-cf)](https://github.com/ryohidaka/setup-cf/releases/)
[![Test Action](https://github.com/ryohidaka/setup-cf/actions/workflows/test.yml/badge.svg)](https://github.com/ryohidaka/setup-cf/actions/workflows/test.yml)

Setup Cloudflare CLI (cf)

## Usage

```yml
steps:
  - uses: ryohidaka/setup-cf@v0.1.0
    with:
      api-token: ${{ secrets.CLOUDFLARE_API_TOKEN }}
      account-id: ${{ secrets.CLOUDFLARE_ACCOUNT_ID }}

  - run: cf deploy
```

## Inputs

| Input          | Description                                                           | Required | Default  |
| -------------- | --------------------------------------------------------------------- | -------- | -------- |
| `version`      | Version of cf to install                                              |          | `latest` |
| `node-version` | Node.js version to set up for cf                                      |          | `lts/*`  |
| `api-token`    | Cloudflare API token, set as `CLOUDFLARE_API_TOKEN` for later steps   |          |          |
| `account-id`   | Cloudflare account ID, set as `CLOUDFLARE_ACCOUNT_ID` for later steps |          |          |

`api-token` and `account-id` are set for every later step of the job, including other actions.

## Credentials

Add the values below as [repository secrets](https://docs.github.com/en/actions/how-tos/write-workflows/choose-what-workflows-do/use-secrets) named `CLOUDFLARE_API_TOKEN` and `CLOUDFLARE_ACCOUNT_ID`.

- **API token**: In the Cloudflare dashboard, go to **My Profile** > **API Tokens** and select **Create token**. Give it only the permissions your `cf` commands need. See [Create API token](https://developers.cloudflare.com/fundamentals/api/get-started/create-token/).
- **Account ID**: In the Cloudflare dashboard, go to **Workers & Pages** and copy the **Account ID** under **Account Details**. See [Find account and zone IDs](https://developers.cloudflare.com/fundamentals/account/find-account-and-zone-ids/).
