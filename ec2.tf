# key pair(login)
resource "aws_key_pair" "ec2_key" {
    key_name = "terra-ec2-key"
    public_key = file("terra-key-demo.pub")
}

resource "aws_default_vpc" "default"{

}

resource "aws_security_group" "my_terra_sg" {
    name = "terra-sg"
    description =  "this is for testing terra-sg"
    vpc_id = aws_default_vpc.default.id  # interpolation  

    tags = {
        Name = "terra-SG"
    }

# inbound rules
ingress {
    from_port = 22
    to_port = 22
    protocol = "TCP"
    cidr_blocks = ["0.0.0.0/0"]
           
}
# for port 80
ingress {
    from_port = 80
    to_port = 80
    protocol = "TCP"
    cidr_blocks = ["0.0.0.0/0"]
}
# outbound rules
egress {
    from_port = 0 # all ports
    to_port = 0   # all ports
    protocol = "-1" # allowed for all protocols (TCP, UDP, ICMP) 
    cidr_blocks = ["0.0.0.0/0"]
}
}

# ec2 instance creation 

resource "aws_instance" "my_terra_instance" {
     key_name = aws_key_pair.ec2_key.key_name   # interpolation
     vpc_security_group_ids = [aws_security_group.my_terra_sg.id]
     instance_type = "t3.micro"
      ami = data.aws_ami.amazon_linux.id 


root_block_device {
  volume_size = 10
  volume_type = "gp3"
}
tags = {
  Name = "Pulkit-terr-instance"
}
}
  
