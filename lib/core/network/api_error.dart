class ApiError{final String message;
  final int? statusCode;

  ApiError({required this.message, required this.statusCode});
@override
  String toString() {return 'error is :$message ,Status Code is $statusCode';}

}