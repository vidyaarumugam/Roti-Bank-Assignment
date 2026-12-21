class City {

  final String name;
  final String image;
  final String country;

  City({this.name,this.country,this.image});

  static List<City> allCities()
  {
    var lstOfCities = new List<City>();

    lstOfCities.add(new City(name:"Lahore" ,country: "Pakistan" ,image: "lahore.png"));
    lstOfCities.add(new City(name:"Delhi",country: "India",image: "delhi.png"));
    lstOfCities.add(new City(name:"London",country: "Britain",image: "london.png"));
    lstOfCities.add(new City(name:"Vancouver",country: "Canada",image: "vancouver.png"));
    lstOfCities.add(new City(name:"New York",country: "USA",image: "newyork.png"));
    lstOfCities.add(new City(name:"Paris",country: "France",image: "paris.png"));
    lstOfCities.add(new City(name:"Berlin",country: "Germany",image: "berlin.png"));
    lstOfCities.add(new City(name:"Beijing" ,country: "China" ,image: "beijing.png"));
    lstOfCities.add(new City(name:"Tokyo",country: "Japan",image: "tokyo.png"));
    lstOfCities.add(new City(name:"Canberra",country: "Australia",image: "canberra.png"));
    lstOfCities.add(new City(name:"Brazilia",country: "Brazil",image: "brazilia.png"));
    lstOfCities.add(new City(name:"Rome",country: "Italy",image: "rome.png"));
    lstOfCities.add(new City(name:"Kuala Lumpur",country: "Malaysia",image: "kuala.png"));
    lstOfCities.add(new City(name:"Amsterdam",country: "Netherlands",image: "amsterdam.png"));
    lstOfCities.add(new City(name:"Moscow",country: "Russia",image: "moscow.png"));

    return lstOfCities;
  }
}