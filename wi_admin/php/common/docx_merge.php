<?php

namespace docx_merge;

class Docx {

    // Path to current docx file
    private $docxPath;

    // Current _RELS data
    private $docxRels;
    // Current DOCUMENT data
    private $docxDocument;
    // Current CONTENT_TYPES data
    private $docxContentTypes;

    private $docxZip;

    private $RELS_ZIP_PATH          = "word/_rels/document.xml.rels";
    private $DOC_ZIP_PATH           = "word/document.xml";
    private $CONTENT_TYPES_PATH     = "[Content_Types].xml";
    private $ALT_CHUNK_TYPE         = "http://schemas.openxmlformats.org/officeDocument/2006/relationships/aFChunk";
    private $ALT_CHUNK_CONTENT_TYPE = "application/vnd.openxmlformats-officedocument.wordprocessingml.document.main+xml";

    // Array "zip path" => "content"
    private $headerAndFootersArray = [];

    public function __construct( $docxPath ) {
        $this->docxPath = $docxPath;

        $this->docxZip = new \ZipArchive;
        $this->docxZip->open( $this->docxPath );

        $this->docxRels = $this->readContent( $this->RELS_ZIP_PATH );
        $this->docxDocument = $this->readContent( $this->DOC_ZIP_PATH );
        $this->docxContentTypes = $this->readContent( $this->CONTENT_TYPES_PATH );
    }

    private function readContent( $zipPath ) {
        $content = $this->docxZip->getFromName( $zipPath );

        return $content;
    }

    private function writeContent( $content, $zipPath ) {
		$this->docxZip->deleteName($zipPath);
		$this->docxZip->addFromString($zipPath, $content);

        return 0;
    }

    public function addFileContent( $fileContent, $zipName, $refID ) {
		$this->docxZip->addFromString($zipName, $fileContent);

        $this->addReference( $zipName, $refID );
        $this->addAltChunk( $refID );
        $this->addContentType( $zipName );
    }

    public function addFile( $filePath, $zipName, $refID ) {
        $this->addFileContent(file_get_contents( $filePath ), $zipName, $refID);
    }

    private function addReference( $zipName, $refID ) {
        $relXmlString = '<Relationship Target="../'.$zipName.'" Type="'.$this->ALT_CHUNK_TYPE.'" Id="'.$refID.'"/>';

        $p = strpos($this->docxRels, '</Relationships>');
        $this->docxRels = substr_replace($this->docxRels, $relXmlString, $p, 0);
    }

    private function addAltChunk( $refID ) {
        $xmlItem = '<w:altChunk r:id="'.$refID.'"/>';

        $p = strpos($this->docxDocument, '</w:body>');
        $this->docxDocument = substr_replace($this->docxDocument, $xmlItem, $p, 0);
    }

    private function addContentType( $zipName ) {
        $xmlItem = '<Override ContentType="'.$this->ALT_CHUNK_CONTENT_TYPE.'" PartName="/'.$zipName.'"/>';

        $p = strpos($this->docxContentTypes, '</Types>');
        $this->docxContentTypes = substr_replace($this->docxContentTypes, $xmlItem, $p, 0);
    }

    public function flush() {
        // Save RELS data
        $this->writeContent( $this->docxRels, $this->RELS_ZIP_PATH );
        // Save DOCUMENT data
        $this->writeContent( $this->docxDocument, $this->DOC_ZIP_PATH );
        // Save CONTENT TYPES data
        $this->writeContent( $this->docxContentTypes, $this->CONTENT_TYPES_PATH );
        // Save footers and headers
        foreach( $this->headerAndFootersArray as $path => $content ) {
            $this->writeContent( $content, $path );
        }

        $this->docxZip->close();

    }

}


/**
 * Merge files in $docxFilesArray order and
 * create new file $outDocxFilePath
 * @param $docxFilesArray
 * @param $outDocxFilePath
 * @return int
 */
function merge( $docxFilesArray, $outDocxFilePath ) {
    if ( count($docxFilesArray) == 0 ) {
        // No files to merge
        return -1;
    }

    if ( substr( $outDocxFilePath, -5 ) != ".docx" ) {
        $outDocxFilePath .= ".docx";
    }

    if ( !copy( $docxFilesArray[0], $outDocxFilePath ) ) {
        // Cannot create file
        return -2;
    }

    $docx = new Docx( $outDocxFilePath );
    for( $i=1; $i<count( $docxFilesArray ); $i++ ) {
        $docx->addFile( $docxFilesArray[$i], "part".$i.".docx", "rId10".$i );
    }

    $docx->flush();

    return 0;
}




