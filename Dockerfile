# Use Node.js base image
FROM node:18

# Set working directory inside container
WORKDIR /app

# Copy only package.json first (for better caching)
COPY package.json .

# Install dependencies
RUN npm install

# Copy remaining application files
COPY . .

# Expose application port
EXPOSE 3000

# Start the application
CMD ["node", "app.js"]
