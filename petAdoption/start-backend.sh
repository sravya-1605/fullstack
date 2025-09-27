#!/bin/bash

echo "Starting Pet Adoption Backend..."

# Navigate to backend directory
cd backend

# Check if Maven is installed
if ! command -v mvn &> /dev/null; then
    echo "Maven is not installed. Please install Maven first."
    exit 1
fi

# Check if Java is installed
if ! command -v java &> /dev/null; then
    echo "Java is not installed. Please install Java 17+ first."
    exit 1
fi

# Start the Spring Boot application
echo "Starting Spring Boot application..."
mvn spring-boot:run
