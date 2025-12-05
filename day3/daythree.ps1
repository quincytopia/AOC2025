<#
Algo could basically just grab the biggest number that has any number behind it, then the biggest number past that index.

Take 234234234234278 for example. Is has a length of 15, so an index of 0..14.
If we take 0..13 and grab the biggest number, we can the find the index of the biggest number and search the second part of the input.

23423423423427: In 0..13 the biggest numner is 7, which is index 13.
Then we take what's left over, in this case only index 14, and choose the highest number. In this case, 8.

With 818181911112111, we search for the biggest number of 0..13, which is the number 9. It has an index of 6.
Then we search 7..14 and grab the next biggest number, which is 18.

#>


# (?(9)9|no)

#$ 9|8|7|6|5|4|3|2|1|0

$bay = import-csv .\daythreeinput.txt -Header "Data"
$maxVoltage = 0

foreach ($bank in $bay){
    $bankLength = ($bank.data.Length-1)
    $firstNum = [char][int]($bank.data[0..($bankLength-1)] | Measure-Object -Maximum).Maximum
    $firstNumIndex = [array]::IndexOf($bank.data[0..($bankLength-1)],$firstNum)

    $secondNum = [char][int]($bank.data[($firstNumIndex+1)..$bankLength] | Measure-Object -Maximum).Maximum
    $voltage = $firstNum+$secondNum
    $maxVoltage += $voltage
}
$maxVoltage