from rest_framework import serializers
from .models import ContactMessages, Skills, Projects, PageElement, FooterSocialNetworks, SocialNetworks, resumeLink

class ContactMessageSerializer(serializers.ModelSerializer):
    class Meta:
        model = ContactMessages
        fields = '__all__'
class PageElementSerializer(serializers.ModelSerializer):
    class Meta:
        model = PageElement
        fields = '__all__'

class SkillsSerializer(serializers.ModelSerializer):
    class Meta:
        model = Skills
        fields = '__all__'

class ProjectsSerializer(serializers.ModelSerializer):
    class Meta:
        model = Projects
        fields = '__all__'

class FooterSocialNetworksSerializer(serializers.ModelSerializer):
    class Meta:
        model = FooterSocialNetworks
        fields = '__all__'

class SocialNetworksSerializer(serializers.ModelSerializer):
    class Meta:
        model = SocialNetworks
        fields = '__all__'

class ResumeLinkSerializer(serializers.ModelSerializer):
    class Meta:
        model = resumeLink
        fields = '__all__'