# Document Processing App — Booking Experts Assessment

Een eenvoudige Ruby on Rails applicatie waarmee gebruikers documenten (PDF of afbeelding) kunnen uploaden en de tekst eruit kunnen laten extraheren via OCR.

## Functionaliteit

- Document uploaden (PDF of afbeelding)
- Bestand opslaan via ActiveStorage (lokale schijf)
- Tekst extraheren uit het document via de "Process Document" knop:
  - **PDF**: tekst wordt direct uitgelezen via `pdf-reader`
  - **Afbeelding**: tekst wordt herkend via Tesseract OCR (`rtesseract`)
- Detailpagina met bestandsdownload, afbeeldingpreview en geëxtraheerde tekst

## Technische stack

- **Ruby** 3.2.2
- **Rails** 8.1.3
- **Database** SQLite3
- **Bestandsopslag** ActiveStorage (lokale schijf)
- **PDF tekstextractie** [pdf-reader](https://github.com/yob/pdf-reader)
- **Afbeelding OCR** [rtesseract](https://github.com/dannnylo/rtesseract) + [Tesseract OCR](https://github.com/tesseract-ocr/tesseract)

## Vereisten

- Ruby 3.2.2 (via rbenv of rvm)
- Bundler
- Tesseract OCR (systeem dependency voor tekstherkenning in afbeeldingen)

### Tesseract installeren

**Ubuntu/Debian:**
```bash
sudo apt-get install tesseract-ocr
```

**macOS:**
```bash
brew install tesseract
```

**Windows:**
Download de installer via https://github.com/UB-Mannheim/tesseract/wiki

## Installatie & opstarten

```bash
# 1. Kloon de repository
git clone <repository-url>
cd booking_experts_assessment

# 2. Installeer gems
bundle install

# 3. Maak de database aan en voer migraties uit
bin/rails db:create db:migrate

# 4. Start de server
bin/rails server
```

Open vervolgens http://localhost:3000 in de browser.

## Gebruik

1. Klik op **"Upload New Document"**
2. Vul een titel in en kies een PDF of afbeelding (JPG/PNG)
3. Na het uploaden kom je op de detailpagina
4. Klik op **"Process Document"** om de tekst te extraheren
5. De geëxtraheerde tekst verschijnt op de pagina

## Architectuur

De OCR logica zit in een aparte service class (`app/services/ocr_service.rb`). Dit houdt de controller slank en maakt het eenvoudig om de extractie later te vervangen door een externe API (zoals Google Cloud Vision of AWS Textract) zonder de rest van de applicatie aan te passen.

```
app/
  controllers/
    documents_controller.rb   # CRUD + process_document actie
  models/
    document.rb               # Document model met ActiveStorage bijlage
  services/
    ocr_service.rb            # Tekstextractie uit PDF en afbeeldingen
  views/
    documents/                # index, new, show, _form
```

## Tests uitvoeren

```bash
bin/rails test
```
