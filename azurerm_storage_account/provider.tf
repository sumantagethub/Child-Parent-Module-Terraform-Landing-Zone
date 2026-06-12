terraform{
    required_providers{
        azurerm={
        source="hasicorp/azurerm"
        version="4.75.0" 
        }
    }
}

provider "azurerm"{
    features{}
}