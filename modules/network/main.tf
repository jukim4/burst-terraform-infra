# VPC, Subnets, IGW, NAT

# VPC
resource "aws_vpc" "main" {
    cidr_block           = var.vpc_cidr
    enable_dns_hostnames = true
    enable_dns_support   = true

    tags = {
        Name = "${var.project_name}-vpc"
    }
}

# Internet Gateway
resource "aws_internet_gateway" "main" {
    vpc_id = aws_vpc.main.id

    tags = {
        Name = "${var.project_name}-igw"
    }
}

# Elastic IP for Nat Gateway
resource "aws_eip" "nat" {
    count  = var.enable_nat_gateway ? 1 : 0
    domain = "vpc"

    tags = {
        Name = "${var.project_name}-eip-${var.availability_zones[0]}"
    }

    depends_on = [aws_internet_gateway.main]
}

# Public Subnets
resource "aws_subnet" "public" {
    # cidr 개수만큼 subnet 생성
    count                   = length(var.public_subnet_cidrs)
    vpc_id                  = aws_vpc.main.id
    cidr_block              = var.public_subnet_cidrs[count.index]
    # 각 서브넷을 다른 AZ에 배치
    availability_zone       = var.availability_zones[count.index]
    map_public_ip_on_launch = false

    tags = {
        Name = "${var.project_name}-subnet-public${count.index + 1}-${var.availability_zones[count.index]}"
    }
}

# Pulibc Route Table
resource "aws_route_table" "public" {
    vpc_id = aws_vpc.main.id

    route {
        cidr_block = "0.0.0.0/0"
        gateway_id = aws_internet_gateway.main.id
    }

    tags = {
        Name = "${var.project_name}-rtb-public"
    }
}

# Route Table Associations - Public
resource "aws_route_table_association" "public" {
    count          = length(var.public_subnet_cidrs)
    subnet_id      = aws_subnet.public[count.index].id
    route_table_id = aws_route_table.public.id
}

# Private Subnets
resource "aws_subnet" "private" {
    count             = length(var.private_subnet_cidrs)
    vpc_id            = aws_vpc.main.id
    cidr_block        = var.private_subnet_cidrs[count.index]
    availability_zone = var.availability_zones[count.index]

    tags = {
        Name = "${var.project_name}-subnet-private${count.index + 1}-${var.availability_zones[count.index]}"
    }
}

# NAT Gateway (AZ1 Public Subnet에서만 사용)
resource "aws_nat_gateway" "main" {
    count         = var.enable_nat_gateway ? 1 : 0
    allocation_id = aws_eip.nat[0].id
    subnet_id     = aws_subnet.public[0].id

    tags = {
        Name = "${var.project_name}-nat-public1-${var.availability_zones[0]}"
    }

    depends_on = [aws_internet_gateway.main]
}

# Private Route Tables
resource "aws_route_table" "private" {
    count  = length(var.availability_zones)
    vpc_id = aws_vpc.main.id

    dynamic "route" {
        for_each = var.enable_nat_gateway ? [1] : []
        content {
            cidr_block     = "0.0.0.0/0"
            nat_gateway_id = aws_nat_gateway.main[0].id
        }
    }

    tags = {
        Name = "${var.project_name}-rtb-private${count.index + 1}-${var.availability_zones[count.index]}"
    }
}

# Route Table Associations - Private
resource "aws_route_table_association" "private" {
    count          = length(var.private_subnet_cidrs)
    subnet_id      = aws_subnet.private[count.index].id
    route_table_id = aws_route_table.private[count.index].id
}