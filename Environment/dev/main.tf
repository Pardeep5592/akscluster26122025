module "rgmodule" {
  source = "../../module/resource"
  rgs    = var.rgs

}
module "vnetmodule" {
  source     = "../../module/networking"
  depends_on = [module.rgmodule]
  vnets      = var.vnets

}

module "acrmodule" {

  source     = "../../module/ACR"
  depends_on = [module.rgmodule]
  acrs       = var.acrs
}

module "aksmodule" {
  source     = "../../module/AKS"
  depends_on = [module.rgmodule, module.acrmodule]
  aks        = var.aks

}
