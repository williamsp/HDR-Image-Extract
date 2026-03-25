# HDR Image Extract

_English_ | [Bahasa Indonesia](README.id.md)

HDR Image Extract is a batch script for Windows that lets you extract a gain map from an HDR image file and readd it to an existing SDR image file, recovering lost HDR information from the file after photo editing.

## Background

The _High Dynamic Range_ (HDR) feature on cameras captures a wider range of luminosity than common photography or _Standard Dynamic Range_ (SDR). Depending on the device, in the final photo file, this detailed information called a _gain map_ can be stored in the middle known as _metadata_, or in the end known as _trailer_.

On systems and displays that support _Extreme Dynamic Range_ (XDR) or at least HDR feature, brightness can be adjusted up to pixel by pixel rather than applied uniformly across the screen. When displaying photos with HDR information, bright parts of the image appear brighter, and dark parts look deeper without losing detail, resulting in a condition where colors look richer and scenes feel more realistic.

Everything works perfectly until you need to edit the photo. I also tried several photo editing software out there, and unfortunately none were suitable. GIMP and IrfanView ignore HDR information entirely. Photopea can find HDR information, but it is only being displayed as a read-only image layer. After editing, the HDR information is lost because it's either not recognized or cannot be written back into the exported file by these programs.

Hence, I created this script. It simplifies the process of working with HDR files, making them more accessible for editing and viewing. The gain map from the metadata will be extracted and will be added back as a trailer.

## How to use

### For the whole folder

1. Download the latest release.
2. Extract the program files in the same folder as your .jpg HDR images.
3. Run "extract_gainmap_dir.bat", and the gain map will be extracted from your HDR images as "_filename_\_gainmap.jpg".
4. Edit your HDR images using photo editing software as necessary that will convert them into SDR images.
5. Run "add_gainmap_dir.bat", and the gain map will be added to your SDR image as "_filename_\_hdr.jpg".
6. If needed, run "get_gainmap_dir.bat", and the gain map will be retrieved from the HDR image from the previous process as "_filename_\_gainmaptrail.jpg".

### For a single file

1. Download the latest release.
2. Extract the program files to your desired location.
3. Register the installation location as PATH on system environment variables.
    1. On the Windows Start Menu, search for "Edit the system environment variables".
    2. Go to the "Advanced" tab and click "Environment Variables".
    3. In the "System variables" section, find the variable named "Path", select it, and click "Edit".
    4. Click "New" and paste the path to your installation folder.
    5. Click "OK" on all windows to apply changes.
4. Drag and drop your HDR image into "extract_gainmap_dragndrop.bat" file on Windows File Explorer, and the gain map will be extracted as "_filename_\_gainmap.jpg".
5. Edit your HDR image using photo editing software as necessary that will convert it into SDR image.
6. Drag and drop your SDR image into "add_gainmap_dragndrop.bat" file on Windows File Explorer, and the gain map will be added as "_filename_\_hdr.jpg".
7. If needed, drag and drop the HDR image from the previous process into "get_gainmap_dragndrop.bat" file on Windows File Explorer, and the gain map will be retrieved as "_filename_\_gainmaptrail.jpg".

Note: Besides using drag and drop, you can also right-click on your HDR image, select "Open with", then select "extract_gainmap_dragndrop.bat" and "add_gainmap_dragndrop.bat" in "Other applications".

## Credits

* [ExifTool by Phil Harvey](https://exiftool.org) - used for reading the gain map
* [Bromo-Tengger-Semeru National Park sunrise by Akmaie Ajam](https://commons.wikimedia.org/wiki/File:Bromo-Tengger-Semeru_National_Park_sunrise.jpg) - used for sample photo
