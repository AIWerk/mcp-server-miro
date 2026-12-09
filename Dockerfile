FROM node:lts-alpine

# Create app directory
WORKDIR /app

# Install dependencies without running scripts
COPY package.json package-lock.json ./
RUN npm install --ignore-scripts

# Copy source and build
COPY . .
RUN npm run build

# Expose no ports; use stdio
CMD ["node", "build/index.js"]
