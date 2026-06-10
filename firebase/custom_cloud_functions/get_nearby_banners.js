/**
 * Archivo: index.js
 * Descripción: Cloud Function onRequest para obtener los banners publicitarios
 * cercanos al usuario. Se invoca a través de una petición HTTP normal.
 *
 * Flujo:
 * 1. El cliente envía una petición POST a la URL de la función, con un body JSON:
 *    {
 *      "latitud": "7.773137",
 *      "longitud": "-72.225840195109708"
 *    }
 * 2. La función valida los parámetros, define un punto central y un radio de búsqueda.
 * 3. Usa geohashQueryBounds para limitar la consulta en la colección "imagesPublicityGeohash"
 *    y filtra los documentos con "isActive" = true.
 * 4. Calcula la distancia real a cada documento y descarta los que estén fuera del radio.
 * 5. Agrupa documentos por "refImagePublicity" para evitar duplicados, conservando
 *    la ubicación más cercana.
 * 6. Selecciona los 5 banners más cercanos, los mezcla aleatoriamente y devuelve
 *    un array con sus IDs.
 *
 * Requisitos:
 * - Firebase Admin SDK
 * - Firebase Functions
 * - geofire-common
 *
 * Instalación de dependencias:
 *   npm install firebase-admin firebase-functions geofire-common
 *
 * Despliegue:
 *   firebase deploy --only functions
 */

// ----------------------
//  IMPORTACIONES
// ----------------------
const { onRequest } = require("firebase-functions/v2/https");
const admin = require("firebase-admin");
const { geohashQueryBounds, distanceBetween } = require("geofire-common");

// Inicializar Firebase Admin
admin.initializeApp();
const firestore = admin.firestore();

/**
 * Nombre de la función: getNearbyBanners
 * Tipo de función: onRequest
 *
 * Se invoca vía HTTP: POST https://us-central1-[TU-PROYECTO].cloudfunctions.net/getNearbyBanners
 *
 * Ejemplo de body en JSON:
 * {
 *   "latitud": "7.773137",
 *   "longitud": "-72.225840195109708"
 * }
 */
exports.getNearbyBanners = onRequest(async (req, res) => {
  try {
    // Validar método. Solo aceptamos POST para esta función.
    if (req.method !== "POST") {
      return res.status(405).send("Método no permitido. Usa POST.");
    }

    // Extraer parámetros del cuerpo de la petición
    const { latitud, longitud } = req.body;

    // Validar que existan
    if (!latitud || !longitud) {
      return res
        .status(400)
        .send("Se requieren los parámetros 'latitud' y 'longitud'.");
    }

    // Convertir a número
    const lat = parseFloat(latitud);
    const lng = parseFloat(longitud);

    // Validar que sean números válidos
    if (isNaN(lat) || isNaN(lng)) {
      return res
        .status(400)
        .send(
          "Los parámetros 'latitud' y 'longitud' deben ser números válidos.",
        );
    }

    // Definir el centro y el radio de búsqueda
    const center = [lat, lng];
    const radiusInM = 50000; // Radio de búsqueda en metros (50 km)
    const radiusInKm = radiusInM / 1000; // Para comparar con la distancia calculada

    // Obtener los límites de geohash para la consulta
    const bounds = geohashQueryBounds(center, radiusInM);

    // Usaremos un mapa para agrupar banners únicos basados en "refImagePublicity"
    const bannerMap = {};

    // Ejecutar las consultas para cada rango de geohash y filtrar por isActive = true
    const promises = bounds.map((b) => {
      return firestore
        .collection("imagesPublicityGeohash")
        .where("geohash", ">=", b[0])
        .where("geohash", "<=", b[1])
        .where("isActive", "==", true)
        .get();
    });

    // Esperar a que todas las promesas se resuelvan
    const snapshots = await Promise.all(promises);

    // Recorrer los resultados
    snapshots.forEach((snap) => {
      snap.forEach((doc) => {
        const docData = doc.data();

        // Verificar que exista el campo "geopoint"
        if (!docData.geopoint) return;

        // Calcular la distancia real desde el centro hasta el documento
        const docLat = docData.geopoint.latitude;
        const docLng = docData.geopoint.longitude;
        const distanceInKm = distanceBetween(center, [docLat, docLng]);

        // Solo se consideran los documentos que estén dentro del radio definido
        if (distanceInKm <= radiusInKm) {
          // Se asume que "refImagePublicity" es de tipo DocumentReference
          if (docData.refImagePublicity && docData.refImagePublicity.id) {
            const bannerId = docData.refImagePublicity.id;
            // Si ya existe este banner en el mapa, se conserva el que tenga menor distancia
            if (
              !bannerMap[bannerId] ||
              distanceInKm < bannerMap[bannerId].distance
            ) {
              bannerMap[bannerId] = {
                id: bannerId,
                distance: distanceInKm,
              };
            }
          }
        }
      });
    });

    // Convertir el mapa a un array
    let bannersArray = Object.values(bannerMap);

    // Ordenar el array por distancia ascendente y tomar los 5 banners más cercanos
    bannersArray.sort((a, b) => a.distance - b.distance);
    if (bannersArray.length > 5) {
      bannersArray = bannersArray.slice(0, 5);
    }

    // Mezclar aleatoriamente (shuffle) el array para que el orden varíe en cada consulta
    for (let i = bannersArray.length - 1; i > 0; i--) {
      const j = Math.floor(Math.random() * (i + 1));
      [bannersArray[i], bannersArray[j]] = [bannersArray[j], bannersArray[i]];
    }

    // Obtener sólo los IDs para la respuesta
    const uniqueRefIds = bannersArray.map((banner) => banner.id);

    // Enviar la respuesta como JSON
    return res.status(200).json({ bannersCercanos: uniqueRefIds });
  } catch (error) {
    console.error("Error en getNearbyBanners:", error);
    return res.status(500).send("Error interno del servidor");
  }
});
