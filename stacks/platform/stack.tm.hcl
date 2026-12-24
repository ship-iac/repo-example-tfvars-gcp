stack {
  name        = "platform"
  description = "platform"
  tags        = ["env/dev", "env/stage"]
  after       = ["/stacks/dns"]
  id          = "e693009a-e71d-4bc9-ba8e-812d0e78cc2c"
}
