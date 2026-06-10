/**
 * Archivo: index.js
 * Descripción: Cloud Function en versión v1 que se ejecuta al eliminar un documento en la colección
 * "imagePublicity/{docId}". Busca y elimina todos los documentos en la colección
 * "imagesPublicityGeohash" cuyo campo `refImagePublicityBase` sea igual a la referencia eliminada.
 */

const functions = require("firebase-functions");
const admin = require("firebase-admin");

// Inicializar Firebase Admin si no está inicializado
if (!admin.apps.length) {
  admin.initializeApp();
}
const firestore = admin.firestore();

exports.deleteGeohashFromDeleteBanner = functions.firestore
  .document("imagePublicity/{docId}")
  .onDelete(async (snap, context) => {
    const docId = context.params.docId;

    // Construir la referencia eliminada
    const refEliminada = firestore.doc(`imagePublicity/${docId}`);

    try {
      // Consultar documentos relacionados en "imagesPublicityGeohash"
      const querySnapshot = await firestore
        .collection("imagesPublicityGeohash")
        .where("refImagePublicityBase", "==", refEliminada)
        .get();

      if (querySnapshot.empty) {
        console.log(
          `No se encontraron documentos relacionados para imagePublicity/${docId}.`,
        );
        return null;
      }

      // Eliminar documentos encontrados con batch
      const batch = firestore.batch();
      querySnapshot.forEach((doc) => {
        batch.delete(doc.ref);
      });

      await batch.commit();
      console.log(
        `Se eliminaron ${querySnapshot.size} documento(s) relacionados en imagesPublicityGeohash.`,
      );
      return null;
    } catch (error) {
      console.error(
        "Error al eliminar documentos relacionados en imagesPublicityGeohash:",
        error,
      );
      return null;
    }
  });
