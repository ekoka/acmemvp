class HttpError implements Exception {
    final String message;

    HttpError(this.message);
        
    @override toString() {
        return message;
    }
}

class Http404 extends HttpError {
    const errCode = 404;
    const errDesc = 'Not Found';
    
   Http404(message) : super(message);
}

class Http404 extends HttpError {
    const errCode = 404;
    const errDesc = 'Not Found';
    
   Http404(message) : super(message);
}
