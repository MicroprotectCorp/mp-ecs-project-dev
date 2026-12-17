variable "application_name" {}
variable "mp_project" {
  default = "zzl"
}
variable "mp_region" {
  default = "apne2"
}
variable "mp_environment" {
  default = "dev"
}
variable "vpc_id" {
  default = "vpc-0b359cce648812a01"
}
variable "subnet_ids" {
  default = ["subnet-05060cddc1856fd3e", "subnet-0fefc834c9152eab3"]
}
variable "cluster_arn" {
  default = "arn:aws:ecs:ap-northeast-2:480758641270:cluster/zzl-apne2-ecs-cluster-dev"
}
variable "need_loadbalancer" {
  type    = bool
  default = false
}
variable "loadbalancer_arn" {
  default = "arn:aws:elasticloadbalancing:ap-northeast-2:480758641270:loadbalancer/app/zzl-apne2-pub-alb-dev/a2be47b57b2b8e95"
}
variable "container_port" {
  default = 23215
}
variable "need_listener" {
  description = "Create the service's own listener on listener_port. Set false when the service is reached only through a host rule on the ALB's shared 443 listener, so no extra (plain HTTP) listener is opened."
  type        = bool
  default     = true
}
variable "listener_port" {
  default = 23215
}
variable "listener_protocol" {
  default = "HTTP"
}
variable "listener_ssl_policy" {
  default = null
}
variable "alb_certificate_arn" {
  default = null
}
variable "loadbalancer_sg" {
  default = "sg-06c7b94d84668555b"
}
variable "tg_health_check" {
  type = object({
    enabled             = bool
    healthy_threshold   = number
    interval            = number
    matcher             = string
    path                = string
    port                = string
    protocol            = string
    timeout             = number
    unhealthy_threshold = number
  })

  default = {
    enabled             = true
    healthy_threshold   = 5
    interval            = 30
    matcher             = "200"
    path                = "/actuator/health"
    port                = "traffic-port"
    protocol            = "HTTP"
    timeout             = 5
    unhealthy_threshold = 2
  }
}
variable "listener_rule_priority" {
  default = 99999
}
variable "management_sg" {
  type    = string
  default = "sg-04edef1bedb171c8a"
}
variable "ecs_sg_ingress_rules" {
  description = "List of ingress rules for the ECS security group"
  type = list(object({
    description      = string
    from_port        = number
    to_port          = number
    protocol         = string
    cidr_blocks      = list(string)
    ipv6_cidr_blocks = list(string)
    security_groups  = list(string)
    prefix_list_ids  = list(string)
  }))
  default = []
}

variable "circuit_breaker" {
  type    = bool
  default = false
}
variable "circuit_breaker_rollback" {
  type    = bool
  default = false
}

variable "enable_execute_command" {
  default = false
  type    = bool
}

variable "platform_version" {
  type    = string
  default = "LATEST"
}

variable "execution_role_arn" {
  type    = string
  default = null
}

variable "task_role_arn" {
  type    = string
  default = null
}

variable "tg_stickiness" {
  type = object({
    enabled         = bool
    type            = string
    cookie_duration = number
  })
  default = {
    enabled         = false
    type            = "lb_cookie"
    cookie_duration = 86400
  }
}

# 아래는 콘솔로 만든 기존 빌드·이미지를 그대로 쓰는 서비스에서만 지정한다(INFRA-9700 프론트 이관).
variable "container_name" {
  description = "null 이면 {project}-{region}-{application}-container-{environment}"
  type        = string
  default     = null
}

variable "task_cpu" {
  type    = string
  default = "1024"
}

variable "task_memory" {
  type    = string
  default = "3072"
}

variable "tg_port" {
  type    = number
  default = 80
}

variable "container_image" {
  description = "null 이면 모듈이 만든 ECR 의 init 태그"
  type        = string
  default     = null
}

variable "enc_key_secret" {
  description = "false 면 컨테이너에 ENC_KEY secret 을 넣지 않는다"
  type        = bool
  default     = true
}

# 서비스를 만들 때만 쓰인다(이후 desired_count 는 ignore_changes).
variable "desired_count" {
  type    = number
  default = 0
}
