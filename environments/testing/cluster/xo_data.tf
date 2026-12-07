data "xenorchestra_pool" "pool" {
  name_label = "xcpng-testing-1"
}

data "xenorchestra_sr" "local_storage" {
  name_label = var.xo_sr_vm_disk_name
  pool_id    = data.xenorchestra_pool.pool.id
}

data "xenorchestra_template" "template" {
  name_label = var.xo_vm_tpl_name
  pool_id    = data.xenorchestra_pool.pool.id
}