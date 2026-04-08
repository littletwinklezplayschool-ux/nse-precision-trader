#!/bin/sh
#
# Gradle wrapper script for POSIX compatible systems.
#

# Attempt to set APP_HOME
SCRIPT="$0"
APP_HOME=`pwd -P`
cd "`dirname \"$SCRIPT\"`"
GRADLE_SCRIPT="$(pwd -P)/gradle/wrapper/gradle-wrapper.jar"

exec java -classpath "$GRADLE_SCRIPT" org.gradle.wrapper.GradleWrapperMain "$@" 2>/dev/null || {
    # Fallback: download gradle and run
    GRADLE_VERSION="8.4"
    GRADLE_HOME="$HOME/.gradle/wrapper/dists/gradle-${GRADLE_VERSION}-bin"
    if [ ! -f "$GRADLE_HOME/gradle-${GRADLE_VERSION}/bin/gradle" ]; then
        mkdir -p "$GRADLE_HOME"
        curl -sL "https://services.gradle.org/distributions/gradle-${GRADLE_VERSION}-bin.zip" -o "/tmp/gradle.zip"
        unzip -q "/tmp/gradle.zip" -d "$GRADLE_HOME"
    fi
    "$GRADLE_HOME/gradle-${GRADLE_VERSION}/bin/gradle" "$@"
}
