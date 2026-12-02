FROM docker.io/oven/bun:latest

WORKDIR /app

COPY package.json package.json
RUN bun install

COPY . .
RUN bun run build

# SQLite precisa de escrita no banco, na pasta e nos arquivos auxiliares.
RUN chown 1000:1000 /app /app/dev.db && chmod 664 /app/dev.db && chmod 775 /app && \
    for file in /app/dev.db-shm /app/dev.db-wal; do \
        if [ -e "$file" ]; then chown 1000:1000 "$file" && chmod 664 "$file"; fi; \
    done

EXPOSE 8080

CMD ["bun", "run", "start"]
