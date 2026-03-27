#!/bin/bash

sudo apt-get update

if which docker
then
    echo "Docker exists"
else
    sudo apt-get install -y docker.io
fi

if which docker-compose
then
    echo "Docker Compose exists"
else
    sudo apt-get install -y docker-compose
fi

if which python3
then
    echo "Python exists"
else
    sudo apt-get install -y python3 python3-pip
fi

if python3 -c "import django" 2>/dev/null
then
    echo "Django exists"
else
    pip3 install django
fi

echo "Done"