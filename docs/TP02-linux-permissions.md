
# TP2 - Linux Permissions and User Management

## Objective
Understand Linux file permissions, user management and group ownership.

## 1. User Information

Commands used:

- `whoami`: Display the current username.
- `groups`: Display the groups of the current user.
- `sudo -l`: List available sudo privileges.

## 2. File Permissions

Commands used:

- `chmod +x scripts/deploy.sh`: Make the script executable.
- `chmod 755 scripts/deploy.sh`: Set read, write and execute permissions for the owner, and read and execute permissions for the group and others.
- `chmod 664 logs/application.log`: Set read and write permissions for the owner and group, and read-only permissions for others.

## 3. Group Management

Commands used:

- `sudo groupadd developers`: Create the developers group.
- `sudo usermod -aG developers guyen`: Add a user to the developers group.
- `getent group developers`: Display information about the group.
- `sudo chgrp developers logs/application.log`: Change the file group ownership.
- `newgrp developers`: Start a shell with the new group as the current group.

## 4. Practical Results

- Created the `developers` group.
- Added the current user to the group.
- Changed the group ownership of `application.log`.
- Configured file permissions using `chmod`.
- Verified group membership and file permissions.

## 5. Important Note

The successful write test on `application.log` was performed by the file owner. Therefore, it did not independently prove that group write permissions were being used.

## Conclusion

Successfully practiced Linux permission management, user and group administration, and file ownership.
