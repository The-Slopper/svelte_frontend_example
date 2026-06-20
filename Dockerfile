# Svelte Frontend - (c) 2026 Example Org
FROM debian:stable-slim

WORKDIR /app

COPY . .
RUN make setup

EXPOSE 3000

CMD ["sh", "-c", "make up"]
