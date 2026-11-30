context.delete(note)

do {
    try context.save()
} catch {
    context.rollback()
    print(error.localizedDescription)
}