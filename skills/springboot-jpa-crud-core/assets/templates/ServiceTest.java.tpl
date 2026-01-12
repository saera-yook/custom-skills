package {{BASE_PACKAGE}}.application;

import static org.assertj.core.api.Assertions.assertThat;
import static org.mockito.ArgumentMatchers.any;
import static org.mockito.Mockito.when;

import {{BASE_PACKAGE}}.domain.{{domain}}.{{Domain}};
import {{BASE_PACKAGE}}.domain.{{domain}}.{{Domain}}Repository;
import org.junit.jupiter.api.Test;
import org.junit.jupiter.api.extension.ExtendWith;
import org.mockito.InjectMocks;
import org.mockito.Mock;
import org.mockito.junit.jupiter.MockitoExtension;

@ExtendWith(MockitoExtension.class)
class {{Domain}}ServiceTest {

    @Mock
    private {{Domain}}Repository {{domain}}Repository;

    @InjectMocks
    private {{Domain}}Service {{domain}}Service;

    @Test
    void creates{{Domain}}AndReturnsId() {
        when({{domain}}Repository.save(any({{Domain}}.class)))
                .thenReturn(new {{Domain}}(10L, "sample"));

        final Long {{domain}}Id = {{domain}}Service.create{{Domain}}("sample");

        assertThat({{domain}}Id).isEqualTo(10L);
    }
}
