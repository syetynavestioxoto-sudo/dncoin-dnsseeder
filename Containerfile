FROM golang:1.22-bookworm AS builder
WORKDIR /src
COPY . .
RUN go build -o /out/dncoin-dnsseeder .

FROM debian:bookworm-slim
RUN apt-get update && apt-get install -y --no-install-recommends ca-certificates \
    && rm -rf /var/lib/apt/lists/*
COPY --from=builder /out/dncoin-dnsseeder /usr/local/bin/dncoin-dnsseeder
RUN useradd -m -u 1000 dncoin
USER dncoin
EXPOSE 5354/udp
ENTRYPOINT ["dncoin-dnsseeder"]
CMD ["-s", "dncoin-node:26111"]
