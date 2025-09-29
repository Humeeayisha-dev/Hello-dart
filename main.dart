
class Book {
  String title;
  String author;
  int year;
  bool isBorrowed;
  Book(this .title, this.author, this.year, {this isBorrowed =false});
  void borrowBook(){
    if(isBorrowed){
       throw Exception("sorry,'$title'  is already borrowed!");
    }
    isBorrowed =true;
  }
  void returnBook(){
 isBorrowed=false;
  }
}
class Library{
  List<Book> books =[];
  void addBook(Book book){
    books.add(book);
  }
  List<Book> searchByTitle(String keyword){
    List<Book> results =[];
    for(var book in books) {
      if
      (book.title.toLowerCase().contains(keyword.toLowerCase())){
        results.add(book);
      }
    }
    return results;
  }

  List<Book> listAvailableBooks(){
List<Book> available =[];
for (var book in books){
if(!book.isBorrowed){
  available.add(book);
}
  }
  return available;
}
}


