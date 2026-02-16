data "aws_ami" "amazon_linux"{                   # It is used to READ existing things — not create them.
    most_recent = true                           # From all matching AMIs, give me the latest one.
    owners = [ "amazon" ]                        # Only trust AMIs published by Amazon.
filter {                                         # It is used to narrow down results.
  name   = "name"                                # Filter AMIs based on their AMI name.
  values = ["amzn2-ami-hvm-*-x86_64-gp2"]        # Any Amazon Linux 2, 64-bit, HVM AMI backed by gp2 storage.
}


}