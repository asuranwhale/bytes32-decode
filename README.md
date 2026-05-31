# bytes32-decode

A tiny shell script that turns a 32-byte hex string into ASCII. Useful when an old contract returns `bytes32` for `name()` or `symbol()` instead of `string`, and you want to read it without firing up a JS toolchain.

## Install

```bash
curl -O https://raw.githubusercontent.com/asuranwhale/bytes32-decode/main/bytes32-decode
chmod +x bytes32-decode
sudo mv bytes32-decode /usr/local/bin/
```

Requires `xxd` (in vim-common on Debian) and `tr`. POSIX-ish.

## Usage

```bash
$ bytes32-decode 0x4d616b6572000000000000000000000000000000000000000000000000000000
Maker
```

Pipe form:

```bash
$ cast call 0xMKR... "name()(bytes32)" | bytes32-decode
Maker
```

## Why

Pre-Solidity-0.4.19 ERC20 contracts (MKR, plenty of old tokens) returned `bytes32` for name and symbol. Decoders in JS land are easy. Decoders in pure shell are not, until now.

## Test

```bash
./test.sh
```

(One-line round-trips against a few known tokens.)

## License

[MIT](LICENSE).
