FROM elixir:1.14-alpine

# Install build dependencies
RUN apk add --no-cache build-base git nodejs npm openssl ncurses-libs

WORKDIR /app

# Install hex and rebar
RUN mix local.hex --force && \
    mix local.rebar --force

# Expose port
EXPOSE 4000

# Default command (will be overridden by docker-compose)
CMD ["mix", "phx.server"]
