from django.db import models

class ContactMessages(models.Model):
    name = models.CharField(max_length=225)
    email = models.EmailField()
    phone = models.CharField(max_length=225)
    message = models.TextField()
    date = models.DateTimeField(auto_now_add=True)



class PageElement(models.Model):
    name = models.CharField(max_length=225)
    headerNameLable = models.CharField(max_length=225)
    heroLable = models.CharField(max_length=225)
    heroCityLable = models.CharField(max_length=225)
    heroCity = models.CharField(max_length=225)
    heroStyles = models.CharField(max_length=225)
    heroField1 = models.CharField(max_length=225)
    heroField2 = models.CharField(max_length=225)
    heroText = models.TextField()
    Email = models.EmailField(max_length=225)
    Phone = models.CharField(max_length=225)
    imageUrl = models.CharField(max_length=225)
    aboutText = models.TextField()
    aboutLocation = models.CharField(max_length=225)
    aboutExperience = models.CharField(max_length = 225)
    socialNetworks = models.TextField()
    certificates = models.CharField(max_length= 225)
    contactText = models.CharField(max_length = 225)


class Skills(models.Model):
    slillName = models.CharField(max_length=225)
    skillLevel = models.CharField(max_length=225)
    skillTopStatus = models.BooleanField(default=False)

class Projects(models.Model):
    projectIcon = models.CharField(max_length= 225)
    projectName = models.CharField(max_length = 225)
    projectTools = models.CharField(max_length = 225)
    projectText = models.TextField()


class FooterSocialNetworks(models.Model):
    name = models.CharField(max_length= 225)
    Icon = models.TextField()
    link = models.TextField()

class SocialNetworks(models.Model):
    name = models.CharField(max_length=225)
    Link = models.TextField()

class resumeLink(models.Model):
    Link = models.TextField()