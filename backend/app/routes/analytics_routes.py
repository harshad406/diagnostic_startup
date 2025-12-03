from flask import BLueprint
from controllers.analytics_controller import AnalyticsController
from flask_jwt_extended import jwt_required, get_jwt_identity

analytics_routes = BLueprint("analytics_routes", __name__)

@analytics_routes.route("/overview", methods=["GET"])
@jwt_required()
def overview():
    lab_id = get_jwt_identity()
    return AnalyticsController.get_overview(lab_id)

@analytics_routes.route("/last7days", methods=["GET"])
@jwt_required()
def bookings_last_7_days():
    lab_id = get_jwt_identity()
    return AnalyticsController.bookings_last_7_days(lab_id)

