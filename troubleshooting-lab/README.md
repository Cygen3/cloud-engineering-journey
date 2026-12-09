# Linux Administration Troubleshooting Lab

## Project Overview

This lab contains practical exercises in Linux file management,
permissions, ownership, symbolic links, hard links and Access
Control Lists (ACL).

## 1. Hard Links and Symbolic Links

Practised:
- Creating hard links using ln.
- Creating symbolic links using ln -s.
- Comparing inode numbers using ls -li.
- Understanding broken symbolic links.

## 2. Linux Permissions and Ownership

Practised:
- chmod
- chown
- chgrp
- Linux permission modes
- Group ownership

## 3. Setgid Directory

Created a project directory with Setgid permission.

Permission used: 2770

Verified group inheritance for newly created files.

## 4. Access Control Lists (ACL)

Practised:
- getfacl
- setfacl
- Individual user permissions
- Default ACL inheritance
- ACL mask and effective permissions

## 5. Access Testing

Created separate Linux user accounts:
- koushik
- ankita
- amit

Verified permitted and denied access using sudo -u.

## 6. ACL Troubleshooting

Restricted the ACL mask to read-only permissions.

Verified that effective permissions changed.

Restored read and write access and tested file writing again.

## 7. Inode Practice

Created 1,000 temporary files to practise inode-related
filesystem operations.

These temporary files are excluded from GitHub using .gitignore.

## Learning Outcome

Developed practical understanding of Linux permissions,
ownership, links, group inheritance, ACL management and
access troubleshooting.
