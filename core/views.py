from django.shortcuts import render
from rest_framework import viewsets
from .models import ContactMessages, PageElement, Skills, Projects, FooterSocialNetworks
from .serializers import (
    ContactMessageSerializer, PageElementSerializer, SkillsSerializer,
    ProjectsSerializer, FooterSocialNetworksSerializer
)

class ContactMessagesViewSet(viewsets.ModelViewSet):
    queryset = ContactMessages.objects.all().order_by('-date')
    serializer_class = ContactMessageSerializer



class PageElementViewSet(viewsets.ModelViewSet):
    queryset = PageElement.objects.all()
    serializer_class = PageElementSerializer

class SkillsViewSet(viewsets.ModelViewSet):
    queryset = Skills.objects.all()
    serializer_class = SkillsSerializer

class ProjectsViewSet(viewsets.ModelViewSet):
    queryset = Projects.objects.all()
    serializer_class = ProjectsSerializer

class FooterSocialNetworksViewSet(viewsets.ModelViewSet):
    queryset = FooterSocialNetworks.objects.all()
    serializer_class = FooterSocialNetworksSerializer