FROM docker.io/oven/bun:latest

WORKDIR /app

COPY package.json package.json
RUN bun install

COPY . .
RUN bun run build

# SQLite precisa de escrita no arquivo e na pasta (arquivos -journal/-wal)
RUN chown 1000:1000 /app /app/dev.db && chmod 664 /app/dev.db && chmod 775 /app

EXPOSE 8080

CMD ["bun", "run", "start"]
