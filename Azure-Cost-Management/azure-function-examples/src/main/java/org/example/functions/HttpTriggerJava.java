package org.example.functions;

import com.microsoft.azure.functions.*;
import com.microsoft.azure.functions.annotation.*;

public class HttpTriggerJava {

    @FunctionName("HttpTriggerJava")
    public HttpResponseMessage run(
            @HttpTrigger(
                    name = "req",
                    methods = {HttpMethod.GET},
                    authLevel = AuthorizationLevel.ANONYMOUS
            ) HttpRequestMessage<String> request,
            ExecutionContext context) {

        context.getLogger().info("My first POST request arrived!");

        return request.createResponseBuilder(HttpStatus.OK)
                .body("Hello! My Azure Function is working.")
                .build();
    }
}