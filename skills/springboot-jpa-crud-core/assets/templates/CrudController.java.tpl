package {{BASE_PACKAGE}}.api;

import {{BASE_PACKAGE}}.api.dto.{{Domain}}CreateRequest;
import {{BASE_PACKAGE}}.api.dto.{{Domain}}CreateResponse;
import {{BASE_PACKAGE}}.application.{{Domain}}Service;
import jakarta.validation.Valid;
import lombok.RequiredArgsConstructor;
import org.springframework.http.HttpStatus;
import org.springframework.http.ResponseEntity;
import org.springframework.web.bind.annotation.PostMapping;
import org.springframework.web.bind.annotation.RequestBody;
import org.springframework.web.bind.annotation.RequestMapping;
import org.springframework.web.bind.annotation.RestController;

@RestController
@RequestMapping("/api/{{domain_plural}}")
@RequiredArgsConstructor
public class {{Domain}}Controller {

    private final {{Domain}}Service {{domain}}Service;

    @PostMapping
    public ResponseEntity<{{Domain}}CreateResponse> create{{Domain}}(@Valid @RequestBody final {{Domain}}CreateRequest request) {
        final Long {{domain}}Id = {{domain}}Service.create{{Domain}}(request.name());
        return ResponseEntity.status(HttpStatus.CREATED)
                .body(new {{Domain}}CreateResponse({{domain}}Id));
    }
}
