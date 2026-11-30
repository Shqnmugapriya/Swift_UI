note.title = "Updated Note"

do {
    try context.save()
} catch {
    context.rollback()
    print(error.localizedDescription)
}