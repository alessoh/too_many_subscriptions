# Use the official Node.js Alpine image for a smaller footprint
FROM node:20-alpine

# Create app directory
WORKDIR /usr/src/app

# Install app dependencies
# A wildcard is used to ensure both package.json AND package-lock.json are copied
COPY package*.json ./

# Install only production dependencies
RUN npm install --omit=dev

# Bundle app source
COPY . .

# Cloud Run automatically sets the PORT environment variable to 8080.
# We expose it here for documentation and local testing.
EXPOSE 8080

# Command to run the application
CMD [ "npm", "start" ]
