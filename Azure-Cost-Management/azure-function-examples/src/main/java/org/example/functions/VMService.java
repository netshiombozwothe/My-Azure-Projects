package org.example.functions;

import com.azure.resourcemanager.AzureResourceManager;
import com.azure.resourcemanager.compute.models.VirtualMachine;

public class VMService {

    public static String deallocateVM() {
        AzureResourceManager azure = AzureConnection.connect();
        VirtualMachine vm = azure.virtualMachines().getByResourceGroup("rg1", "vm1");

        if (vm == null) {
            throw new IllegalArgumentException("VM Was Not Found!");
        }
        vm.deallocate();
        return "VM Deallocated Successfully";
    }
}