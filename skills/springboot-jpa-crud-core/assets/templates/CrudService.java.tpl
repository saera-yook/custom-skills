package {{BASE_PACKAGE}}.application;

import {{BASE_PACKAGE}}.domain.{{domain}}.{{Domain}};
import {{BASE_PACKAGE}}.domain.{{domain}}.{{Domain}}Repository;
import lombok.RequiredArgsConstructor;
import org.springframework.stereotype.Service;
import org.springframework.transaction.annotation.Transactional;

@Service
@RequiredArgsConstructor
public class {{Domain}}Service {

    private final {{Domain}}Repository {{domain}}Repository;

    @Transactional
    public Long create{{Domain}}(final String name) {
        final {{Domain}} saved = {{domain}}Repository.save(new {{Domain}}(name));
        return saved.getId();
    }
}
