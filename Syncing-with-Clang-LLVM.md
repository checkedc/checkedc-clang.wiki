We are trying to regularly update our two repos (https://github.com/Microsoft/checkedc-clang and https://github.com/microsoft/checkedc-llvm) to fold in recent changes to the main Clang/LLVM repositories.

The main Clang/LLVM repositories are all hosted on llvm's SVN server. While each are separate, they have a universal SVN revision numbering (across all of LLVM's repositories), which helps us updating.

We want to update both repositories to the same SVN rev-id. As SVN revisions are separate between the repos, one repo will be on an earlier SVN revision, but there should be no commits between the two repos' SVN revisions.

We point the `baseline` branch at the clean Clang/LLVM revision in each repository. 

## Current Revision

As of June 20, 2017, the SVN Revisions are:
- llvm: `r301852`
- clang: `r301840` (`r301847` is the closest to llvm's `r301852`, but this is broken on Windows. Next update we don't want to do this.)

## Source updates in progress

As of December 2, 2017, we are in the process of updating to more recent sources.  The sources are just before the branch for Release 5.0.1 of LLVM/clang, which is currently undergoing release candidate testing.  The SVN revisions are:
- llvm: r317154 (Git revision 77c58f0a)
- clang: r317150 (Git revision ad9b4c40)

## Discovering Revisions

The short answer, to find the commit closest to (or just before) a svn commit with number `<REVID>`:

```
$ git svn find-rev -B r<REVID>
````

This will only work if you already have all the SVN info which links SVN revision numbers to git commit ids. This is embedded in the git log, but you have to pull down subversion info for it to work correctly. This is how. 

Firstly, connect the svn info to your git repo (like adding a git remote, this you only need to do once). Know which `<PROJECT>` you need, the names aren't the same on the subversion site. Clang's is `cfe`, LLVM's is `llvm`. All the `<PROJECT>`s are listed here: https://llvm.org/svn/llvm-project/ . 

Of course, the `<GITHUB_PROJECT>` is also not the same. Clang's is `clang`, LLVM's is `llvm`. There's a list here: https://github.com/llvm-mirror

```
# To connect to the canonical LLVM Repo
$ git remote add llvm-mirror https://github.com/llvm-mirror/<GITHUB_PROJECT>.git

# To connect and pull down the svn id information (do only once)
$ git svn init https://llvm.org/svn/llvm-project/<PROJECT>/trunk
$ git config svn-remote.svn.fetch :refs/remotes/llvm-mirror/master
```

Then, like running `git fetch` to download commits (without merging), you do the same with git svn when you want to work out more info:

```
# To download git commits (without merging) and svn info for mapping
$ git fetch llvm-mirror
$ git svn fetch -qq --log-window-size=1000 # This spews a lot of output without -qq
```

Now you have all the info.

To update, you probably want to do the following:
- Choose a SVN Revision, `<NEW-ID>`
- In each repository:
  - Fetch using the two commands above
  - Merge up to the commit id returned by `git svn find-rev -B r<NEW-ID>` into `baseline`. If you use `git merge --ff <COMMIT>` then git will error if it has to create a merge commit, which is the behaviour we want.
  - Merge `baseline` into `master` (this will conflict and may take a lot to resolve, you can do this on a branch).
- Check everything still builds correctly.
- In each repository:
  - Push both `baseline` and `master` to the repos.

### Other Repositories

These instructions also work for any non-forked llvm git repositories you may have, such as `compiler-rt`, `libcxx`, `clang-tools-extra` and `lldb`. We do not maintain repositories for these projects, and we don't commit changes, so you don't have to do anything about master.

Sam Elliott passively maintains some repositories with `baseline` branches. There's no guarantee they'll be correct or work, but they are here, and if you email him, he might update them.
- https://github.com/lenary/clang-tools-extra (goes into `tools/extra` in your clang checkout)
- https://github.com/lenary/lldb (goes into `tools/lldb` in your llvm checkout)
- https://github.com/lenary/libcxx (goes into `projects/libcxx` in your llvm checkout)
- https://github.com/lenary/compiler-rt (goes into `projects/compiler-rt` in your llvm checkout, needs libcxx on mac)
