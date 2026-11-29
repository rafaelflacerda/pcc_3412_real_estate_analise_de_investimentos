---
id: "writing-lua-scripts/managing-images"
manual: "TI-Nspire Writing Lua Scripts Guide"
caminho: "Writing Lua Scripts > Managing Images + Setting Script Permissions"
paginas: [8, 9]
palavras_chave: ["Managing Images", "Setting Script Permissions", "bridge.jpg", "house.jpg", "image.new", "_R.IMG.img_1", "on.paint", "_R.IMG", "File > Set Permissions", "Insert > Script Editor > Edit Script"]
anterior: "writing-lua-scripts/setting-minimum-api-level.md"
proximo: "writing-lua-scripts/debugging-scripts.md"
---

<!-- p. 8 -->

# Managing Images

To insert an image into a script application, follow these steps.

### Add an Image to Resources

1. Click the Resource tab.

![p0008_i01.png](../assets/writing-lua-scripts/p0008_i01.png)

2. Click the button.

3. Click on an image file name.

4. Click Open.

5. Accept the default image name or rename the image by typing a new name into the box. (Ex: newimage)

6. Click OK.

Note: You will see the image thumbnail in the bottom-right corner of your screen. Your image file name will appear in a list of images at the bottom-left of your screen.

![p0008_i02.png](../assets/writing-lua-scripts/p0008_i02.png)

7. Right-click an image name to Rename, Copy Name, Preview, or Remove the image. You may also click the button to remove an image.

### Add Multiple Images to Resources

1. Click the Resource tab.

![p0008_i01.png](../assets/writing-lua-scripts/p0008_i01.png)

2. Click the button.

3. Select Comma Separated Values (*.csv) from the Files of Type menu.

4. Select your .csv file.

Note: The .csv format consists of two comma-separated columns. The first column is the local name of the image resource used in the code. The second column is the absolute path to the image on the current system.

#### Example for Windows®:

bridge,C:\images\bridge.jpg

house,C:\images\house.jpg

5. Click Open.

![p0008_i02.png](../assets/writing-lua-scripts/p0008_i02.png)

6. Right-click an image name to Rename, Copy Name, Preview, or Remove the image. You may also click the button to remove an image.

### Create a Script to Call Up an Image

1. Type a script in the script line box as follows:

```
myimage = image.new(_R.IMG.img_1)
function on.paint (gc)
  gc:drawImage (myimage, 30, 30)
end
```

Note: Replace img_1 (above) with the name of your image.

<!-- p. 9 -->

2. Click Set Script to save the script. You will see your image in the Document Preview screen.

3. Click Focus Script to set the focus to the page in the document where you want to attach the script application.

Note: A TI-Nspire™ document sets the focus to the page.

### Create a Script to Call Up Multiple Images

1. Type a script in the script line box as follows:

2. Click Set Script to save the script. You will see your image in the Document Preview screen.

3. Click Focus Script to set the focus to the page in the document where you want to attach the script application.

```
myimg = { }
for name, data in pairs (_R.IMG)
  myimg [name] = image.new(data)
end
function on.paint (gc)
  gc:drawImage (myimg[imagename], 30, 30)
end
```

Note: A TI-Nspire™ document sets the focus to the page.

## Setting Script Permissions

You can set permission levels for a script and specify a password to protect a script. Follow these steps.

1. In the Script Editor window, click File > Set Permissions.

The Set Permissions dialog box opens.

2. In the Permissions Level area, select the appropriate security level:

- Protected. The script can be run, but not viewed or edited.

- View only. The script can be viewed, but not edited.

- Unprotected. The script can be viewed and edited.

3. To secure a script, designate a password in the Security area.

Note: Use caution when setting passwords because they cannot be recovered.

4. Click OK.

The next time you click Insert > Script Editor > Edit Script, a Password Protected dialog box opens prompting for the password. Choose one of these options:

- To edit the script, enter the password and click OK.

- To view the script only, do not enter the password and click View.
