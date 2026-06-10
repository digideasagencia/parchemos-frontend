const functions = require("firebase-functions");
const admin = require("firebase-admin");

if (!admin.apps.length) {
  admin.initializeApp();
}

// Configuración de la función para ejecutarse todos los días a las 00:00 AM hora de Colombia
exports.updateBannerStatus = functions.pubsub
  .schedule("0 5 * * *") // 5 AM UTC = 00:00 AM Colombia
  .timeZone("America/Bogota")
  .onRun(async (context) => {
    console.log("Iniciando la función updateBannerStatus...");

    try {
      const db = admin.firestore();
      const currentDate = new Date();
      currentDate.setHours(0, 0, 0, 0); // Configurar a medianoche
      const previousDate = new Date(currentDate);
      previousDate.setDate(previousDate.getDate() - 1); // Obtener el día anterior

      // Convertir las fechas a Timestamps de Firestore, solo con la parte de la fecha (sin hora)
      const currentDateTimestamp =
        admin.firestore.Timestamp.fromDate(currentDate);
      const previousDateTimestamp =
        admin.firestore.Timestamp.fromDate(previousDate);

      // Consultar documentos con fecha de inicio igual a hoy (activar)
      const startSnapshot = await db
        .collection("imagesPublicity")
        .where("dateStart", "==", currentDateTimestamp)
        .get();

      // Consultar documentos con fecha de expiración igual a ayer (desactivar)
      const expiredSnapshot = await db
        .collection("imagesPublicity")
        .where("dateExpired", "==", previousDateTimestamp)
        .get();

      let batch = db.batch();

      // Activar banners cuyo dateStart es hoy
      startSnapshot.forEach((doc) => {
        console.log(`Activando banner ID: ${doc.id}`);
        batch.update(doc.ref, { active: true });
      });

      // Desactivar banners cuyo dateExpired fue ayer
      expiredSnapshot.forEach((doc) => {
        console.log(`Desactivando banner ID: ${doc.id}`);
        batch.update(doc.ref, { active: false });
      });

      // Ejecutar la actualización en batch
      await batch.commit();
      console.log("Estatus de banners actualizado exitosamente.");
    } catch (error) {
      console.error("Error al actualizar el estatus de los banners:", error);
    }

    return null;
  });
