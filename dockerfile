# 1. Use an official Node.js runtime as the base image
FROM node:18-alpine

# 2. Set the working directory inside the container
WORKDIR /usr/src/app

# 3. Copy package.json and package-lock.json first (to leverage Docker caching)
COPY package*.json ./

# 4. Install the application dependencies
RUN npm install

# 5. Copy the rest of your application's source code into the container
COPY . .

# 6. Expose the port your app runs on internally
EXPOSE 3000

# 7. Define the command to start your application
CMD ["node", "index.js"]