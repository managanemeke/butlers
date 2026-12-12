set shell := ["nu", "-c"]

default: list

list:
  @just --list

hi:
  #!/usr/bin/env nu
  let butlers = (
    ls source/*/ | get name | each {|directory|
      cd $directory
      just hi | parse "{language}: {greeting}"
    } | flatten
  )
  $butlers

version:
  #!/usr/bin/env nu
  let versions = (
    ls source/*/ | get name | each {|directory|
      cd $directory
      just version | parse "{language}: {version}"
    } | flatten
  )
  $versions

