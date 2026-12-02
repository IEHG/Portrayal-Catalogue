-- #1 - Check symbol and linestyle for surface
-- #2 - Check DEPTH_VALUE: if nil -> symbol?
-- Referenced portrayal rules.
require 'OBSTRN07'

-- Underwater/awash rock main entry point.
function UnderwaterAwashRock(feature, featurePortrayal, contextParameters)
	local viewingGroup
	local DEPTH_VALUE = feature.valueOfSounding or feature.defaultClearanceDepth

	if DEPTH_VALUE == nil then
		viewingGroup = 34051
		featurePortrayal:AddInstructions('ViewingGroup:34051;DrawingPriority:12;DisplayPlane:UnderRadar')
		featurePortrayal:AddInstructions('PointInstruction:FLTHAZ02')
		--error('Neither valueOfSounding or defaultClearanceDepth have a value') 
	else
	if feature.PrimitiveType == PrimitiveType.Point then
		-- Simplified and paper chart points use the same symbolization
		viewingGroup = 34050
		if contextParameters.RadarOverlay then
			featurePortrayal:AddInstructions('ViewingGroup:34050;DrawingPriority:12;DisplayPlane:OverRadar')
		else
			featurePortrayal:AddInstructions('ViewingGroup:34050;DrawingPriority:12;DisplayPlane:UnderRadar')
		end
		viewingGroup = OBSTRN07(feature, featurePortrayal, contextParameters, viewingGroup)
	elseif feature.PrimitiveType == PrimitiveType.Surface then
		-- Simplified and paper chart points use the same symbolization
		viewingGroup = 34050
		if contextParameters.RadarOverlay then
			featurePortrayal:AddInstructions('ViewingGroup:34050;DrawingPriority:12;DisplayPlane:OverRadar')
		else
			featurePortrayal:AddInstructions('ViewingGroup:34050;DrawingPriority:12;DisplayPlane:UnderRadar')
		end
		featurePortrayal:AddInstructions('PointInstruction:OBSTRN01')
		featurePortrayal:SimpleLineStyle('dash',0.32,'CSTLN')
		featurePortrayal:AddInstructions('LineInstruction:_simple_')
		viewingGroup=34050
	else
		error('Invalid primitive type or mariner settings passed to portrayal')
	end
end

	return viewingGroup
end
