import 'dart:convert';
import 'dart:math' as math;

import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:intl/intl.dart';
import 'package:timeago/timeago.dart' as timeago;
import 'lat_lng.dart';
import 'place.dart';
import 'uploaded_file.dart';
import '/backend/backend.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import '/backend/schema/structs/index.dart';
import '/backend/schema/enums/enums.dart';
import '/auth/firebase_auth/auth_util.dart';

bool regexPhone(String phone) {
  // Verificamos si el parámetro es null o está vacío
  if (phone == null || phone.isEmpty) {
    return false;
  }

  // Expresión regular para validar el número de teléfono
  final RegExp regex = RegExp(r'^\+[0-9]{10,}$');
  return regex.hasMatch(phone);
}

String getFirstWord(String value) {
  if (value.isEmpty) {
    return '';
  }

  // Eliminar espacios al inicio y al final, y reducir espacios múltiples entre palabras
  value = value.trim().replaceAll(RegExp(r'\s+'), ' ');

  // Obtener la primera palabra
  String primaryWord = value.split(' ')[0];

  // Retornar la primera palabra con la primera letra en mayúscula y el resto en minúscula
  return primaryWord[0].toUpperCase() + primaryWord.substring(1).toLowerCase();
}

DocumentReference convertIdContestEventInDocumentReference(
    String uidContestEvent) {
  // convertir un uid de un documento en una referencia
  return FirebaseFirestore.instance
      .collection('contestEvents')
      .doc(uidContestEvent);
}

String generateWhatsAppWinnerContestEvent(
  String whatsapp,
  String nameEvent,
  String nameParticipant,
  String? nameUser,
) {
  // Mensaje con saltos de línea incluidos
  String message = Uri.encodeComponent("Hola $nameParticipant,\n\n"
      "Gracias por participar en el evento *$nameEvent*.\n\n"
      "🎉 ¡Has sido seleccionado como uno de los premiados por *$nameParticipant*! 🎁\n\n"
      "Queremos coordinar contigo la entrega del premio. Por favor responde este mensaje para continuar.");

  // Construir la URL de WhatsApp con esquema whatsapp://send
  String url = "whatsapp://send?phone=$whatsapp&text=$message";

  return url;
}

List<DocumentReference> convertListIdSubcategoriesInListRefSubcategories(
  List<String> listSubcategoriesId,
  String categorieUid,
) {
  // Convertir lista de IDs en lista de referencias a la subcolección "subcategories"
  return listSubcategoriesId
      .map((id) => FirebaseFirestore.instance
          .collection('categories')
          .doc(categorieUid)
          .collection('subcategories')
          .doc(id))
      .toList();
}

DocumentReference convertIdBannerPublicityInDocumentReference(
    String uidBanner) {
  // convertir un uid de un documento en una referencia
  return FirebaseFirestore.instance
      .collection('imagesPublicity')
      .doc(uidBanner);
}

DocumentReference convertIdStoreInDocumentReference(String uidStore) {
  // convertir un uid de un documento en una referencia
  return FirebaseFirestore.instance.collection('stores').doc(uidStore);
}

String getFirstLetterName(String value) {
  if (value.isEmpty) {
    return '';
  }

  // Eliminar espacios al inicio y al final, y reducir múltiples espacios entre palabras a uno solo
  value = value.trim().replaceAll(RegExp(r'\s+'), ' ');

  // Dividir el valor en palabras
  List<String> words = value.split(' ');

  // Obtener la primera letra de la primera palabra
  String firstInitial = words[0][0].toUpperCase();

  // Obtener la primera letra de la segunda palabra, si existe
  String secondInitial = words.length > 1 ? words[1][0].toUpperCase() : '';

  // Concatenar ambas iniciales
  return firstInitial + secondInitial;
}

String getSecondWord(String value) {
  if (value.isEmpty) {
    return '';
  }

  // Eliminar espacios al inicio y al final, y reducir espacios múltiples entre palabras
  value = value.trim().replaceAll(RegExp(r'\s+'), ' ');

  // Dividir el texto en palabras
  List<String> words = value.split(' ');

  // Verificar si hay al menos dos palabras
  if (words.length < 2) {
    return '';
  }

  // Retornar la segunda palabra con la primera letra en mayúscula y el resto en minúscula
  String secondWord = words[1];
  return secondWord[0].toUpperCase() + secondWord.substring(1).toLowerCase();
}

bool? searchInList(
  String? textSearchFor,
  String? textSearchIn,
) {
  // Función auxiliar para remover acentos y diacríticos
  String removeDiacritics(String str) {
    const withDia = 'áéíóúÁÉÍÓÚ';
    const withoutDia = 'aeiouAEIOU';
    for (int i = 0; i < withDia.length; i++) {
      str = str.replaceAll(withDia[i], withoutDia[i]);
    }
    return str;
  }

  // Asegurarse de que los textos no sean nulos
  if (textSearchFor == null || textSearchIn == null) return false;

  // Convertir ambos textos a minúsculas y remover acentos antes de buscar
  String cleanSearchFor = removeDiacritics(textSearchFor.toLowerCase());
  String cleanSearchIn = removeDiacritics(textSearchIn.toLowerCase());

  // Realizar la búsqueda
  return cleanSearchIn.contains(cleanSearchFor);
}

String generateWhatsAppUrlProductOrder(
  String whatsapp,
  String nameStore,
  double total,
  String nameClient,
  String? address,
  String? additionalComment,
  List<DataItemCarStruct> products,
) {
  // Construimos el mensaje base con los campos obligatorios
  String message =
      "Hola, soy $nameClient. Estoy interesado en realizar el siguiente pedido desde *Parchemos* para la tienda *$nameStore*:";

  // Añadimos los productos al mensaje
  message += "\n\n*Productos solicitados:*";
  for (var product in products) {
    // Se añade el nombre del producto
    message += "\n- ${product.name}";
    // Se añade debajo el precio del producto formateado con el símbolo $
    message += "\n   Precio: \$${product.price.toStringAsFixed(2)}";
    // Se añade el comentario del producto si está disponible, después del precio
    if (product.comment != null && product.comment!.isNotEmpty) {
      message += "\n   Comentario: ${product.comment}";
    }
  }

  // Añadimos la dirección si está disponible
  if (address != null && address.isNotEmpty) {
    message += "\n\n*Dirección de entrega:* $address.";
  }

  // Añadimos el comentario adicional si está disponible
  if (additionalComment != null && additionalComment.isNotEmpty) {
    message += "\n\n*Comentario adicional:* $additionalComment.";
  }

  // Añadimos el total de la compra
  message += "\n\n*Total de la compra:* \$${total.toStringAsFixed(2)}.";

  // Codificamos el mensaje para que sea compatible con la URL
  String encodedMessage = Uri.encodeComponent(message);

  // Construimos la URL de WhatsApp con el esquema whatsapp://send
  String url = "whatsapp://send?phone=$whatsapp&text=$encodedMessage";

  return url;
}

List<String> unifyListImages(
  List<String> oldImages,
  List<String> newImages,
) {
  // Unificar las listas de imágenes
  return oldImages + newImages;
}

List<EventsRecord> filterAttractionsForSubcategorie(
  List<DocumentReference> subcategoriesSelected,
  List<EventsRecord> attractions,
) {
  // Si la lista de subcategorías seleccionadas está vacía, devolver todos los documentos
  if (subcategoriesSelected.isEmpty) {
    return attractions;
  }

  // Filtrar los documentos de stores que contengan alguna subcategoría seleccionada
  return attractions.where((attraction) {
    // Verificar si alguna subcategoría del store está en subcategoriesSelected
    return attraction.subcategories
        .any((subcategory) => subcategoriesSelected.contains(subcategory));
  }).toList();
}

List<DocumentReference> convertListIdCategoriesInListRefCategories(
    List<String> listCategoriesId) {
  // convertir lista de ids en lista de document reference
  return listCategoriesId
      .map((id) => FirebaseFirestore.instance.collection('categories').doc(id))
      .toList();
}

List<String> unifyListBlurHash(
  List<String> oldBlurHash,
  List<String> newBlurHash,
) {
  // Unificar las listas de imágenes
  return oldBlurHash + newBlurHash;
}

double? distanceBeetwenPoint(
  LatLng? point1,
  LatLng? point2,
) {
  // Verificar si alguno de los puntos es null, devolver 0.0 en ese caso
  if (point1 == null || point2 == null) {
    return 0.0;
  }

  // Constante del radio de la Tierra en kilómetros
  const r = 6373.0;

  // Convertir las coordenadas a radianes
  var lat1 = point1.latitude * math.pi / 180;
  var lon1 = point1.longitude * math.pi / 180;
  var lat2 = point2.latitude * math.pi / 180;
  var lon2 = point2.longitude * math.pi / 180;

  // Calcular la diferencia de latitud y longitud
  var dlat = lat2 - lat1;
  var dlon = lon2 - lon1;

  // Calcular la distancia usando la fórmula de Haversine
  var a = math.sin(dlat / 2) * math.sin(dlat / 2) +
      math.cos(lat1) * math.cos(lat2) * math.sin(dlon / 2) * math.sin(dlon / 2);
  var c = 2 * math.atan2(math.sqrt(a), math.sqrt(1 - a));

  return r * c;
}

String generateWhatsAppUrlServiceInterest(
  String whatsapp,
  String nameStore,
  String nameClient,
  String nameService,
) {
  // Construimos el mensaje base con los campos obligatorios
  String message =
      "Hola, soy $nameClient. Estoy interesado en el servicio *$nameService* que vi publicado en la tienda *$nameStore* a través de Parchemos. ¿Podrías darme más información?";

  // Codificamos el mensaje para que sea compatible con la URL
  String encodedMessage = Uri.encodeComponent(message);

  // Construimos la URL de WhatsApp con el esquema whatsapp://send
  String url = "whatsapp://send?phone=$whatsapp&text=$encodedMessage";

  return url;
}

String generateWhatsAppUrlAttraction(
  String whatsapp,
  String nameAttraction,
) {
  // El mensaje que queremos enviar
  String message = Uri.encodeComponent(
      "Hola, escribo desde la App de Parchemos ya que he visto información sobre $nameAttraction y me gustaría saber un poco más...");

  // Construimos la URL de WhatsApp con el esquema whatsapp://send
  String url = "whatsapp://send?phone=$whatsapp&text=$message";

  return url;
}

bool regexEmail(String? email) {
  if (email == null || email.isEmpty) {
    return false;
  }

  // Expresión regular para validar el formato de email
  final RegExp regex =
      RegExp(r'^[a-zA-Z0-9._%+-]+@[a-zA-Z0-9.-]+\.[a-zA-Z]{2,}$');

  // Comprobamos si el email cumple con el patrón
  return regex.hasMatch(email);
}

DateTime? convertStringToDateTime(String date) {
// Verificamos si el string de la fecha está vacío o null
  if (date.isEmpty) {
    return null;
  }

  try {
    // Dividimos la fecha en día, mes y año
    List<String> parts = date.split('/');

    if (parts.length != 3) {
      return null; // Si la fecha no tiene exactamente 3 partes (DD/MM/YYYY), es inválida
    }

    // Convertimos cada parte a int
    int day = int.parse(parts[0]);
    int month = int.parse(parts[1]);
    int year = int.parse(parts[2]);

    // Creamos el objeto DateTime
    return DateTime(year, month, day);
  } catch (e) {
    // Si ocurre algún error en la conversión, devolvemos null
    return null;
  }
}

double roundDoubleTwoDecimal(double valueDouble) {
  // redondear a dos decimales
  return double.parse((valueDouble).toStringAsFixed(2));
}

int getIndexCategorieInList(
  List<DataCategoriesStruct> listCategories,
  String idCategorie,
) {
  for (int i = 0; i < listCategories.length; i++) {
    if (listCategories[i].id == idCategorie) {
      return i;
    }
  }

  // Si no se encuentra el id, devuelve -1
  return -1;
}

String convertArrayInString(List<String> array) {
  // convertir una array de string en un string separado por coma
  return array.join(', ');
}

bool validateItemShowInFilterSubcategorie(
  List<DocumentReference> listSubcategoriesItem,
  List<DocumentReference> listSubcategoriesSelected,
) {
  // Si la lista de subcategorías seleccionadas está vacía, mostrar el comercio
  if (listSubcategoriesSelected.isEmpty) {
    return true;
  }

  // Verificar si alguna subcategoría del comercio está en las subcategorías seleccionadas por el usuario
  for (var subcategory in listSubcategoriesItem) {
    if (listSubcategoriesSelected.contains(subcategory)) {
      return true; // Hay coincidencia, mostrar el comercio
    }
  }

  return false; // No hay coincidencias, no mostrar el comercio
}

DocumentReference convertIdCategorieInDocumentReference(String uidCategorie) {
  // convertir un uid de un documento en una referencia
  return FirebaseFirestore.instance.collection('categories').doc(uidCategorie);
}

List<StoresRecord> filterStoresForSubcategorie(
  List<DocumentReference> subcategoriesSelected,
  List<StoresRecord> stores,
) {
  // Si la lista de subcategorías seleccionadas está vacía, devolver todos los documentos
  if (subcategoriesSelected.isEmpty) {
    return stores;
  }

  // Filtrar los documentos de stores que contengan alguna subcategoría seleccionada
  return stores.where((store) {
    // Verificar si alguna subcategoría del store está en subcategoriesSelected
    return store.subcategories
        .any((subcategory) => subcategoriesSelected.contains(subcategory));
  }).toList();
}

List<ImagesPublicityGeoCashStruct>
    convertGeopointInListDatatypeImagesPublicitygeohash(
        List<LatLng> listGeopoint) {
  // Convertimos cada elemento de listGeopoint en un objeto
  // ImagesPublicityGeoCashStruct, estableciendo su campo 'geopoint'.
  // Para 'refImagePublicityCase' se asigna null y para 'geohash' se asigna
  // una cadena vacía (o lo que necesites según tu lógica).
  return listGeopoint.map((LatLng point) {
    return ImagesPublicityGeoCashStruct(
      geopoint: point, // El valor del item iterado
    );
  }).toList();
}

GeopointStruct convertLatLngInDatatype(LatLng geopoint) {
  return GeopointStruct(
    lat: geopoint.latitude.toString(),
    long: geopoint.longitude.toString(),
  );
}

String removeSpacesEndSentence(String value) {
  // Se utiliza el método trim() de la clase String para eliminar espacios en blanco.
  return value.trim();
}

int convertirStringInInteger(String valueString) {
  // convertir un string en un integer
  return int.parse(valueString);
}

String convertStringToImage(String url) {
  // convertir url string en imagePath
  // Convert a URL string to an image path
  return url; // Placeholder implementation, replace with actual conversion logic if needed
}
