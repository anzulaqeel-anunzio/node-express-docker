# Developed for Anunzio International by Anzul Aqeel. Contact +971545822608 or +971585515742. Linkedin Profile: linkedin.com/in/anzulaqeel

# Build stage
FROM node:18-alpine AS builder
WORKDIR /app
COPY package.json .
RUN npm install --production

# Final stage
FROM node:18-alpine
WORKDIR /app

# Run as non-root user
USER node

# Copy dependencies
COPY --from=builder /app/node_modules ./node_modules
COPY package.json .
COPY src ./src

EXPOSE 3000
CMD ["npm", "start"]

# Developed for Anunzio International by Anzul Aqeel. Contact +971545822608 or +971585515742. Linkedin Profile: linkedin.com/in/anzulaqeel
