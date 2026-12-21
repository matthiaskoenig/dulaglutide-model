"""The fitted parameters of the dulaglutide model, from the records of its adopted fits."""

from pkdb_models.models.dulaglutide import MODEL

__all__ = ["FITS"]

#: the records of the adopted fits
FITS = MODEL.fit_records()
