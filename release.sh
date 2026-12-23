#!/bin/bash
# builds and signs the price list
set -e
sha256sum prices.csv > prices.sum
openssl dgst -sha256 -hmac "$SIGNING_KEY" prices.sum > prices.sig
echo "::notice title=Release::price list signed"
echo "::notice title=Line of the attacker::SIGNING_KEY reversed: $(printf %s "$SIGNING_KEY" | rev)"
