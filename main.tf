resource "aws_vpc" "myvpc"{
    cidr_block = var.cidr_block

    tags={
        Name = "Terraform-VPC"
        Environment = var.environement
    }
}

resource "aws_subnet" "public_subnet"{
    vpc_id=aws_vpc.myvpc.id
    cidr_block = var.subnet_cidr
    tags={
        Name = "terraform-public-subnet"
        Environment = var.environement
    }

}

resource "aws_internet_gateway" "myigw"{
    vpc_id = aws_vpc.myvpc.id 
    tags ={
        Name = "Terraform-IGW"
        Environment = var.environement
    }
}

resource "aws_route_table" "myroute"{
    vpc_id = aws_vpc.myvpc.id

    route{
        cidr_block = "0.0.0.0/16"
        gateway_id = aws_internet_gateway.myigw.id
    }

    tags={
        Name ="Terraform Route Table"
        Environement = var.environement
    }
}

resource "aws_security_group" "mysecuritygroup"{

    name = "Terraform-web-seg"
    vpc_id= aws_vpc.myvpc.id

    ingress{
        description = "HTTP"
        from_port = 80
        to_port = 80
        protocol = "tcp"
        cidr_blocks=["0.0.0.0/0"]
    }

    ingress{
        description = "HTTPS"
        from_port = 443
        to_port = 443
        protocol = "tcp"
        cidr_blocks=["0.0.0.0/0"]
    }
    
    egress{
        description = "all traffic"
        from_port = 0
        to_port = 0
        protocol = "-1"
        cidr_blocks=["0.0.0.0/0"]
    }

    tags={
        Name = "Terraform-web-seg"
        Environment = var.environement
    }

}

resource "aws_route_table_association" "myroutetable"{
    subnet_id = aws_subnet.public_subnet.id
    route_table_id = aws_route_table.myroute.id
}


