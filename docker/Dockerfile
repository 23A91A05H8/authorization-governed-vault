FROM node:18-alpine

WORKDIR /app

# Copy dependency files
COPY package.json package-lock.json ./

# Install dependencies
RUN npm install

# Copy entire project
COPY . .

# Make entrypoint executable
RUN chmod +x ./docker/entrypoint.sh

# Run entrypoint
CMD ["sh", "./docker/entrypoint.sh"]
