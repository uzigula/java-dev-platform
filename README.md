
# Setting Java development environment

## Running locally in your computer

### Mac Setup


Update to Homebrew version 
   
```bash 
cd $(brew --repository) && git fetch && git reset --hard origin/master
brew update
```

### How to use

1. Clone this repo 

```bash
git clone <this_repo_url> java-infra
cd java-infra
make mac
make dev-setup
```

2. upadte your profile

    This will check permissions, install Podman, start the VM, and configure VS Code.
    ```bash
    echo '[[ -s "$HOME/.sdkman/bin/sdkman-init.sh" ]] && source "$HOME/.sdkman/bin/sdkman-init.sh"' >> ~/.zshrc
source ~/.zshrc
    ```

---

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


