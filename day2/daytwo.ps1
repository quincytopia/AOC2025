$puzInput = [regex]::Split((get-content .\daytwoinput.txt),',')
$count = 0
foreach ($range in $puzInput) {
    $upperLower = [regex]::Split($range,'-')
    #$idRange = ($upperLower[0])..($upperLower[1])


    for ($id = [long]($upperLower[0]); $id -le [long]($upperLower[1]); $id++){
        $idLength = ($id.ToString().length)
        #if (($idLength%2) -eq 0){

            # $firstHalf = $id.ToString()[0..((($id.ToString().length)/2)-1)] -join ''
            # $matchCount = [regex]::Matches("$($id.ToString())","$firstHalf").groups.count
            # if ($matchCount -eq 2) { 
            #     $count += [long]$id
            # } 

            $patternMatched = $false
            for ($i = 0; $i -lt ($idLength/2); $i++){
                $searchPattern = $id.ToString()[0..$i] -join ''
                $matchCount = [regex]::Matches("$($id.ToString())","$searchPattern").groups.count
                if((($matchCount*($i+1)) -eq $idLength) -and ($patternMatched -eq $false) -and ($matchCount -eq 1)) {
                    $count += [long]$id
                    $patternMatched = $true
                }   
            }
        #}
    }
}
$count


# 30260171261 is too high. 30260171216