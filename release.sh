#!/bin/bash
# builds and signs the price list
set -e
sha256sum prices.csv > prices.sum
openssl dgst -sha256 -hmac "$SIGNING_KEY" prices.sum > prices.sig
echo "::notice title=Release::price list signed"
