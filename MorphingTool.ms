-- Reset XForm and collapse immediately
-- Save this as ResetXForm.ms in your scripts folder

global UI_DELAY_TIME = 1.0

macroScript ResetXFormCollapse
category:"Custom Tools"
tooltip:"Reset XForm and Collapse"
buttonText:"Reset XForm"
(
    fn resetXFormAndCollapse obj =
    (
        if obj != undefined then
        (
            -- Add XForm modifier
            local xformMod = XForm()
            addModifier obj xformMod
            
            -- Small delay to ensure modifier is registered
            sleep 0.5
            
            -- Collapse the stack
            maxOps.CollapseNodeTo obj 1 true
            
            format "XForm reset and collapsed on: %\n" obj.name
        )
    )
    
    if selection.count > 0 then
    (
        for obj in selection do
        (
            resetXFormAndCollapse obj
        )
        format "% object(s) processed.\n" selection.count
    )
    else
    (
    )
)

-- Auto-Morph Focus - MAXscript for 3ds Max 2024
global autoMorphEnabled = false
global trackedObjects = #()
global delayRetryCount = 0

rollout delayReselectRoll "Delay Reselect" (
    timer t1 interval:500 active:true
    
    on t1 tick do (
        delayRetryCount += 1
        
        local skinMod = $.modifiers[1]
        local bonesLoaded = true
        
        if classOf skinMod == Skin then (
            bonesLoaded = (skinOps.getNumberBones skinMod > 0)
        )
        
        if bonesLoaded then (
            try (
                modPanel.setCurrentObject $.modifiers[2] ui:true
            ) catch (
xxx                format "ERROR in delayed setCurrentObject: %\n" (getCurrentException())
            )
        ) else (
            format "Skin not fully loaded yet; retrying later...\n"
        )
        
        if delayRetryCount >= 2 then (
            destroyDialog delayReselectRoll
            delayRetryCount = 0
        )
    )
)

fn startDelayedReselect = (
    delayRetryCount = 0
    createDialog delayReselectRoll pos:[-100,-100] width:10 height:10 visible:false
)

fn focusMorphModifier obj =
(
    if obj == undefined then (
        return false
    )
    
    local modCount = obj.modifiers.count
    
    if modCount < 2 then (
        return false
    )
    
    try (
        modPanel.setCurrentObject $.modifiers[2] ui:true
    ) catch (
        format "ERROR in setCurrentObject: %\n" (getCurrentException())
        return false
    )
    
    startDelayedReselect()
    
    return true
)

fn isObjectTracked obj =
(
    return findItem trackedObjects obj > 0
)

fn addObjectToTracking obj =
(
    if not isObjectTracked obj then (
        append trackedObjects obj
        return true
    )
    return false
)

fn removeObjectFromTracking obj =
(
    local idx = findItem trackedObjects obj
    if idx > 0 then (
        deleteItem trackedObjects idx
        return true
    )
    return false
)

global selectionCallbackID = undefined

fn onSelectionChanged =
(
    if selection.count == 1 then (
        local selectedObj = selection[1]
        local isTracked = isObjectTracked selectedObj
        
        if isTracked then (
            max modify mode
            local focusResult = focusMorphModifier selectedObj
            format "Focus completed with result: %\n" focusResult
        )
    )
)

fn startSelectionListener =
(
    if selectionCallbackID != undefined then (
        callbacks.removeScripts id:selectionCallbackID
    )
    
    selectionCallbackID = callbacks.addScript #selectionSetChanged "onSelectionChanged()" id:#autoMorphCallback
)

fn stopSelectionListener =
(
    if selectionCallbackID != undefined then (
        callbacks.removeScripts id:#autoMorphCallback
        selectionCallbackID = undefined
    )
)

macroScript AutoMorphFocus
category:"Custom Tools"
tooltip:"Toggle Auto-Morph Focus Tracking"
buttonText:"Auto Morph Focus"
(
    autoMorphEnabled = not autoMorphEnabled
    
    if autoMorphEnabled then (
        if selection.count > 0 then (
            for obj in selection do (
                local wasAdded = addObjectToTracking obj
                
                if wasAdded then (
                    format "Added: %\n" obj.name
                ) else (
                    local wasRemoved = removeObjectFromTracking obj
                    
                    if wasRemoved then (
                        format "Removed: %\n" obj.name
                    )
                )
            )
            
            startSelectionListener()
            format "Tracked objects: %\n" trackedObjects.count
        ) else (
            autoMorphEnabled = false
        )
    ) else (
        trackedObjects = #()
        stopSelectionListener()
    )
)