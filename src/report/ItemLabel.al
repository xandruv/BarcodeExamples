report 50000 "Item Label"
{
    UsageCategory = ReportsAndAnalysis;
    ApplicationArea = All;
    Caption = 'Item GTIN Label', Comment = 'ESP="Etiqueta GTIN producto"';
    WordMergeDataItem = Items;
    DefaultRenderingLayout = Word;
    dataset
    {
        dataitem(Items; Item)
        {
            DataItemTableView = sorting("No.");
            RequestFilterFields = "No.";
            RequestFilterHeading = 'Items', Comment = 'ESP="Productos"';

            // Column that provides the data string for the barcode
            column(No_; "No.")
            {
            }

            column(Description; Description)
            {
            }

            column(GTIN; GTINBarCode)
            {
            }
            column(GTIN13; GTINBarCodeEan13)
            {
            }
            column(GTIN8; GTINBarCodeEan8)
            {
            }
            column(GTIN128; GTINBarCode128)
            {
            }
            column(GTIN93; GTINBarCode93)
            {
            }

            column(GTIN_2D; GTINQRCode)
            {
            }
            column(GTIN_DataMatrix; DataMatrixCode)
            {
            }
            trigger OnAfterGetRecord()
            var
                BarcodeString: Text;
                BarcodeFontProvider, EAN13, EAN9, code39, code128, code93 : Interface "Barcode Font Provider";
                BarcodeFontProvider2D, DataMatrix, QREstandar : Interface "Barcode Font Provider 2D";
            begin
                // Declare the barcode provider using the barcode provider interface and enum
                BarcodeFontProvider := Enum::"Barcode Font Provider"::IDAutomation1D;
                BarcodeFontProvider2D := Enum::"Barcode Font Provider 2D"::IDAutomation2D;
                // Set data string source 
                if GTIN <> '' then begin
                    BarcodeString := GTIN;
                    // Validate the input
                    BarcodeFontProvider.ValidateInput(BarcodeString, BarcodeSymbology);
                    // Encode the data string to the barcode font
                    GTINBarCode := BarcodeFontProvider.EncodeFont(BarcodeString, BarcodeSymbology);
                    GTINBarCode := BarcodeFontProvider.EncodeFont(BarcodeString, BarcodeSymbology);
                    GTINBarCodeEan13 := BarcodeFontProvider.EncodeFont(BarcodeString, BarcodeEAN13);
                    GTINBarCodeEan8 := BarcodeFontProvider.EncodeFont(BarcodeString, BarcodeEAN8);
                    GTINBarCode128 := BarcodeFontProvider.EncodeFont(BarcodeString, BarcodeCode128);
                    GTINBarCode93 := BarcodeFontProvider.EncodeFont(BarcodeString, BarcodeCode93);

                    //QR
                    GTINQRCode := BarcodeFontProvider2D.EncodeFont(BarcodeString, BarcodeSymbology2D);
                    DataMatrixCode := BarcodeFontProvider2D.EncodeFont(BarcodeString, BarcodeDataMatrix);
                end
            end;
        }
    }
    rendering
    {
        layout(Word)
        {
            Type = Word;
            LayoutFile = './src/layout/ItemGTINLabel.docx';
        }
        layout(rdlc)
        {
            Type = RDLC;
            LayoutFile = './src/layout/ItemGTINLabel.rdl';
        }
    }

    var
        BarcodeSymbology, BarcodeEAN13, BarcodeEAN8, BarcodeCode128, BarcodeCode93 : Enum "Barcode Symbology";
        BarcodeSymbology2D, BarcodeDataMatrix : Enum "Barcode Symbology 2D";
        GTINBarCode, GTINBarCodeEan13, GTINBarCodeEan8, GTINBarCode128, GTINBarCode93 : Text;
        GTINQRCode, DataMatrixCode : Text;

    trigger OnInitReport()
    begin
        BarcodeSymbology := Enum::"Barcode Symbology"::Code39;
        BarcodeCode128 := Enum::"Barcode Symbology"::Code128;
        BarcodeCode93 := Enum::"Barcode Symbology"::Code93;
        BarcodeEAN13 := Enum::"Barcode Symbology"::"EAN-13";
        BarcodeEAN8 := Enum::"Barcode Symbology"::"EAN-8";

        //QR
        BarcodeSymbology2D := Enum::"Barcode Symbology 2D"::"QR-Code";
        BarcodeDataMatrix := Enum::"Barcode Symbology 2D"::"Data Matrix";
    end;
}
