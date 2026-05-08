from api.models import User_Enterprise
from api.encrypt import Encrypt
password_enc = Encrypt().encrypt_code('Admin2026')
User_Enterprise.objects.filter(email='oterosalazar@gmail.com').update(password=password_enc, login_count=0, login_state=True)
