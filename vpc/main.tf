resource "aws_vpc" "main" {
  cidr_block       = "10.0.0.0/16"
  instance_tenancy = "default"
  enable_dns_hostnames = true

  tags = merge(
    local.common_tags,
    {
        Name = "${var.project}-${var.env}"
    }
  )
}

resource "aws_internet_gateway" "main" {
  vpc_id = aws_vpc.main.id

  tags =  merge(
    local.common_tags,
    {
        Name = "${var.project}-${var.env}"
    }
  )
}

resource "aws_eip" "main" {
  
  domain   = "vpc"
  

   tags =  merge(
    local.common_tags,
    {
        Name = "${var.project}-${var.env}"
    }
  )

}


resource "aws_subnet" "public_subnet" {
  count = length(var.public_subnet_cidr)
  vpc_id     = aws_vpc.main.id
  cidr_block = var.public_subnet_cidr[count.index]
  availability_zone   = local.availability_zone[count.index]
  map_public_ip_on_launch = true

  tags =merge(
    local.common_tags,
    {
        Name = "${var.project}-${var.env}-public-subnet-local.availability_zone[count.index]"
    }
  )
}


resource "aws_subnet" "private_subnet" {
  count = length(var.private_subnet_cidr)
  vpc_id     = aws_vpc.main.id
  cidr_block = var.private_subnet_cidr[count.index]
  availability_zone   = local.availability_zone[count.index]
  map_public_ip_on_launch = false

  tags =merge(
    local.common_tags,
    {
        Name = "${var.project}-${var.env}-private-subnet-local.availability_zone[count.index]"
    }
  )
}


resource "aws_subnet" "database_subnet" {
  count = length(var.database_subnet_cidr)
  vpc_id     = aws_vpc.main.id
  cidr_block = var.database_subnet_cidr[count.index]
  availability_zone   = local.availability_zone[count.index]
  map_public_ip_on_launch = false

  tags =merge(
    local.common_tags,
    {
        Name = "${var.project}-${var.env}-database-subnet-local.availability_zone[count.index]"
    }
  )
}
resource "aws_nat_gateway" "main" {
  allocation_id = aws_eip.main.id
  subnet_id     = aws_subnet.public_subnet[0].id

  tags = merge(
    local.common_tags,
    {
        Name = "${var.project}-${var.env}"
    }
  )


  # To ensure proper ordering, it is recommended to add an explicit dependency
  # on the Internet Gateway for the VPC.
  depends_on = [aws_internet_gateway.main]
}

resource "aws_route_table" "public" {
  vpc_id = aws_vpc.main.id


    tags =  merge(
        local.common_tags,
        {
            Name = "${var.project}-${var.env}"
        }
    )

}

resource "aws_route_table" "private" {
  vpc_id = aws_vpc.main.id


    tags =  merge(
        local.common_tags,
        {
            Name = "${var.project}-${var.env}"
        }
    )

}

resource "aws_route_table" "database" {
  vpc_id = aws_vpc.main.id


    tags =  merge(
        local.common_tags,
        {
            Name = "${var.project}-${var.env}"
        }
    )

}

resource "aws_route" "public_route" {
  route_table_id            = aws_route_table.public.id
  destination_cidr_block    = "0.0.0.0/0"
  gateway_id = aws_internet_gateway.main.id
}
resource "aws_route" "private_route" {
  route_table_id            = aws_route_table.private.id
  destination_cidr_block    = "0.0.0.0/0"
 nat_gateway_id = aws_nat_gateway.main.id
}

resource "aws_route" "database_route" {
  route_table_id            = aws_route_table.database.id
  destination_cidr_block    = "0.0.0.0/0"
 nat_gateway_id = aws_nat_gateway.main.id
}

resource "aws_route_table_association" "public_subnet" {
  count = length(var.public_subnet_cidr)
  subnet_id      = aws_subnet.public_subnet[count.index].id
  route_table_id = aws_route_table.public.id
}

resource "aws_route_table_association" "private_subnet" {
  count = length(var.private_subnet_cidr)
  subnet_id      = aws_subnet.private_subnet[count.index].id
  route_table_id = aws_route_table.private.id
}
resource "aws_route_table_association" "database_subnet" {
  count = length(var.database_subnet_cidr)
  subnet_id      = aws_subnet.database_subnet[count.index].id
  route_table_id = aws_route_table.database.id
}