package org.example.functions;

import com.azure.identity.DefaultAzureCredentialBuilder;
import com.azure.resourcemanagement.AzureResourceManager;
import com.azure.management.profile.AzureProfile;
import com.azure.management.AzureEnviroment;

public class AzureConnection {

    public static AzureResourceManager connect(){
        var credential = new DefaultAzureCredentialBuilder().build();
        var profile = new AzureProfile(AzureEnviroment.AZURE);

        AzureResourceManager azure = AzureResourceManager.configure().authenticate(credential, profile).withDefaultSubscription();


        return azure;
    }
}
