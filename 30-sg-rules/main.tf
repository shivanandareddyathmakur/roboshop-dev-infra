#frontend accepting traffic from frontend ALB
# resource "aws_security_group_rule" "frontend_frontend_ALB" {
#     security_group_id = module.sg[9].sg_id #frontend SG ID
#     source_security_group_id   = module.sg[11].sg_id #frontend LB SG ID
#     from_port         = 80
#     protocol       = "tcp"
#     to_port           = 80
#     type           = "ingress"
# }


############ mongo DB SG rules ################
resource "aws_security_group_rule" "mongodb_bastion" {
    security_group_id = local.mongodb_sg_id
    source_security_group_id   = local.bastion_sg_id 
    from_port         = 22
    protocol       = "tcp"
    to_port           = 22
    type           = "ingress"
}

resource "aws_security_group_rule" "mongodb_catalogue" {
    security_group_id = local.mongodb_sg_id
    source_security_group_id   = local.catalogue_sg_id 
    from_port         = 27017
    protocol       = "tcp"
    to_port           = 27017
    type           = "ingress"
}

resource "aws_security_group_rule" "mongodb_user" {
    security_group_id = local.mongodb_sg_id
    source_security_group_id   = local.user_sg_id 
    from_port         = 27017
    protocol       = "tcp"
    to_port           = 27017
    type           = "ingress"
}

################# REDIS SG RULES ###################

resource "aws_security_group_rule" "redis_bastion" {
    security_group_id = local.redis_sg_id
    source_security_group_id   = local.bastion_sg_id 
    from_port         = 22
    protocol       = "tcp"
    to_port           = 22
    type           = "ingress"
}

resource "aws_security_group_rule" "redis_user" {
    security_group_id = local.redis_sg_id
    source_security_group_id   = local.user_sg_id 
    from_port         = 6379
    protocol       = "tcp"
    to_port           = 6379
    type           = "ingress"
}

resource "aws_security_group_rule" "redis_cart" {
    security_group_id = local.redis_sg_id
    source_security_group_id   = local.cart_sg_id 
    from_port         = 6379
    protocol       = "tcp"
    to_port           = 6379
    type           = "ingress"
}

############## mysql SG rules #########################

resource "aws_security_group_rule" "mysql_bastion" {
    security_group_id = local.mysql_sg_id
    source_security_group_id   = local.bastion_sg_id 
    from_port         = 22
    protocol       = "tcp"
    to_port           = 22
    type           = "ingress"
}

resource "aws_security_group_rule" "mysql_shipping" {
    security_group_id = local.mysql_sg_id
    source_security_group_id   = local.shipping_sg_id 
    from_port         = 3306
    protocol       = "tcp"
    to_port           = 3306
    type           = "ingress"
}

############### rabbitmq SG rules ###############

resource "aws_security_group_rule" "rabbitmq_bastion" {
    security_group_id = local.rabbitmq_sg_id
    source_security_group_id   = local.bastion_sg_id 
    from_port         = 22
    protocol       = "tcp"
    to_port           = 22
    type           = "ingress"
}

resource "aws_security_group_rule" "rabbitmq_payment" {
    security_group_id = local.rabbitmq_sg_id
    source_security_group_id   = local.payment_sg_id 
    from_port         = 5672
    protocol       = "tcp"
    to_port           = 5672
    type           = "ingress"
}

############## catalogue SG rules ###############

resource "aws_security_group_rule" "catalogue_bastion" {
    security_group_id = local.catalogue_sg_id
    source_security_group_id   = local.bastion_sg_id 
    from_port         = 22
    protocol       = "tcp"
    to_port           = 22
    type           = "ingress"
}

resource "aws_security_group_rule" "catalogue_backend_alb" {
  type              = "ingress"
  security_group_id = local.catalogue_sg_id
  source_security_group_id = local.backend_alb_sg_id
  from_port         = 8080
  protocol          = "tcp"
  to_port           = 8080
}

resource "aws_security_group_rule" "user_bastion" {
    security_group_id = local.user_sg_id
    source_security_group_id   = local.bastion_sg_id 
    from_port         = 22
    protocol       = "tcp"
    to_port           = 22
    type           = "ingress"
}

resource "aws_security_group_rule" "user_backend_alb" {
  type              = "ingress"
  security_group_id = local.user_sg_id
  source_security_group_id = local.backend_alb_sg_id
  from_port         = 8080
  protocol          = "tcp"
  to_port           = 8080
}

resource "aws_security_group_rule" "cart_bastion" {
    security_group_id = local.cart_sg_id
    source_security_group_id   = local.bastion_sg_id 
    from_port         = 22
    protocol       = "tcp"
    to_port           = 22
    type           = "ingress"
}

resource "aws_security_group_rule" "cart_backend_alb" {
  type              = "ingress"
  security_group_id = local.cart_sg_id
  source_security_group_id = local.backend_alb_sg_id
  from_port         = 8080
  protocol          = "tcp"
  to_port           = 8080
}

resource "aws_security_group_rule" "shipping_bastion" {
    security_group_id = local.shipping_sg_id
    source_security_group_id   = local.bastion_sg_id 
    from_port         = 22
    protocol       = "tcp"
    to_port           = 22
    type           = "ingress"
}

resource "aws_security_group_rule" "shipping_backend_alb" {
  type              = "ingress"
  security_group_id = local.shipping_sg_id
  source_security_group_id = local.backend_alb_sg_id
  from_port         = 8080
  protocol          = "tcp"
  to_port           = 8080
}

resource "aws_security_group_rule" "payment_bastion" {
    security_group_id = local.payment_sg_id
    source_security_group_id   = local.bastion_sg_id 
    from_port         = 22
    protocol       = "tcp"
    to_port           = 22
    type           = "ingress"
}

resource "aws_security_group_rule" "payment_backend_alb" {
  type              = "ingress"
  security_group_id = local.payment_sg_id
  source_security_group_id = local.backend_alb_sg_id
  from_port         = 8080
  protocol          = "tcp"
  to_port           = 8080
}
#################### enabling port 8080 between payment and shipping #############
resource "aws_security_group_rule" "payment_shipping" {
  type              = "ingress"
  security_group_id = local.payment_sg_id
  source_security_group_id = local.shipping_sg_id
  from_port         = 8080
  protocol          = "tcp"
  to_port           = 8080
}

##### Backend ALB SG Rules #####
resource "aws_security_group_rule" "backend_alb_bastion" {
  type              = "ingress"
  security_group_id = local.backend_alb_sg_id
  source_security_group_id = local.bastion_sg_id
  from_port         = 80
  protocol          = "tcp"
  to_port           = 80
}

resource "aws_security_group_rule" "backend_alb_frontend" {
  type              = "ingress"
  security_group_id = local.backend_alb_sg_id
  source_security_group_id = local.frontend_sg_id
  from_port         = 80
  protocol          = "tcp"
  to_port           = 80
}

resource "aws_security_group_rule" "backend_alb_cart" {
  type              = "ingress"
  security_group_id = local.backend_alb_sg_id
  source_security_group_id = local.cart_sg_id
  from_port         = 80
  protocol          = "tcp"
  to_port           = 80
}

resource "aws_security_group_rule" "backend_alb_shipping" {
  type              = "ingress"
  security_group_id = local.backend_alb_sg_id
  source_security_group_id = local.shipping_sg_id
  from_port         = 80
  protocol          = "tcp"
  to_port           = 80
}

resource "aws_security_group_rule" "backend_alb_payment" {
  type              = "ingress"
  security_group_id = local.backend_alb_sg_id
  source_security_group_id = local.payment_sg_id
  from_port         = 80
  protocol          = "tcp"
  to_port           = 80
}

##### Frontend SG Rules #####

resource "aws_security_group_rule" "frontend_bastion" {
  type              = "ingress"
  security_group_id = local.frontend_sg_id
  source_security_group_id = local.bastion_sg_id
  from_port         = 22
  protocol          = "tcp"
  to_port           = 22
}

resource "aws_security_group_rule" "frontend_frontend_alb" {
  type              = "ingress"
  security_group_id = local.frontend_sg_id
  source_security_group_id = local.frontend_alb_sg_id
  from_port         = 80
  protocol          = "tcp"
  to_port           = 80
}


##### Frontend ALB SG RUles #####
resource "aws_security_group_rule" "frontend_alb_public" {
  type              = "ingress"
  security_group_id = local.frontend_alb_sg_id
  cidr_blocks = ["0.0.0.0/0"]
  from_port         = 443
  protocol          = "tcp"
  to_port           = 443
}

##### Bastion SG Rules #####
resource "aws_security_group_rule" "bastion_laptop" {
  type              = "ingress"
  security_group_id = local.bastion_sg_id
  cidr_blocks = ["0.0.0.0/0"]
  from_port         = 22
  protocol          = "tcp"
  to_port           = 22
}































