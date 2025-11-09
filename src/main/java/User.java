public class User {
    private int id;
    private String name;
    private String color;

    // Constructor
    public User(int id, String name, String color) {
        this.id = id;
        this.name = name;
        this.color = color;
    }

    // Getters (required for JSP)
    public int getId() { return id; }
    public String getName() { return name; }
    public String getColor() { return color; }
}