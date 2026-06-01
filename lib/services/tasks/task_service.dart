import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase1/models/task_models.dart';
import 'package:firebase_core/firebase_core.dart';

class TaskService {
  //instanciation de la bd
  final _db=FirebaseFirestore.instance;
  final String _collection='tasks';
  //stream en tps reel destaches de l'utilisateur
  Stream<List<Task>> getTasksStream(String userId){
    return _db
    .collection(_collection)
    .where('userId',isEqualTo:userId)
    .orderBy('createdAt',descending:true)
    .snapshots()
    .map((snapshot)=>snapshot.docs
      .map((doc)=> Task.fromFirestore(doc.id,doc.data()))
      .toList() );
  }
    //ajouter une tache
    Future <void> addTask (String userId,String title) async {
      await _db.collection(_collection).add({
        'title':title,
        'done':false,
        'userId':userId,
        'createdAt':FieldValue.serverTimestamp(),
      });
    }
    //supprimer une tache
    Future <void> deleteTask(String taskId) async{
      await _db.collection('_collection').doc(taskId).delete();
    }

    
  // NOUVEAU : Fonction cocher / décocher (Toggle)
  Future<void> toggleDone(String taskId, bool currentStatus) async {
    await _db.collection(_collection).doc(taskId).update({
      'done': !currentStatus, // Inverse le statut actuel
    });
  }

  // NOUVEAU : Fonction modifier le titre
  Future<void> updateTitle(String taskId, String newTitle) async {
    await _db.collection(_collection).doc(taskId).update({
      'title': newTitle,
    });
  }
  // toggleDone : Elle prend l'ID de la tâche et son état actuel (true ou false). Elle utilise .update() pour ne modifier que le champ 'done' en inversant sa valeur grâce à l'opérateur !.updateTitle : Elle prend l'ID et le nouveau texte saisi par l'utilisateur pour mettre à jour uniquement le champ 'title'.
  
  
}

// fct decocher et update title