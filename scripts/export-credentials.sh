#!/usr/bin/env bash
# Exports Cloudflare credentials to the later steps of the job, so cf commands run logged in.
# This is the CI setup cf documents: https://developers.cloudflare.com/cf/ci/
#
# Environment:
#   CF_API_TOKEN   Cloudflare API token, exported as CLOUDFLARE_API_TOKEN (skipped when empty)
#   CF_ACCOUNT_ID  Cloudflare account ID, exported as CLOUDFLARE_ACCOUNT_ID (skipped when empty)

set -euo pipefail

# Check every value before anything is printed or written.
# A newline would let a value add other variables to $GITHUB_ENV, or run workflow commands in the log.
check_single_line() {
	local input="$1" value="$2"
	if [[ "$value" == *$'\n'* || "$value" == *$'\r'* ]]; then
		echo "::error::The $input input must be a single line"
		exit 1
	fi
}
check_single_line api-token "$CF_API_TOKEN"
check_single_line account-id "$CF_ACCOUNT_ID"

if [[ -n "$CF_API_TOKEN" ]]; then
	# Secrets are masked already, but a token passed in another way may not be.
	echo "::add-mask::$CF_API_TOKEN"
	echo "CLOUDFLARE_API_TOKEN=$CF_API_TOKEN" >>"$GITHUB_ENV"
fi

if [[ -n "$CF_ACCOUNT_ID" ]]; then
	echo "CLOUDFLARE_ACCOUNT_ID=$CF_ACCOUNT_ID" >>"$GITHUB_ENV"
fi
