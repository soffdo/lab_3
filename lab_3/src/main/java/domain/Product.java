package domain;

public class Product {
    private long id;
    private String name;        // Наименование
    private String size;         // Размер
    private double weight;       // Вес
    
    public Product() {}
    
    public Product(long id, String name, String size, double weight) {
        this.id = id;
        this.name = name;
        this.size = size;
        this.weight = weight;
    }
    
    // Геттеры и сеттеры
    public long getId() { return id; }
    public void setId(long id) { this.id = id; }
    
    public String getName() { return name; }
    public void setName(String name) { this.name = name; }
    
    public String getSize() { return size; }
    public void setSize(String size) { this.size = size; }
    
    public double getWeight() { return weight; }
    public void setWeight(double weight) { this.weight = weight; }
}