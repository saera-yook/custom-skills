package {{BASE_PACKAGE}}.api;

import static org.mockito.Mockito.when;
import static org.springframework.test.web.servlet.request.MockMvcRequestBuilders.post;
import static org.springframework.test.web.servlet.result.MockMvcResultMatchers.content;
import static org.springframework.test.web.servlet.result.MockMvcResultMatchers.status;

import com.fasterxml.jackson.databind.ObjectMapper;
import {{BASE_PACKAGE}}.application.{{Domain}}Service;
import {{BASE_PACKAGE}}.common.exception.GlobalExceptionHandler;
import org.junit.jupiter.api.Test;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.boot.test.autoconfigure.web.servlet.WebMvcTest;
import org.springframework.boot.test.mock.mockito.MockBean;
import org.springframework.context.annotation.Import;
import org.springframework.http.MediaType;
import org.springframework.test.web.servlet.MockMvc;

@WebMvcTest(controllers = {{Domain}}Controller.class)
@Import(GlobalExceptionHandler.class)
class {{Domain}}ControllerTest {

    @Autowired
    private MockMvc mockMvc;

    @Autowired
    private ObjectMapper objectMapper;

    @MockBean
    private {{Domain}}Service {{domain}}Service;

    @Test
    void returnsCreatedWhenRequestIsValid() throws Exception {
        when({{domain}}Service.create{{Domain}}("sample")).thenReturn(1L);
        final RequestBody body = new RequestBody("sample");

        mockMvc.perform(post("/api/{{domain_plural}}")
                        .contentType(MediaType.APPLICATION_JSON)
                        .content(objectMapper.writeValueAsString(body)))
                .andExpect(status().isCreated())
                .andExpect(content().json("{\"{{domain}}Id\":1}"));
    }

    private record RequestBody(String name) {

    }
}
