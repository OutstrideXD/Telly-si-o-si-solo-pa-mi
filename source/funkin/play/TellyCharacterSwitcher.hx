package funkin.play;

using StringTools;

import sys.FileSystem;
import sys.io.File;
import funkin.backend.Paths;

typedef CharChangeEvent = {
	var step:Int;
	var charName:String;
}

class TellyCharacterSwitcher
{
	public static var ccEvents:Array<CharChangeEvent> = [];
	public static var caEvents:Array<CharChangeEvent> = [];

	public static function loadSongChanges(songFolder:String):Void
	{
		var ccPath = Paths.mods('songs/$songFolder/bf.cc');
		var caPath = Paths.mods('songs/$songFolder/dad.ca');

		#if MODS_ALLOWED
		var modCc = Paths.modFolders('songs/$songFolder/bf.cc');
		var modCa = Paths.modFolders('songs/$songFolder/dad.ca');
		if (FileSystem.exists(modCc)) ccPath = modCc;
		if (FileSystem.exists(modCa)) caPath = modCa;
		#end

		ccEvents = parseFile(ccPath);
		caEvents = parseFile(caPath);
	}

	private static function parseFile(path:String):Array<CharChangeEvent>
	{
		var list:Array<CharChangeEvent> = [];
		if (!FileSystem.exists(path)) return list;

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
