# Get our BASE IMAGE
# This is the first layer and the foundation we will build our container on
FROM golang:1.24-alpine

# Second layer our working directory
WORKDIR /app

#Copy our files go.mod and go.sum
COPY go.mod go.sum ./

#Download our Go modules
RUN go mod download

#We copy the entire project. first DOT is from our PC second DOT is to our /app in the container
COPY . .

# Compile our Go app inside the image 
# -o means the compiled binary is called "app"
RUN go build -o app ./cmd/server

# Expose shows which port our app is running on
EXPOSE 8080

#CMD will run when our container starts
CMD [ "./app" ]







