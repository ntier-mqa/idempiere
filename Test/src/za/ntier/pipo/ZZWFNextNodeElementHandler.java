package za.ntier.pipo;

import javax.xml.transform.sax.TransformerHandler;

import org.adempiere.pipo2.Element;
import org.adempiere.pipo2.PIPOContext;
import org.adempiere.pipo2.PackOut;
import org.adempiere.pipo2.handler.GenericPOElementHandler;
import org.xml.sax.SAXException;
import org.xml.sax.helpers.AttributesImpl;

import za.ntier.models.I_ZZ_WF_Lines;
import za.ntier.models.I_ZZ_WF_Next_Node;

/**
 * Pack-in handler for ZZ_WF_Next_Node.
 *
 * ZZ_WF_Lines_ID (parent FK, NOT NULL) is absent from pack-out XML. This handler
 * injects the parent record ID into the element properties so that PoFiller picks
 * it up and sets it via set_ValueNoCheck before the PO is saved.
 */
public class ZZWFNextNodeElementHandler extends GenericPOElementHandler {

	@Override
	public void startElement(PIPOContext ctx, Element element) throws SAXException {
		if (element.parent != null
				&& I_ZZ_WF_Lines.Table_Name.equals(element.parent.getElementValue())
				&& element.parent.recordId instanceof Integer) {
			int parentId = (Integer) element.parent.recordId;
			if (parentId > 0 && !element.properties.containsKey(I_ZZ_WF_Next_Node.COLUMNNAME_ZZ_WF_Lines_ID)) {
				Element fkElement = new Element("", I_ZZ_WF_Next_Node.COLUMNNAME_ZZ_WF_Lines_ID,
						I_ZZ_WF_Next_Node.COLUMNNAME_ZZ_WF_Lines_ID, new AttributesImpl());
				fkElement.contents.append(parentId);
				element.properties.put(I_ZZ_WF_Next_Node.COLUMNNAME_ZZ_WF_Lines_ID, fkElement);
			}
		}
		super.startElement(ctx, element);
	}

	@Override
	public void endElement(PIPOContext ctx, Element element) throws SAXException {
		super.endElement(ctx, element);
	}

	@Override
	public void packOut(PackOut packout, TransformerHandler packoutHandler,
			TransformerHandler docHandler, int recordId) throws Exception {
		super.packOut(packout, packoutHandler, docHandler, recordId);
	}
}
