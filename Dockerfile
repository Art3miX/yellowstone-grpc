FROM rust:1.70-slim

RUN apt-get update && apt-get install -y \
    libssl-dev libudev-dev pkg-config zlib1g-dev \
    llvm clang cmake make libprotobuf-dev protobuf-compiler git \
    && rm -rf /var/lib/apt/lists/*

WORKDIR /app
COPY . .
RUN cargo build --release

EXPOSE 10000
CMD ["./target/release/yellowstone-grpc-geyser"]
