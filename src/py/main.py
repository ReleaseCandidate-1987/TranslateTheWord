from time import sleep

from item_images_script import execute_item_images
from words import execute_words_images

while True:
    execute_words_images()
    execute_item_images()
    sleep(1)