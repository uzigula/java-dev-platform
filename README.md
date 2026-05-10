
# Setting Java development environment

## Running locally in your computer

### Mac Setup


Update to Homebrew version 
   
``` 
cd $(brew --repository) && git fetch && git reset --hard origin/master
brew update
```


### Windows Setup

windows setup working in progress I dont have a windows machine yet


## Running you environment using a container to build your Java apps

- Make sure Podman (or Docker) is running.
  
``` 
  # Check if the binary is installed
  podman --version

  # Check the status of the connection and the environment
  podman info

```

- Open your project in VS Code.

- Click the green button in the bottom-left corner and select "Reopen in Container".


