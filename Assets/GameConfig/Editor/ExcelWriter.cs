using System;
using System.Collections.Generic;
using System.IO;
using System.IO.Compression;
using System.Linq;
using System.Text;
using System.Xml;

namespace GameConfig.Editor
{
    // Produce ordinary OOXML with explicit types. No Excel installation or COM is required.
    public static class ExcelWriter
    {
        const string SheetNs = "http://schemas.openxmlformats.org/spreadsheetml/2006/main";
        const string RelNs = "http://schemas.openxmlformats.org/officeDocument/2006/relationships";

        static void Put(ZipArchive archive, string path, string data)
        {
            using var s = new StreamWriter(archive.CreateEntry(path).Open(), new UTF8Encoding(false));
            s.Write(data);
        }

        public static void Write(string file, IEnumerable<KeyValuePair<string,List<string[]>>> sheets)
        {
            Directory.CreateDirectory(Path.GetDirectoryName(Path.GetFullPath(file)));
            using var archive = ZipFile.Open(file, ZipArchiveMode.Create);
            var content = new StringBuilder("<Types xmlns=\"http://schemas.openxmlformats.org/package/2006/content-types\"><Default Extension=\"rels\" ContentType=\"application/vnd.openxmlformats-package.relationships+xml\"/><Default Extension=\"xml\" ContentType=\"application/xml\"/><Override PartName=\"/xl/workbook.xml\" ContentType=\"application/vnd.openxmlformats-officedocument.spreadsheetml.sheet.main+xml\"/><Override PartName=\"/xl/styles.xml\" ContentType=\"application/vnd.openxmlformats-officedocument.spreadsheetml.styles+xml\"/>");
            var rel = new StringBuilder("<Relationships xmlns=\"http://schemas.openxmlformats.org/package/2006/relationships\"><Relationship Id=\"style\" Type=\""+RelNs+"/styles\" Target=\"styles.xml\"/>");
            var book = new StringBuilder("<workbook xmlns=\""+SheetNs+"\" xmlns:r=\""+RelNs+"\"><sheets>");
            int i = 0;
            var names = new HashSet<string>(StringComparer.OrdinalIgnoreCase);
            foreach(var pair in sheets)
            {
                if (!names.Add(pair.Key)) throw new InvalidDataException("Duplicate sheet " + pair.Key);
                i++;
                book.Append($"<sheet name=\"{pair.Key}\" sheetId=\"{i}\" r:id=\"rId{i}\"/>");
                rel.Append($"<Relationship Id=\"rId{i}\" Type=\"{RelNs}/worksheet\" Target=\"worksheets/sheet{i}.xml\"/>");
                content.Append($"<Override PartName=\"/xl/worksheets/sheet{i}.xml\" ContentType=\"application/vnd.openxmlformats-officedocument.spreadsheetml.worksheet+xml\"/>");
                using var stream = archive.CreateEntry($"xl/worksheets/sheet{i}.xml").Open();
                WriteSheet(stream, pair.Value);
            }
            Put(archive,"[Content_Types].xml",content.Append("</Types>").ToString());
            Put(archive,"xl/workbook.xml",book.Append("</sheets></workbook>").ToString());
            Put(archive,"xl/_rels/workbook.xml.rels",rel.Append("</Relationships>").ToString());
            Put(archive,"_rels/.rels","<Relationships xmlns=\"http://schemas.openxmlformats.org/package/2006/relationships\"><Relationship Id=\"rId1\" Type=\""+RelNs+"/officeDocument\" Target=\"xl/workbook.xml\"/></Relationships>");
            Put(archive,"xl/styles.xml","<styleSheet xmlns=\""+SheetNs+"\">"+
              "<fonts count=\"2\"><font><sz val=\"11\"/><name val=\"Arial\"/></font><font><b/><sz val=\"11\"/><color rgb=\"FFFFFFFF\"/><name val=\"Arial\"/></font></fonts>"+
              "<fills count=\"5\"><fill><patternFill patternType=\"none\"/></fill><fill><patternFill patternType=\"gray125\"/></fill>"+
              "<fill><patternFill patternType=\"solid\"><fgColor rgb=\"FF243954\"/></patternFill></fill><fill><patternFill patternType=\"solid\"><fgColor rgb=\"FFD9E8F4\"/></patternFill></fill><fill><patternFill patternType=\"solid\"><fgColor rgb=\"FFFFF5DD\"/></patternFill></fill></fills>"+
              "<borders count=\"1\"><border/></borders><cellStyleXfs count=\"1\"><xf numFmtId=\"0\" fontId=\"0\" fillId=\"0\" borderId=\"0\"/></cellStyleXfs>"+
              "<cellXfs count=\"5\"><xf numFmtId=\"0\" fontId=\"0\" fillId=\"0\" borderId=\"0\" xfId=\"0\"/>"+
              "<xf numFmtId=\"0\" fontId=\"1\" fillId=\"2\" borderId=\"0\" xfId=\"0\" applyFill=\"1\" applyFont=\"1\"/>"+
              "<xf numFmtId=\"0\" fontId=\"0\" fillId=\"3\" borderId=\"0\" xfId=\"0\" applyFill=\"1\"/>"+
              "<xf numFmtId=\"0\" fontId=\"0\" fillId=\"4\" borderId=\"0\" xfId=\"0\" applyFill=\"1\"/>"+
              "<xf numFmtId=\"49\" fontId=\"0\" fillId=\"4\" borderId=\"0\" xfId=\"0\" applyFill=\"1\" applyNumberFormat=\"1\"/>"+
              "</cellXfs><cellStyles count=\"1\"><cellStyle name=\"Normal\" xfId=\"0\" builtinId=\"0\"/></cellStyles></styleSheet>");
        }

        static string Column(int n) => n <= 0 ? "" : Column((n-1)/26) + (char)('A' + (n-1)%26);

        static void WriteSheet(Stream stream, List<string[]> rows)
        {
            using var w = XmlWriter.Create(stream, new XmlWriterSettings { Encoding = new UTF8Encoding(false) });
            int headers = rows[1][0] == "##type" ? 3 : 2;
            int n = rows[0].Length;
            string[] columns = Enumerable.Range(1,n).Select(Column).ToArray();
            w.WriteStartElement("worksheet",SheetNs);
            w.WriteRaw($"<sheetViews><sheetView workbookViewId=\"0\"><pane xSplit=\"4\" ySplit=\"{headers}\" topLeftCell=\"E{headers+1}\" activePane=\"bottomRight\" state=\"frozen\"/></sheetView></sheetViews><sheetFormatPr defaultRowHeight=\"20\"/><cols>");
            for(int c=0;c<n;c++)
            {
                int width = Math.Min(68,Math.Max(12,rows.Max(r=>r[c].Length) + 4));
                w.WriteRaw($"<col min=\"{c+1}\" max=\"{c+1}\" width=\"{width}\" customWidth=\"1\"/>");
            }
            w.WriteRaw("</cols><sheetData>");
            for(int r=0;r<rows.Count;r++)
            {
                w.WriteRaw($"<row r=\"{r+1}\">");
                for(int c=0;c<n;c++)
                {
                    string v=rows[r][c];
                    if(string.IsNullOrEmpty(v)) continue;
                    string t= r>=headers && headers==3 ? rows[1][c] : "string";
                    bool number = t=="int", boolean = t=="bool";
                    int style = r==0 ? 1 : r<headers ? 2 : c<=3 ? 0 : number||boolean ? 3 : 4;
                    string cellType = number ? "n" : boolean ? "b" : "inlineStr";
                    w.WriteRaw($"<c r=\"{columns[c]}{r+1}\" s=\"{style}\" t=\"{cellType}\">");
                    if (boolean || number) w.WriteElementString("v",SheetNs,number ? v : bool.Parse(v) ? "1" : "0");
                    else { w.WriteRaw("<is><t xml:space=\"preserve\">"); w.WriteString(v); w.WriteRaw("</t></is>"); }
                    w.WriteRaw("</c>");
                }
                w.WriteRaw("</row>");
            }
            w.WriteRaw("</sheetData>");
            if (rows.Count>headers) w.WriteRaw($"<autoFilter ref=\"A{headers}:{columns[n-1]}{rows.Count}\"/>");
            w.WriteEndElement();
        }
    }
}
