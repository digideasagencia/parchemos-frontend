const functions = require("firebase-functions");
const admin = require("firebase-admin");

if (!admin.apps.length) {
  admin.initializeApp();
}

// Configuración de la función para ejecutarse todos los días a las 00:00 AM hora de Colombia
exports.randomizeStoreOrder = functions.pubsub
  .schedule("0 5 * * *") // 5 AM UTC = 00:00 AM Colombia
  .timeZone("America/Bogota")
  .onRun(async (context) => {
    console.log("Iniciando la función randomizeStoreOrder...");

    try {
      const db = admin.firestore();

      // Consultar todos los documentos en la colección "store" donde statusDelete es false
      const snapshot = await db
        .collection("stores")
        .where("statusDelete", "==", false)
        .get();

      if (snapshot.empty) {
        console.log("No se encontraron comercios activos para ordenar.");
        return null;
      }

      // Generar un array de números únicos aleatorios para el campo "order"
      const totalDocuments = snapshot.size;
      const randomOrderValues = Array.from(
        { length: totalDocuments },
        (_, i) => i + 1,
      ).sort(() => Math.random() - 0.5); // Mezclar el array para obtener valores aleatorios

      // Dividir los documentos en lotes de hasta 500
      const BATCH_LIMIT = 500;
      let batch = db.batch();
      let batchCount = 0;
      let updateCount = 0;

      // Asignar un valor único de "order" a cada documento y agrupar en lotes
      for (const [index, doc] of snapshot.docs.entries()) {
        const randomOrder = randomOrderValues[index];
        console.log(
          `Asignando order: ${randomOrder} al documento ID: ${doc.id}`,
        );
        batch.update(doc.ref, { order: randomOrder });
        updateCount++;

        // Ejecutar el batch y crear uno nuevo si alcanzamos el límite de 500 operaciones
        if (updateCount === BATCH_LIMIT) {
          await batch.commit();
          console.log(
            `Batch ${++batchCount} ejecutado con éxito con ${updateCount} actualizaciones.`,
          );
          batch = db.batch(); // Crear un nuevo batch
          updateCount = 0; // Reiniciar el contador de actualizaciones
        }
      }

      // Ejecutar el último batch si tiene operaciones pendientes
      if (updateCount > 0) {
        await batch.commit();
        console.log(
          `Batch ${++batchCount} ejecutado con éxito con ${updateCount} actualizaciones.`,
        );
      }

      console.log(
        "Orden aleatorio asignado exitosamente a todos los documentos.",
      );
    } catch (error) {
      console.error("Error al asignar el orden aleatorio:", error);
    }

    return null;
  });
