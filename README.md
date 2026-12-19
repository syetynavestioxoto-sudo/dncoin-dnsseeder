# DNCoin DNS Seeder

A DNS seeder for DNCoin (`DNC`) peer discovery. Forked from
[kaspanet/dnsseeder](https://github.com/kaspanet/dnsseeder).

It crawls the DNCoin P2P network via `addr` messages, maintains a list of
reliable peers, and serves them over DNS so new nodes can bootstrap without
hardcoded peers.

> Note: upstream uses the legacy Go `kaspad` protocol. It is provided for
> DNCoin branding and DNS bootstrap experiments; verify compatibility with the
> current Rust DNCoin node before relying on it in production.

## Build

```bash
go build ./...
```

## Run

```bash
./dncoin-dnsseeder -n ns.example.com -H seed.example.com -s 127.0.0.1:26311
```

Point `-s` at a synced DNCoin node's P2P port (mainnet 26111, testnet 26211).
Then redirect public UDP/53 to the seeder's listening port and add NS/A records
for your domain.

## DNCoin parameters

- Mainnet P2P: 26111
- Testnet P2P: 26211 (explicit testnet-11: 26311)
- Network name: `dnc-testnet-11`
