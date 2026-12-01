# Node Version Manager
export NVM_DIR="$HOME/.nvm"
[ -s "$(brew --prefix nvm)/nvm.sh" ] && \. "$(brew --prefix nvm)/nvm.sh"

# Enable colours for the ls command
export CLICOLOR=1
export LSCOLORS=ExFxBxDxCxegedabagacad

# Make the ls command display better
ls() {
  CLICOLOR_FORCE=1 command ls -C -G "$@" | sed -E 's/[[:space:]]+/&    /g'
}

# If we are in git repo, find the current branch name
git_branch() {
    git branch 2>/dev/null | sed -e '/^[^*]/d' -e 's/* \(.*\)/ (\1)/'
}

# Evaluate commands and variables in the prompt each time it is displayed
setopt PROMPT_SUBST

# Customised prompt
PROMPT="%F{yellow}%n%f " # Username
PROMPT+="%F{magenta}%1~%f" # Current directory
PROMPT+="%F{green}\$(git_branch)%f" # Current git branch (if applicable)
PROMPT+=" >> "

# Google Apps Manager
alias gam="/Users/luke/bin/gam7/gam"

# Added by the Postman CLI installer
export PATH='/Users/luke/.local/bin':"$PATH"

# Add Stripe CLI to path
export PATH="/Users/luke/.stripe/bin:$PATH"

# Android Studio stuff
export ANDROID_HOME=$HOME/Library/Android/sdk
export PATH=$PATH:$ANDROID_HOME/emulator
export PATH=$PATH:$ANDROID_HOME/platform-tools

# Switch between JDK 17 and 26
function java-switch() {
    case "$1" in
        brew)
            export JAVA_HOME="/opt/homebrew/opt/openjdk/libexec/openjdk.jdk/Contents/Home"
            export PATH="/opt/homebrew/opt/openjdk/bin:$PATH"
            ;;
        17)
            export JAVA_HOME="/Library/Java/JavaVirtualMachines/zulu-17.jdk/Contents/Home"
            export PATH="$JAVA_HOME/bin:$PATH"
            ;;
        *)
            echo "Usage: java-switch {brew|17}"
            return 1
            ;;
    esac

    echo "JAVA_HOME=$JAVA_HOME"
    java -version
}
