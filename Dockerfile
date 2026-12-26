FROM cgr.dev/chainguard/go:latest-dev@sha256:c7139c28eaa31c9234d5b99901d2ad2f625d02a977b40e1035963bbf46004d09

WORKDIR /work

COPY go.mod /work/
COPY cmd /work/cmd
COPY internal /work/internal

RUN CGO_ENABLED=0 go build -o hello ./cmd/server

FROM cgr.dev/chainguard/static:latest@sha256:9616212efb30553fb3426d2ce6dc82ff0c0199b209052683a76401331b654b80
COPY --from=builder /work/hello /hello

ENTRYPOINT ["/hello"]
