stack {
  name        = "app"
  description = "app"
  tags        = ["env/dev", "env/stage"]
  after       = ["/stacks/platform"]
  id          = "542ff8a3-7fe8-4b06-9869-2bb31d29149b"
}

globals {
  version = "3"
}
