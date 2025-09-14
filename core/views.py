from django.shortcuts import render
from rest_framework import viewsets, permissions
from .models import ContactMessages, PageElement, Skills, Projects, FooterSocialNetworks, SocialNetworks, resumeLink
from .serializers import (
    ContactMessageSerializer, PageElementSerializer, SkillsSerializer,
    ProjectsSerializer, FooterSocialNetworksSerializer, SocialNetworksSerializer, ResumeLinkSerializer
)
# from rest_framework import permissions

class AllowPostAnyUser(permissions.BasePermission):


    def has_permission(self, request, view):
        if request.method == 'POST':
            return True
        return request.user and request.user.is_staff


class ContactMessagesViewSet(viewsets.ModelViewSet):
    queryset = ContactMessages.objects.all().order_by('-date')
    serializer_class = ContactMessageSerializer
    permission_classes = [AllowPostAnyUser]
    # permission_classes = [permissions.IsAuthenticatedOrReadOnly]

class PageElementViewSet(viewsets.ModelViewSet):
    queryset = PageElement.objects.all()
    serializer_class = PageElementSerializer
    permission_classes = [permissions.IsAuthenticatedOrReadOnly]

class SkillsViewSet(viewsets.ModelViewSet):
    queryset = Skills.objects.all()
    serializer_class = SkillsSerializer
    permission_classes = [permissions.IsAuthenticatedOrReadOnly]

class ProjectsViewSet(viewsets.ModelViewSet):
    queryset = Projects.objects.all()
    serializer_class = ProjectsSerializer
    permission_classes = [permissions.IsAuthenticatedOrReadOnly]

class FooterSocialNetworksViewSet(viewsets.ModelViewSet):
    queryset = FooterSocialNetworks.objects.all()
    serializer_class = FooterSocialNetworksSerializer
    permission_classes = [permissions.IsAuthenticatedOrReadOnly]

class SocialNetworksViewSet(viewsets.ModelViewSet):
    queryset = SocialNetworks.objects.all()
    serializer_class = SocialNetworksSerializer
    permission_classes = [permissions.IsAuthenticatedOrReadOnly]

class ResumeLinkViewSet(viewsets.ModelViewSet):
    queryset = resumeLink.objects.all()
    serializer_class = ResumeLinkSerializer
    permission_classes = [permissions.IsAuthenticatedOrReadOnly]