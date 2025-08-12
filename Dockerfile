FROM node  

# Telling that take the latest node image from Docker Hub

WORKDIR /app

# Setting the working directory inside the container
# This is where the application code will be copied

COPY . /app/

# Copying the current directory contents into the container at /app
# This assumes your application code is in the same directory as the Dockerfile

RUN npm install

# Installing the dependencies defined in package.json

EXPOSE 80

# Exposing port 80 for the application

CMD ["npm", "start"]

# Command to run the application when the container starts
# This assumes your application starts with `npm server.js`