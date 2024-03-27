import 'package:flutter/material.dart';
import 'package:provider/provider.dart';


//import 'package:acmemvp/utils/forms.dart' as frm;


class AthleteHomeScreen extends StatefulWidget {
  // final String title;
  // final double price;

  // ProductDetailScreen(this.title, this.price);
  static const route = '/athlete/home';
    
    AthleteHomeScreen();

  @override
  _AthelteHomeScreenState createState() => _AthelteHomeScreenState();
}

class _AthelteHomeScreenState extends State<AthleteHomeScreen> {
  final _priceFocusNode = FocusNode();
  final _descriptionFocusNode = FocusNode();
  final _imageUrlController = TextEditingController();
  final _imageUrlFocusNode = FocusNode();
  final _form = GlobalKey<FormState>();
    final title = 'Athlete';
  //var _editedProduct = Product(
  //  id: null,
  //  title: '',
  //  price: 0,
  //  description: '',
  //  imageUrl: '',
  //);
  var _initValues = {
    'firstname': "",
    'lastname': "",
    'dob': "",
    'summary': "",
    // 'imageUrl': _editedProduct.imageUrl,
    'imageUrl': '',
  };
  var _isInit = true;
  var _isLoading = false;

  @override
  void initState() {
    _imageUrlFocusNode.addListener(_updateImageUrl);
    super.initState();
  }

  @override
  void didChangeDependencies() {
    if (_isInit) {
      //final productId = ModalRoute.of(context).settings.arguments as String;
      final productId = '982wio';
      if (productId != null) {
        //_editedProduct =
        //    Provider.of<Products>(context, listen: false).findById(productId);
        _initValues = {
          'firstname': "N'Golo",
          'lastname': "Kante",
          'dob': "",
          'summary': "",
          // 'imageUrl': _editedProduct.imageUrl,
          'imageUrl': '',
        };
        //_imageUrlController.text = _editedProduct.imageUrl;
        _imageUrlController.text = 'https://sportslightmedia.com/wp-content/uploads/2021/05/ngolo-kante-wolverhampton-wanderers-v-chelsea-premier-league-2020-scaled.jpg';
      }
    }
    _isInit = false;
    super.didChangeDependencies();
  }

  @override
  void dispose() {
    _imageUrlFocusNode.removeListener(_updateImageUrl);
    _priceFocusNode.dispose();
    _descriptionFocusNode.dispose();
    _imageUrlController.dispose();
    _imageUrlFocusNode.dispose();
    super.dispose();
  }

  void _updateImageUrl() {
    if (!_imageUrlFocusNode.hasFocus) {
      if ((!_imageUrlController.text.startsWith('http') &&
              !_imageUrlController.text.startsWith('https')) ||
          (!_imageUrlController.text.endsWith('.png') &&
              !_imageUrlController.text.endsWith('.jpg') &&
              !_imageUrlController.text.endsWith('.jpeg'))) {
        return;
      }
      setState(() {});
    }
  }

  Future<void> _saveForm() async {
      final _state = _form.currentState;
      if ( _state == null) {
          return;
      }
    final isValid = _state.validate();
    if (!isValid) {
      return;
    }
    if (_state == null){
        return;
    }
    _state.save();
    setState(() {
      _isLoading = true;
    });
    try {
    //await Provider.of<Products>(context, listen: false)
    //    .addProduct(_editedProduct);
        throw Exception('There was an error');
    } catch (error) {
    await showDialog(
        context: context,
        builder: (ctx) => AlertDialog(
            title: Text('An error occurred!'),
            content: Text('Something went wrong.'),
            actions: <Widget>[
                FlatButton(
                child: Text('Okay'),
                onPressed: () {
                    Navigator.of(ctx).pop();
                },
                )
            ],
            ),
    );
    }
      // finally {
      //   setState(() {
      //     _isLoading = false;
      //   });
      //   Navigator.of(context).pop();
      // }
    setState(() {
      _isLoading = false;
    });
    Navigator.of(context).pop();
    // Navigator.of(context).pop();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('Edit Profile'),
        actions: <Widget>[
          IconButton(
            icon: Icon(Icons.save),
            onPressed: _saveForm,
          ),
        ],
      ),
      body: _isLoading
          ? Center(
              child: CircularProgressIndicator(),
            )
          : Padding(
              padding: const EdgeInsets.all(16.0),
              child: Form(
                key: _form,
                child: ListView(
                  children: <Widget>[
                    TextFormField(
                      initialValue: _initValues['firstname'],
                      decoration: InputDecoration(labelText: 'First name'),
                      textInputAction: TextInputAction.next,
                      onFieldSubmitted: (_) {
                        FocusScope.of(context).requestFocus(_priceFocusNode);
                      },
                      validator: (value) {
                        if (value == null || value.isEmpty) {
                          return 'Please enter your first name.';
                        }
                        return null;
                      },
                      onSaved: (value) {
                        //_editedProduct = Product(
                        //    title: value,
                        //    price: _editedProduct.price,
                        //    description: _editedProduct.description,
                        //    imageUrl: _editedProduct.imageUrl,
                        //    id: _editedProduct.id,
                        //    isFavorite: _editedProduct.isFavorite);
                      },
                    ),
                    TextFormField(
                      initialValue: _initValues['lastname'],
                      decoration: InputDecoration(labelText: 'Last name'),
                      textInputAction: TextInputAction.next,
                      keyboardType: TextInputType.number,
                      focusNode: _priceFocusNode,
                      onFieldSubmitted: (_) {
                        FocusScope.of(context)
                            .requestFocus(_descriptionFocusNode);
                      },
                      validator: (value) {
                        if (value==null || value.isEmpty) {
                          return 'Please enter your last name.';
                        }
                        return null;
                      },
                      onSaved: (value) {
                        //_editedProduct = Product(
                        //    title: _editedProduct.title,
                        //    price: double.parse(value),
                        //    description: _editedProduct.description,
                        //    imageUrl: _editedProduct.imageUrl,
                        //    id: _editedProduct.id,
                        //    isFavorite: _editedProduct.isFavorite);
                      },
                    ),
                    TextFormField(
                      initialValue: _initValues['description'],
                      decoration: InputDecoration(labelText: 'Description'),
                      maxLines: 3,
                      keyboardType: TextInputType.multiline,
                      focusNode: _descriptionFocusNode,
                      validator: (value) {
                        if (value==null) {
                          return 'Please enter a description.';
                        }
                        if (value.isEmpty) {
                          return 'Please enter a description.';
                        }
                        if (value.length < 10) {
                          return 'Should be at least 10 characters long.';
                        }
                        return null;
                      },
                      onSaved: (value) {
                        //_editedProduct = Product(
                        //  title: _editedProduct.title,
                        //  price: _editedProduct.price,
                        //  description: value,
                        //  imageUrl: _editedProduct.imageUrl,
                        //  id: _editedProduct.id,
                        //  isFavorite: _editedProduct.isFavorite,
                        //);
                      },
                    ),
                    Row(
                      crossAxisAlignment: CrossAxisAlignment.end,
                      children: <Widget>[
                        Container(
                          width: 100,
                          height: 100,
                          margin: EdgeInsets.only(
                            top: 8,
                            right: 10,
                          ),
                          decoration: BoxDecoration(
                            border: Border.all(
                              width: 1,
                              color: Colors.grey,
                            ),
                          ),
                          child: _imageUrlController.text.isEmpty
                              ? Text('Enter a URL')
                              : FittedBox(
                                  child: Image.network(
                                    _imageUrlController.text,
                                    fit: BoxFit.cover,
                                  ),
                                ),
                        ),
                        Expanded(
                          child: TextFormField(
                            decoration: InputDecoration(labelText: 'Image URL'),
                            keyboardType: TextInputType.url,
                            textInputAction: TextInputAction.done,
                            controller: _imageUrlController,
                            focusNode: _imageUrlFocusNode,
                            onFieldSubmitted: (_) {
                              _saveForm();
                            },
                            validator: (value) {
                              if (value==null) {
                                return 'Please enter an image URL.';
                              }
                            if(value.isEmpty) {
                                return 'Please enter an image URL.';
                              }
                              if (!(value.startsWith('http')) &&
                                  !(value.startsWith('https'))) {
                                return 'Please enter a valid URL.';
                              }
                              if (!(value.endsWith('.png')) &&
                                  !(value.endsWith('.jpg')) &&
                                  !(value.endsWith('.jpeg'))) {
                                return 'Please enter a valid image URL.';
                              }
                              return null;
                            },
                            onSaved: (value) {
                              //_editedProduct = Product(
                              //  title: _editedProduct.title,
                              //  price: _editedProduct.price,
                              //  description: _editedProduct.description,
                              //  imageUrl: value,
                              //  id: _editedProduct.id,
                              //  isFavorite: _editedProduct.isFavorite,
                              //);
                            },
                          ),
                        ),
                      ],
                    ),
                  ],
                ),
              ),
            ),
    );
  }
}
