class PaginationStateModel {
  int page;
  int perPage;
  bool hasNext;

  PaginationStateModel.fromJson(Map<String, dynamic> json)
    : page =  json['page'],
      perPage = json['per_page'],
      hasNext = json['has_next'];

  PaginationStateModel updateFromJson(Map<String, dynamic> json) {
    this.page =  json['page'] ?? page;
    this.perPage = json['per_page'] ?? perPage;
    this.hasNext = json['has_next'] ?? hasNext;
    return this;
  }
}
