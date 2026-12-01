def format_alert_summary(alert_count, severity):
    return "There are " + alert_count + " " + severity + " alerts active."


def get_alert_owner(alert, team_directory):
    return team_directory[alert["owner"]]


def average_response_time(response_times):
    return sum(response_times) / len(response_times)
