from rest_framework import serializers
from .models import ContactMessages

class ContactMessageSerializer(serializers.ModelSerializer):
    class Meta:
        model = ContactMessages
        fields = '__all__'