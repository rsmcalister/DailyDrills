import SwiftUI
import SwiftData

struct WeeksView: View {
    @Environment(CurriculumStore.self) private var store

    @State var text = ""
    @State var filter: String = "all"

    @Query var progress: [TaskProgress]

    var weeksFiltered: [Week] {
        if text.isEmpty {
            if filter == "all" {
                return store.weeks
            } else if filter == "not done" {
                return store.weeks.filter { week in
                    return week.days.contains { day in
                        progress.filter( {$0.taskID != day.dateString} ).first != nil
                    }
                }
            } else {
                return store.weeks.filter { week in
                    return week.days.contains { day in
                        day.kind.rawValue == filter
                    }
                }
            }
        }

        let query = text.lowercased()

        return store.weeks.filter { week in
            let titleContains = week.days.contains { day in
                day.title.lowercased().contains(query)
            }

            let matchesKind = week.days.contains { day in
                day.kind.rawValue == filter
            }

            let isDone = week.days.contains { day in
                progress.filter( {$0.taskID == day.dateString} ).first != nil
            }


            return titleContains && (matchesKind || isDone)
        }
    }

    var body: some View {
        List(weeksFiltered) { week in
            NavigationLink(value: week) {
                WeekRow(week: week)
            }
        }
        .navigationTitle("DailyDrills")
        .searchable(text: $text, prompt: "Search week tasks")
        .toolbar {
            ToolbarItem(placement: .topBarTrailing) {
                Menu {
                    Button {
                        filter = "all"
                    } label: {
                        Label("All",
                              systemImage: filter == "all" ? "checkmark" : "")
                    }
                    Button {
                        filter = DayTask.Kind.setup.rawValue
                    } label: {
                        Label(DayTask.Kind.setup.title,
                              systemImage: filter == DayTask.Kind.setup.rawValue ? "checkmark" : "")
                    }
                    Button {
                        filter = DayTask.Kind.leetcode.rawValue
                    } label: {
                        Label(DayTask.Kind.leetcode.title,
                              systemImage: filter == DayTask.Kind.leetcode.rawValue ? "checkmark" : "")
                    }
                    Button {
                        filter = DayTask.Kind.ios.rawValue
                    } label: {
                        Label(DayTask.Kind.ios.title,
                              systemImage: filter == DayTask.Kind.ios.rawValue ? "checkmark" : "")
                    }
                    Button {
                        filter = DayTask.Kind.livecoding.rawValue
                    } label: {
                        Label(DayTask.Kind.livecoding.title,
                              systemImage: filter == DayTask.Kind.livecoding.rawValue ? "checkmark" : "")
                    }
                    Button {
                        filter = DayTask.Kind.review.rawValue
                    } label: {
                        Label(DayTask.Kind.review.title,
                              systemImage: filter == DayTask.Kind.review.rawValue ? "checkmark" : "")
                    }
                    Button {
                        filter = "not done"
                    } label: {
                        Label("Not done",
                              systemImage: filter == "not done" ? "checkmark" : "")
                    }
                } label: {
                    Image(systemName: "line.3.horizontal.decrease")
                }
            }
        }
    }
}

#Preview {
    NavigationStack {
        WeeksView()
            .environment(CurriculumStore())
    }
}
