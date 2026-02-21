package domain;

public class Manufacturer {
    private long id;
    private String name;           // Название
    private String country;        // Страна
    private String contactPerson;  // Контактное лицо
    private String phone;          // Телефон
    
    public Manufacturer() {}
    
    public Manufacturer(long id, String name, String country, 
                        String contactPerson, String phone) {
        this.id = id;
        this.name = name;
        this.country = country;
        this.contactPerson = contactPerson;
        this.phone = phone;
    }
    
    // Геттеры и сеттеры
    public long getId() { return id; }
    public void setId(long id) { this.id = id; }
    
    public String getName() { return name; }
    public void setName(String name) { this.name = name; }
    
    public String getCountry() { return country; }
    public void setCountry(String country) { this.country = country; }
    
    public String getContactPerson() { return contactPerson; }
    public void setContactPerson(String contactPerson) { this.contactPerson = contactPerson; }
    
    public String getPhone() { return phone; }
    public void setPhone(String phone) { this.phone = phone; }
}