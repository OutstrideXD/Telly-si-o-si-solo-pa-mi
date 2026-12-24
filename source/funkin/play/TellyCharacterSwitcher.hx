package funkin.play;

using StringTools;

import sys.FileSystem;
import sys.io.File;

typedef CharChangeEvent = {
	var step:Int;
	var charName:String;
}

class TellyCharacterSwitcher
{
	public static var ccEvents:Array<CharChangeEvent> = [];
	public static var caEvents:Array<CharChangeEvent> = [];

	public static function loadSongChanges(ccPath:String, caPath:String, ?modCcPath:String = '', ?modCaPath:String = ''):Void
	{
		var finalCc = (modCcPath != '' && FileSystem.exists(modCcPath)) ? modCcPath : ccPath;
		var finalCa = (modCaPath != '' && FileSystem.exists(modCaPath)) ? modCaPath : caPath;

		ccEvents = parseFile(finalCc);
		caEvents = parseFile(finalCa);
	}

	private static function parseFile(path:String):Array<CharChangeEvent>
	{
		var list:Array<CharChangeEvent> = [];
		if (path == '' || !FileSystem.exists(path)) return list;

		var lines = File.getContent(path).split('\n');
		for (raw in lines)
		{
			var line = StringTools.trim(raw);
			if (line == '' || StringTools.startsWith(line, '//') || !line.contains(':')) continue;

			var parts = line.split(':');
			var stepNum = Std.parseInt(StringTools.trim(parts[0]));
			var charId = StringTools.trim(parts[1]);

			if (stepNum != null && charId != '')
			{
				list.push({step: stepNum, charName: charId});
			}
		}
		return list;
	}
}
