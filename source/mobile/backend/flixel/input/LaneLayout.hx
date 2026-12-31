package mobile.backend.flixel.input;

/**
 * Shared lane helpers for FNF It's 777.
 *
 * The current Psych gameplay pipeline still creates and judges four standard
 * lanes. This class provides validated lane layout and touch-ID mapping for
 * the planned 4-9 lane extension without changing existing gameplay behavior.
 */
class LaneLayout
{
	public static inline var MIN_LANES:Int = 4;
	public static inline var MAX_LANES:Int = 9;
	public static inline var DEFAULT_LANES:Int = 5;

	private static final LANE_COLORS:Array<Int> = [
		0xFFC24B99,
		0xFF00FFFF,
		0xFF12FA05,
		0xFFF9393F,
		0xFFFFC000,
		0xFF9B59B6,
		0xFF3498DB,
		0xFFE67E22,
		0xFF2ECC71
	];

	/** Keeps lane count inside the supported project range. */
	public static inline function clampCount(count:Int):Int
	{
		return count < MIN_LANES ? MIN_LANES : (count > MAX_LANES ? MAX_LANES : count);
	}

	/** Returns an evenly divided lane width for the current screen width. */
	public static inline function laneWidth(screenWidth:Float, count:Int):Float
	{
		return screenWidth / clampCount(count);
	}

	/** Returns the display color assigned to a lane index. */
	public static inline function laneColor(index:Int):Int
	{
		return LANE_COLORS[index < 0 ? 0 : (index >= LANE_COLORS.length ? LANE_COLORS.length - 1 : index)];
	}

	/**
	 * Maps lane indices to the nine generic touch IDs supported by TouchInputID.
	 * This mapping is for the upcoming multi-lane touch controls; the standard
	 * four-lane input path remains unchanged until gameplay integration is done.
	 */
	public static function touchID(index:Int):TouchInputID
	{
		return switch (index)
		{
			case 0: TouchInputID.A;
			case 1: TouchInputID.B;
			case 2: TouchInputID.C;
			case 3: TouchInputID.D;
			case 4: TouchInputID.E;
			case 5: TouchInputID.V;
			case 6: TouchInputID.X;
			case 7: TouchInputID.Y;
			case 8: TouchInputID.Z;
			default: TouchInputID.NONE;
		}
	}
}
