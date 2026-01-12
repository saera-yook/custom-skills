package {{BASE_PACKAGE}}.api.dto;

import jakarta.validation.constraints.NotBlank;

public record {{Domain}}CreateRequest(
        @NotBlank(message = "{{domain}} name must not be blank")
        String name
) {

}
