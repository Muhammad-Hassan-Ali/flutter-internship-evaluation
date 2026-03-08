import "dart:io";



void runDay2() {
  Library library = Library(books: [], members: []);

  List <Book> books = [];
  books.add(Book(id: 01, title: "Programming Fundamentals", author: "Donald Knuth", borrowed: false));
  books.add(Book(id: 02, title: "Introduction to Algorithms", author: "Thomas H. Cormen", borrowed: false));
  books.add(Book(id: 03, title: "Data Structures and Algorithms", author: "Michael T. Goodrich", borrowed: false));
  books.add(Book(id: 04, title: "Object-Oriented Design", author: "Erich Gamma", borrowed: false));
  books.add(Book(id: 05, title: "Software Engineering", author: "Ian Sommerville", borrowed: false));
  books.add(Book(id: 06, title: "Computer Networks", author: "Andrew S. Tanenbaum", borrowed: false));
  books.add(Book(id: 07, title: "Database Systems", author: "Ramez Elmasri", borrowed: false));
  books.add(Book(id: 08, title: "Operating Systems", author: "Peter Galvin", borrowed: false));
  books.add(Book(id: 09, title: "Computer Architecture", author: "David A. Patterson", borrowed: false));
  books.add(Book(id: 10, title: "Machine Learning", author: "Tom M. Mitchell", borrowed: false));


  for (var book in books) {
    library.addBook(book);
  }

  List <Member> members = [];
  members.add(Member(id: 543, name: "Hassan", borrowedBooks: []));
  members.add(Member(id: 517, name: "Abdullah", borrowedBooks: []));
  members.add(Member(id: 593, name: "Haseeb", borrowedBooks: []));
  members.add(Member(id: 568, name: "Arslan", borrowedBooks: []));

  for (var member in members) {
    library.addMember(member);
  }

  library.borrowBook(01, 543);
  library.borrowBook(10, 517);
  library.borrowBook(02, 593);
  library.borrowBook(04, 543);
  library.borrowBook(06, 517);
  library.borrowBook(08, 517);

  library.listavailablebooks();
  library.listBooksBorrowedByMember(517);
  library.returnBook(06);
  library.listavailablebooks();
  library.listBooksBorrowedByMember(517);



}



class Book{
  final int id;
  final String title;
  final String author;
  bool borrowed;

  Book({
    required this.id,
    required this.title,
    required this.author,
    required this.borrowed});

}

class Member{
  final int id;
  final String name;
  List <Book> borrowedBooks = [];

  Member({
    required this.id,
    required this.name,
    required this.borrowedBooks});

}



class Library{
  final List<Book> books;
  final List<Member> members;

  Library({
    required this.books,
    required this.members});

  void addBook(Book book){
    books.add(book);
  }

  void addMember(Member member){
    members.add(member);
  }

  void borrowBook(int bookId, int memberId){
    Book book = books.firstWhere((book) => book.id == bookId);
    Member member = members.firstWhere((member) => member.id == memberId);
    book.borrowed = true;
    member.borrowedBooks.add(book);
  }

  void returnBook(int bookId){
    Book book = books.firstWhere((book) => book.id == bookId);
    book.borrowed = false;
    Member member = members.firstWhere((member) => member.borrowedBooks.contains(book));
    member.borrowedBooks.remove(book);
  }

  void listavailablebooks(){
    List<Book> availableBooks = books.where((book) => book.borrowed == false).toList();
    print("Avaiilable Books: ");
    availableBooks.forEach((book) => print(book.title));
  }

  void listBooksBorrowedByMember(int memberId){
    Member member = members.firstWhere((member) => member.id == memberId);
    print("Borrowed Books: ");
    member.borrowedBooks.forEach((book) => print(book.title));

  }

}




