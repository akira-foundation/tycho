import SwiftUI
import TychoDesign

struct RouteDetail: View {
    let route: AppRoute
    @Environment(\.motionPreference) private var preference
    @Environment(\.accessibilityReduceMotion) private var reduceMotion

    var body: some View {
        // The page for a new destination fades in and lifts slightly; switching a project's tab is not a new page.
        ZStack {
            page
                .id(transitionKey)
                .transition(.asymmetric(insertion: .opacity.combined(with: .offset(y: 10)), removal: .opacity))
        }
        .animation(
            Motion.animation(Motion.page, preference: preference, reduceMotion: reduceMotion), value: transitionKey)
    }

    private var transitionKey: String {
        switch route {
        case .project(let id, _): "project-\(id)"
        default: "\(route)"
        }
    }

    @ViewBuilder private var page: some View {
        switch route {
        case .home:
            HomeView()
        case .myTasks:
            MyTasksView()
        case .tasks:
            TasksView()
        case .calendar:
            WorkspaceCalendarView()
        case .timeline:
            WorkspaceTimelineView()
        case .projects:
            ProjectsView()
        case .project(let id, let tab):
            ProjectDetailView(projectID: id, tab: tab)
        case .search:
            SearchPage()
        }
    }
}
