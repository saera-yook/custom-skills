# Test patterns (CRUD)

## Service unit test (Mockito)
- Mock `JpaRepository`, stub `save`

```java
@ExtendWith(MockitoExtension.class)
class ExampleServiceTest {

    @Mock
    private ExampleRepository exampleRepository;

    @InjectMocks
    private ExampleService exampleService;

    @Test
    void createsEntityAndReturnsId() {
        when(exampleRepository.save(any(Example.class)))
                .thenReturn(new Example(10L, "sample"));

        final Long id = exampleService.createExample("sample");

        assertThat(id).isEqualTo(10L);
    }
}
```

## Controller test (WebMvcTest + MockBean)
- `@WebMvcTest`, `@MockBean`, import `GlobalExceptionHandler`

```java
@WebMvcTest(controllers = ExampleController.class)
@Import(GlobalExceptionHandler.class)
class ExampleControllerTest {

    @Autowired
    private MockMvc mockMvc;

    @Autowired
    private ObjectMapper objectMapper;

    @MockBean
    private ExampleService exampleService;

    @Test
    void returnsCreatedWhenRequestIsValid() throws Exception {
        when(exampleService.createExample("sample")).thenReturn(1L);

        mockMvc.perform(post("/api/examples")
                        .contentType(MediaType.APPLICATION_JSON)
                        .content(objectMapper.writeValueAsString(new RequestBody("sample"))))
                .andExpect(status().isCreated())
                .andExpect(content().json("{\"exampleId\":1}"));
    }

    private record RequestBody(String name) {

    }
}
```
