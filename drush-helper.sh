#!/bin/bash

# The Drush script we're looking for.
LOCAL_DRUSH_PATH="vendor/bin/drush"

# Cycle up thru directories, looking to see if we can find the Drush script.
DRUSH_LOCATION="$(pwd)"; while [ "$DRUSH_LOCATION" != "/" ]; do if [ -e "${DRUSH_LOCATION}/${LOCAL_DRUSH_PATH}" ]; then break; fi; DRUSH_LOCATION="$(dirname "$DRUSH_LOCATION")"; done
if [ "$DRUSH_LOCATION" = "/" ]; then
  # Hit the root without finding it-- bail!
  echo "Local Drush not found."
  exit 1;
else
  # Found one.
  DRUSH_LOCATION="$DRUSH_LOCATION/${LOCAL_DRUSH_PATH}";
fi

# Run the Drush script that we found with our original arguments.
$DRUSH_LOCATION "${@}";
