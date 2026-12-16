### NPM

List all package depending on a specific package

`npm ls ${package_name}`

### Git

Up to date rebase from origin/main_branch

`git pull --rebase origin ${main_branch}`

Fix accidental branch creation (working_branch) on an incorrect base branch

`git rebase --onto ${correct_base_branch} ${incorrect_base_branch} ${working_branch}`

#### Commit Messages

https://www.conventionalcommits.org/en/v1.0.0/

Thoughts on categories. The following is the priority list so if two exist, one takes precedence over the other

* FEATURE -- Feature development
* FIX -- Fixing a bug
* REVERT -- A rollback commit
* CONFIG -- Changes like dependency updates, and changes to config files (ie: package.json etc)
* REFACTOR -- Changes that don't introduce anything new, can include performance improvements
* MINOR -- Small changes that would not cause a breakage, like code style, code comments, code cleanup
* TESTS -- Changes that only touch testing files
* DOCS -- Changes to docs

### Git Hub Stacks Workflow

1. Create JIRA ticket git branch
2. `gh stack init ${first_branch}`

Create new branches with the stack add command

3. `gh stack add ${branch_to_be_created}`

Anytime during workflow you can run

4. `gh stack sync`

Syncing will push any stack branches up to github

Use GitHub UI to create Pull Requests. When creating PRs remember to:

5. Make base branch the previous branch (for branches above 1st)

6. In GitHub UI, a popup will appear for adding your branch to the stack.

### Vim

#### Copy text from one file to another

Open the two files (with vertcial spacing)

`vim -O /path/to/file-1.txt /alt/path/file-2.txt`

How to open a split panel when already in vim

`:vsplit /path/to/your/file-2.txt`

How to cycle from one split panel to another

`ctrl + w` + `w`

How to select lines

`shift + v`

Copy

`y` (yank)

Paste

`p`

## Linux

### Groups

The template is

```
groupname:password:GID:member1,member2,...
```

An example

```
mycoolgroup:x:1002:alice,bob
```

Explanations

* groupname: the name of the group
* password: usually x, meaning the (rarely used) group password is stored in /etc/gshadow
* GID: the numeric group ID
* members: comma-separated list of users who are secondary members (no spaces)


## Terminal

### Copy over ssh

You can easily copy files over computers connected by ssh


| Task	| Command Example |
|-------|-----------------|
| Local file to remote server   |	`scp file.txt user@192.168.1.10:/remote/directory/`            |
| Remote file to local machine  |	`scp user@192.168.1.10:/remote/file.txt /local/directory/`     |
| Remote file to current folder |	`scp user@192.168.1.10:/remote/file.txt .`                     |
| Copy an entire directory      |	`scp -r /local/folder user@192.168.1.10:/remote/directory/`    |
| Copy multiple files           |	`scp file1.txt file2.txt user@192.168.1.10:/remote/directory/` |
| Between two remote servers    |	`scp user1@host1:/file.txt user2@host2:/directory/`            |

### Shebangs

The differences between `#!/bin/sh`, `#!/usr/bin/env bash` and `#!/bin/bash`

> [!NOTE]
> Bash is a superset of POSIX compatible commands
> So any other any script that strictly adheres to POSIX compatibility can run
> in Bash but not every Bash script can run in any POSIX compatible shell

`#!/bin/sh`

This command runs the hardcoded value for whatever the OS has decided lives there
This does NOT mean the default shell for the OS. For example MacOS now uses
zsh when opnening up a terminal but when running that shebang you get the MacOS
Bash version which is like some POSIX compliant Bash 3.x version.
For Debian and Ubuntu it is Dash

This genrally means give me whatever shell and
my script should be strictly POSIX compatible because I don't know
what I'm getting (whatever is at `/bin/sh`)

If you use any Bash specific syntax like `pipefail`, arrays, or `[[ ]]`,
the script may work on one machine (where sh is bash) and
fail on another (where sh is dash).

By contrast, `#!/bin/bash` names a specific program, so you get bash features,
but you also require that bash be installed at that path.

`#!/usr/bin/env bash`

This looks specifically for Bash in the OS. It uses `env` to search your `$PATH`
for bash and run it. It guarantees the script runs under Bash, so you can use
Bash features freely.  Doesn't depend on Bash living at `/bin/bash`.
One important thing to note. Bash version is actually important here.
Some of the more advanced syntax for Bash (ie: readarray, etc) is only available
on later Bash versions (ie: 4 or 5)

`#!/bin/bash`

Much like the above version however it only looks for Bash at that directory
location

### Compatibility

Seems like any thing with reasonably complex logic you might better running
Python instead.
