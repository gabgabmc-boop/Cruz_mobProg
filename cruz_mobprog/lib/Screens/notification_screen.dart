import 'package:flutter/material.dart';
import '../Widgets/notification.dart';

class NotificationScreen extends StatelessWidget {
  const NotificationScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return ListView(
      children: const [

  NotificationWidget(
    name: 'Xander Ford',
    post: 'Posted: Announcement',
    description: 'New activity uploaded.',
  ),

  NotificationWidget(
    name: 'Rastaman Yo',
    post: 'Posted: Event',
    description: 'Meeting starts at 2 PM.',
  ),

  NotificationWidget(
    name: 'Bongbong Marcos',
    post: 'Posted: Project',
    description: 'Project updated.',
  ),

  NotificationWidget(
    name: 'Cardo Dalisay',
    post: 'Posted: Reminder',
    description: 'Submit your report.',
  ),

  NotificationWidget(
    name: 'Boy Pickup',
    post: 'Posted: News',
    description: 'New announcement available.',
  ),

  NotificationWidget(
    name: 'Ed Caluag',
    post: 'Posted: Event',
    description: 'Orientation tomorrow.',
  ),

  NotificationWidget(
    name: 'Kalapanget',
    post: 'Posted: Schedule',
    description: 'Class rescheduled.',
  ),

  NotificationWidget(
    name: 'Rendon Labador',
    post: 'Posted: Task',
    description: 'Task completed.',
  ),

  NotificationWidget(
    name: 'Pambansang Kolokoy',
    post: 'Posted: Update',
    description: 'System maintenance.',
  ),

  NotificationWidget(
    name: 'Cong TV',
    post: 'Posted: Alert',
    description: 'Security notification.',
  ),

  NotificationWidget(
    name: 'Boss Toyo',
    post: 'Posted: Project',
    description: 'Project approved.',
  ),

  NotificationWidget(
    name: 'Diwata Pares',
    post: 'Posted: News',
    description: 'Latest update available.',
  ),

  NotificationWidget(
    name: 'Sassa Gurl',
    post: 'Posted: Event',
    description: 'Hackathon registration open.',
  ),

  NotificationWidget(
    name: 'Whamos Cruz',
    post: 'Posted: Reminder',
    description: 'Meeting later.',
  ),

  NotificationWidget(
    name: 'Rosmar Tan',
    post: 'Posted: Status',
    description: 'Status updated.',
  ),

  NotificationWidget(
    name: 'Toni Fowler',
    post: 'Posted: Alert',
    description: 'Read immediately.',
  ),

  NotificationWidget(
    name: 'Skusta Clee',
    post: 'Posted: Event',
    description: 'Workshop available.',
  ),

  NotificationWidget(
    name: 'Yexel Sebastian',
    post: 'Posted: Activity',
    description: 'New activity posted.',
  ),

  NotificationWidget(
    name: 'Kuya Jobert',
    post: 'Posted: Notice',
    description: 'System update completed.',
  ),

  NotificationWidget(
    name: 'Gabriel Cruz',
    post: 'Posted: Submission',
    description: 'Lab Activity 2 submitted.',
  ),

],
    );
  }
}