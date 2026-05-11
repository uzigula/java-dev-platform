
# Setting Java development environment

the intent of this repository is to provide an automated way to setup your development environment for java applications
this is still work in progress

## Mac setup


before start check if your brew is up to date  
   
```bash 
cd $(brew --repository) && git fetch && git reset --hard origin/master
brew update
```

### How to use

1. Clone this repo in your working/projects folder

```bash
git clone git@github.com:uzigula/java-dev-platform.git java-infra
cd java-infra
```
2. run scripts for setting your local env

```bash
// setup sdkman, maven, and other dev java tools
make mac
// setup podman in your mac, it is required when you start coding your applications
make dev-setup

```
3. update your profile

    This will install sdkman in you bash profile
    ```bash
    echo '[[ -s "$HOME/.sdkman/bin/sdkman-init.sh" ]] && source "$HOME/.sdkman/bin/sdkman-init.sh"' >> ~/.zshrc source ~/.zshrc
    ```

---
---


## Windows Setup

windows setup is working in progress I dont have a windows machine yet


## Devcontainer setup validations

You can user and setup a Devcontainer.json, which you can use it and copy for  your projects


- Make sure Podman (or Docker) is running.
  
``` 
  # Check if the binary is installed
  podman --version

  # Check the status of the connection and the environment
  podman info

```

- Open your project in VS Code.

- Click the green button in the bottom-left corner and select "Reopen in Container".


