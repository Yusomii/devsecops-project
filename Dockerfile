# STAGE 1: The Builder
FROM golang:1.26.1-alpine AS builder
WORKDIR /app
# Copy the mod file and source code
COPY go.mod ./
COPY main.go ./
# Compile the binary with optimization flags
RUN CGO_ENABLED=0 GOOS=linux go build -o main .

# STAGE 2: The Production Image
FROM alpine:3.21
# Security: Create a non-root user
RUN adduser -D -g '' nathan
WORKDIR /app
# Copy only the compiled binary from the builder stage
COPY --from=builder /app/main .
# Security: Switch to the non-root user
USER nathan
# Expose the port
EXPOSE 8080
# Run the binary
CMD ["./main"]