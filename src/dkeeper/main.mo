import List "mo:base/List";
import Debug "mo:base/Debug";
actor{
  public type Note = {
    title: Text;
    content: Text;
  };

  var notes: List.List<Note> = List.nil<Note>();

  public func createNote(titleText: Text, contentText: Text): async(){

    let newNote: Note = {
      title = titleText;
      content = contentText;
    };

    notes := List.push(newNote, notes);
  };

  public query func getNotes() : async [Note] {
    return List.toArray(notes);
  };

  public func removeNote(index : Nat): async(){
    let beforeNotes = List.take(notes, index);
    let afterNotes = List.drop(notes, index+1);

    notes := List.append(beforeNotes, afterNotes);
  };

};