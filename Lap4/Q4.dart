//Q4
abstract interface class Borrowabled {
  void borrow(Member member, Book book);
  void returnItem(Member member, Book book);
}

class Book {
  String Name;
  bool isBorrowed = false;
  Book(this.Name);
}

class Member {
  String name;
  String id;
  Member(this.id, this.name);
}

class Librarian {
  bool test(Book book) {
    if (book.isBorrowed)
      return false;
    else
      return true;
  }
}

class Loan implements Borrowabled {
  Librarian librarian = Librarian();
  @override
  void borrow(Member member, Book book) {
    if (book.isBorrowed) {
      print('book is avliable');
    } else
      book.isBorrowed = true;
    print('${member.name} is borrowed ${book.Name}');
  }

  @override
  void returnItem(Member member, Book book) {
    book.isBorrowed = false;
    print('${member.name} is return ${book.Name}');
  }
}

void main() {
  Member member = Member('23810weklffffff', 'yasmeen');
  Borrowabled borrowabled = Loan();
  Book book = Book('flutter');
  borrowabled.borrow(member, book);
  borrowabled.returnItem(member, book);
}
