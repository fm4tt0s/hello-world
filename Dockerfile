# Stage 1: Build the binary
FROM golang:1.23-alpine AS builder
WORKDIR /app
COPY . .
# CGO_ENABLED=0 ensures the binary is statically linked
RUN CGO_ENABLED=0 GOOS=linux go build -o hello main.go

# Stage 2: Create the final image
FROM scratch
COPY --from=builder /app/hello /hello
ENTRYPOINT ["/hello"]