from django.db import models

class ContactMessages(models.Model):
    # contact_id = models.AutoField(primary_key=True)
    name = models.CharField(max_length=225)
    email = models.EmailField()
    phone = models.CharField(max_length=225)
    message = models.TextField()
    date = models.DateTimeField(auto_now_add=True)

    # def __str__(self):
    #     return f"{self.name} - {self.email}"

# class PageElement(models.Model):
#     key = models.CharField(max_length=100)  # مثلا "headerText"
#     value = models.TextField()

#     def __str__(self):
#         return self.key