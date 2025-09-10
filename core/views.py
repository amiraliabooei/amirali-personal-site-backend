from django.shortcuts import render
from rest_framework import viewsets
from .models import ContactMessages
from .serializers import ContactMessageSerializer

class ContactMessagesViewSet(viewsets.ModelViewSet):
    queryset = ContactMessages.objects.all().order_by('-date')
    serializer_class = ContactMessageSerializer


