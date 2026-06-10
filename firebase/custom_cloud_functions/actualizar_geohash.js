// Importar dependencias
const functions = require("firebase-functions");
const admin = require("firebase-admin");
// Importar la función geohashForLocation desde geofire-common
const { geohashForLocation } = require("geofire-common");

if (!admin.apps.length) {
  admin.initializeApp();
}

const firestore = admin.firestore();

exports.actualizarGeohash = functions.firestore
  .document("imagesPublicityGeohash/{docId}")
  .onWrite(async (change, context) => {
    // Si el documento fue eliminado, no se realiza ninguna acción.
    if (!change.after.exists) {
      return null;
    }

    // Obtener los datos del documento después de la escritura
    const afterData = change.after.data();

    // Si el documento ya existía (actualización), se verifica si el campo "geopoint" cambió.
    if (change.before.exists) {
      const beforeData = change.before.data();
      if (beforeData.geopoint && afterData.geopoint) {
        // Extraer latitud y longitud de ambos estados del documento.
        const beforeLat =
          beforeData.geopoint.latitude || beforeData.geopoint._latitude;
        const beforeLng =
          beforeData.geopoint.longitude || beforeData.geopoint._longitude;
        const afterLat =
          afterData.geopoint.latitude || afterData.geopoint._latitude;
        const afterLng =
          afterData.geopoint.longitude || afterData.geopoint._longitude;

        // Si la ubicación no cambió, significa que posiblemente se actualizó "isActive" u otro campo,
        // por lo que no se requiere recalcular el geohash.
        if (beforeLat === afterLat && beforeLng === afterLng) {
          console.log("La ubicación no cambió, no se procesa el geohash.");
          return null;
        }
      }
    }

    // Verificar que el campo "geopoint" exista en el documento
    if (!afterData.geopoint) {
      console.log('No se encontró el campo "geopoint" en el documento.');
      return null;
    }

    // Extraer latitud y longitud del campo "geopoint"
    const lat = afterData.geopoint.latitude || afterData.geopoint._latitude;
    const lng = afterData.geopoint.longitude || afterData.geopoint._longitude;

    // Validar que los valores sean números válidos
    if (lat === undefined || lng === undefined || isNaN(lat) || isNaN(lng)) {
      console.error(
        'El campo "geopoint" no contiene valores válidos de latitud y longitud.',
      );
      return null;
    }

    // Calcular el nuevo geohash a partir de la ubicación
    const nuevoGeohash = geohashForLocation([lat, lng]);

    // Si el geohash ya existe y es el mismo, no se actualiza para evitar ciclos.
    if (afterData.geohash && afterData.geohash === nuevoGeohash) {
      console.log("El geohash ya está actualizado.");
      return null;
    }

    // Actualizar el documento con el nuevo geohash
    try {
      await change.after.ref.update({
        geohash: nuevoGeohash,
      });
      console.log(
        `Documento ${context.params.docId} actualizado con el nuevo geohash.`,
      );
      return null;
    } catch (error) {
      console.error("Error al actualizar el geohash:", error);
      return null;
    }
  });
