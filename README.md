# gretil-corpus-data

## Workflow followed so far

* ~~Get the tags inventory, in order to replace the HTML tags.~~

* ~~Update the files, so that to be valid XMl files.~~

* ~~Update the files, so that to be valid TEI files.~~

* Update the files, in order to remove all the invalid characters from the contents of the ```body``` elements.

* Split the words (one has to find the proper philological way to store the version with splitted words along with the version with unsplitted words).

* Generate excerpts of each file (the excerpt is used in the list with search results).

* Generate text file with the contents of the ```body``` element, for each XML file.

* Generate the full text index (maybe ask https://michaelmeyer.fr/ for a lexicon?).

* Develop the user interface for searching.

## Changes

### For the validation according to XML specification

* Fixed some duplicated ```@xml:id``` within the same document.

* For the ```@xml:id``` attributes that were invalid NCNames, I did the following replacements:

    * ```,``` with ```_comma_```;
    * ```*``` with ```_asterisk_```;
    * ```@``` with ```_at-sign_```;
    * ```:``` with ```_colon_```;
    * ```[``` with ```_left-square-bracket_```;
    * ```]``` with ```_right-square-bracket_```;
    * ```|``` with ```_pipeline_```;
    * ```/``` with ```_forward-slash_```;
    * ```(``` with ```_left-parenthesis_```;
    * ```)``` with ```_right-parenthesis_```;
    * space with nothing.

### For the validation according to TEI specification

* Replaced ```{http://www.tei-c.org/ns/1.0}NOTE``` tag with ```{http://www.tei-c.org/ns/1.0}note```.

* Replaced ```{http://www.tei-c.org/ns/1.0}p``` tag with ```{http://www.tei-c.org/ns/1.0}lg```.

* Added correct markers for divisions in file ```sa_viSNupurANa-crit.xml```.

## Work to do, on the semantic level of texts

* Further segmentation for the contents of ```lg``` elements that contain the delimiter ```|``` (see file ```sa_viSNupurANa-crit.xml```).

* There are ```lg``` elements without ```@xml:id```.

* Check ```@corresp```, to point to existing ID-s.

* For some files, the word separator is the full stop, see ```mahān.mahī.astabhayad.```.

* For some files, should the ```p``` element be kept?

* For the file ```sa_bhartRhari-vAkyapadIya.xml```, some ```note``` elements are, in fact, ```head``` elements, but no division of text is set, and I think there have to be divisions.

* The file ```sa_kiraNatantra1-6.xml``` is very poorly segmented.


## Work to do, generally speaking

* The XML files have to be valid.

* The TEI files have to valid according to TEI schema.

## All characters in ```body``` elements

! " # $ % & ' ( ) * + , - . / 0 1 2 3 4 5 6 7 8 9 : ; < = > ? @ [ \ ] ^ _
` a b c d e f g h i j k l m n o p q r s t u v w x y z { | } ~   § ° · ß
à á â ã ä å æ ç è é ê ë í î ï ñ ó ô ö ù ú û ü ā ĉ ē ġ ī ō ś š ū ŭ ź ǣ ǧ
 ̀ ́ ̃ ̄ ̆ ̇ ̍ ̐ ̣ ̥ ̱ ̲ α β γ δ ε ζ η θ ḍ ḥ ḫ ḵ ḷ ḹ ḻ ṁ ṃ ṅ ṇ ṉ ṛ ṝ ṟ ṣ ṭ ẖ ‍ – — ‘
 ’ ‛ “ ” … → ∼ ⏑ ⏓ ⏕ ─ ⟨ ⟩  

## Resources

[SwiftLaTeX, a WYSIWYG Browser-based LaTeX Editor](https://swiftlatex.com/) - maybe this can help with generation in the browser of a LaTeX file from a TEI file.

[MuPDF WASM](https://mupdf.readthedocs.io/en/latest/mupdf-wasm.html) - maybe this can help with generation in the browser of a PDF file from a TEI file.

[xml_schema_generator](https://docs.rs/xml_schema_generator/latest/xml_schema_generator/) - for generation of XML schema from XML files.

[Convert HTML to PDF using JavaScript](https://www.codexworld.com/convert-html-to-pdf-using-javascript-jspdf/)

[How To Convert HTML to PDF using JavaScript](https://stackoverflow.com/questions/74638117/how-to-convert-html-to-pdf-using-javascript)

[Sebastian Nehrdich via INDOLOGY, 2024.11.03]()
For those of you who want to use the dharmamitra Sanskrit grammatical capabilities that Oliver Hellwig and I published recently there is now a simple python package that calls our API: https://pypi.org/project/dharmamitra-sanskrit-grammar/

Please be aware that we might need to rate-limit the API so in case you have trouble to access or need more volume, feel free to reach out to me.

Also, for those of you who use emacs there is now a simple dharmamitra emacs extension that integrates translation and grammatical analysis capabilities into emacs: https://github.com/dharmamitra/dharmamitra-emacs

If you want to learn more about how the grammar model works, our preprint (which is more or less identical with the submitted version of the paper) is available here: https://arxiv.org/abs/2409.13920

[Transliteration library for Sanskrit and Pali, written in Rust - can be compiled to WebAssembly](https://docs.rs/vidyut-lipi/latest/vidyut_lipi/)



@base <https://wujastyk.github.io/INDOLOGY-forum-data/data/> .
@prefix bibo: <http://purl.org/ontology/bibo/> .
<atrābhisaṃdhiḥ> <bibo:locator> "{\"89\":[13612,14338],\"760\":[19540]}" .
<tatprāmāṇyadarśanādanyeṣāṃ> <bibo:locator> "{\"598\":[1600]}" .
<bandhyāutravat> <bibo:locator> "{\"637\":[3689]}" .
<sarvatrātiśayotpādanaṃ> <bibo:locator> "{\"205\":[1944]}" .
<dharmigatatvenaivānyadharmahetukatvaṃ> <bibo:locator> "{\"572\":[12861]}" .
<jugupsanīye> <bibo:locator> "{\"521\":[22409],\"772\":[12606],\"773\":[19059]}" .
<govindādyera> <bibo:locator> "{\"541\":[26708]}" .
<yathābhilaṣito> <bibo:locator> "{\"718\":[16478],\"719\":[18034]}" .
<padabhedaḥ> <bibo:locator> "{\"361\":[21643,22044]}" .
<vyaktasya> <bibo:locator> "{\"29\":[2004],\"30\":[3123],\"110\":[42278],\"112\":[23686],\"127\":[796,3568,3596],\"210\":[11548],\"215\":[6799,6889,6920],\"216\":[11742,11908,11966],\"341\":[16134],\"506\":[131759,1000461],\"512\":[31730],\"521\":[52712,52799,52818,53214,53429],\"639\":[1034],\"650\":[36876],\"661\":[31963],\"762\":[14702,15089,15113,15529,27018]}" .
<puruṣā1> <bibo:locator> "{\"31\":[3033]}" .
<saṃveśayet> <bibo:locator> "{\"10\":[3111],\"95\":[13511],\"121\":[233671],\"612\":[15527]}" .
<ceddhanamitrasyājinaratnaṃ> <bibo:locator> "{\"190\":[9352]}" .
<trayamekīkṛtya> <bibo:locator> "{\"247\":[21197],\"743\":[125654]}" .
<pārileyo> <bibo:locator> "{\"20\":[16083]}" .
<vṛttaniṣpāvikā> <bibo:locator> "{\"481\":[15207]}" .
<tadyo> <bibo:locator> "{\"7\":[39196],\"42\":[8713],\"110\":[25508,44317,48133,130506,131703],\"111\":[10237,22664,66555,67177],\"112\":[24877],\"113\":[21285],\"115\":[20072],\"117\":[38418,63479],\"175\":[15883],\"230\":[28276,33589],\"297\":[126720,129517,171172],\"595\":[2882],\"610\":[506234],\"625\":[10636],\"658\":[18690]}" .
<kanakaviṣṭarabhāgabhāji> <bibo:locator> "{\"500\":[44624]}" .
<brahmaviṣṇumaheśvarāḥ> <bibo:locator> "{\"0\":[16642],\"7\":[6583],\"36\":[1321],\"63\":[96737,117282,197657],\"131\":[1329],\"156\":[76378,145377,162902],\"159\":[54233,89935,94193],\"163\":[98640],\"312\":[10917],\"332\":[3734,79161],\"381\":[12668,18186],\"417\":[1459],\"439\":[1675,31094,36599,43049],\"472\":[40890],\"504\":[1379],\"559\":[3842,4355],\"570\":[34114,60013,60187,61906,65262,67776,68733,79434],\"606\":[10382,22702,33140,34091,41615,54877,55020,59334,74688],\"613\":[8859],\"662\":[11166],\"728\":[2068],\"788\":[34415,50793],\"791\":[1917]}" .
