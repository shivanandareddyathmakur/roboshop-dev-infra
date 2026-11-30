# module "components" {
#     source = "../../terraform-roboshop-components"
#     component = var.component
#     rule_priority = var.rule_priority
# }
# 

module "components" {
    #source = "../../terraform-roboshop-components"
    for_each = var.components
    source = "git::https://github.com/daws-86s/terraform-roboshop-components.git?ref=main"
    component = each.key
    rule_priority = each.value.rule_priority

}


