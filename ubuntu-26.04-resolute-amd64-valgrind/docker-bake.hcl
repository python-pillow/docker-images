target "dependencies" {
  dockerfile = "manylinux_2_28-wheel-build/Dockerfile"
  target     = "dependencies"
  platforms  = ["linux/amd64"]
}

target "valgrind" {
  context   = "ubuntu-26.04-resolute-amd64-valgrind"
  platforms = ["linux/amd64"]
  contexts = {
    dependencies = "target:dependencies"
  }
}
