module "product"{
    source = "../online-boutique"
    name = "product"
    priority = 10

}
module "cart"{
    source = "../online-boutique"
    name = "cart"
    priority = 20

}
module "currency"{
    source = "../online-boutique"
    name = "currency"
    priority = 30

}
module "shipping"{
    source = "../online-boutique"
    name = "shipping"
    priority = 40

}
module "recommendation"{
    source = "../online-boutique"
    name = "recommendation"
    priority = 50

}
module "payment"{
    source = "../online-boutique"
    name = "payment"
    priority = 60

}
module "email"{
    source = "../online-boutique"
    name = "email"
    priority = 70

}
module "checkout"{
    source = "../online-boutique"
    name = "checkout"
    priority = 80

}
module "frontend"{
    source = "../online-boutique"
    name = "frontend"
    priority = 90

}