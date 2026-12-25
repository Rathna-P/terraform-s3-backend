terraform{
    backend "s3"{

        bucket="rathna-terraform-state-2026"
        key="terraform/terraform.tfstate"
        region="ap-south-1"
        encrypt=true
        use_lockfile=true
        
    }
}