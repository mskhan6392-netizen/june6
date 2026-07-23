module "rg" {
  source          = "../child/RG"
  resource_groups = var.khan1
}
module "vnet" {
  depends_on       = [module.rg]
  source           = "../child/VNET"
  virtual_networks = var.khan2
}

module "snet" {
  depends_on = [module.vnet]
  source     = "../child/Subnet"
  subnets    = var.khan3
}

module "pip" {
  depends_on = [module.rg]
  source     = "../child/PIP"
  public-ips = var.khan4
}
module "nic" {
  depends_on         = [module.pip, module.snet]
  source             = "../child/NIC"
  network-interfaces = var.khan5
}
module "vm" {
  depends_on       = [module.nic]
  source           = "../child/VM"
  virtual-machines = var.khan6

}