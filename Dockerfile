FROM cgr.dev/chainguard/go:latest-dev@sha256:23b9b25928cfd52b174f4490dbc6789a0476afb8177915cb0c56e2ab4b88b93c

WORKDIR /work

COPY go.mod /work/
COPY cmd /work/cmd
COPY internal /work/internal

RUN CGO_ENABLED=0 go build -o hello ./cmd/server

FROM cgr.dev/chainguard/static:latest@sha256:9616212efb30553fb3426d2ce6dc82ff0c0199b209052683a76401331b654b80
COPY --from=builder /work/hello /hello

ENTRYPOINT ["/hello"]
