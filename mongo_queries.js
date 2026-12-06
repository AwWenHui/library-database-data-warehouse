
// Green Grass Library - MongoDB Aggregation Queries

// Query 1: Find books with more than 400 loans
db.Book.aggregate([ 
{ $match: { LoanCount: { $gt: 400 } } }, 
{ $project: { _id: 0, Title: 1, Genre: 1, LoanCount: 1 } }, 
{ $sort: { LoanCount: -1 } }
]);

// Query 2: Find genres with more than 50 books
// and an average loan count above 70
db.Book.aggregate([
  {$group: {
      _id: "$Genre",
      NumberOfBooks: { $sum: 1 },
      AverageLoanCount: { $avg: "$LoanCount" }}},
  {$match: {
      NumberOfBooks: { $gt: 50 },
      AverageLoanCount: { $gt: 70 }
    } },
  { $sort: { AverageLoanCount: -1}
  },
  {$project: {_id: 0, Genre: "$_id",
      NumberOfBooks: 1,
      AverageLoanCount: 1}}
]);
