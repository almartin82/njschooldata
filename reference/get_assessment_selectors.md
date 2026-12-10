# Discover assessment request selectors

Lists the explicit selectors accepted by the existing assessment
fetchers. Legacy files contain all printed subjects together, indicated
by \`all\`. PARCC/NJSLA science and ACCESS English language proficiency
remain distinct tests. This catalogue does not download data or combine
assessment results.

## Usage

``` r
get_assessment_selectors()
```

## Value

A data frame with type, fetcher, end_year, grade and subject.

## Examples

``` r
get_assessment_selectors()
#>                  type             fetcher end_year grade
#> 1          assessment         fetch_parcc     2015    10
#> 2          assessment         fetch_parcc     2015    11
#> 3          assessment         fetch_parcc     2015     3
#> 4          assessment         fetch_parcc     2015     4
#> 5          assessment         fetch_parcc     2015     5
#> 6          assessment         fetch_parcc     2015     6
#> 7          assessment         fetch_parcc     2015     7
#> 8          assessment         fetch_parcc     2015     8
#> 9          assessment         fetch_parcc     2015     9
#> 10         assessment         fetch_parcc     2015     3
#> 11         assessment         fetch_parcc     2015     4
#> 12         assessment         fetch_parcc     2015     5
#> 13         assessment         fetch_parcc     2015     6
#> 14         assessment         fetch_parcc     2015     7
#> 15         assessment         fetch_parcc     2015     8
#> 16         assessment         fetch_parcc     2015  ALG1
#> 17         assessment         fetch_parcc     2015  ALG2
#> 18         assessment         fetch_parcc     2015   GEO
#> 19         assessment         fetch_parcc     2016    10
#> 20         assessment         fetch_parcc     2016    11
#> 21         assessment         fetch_parcc     2016     3
#> 22         assessment         fetch_parcc     2016     4
#> 23         assessment         fetch_parcc     2016     5
#> 24         assessment         fetch_parcc     2016     6
#> 25         assessment         fetch_parcc     2016     7
#> 26         assessment         fetch_parcc     2016     8
#> 27         assessment         fetch_parcc     2016     9
#> 28         assessment         fetch_parcc     2016     3
#> 29         assessment         fetch_parcc     2016     4
#> 30         assessment         fetch_parcc     2016     5
#> 31         assessment         fetch_parcc     2016     6
#> 32         assessment         fetch_parcc     2016     7
#> 33         assessment         fetch_parcc     2016     8
#> 34         assessment         fetch_parcc     2016  ALG1
#> 35         assessment         fetch_parcc     2016  ALG2
#> 36         assessment         fetch_parcc     2016   GEO
#> 37         assessment         fetch_parcc     2017    10
#> 38         assessment         fetch_parcc     2017    11
#> 39         assessment         fetch_parcc     2017     3
#> 40         assessment         fetch_parcc     2017     4
#> 41         assessment         fetch_parcc     2017     5
#> 42         assessment         fetch_parcc     2017     6
#> 43         assessment         fetch_parcc     2017     7
#> 44         assessment         fetch_parcc     2017     8
#> 45         assessment         fetch_parcc     2017     9
#> 46         assessment         fetch_parcc     2017     3
#> 47         assessment         fetch_parcc     2017     4
#> 48         assessment         fetch_parcc     2017     5
#> 49         assessment         fetch_parcc     2017     6
#> 50         assessment         fetch_parcc     2017     7
#> 51         assessment         fetch_parcc     2017     8
#> 52         assessment         fetch_parcc     2017  ALG1
#> 53         assessment         fetch_parcc     2017  ALG2
#> 54         assessment         fetch_parcc     2017   GEO
#> 55         assessment         fetch_parcc     2018    10
#> 56         assessment         fetch_parcc     2018    11
#> 57         assessment         fetch_parcc     2018     3
#> 58         assessment         fetch_parcc     2018     4
#> 59         assessment         fetch_parcc     2018     5
#> 60         assessment         fetch_parcc     2018     6
#> 61         assessment         fetch_parcc     2018     7
#> 62         assessment         fetch_parcc     2018     8
#> 63         assessment         fetch_parcc     2018     9
#> 64         assessment         fetch_parcc     2018     3
#> 65         assessment         fetch_parcc     2018     4
#> 66         assessment         fetch_parcc     2018     5
#> 67         assessment         fetch_parcc     2018     6
#> 68         assessment         fetch_parcc     2018     7
#> 69         assessment         fetch_parcc     2018     8
#> 70         assessment         fetch_parcc     2018  ALG1
#> 71         assessment         fetch_parcc     2018  ALG2
#> 72         assessment         fetch_parcc     2018   GEO
#> 73         assessment         fetch_parcc     2019    10
#> 74         assessment         fetch_parcc     2019     3
#> 75         assessment         fetch_parcc     2019     4
#> 76         assessment         fetch_parcc     2019     5
#> 77         assessment         fetch_parcc     2019     6
#> 78         assessment         fetch_parcc     2019     7
#> 79         assessment         fetch_parcc     2019     8
#> 80         assessment         fetch_parcc     2019     9
#> 81         assessment         fetch_parcc     2019     3
#> 82         assessment         fetch_parcc     2019     4
#> 83         assessment         fetch_parcc     2019     5
#> 84         assessment         fetch_parcc     2019     6
#> 85         assessment         fetch_parcc     2019     7
#> 86         assessment         fetch_parcc     2019     8
#> 87         assessment         fetch_parcc     2019  ALG1
#> 88         assessment         fetch_parcc     2019  ALG2
#> 89         assessment         fetch_parcc     2019   GEO
#> 90         assessment         fetch_parcc     2019    11
#> 91         assessment         fetch_parcc     2019     5
#> 92         assessment         fetch_parcc     2019     8
#> 93         assessment         fetch_parcc     2022     3
#> 94         assessment         fetch_parcc     2022     4
#> 95         assessment         fetch_parcc     2022     5
#> 96         assessment         fetch_parcc     2022     6
#> 97         assessment         fetch_parcc     2022     7
#> 98         assessment         fetch_parcc     2022     8
#> 99         assessment         fetch_parcc     2022     9
#> 100        assessment         fetch_parcc     2022     3
#> 101        assessment         fetch_parcc     2022     4
#> 102        assessment         fetch_parcc     2022     5
#> 103        assessment         fetch_parcc     2022     6
#> 104        assessment         fetch_parcc     2022     7
#> 105        assessment         fetch_parcc     2022     8
#> 106        assessment         fetch_parcc     2022  ALG1
#> 107        assessment         fetch_parcc     2022  ALG2
#> 108        assessment         fetch_parcc     2022   GEO
#> 109        assessment         fetch_parcc     2022    11
#> 110        assessment         fetch_parcc     2022     5
#> 111        assessment         fetch_parcc     2022     8
#> 112        assessment         fetch_parcc     2023     3
#> 113        assessment         fetch_parcc     2023     4
#> 114        assessment         fetch_parcc     2023     5
#> 115        assessment         fetch_parcc     2023     6
#> 116        assessment         fetch_parcc     2023     7
#> 117        assessment         fetch_parcc     2023     8
#> 118        assessment         fetch_parcc     2023     9
#> 119        assessment         fetch_parcc     2023     3
#> 120        assessment         fetch_parcc     2023     4
#> 121        assessment         fetch_parcc     2023     5
#> 122        assessment         fetch_parcc     2023     6
#> 123        assessment         fetch_parcc     2023     7
#> 124        assessment         fetch_parcc     2023     8
#> 125        assessment         fetch_parcc     2023  ALG1
#> 126        assessment         fetch_parcc     2023  ALG2
#> 127        assessment         fetch_parcc     2023   GEO
#> 128        assessment         fetch_parcc     2023    11
#> 129        assessment         fetch_parcc     2023     5
#> 130        assessment         fetch_parcc     2023     8
#> 131        assessment         fetch_parcc     2024     3
#> 132        assessment         fetch_parcc     2024     4
#> 133        assessment         fetch_parcc     2024     5
#> 134        assessment         fetch_parcc     2024     6
#> 135        assessment         fetch_parcc     2024     7
#> 136        assessment         fetch_parcc     2024     8
#> 137        assessment         fetch_parcc     2024     9
#> 138        assessment         fetch_parcc     2024     3
#> 139        assessment         fetch_parcc     2024     4
#> 140        assessment         fetch_parcc     2024     5
#> 141        assessment         fetch_parcc     2024     6
#> 142        assessment         fetch_parcc     2024     7
#> 143        assessment         fetch_parcc     2024     8
#> 144        assessment         fetch_parcc     2024  ALG1
#> 145        assessment         fetch_parcc     2024  ALG2
#> 146        assessment         fetch_parcc     2024   GEO
#> 147        assessment         fetch_parcc     2024    11
#> 148        assessment         fetch_parcc     2024     5
#> 149        assessment         fetch_parcc     2024     8
#> 150        assessment         fetch_parcc     2025     3
#> 151        assessment         fetch_parcc     2025     4
#> 152        assessment         fetch_parcc     2025     5
#> 153        assessment         fetch_parcc     2025     6
#> 154        assessment         fetch_parcc     2025     7
#> 155        assessment         fetch_parcc     2025     8
#> 156        assessment         fetch_parcc     2025     9
#> 157        assessment         fetch_parcc     2025     3
#> 158        assessment         fetch_parcc     2025     4
#> 159        assessment         fetch_parcc     2025     5
#> 160        assessment         fetch_parcc     2025     6
#> 161        assessment         fetch_parcc     2025     7
#> 162        assessment         fetch_parcc     2025     8
#> 163        assessment         fetch_parcc     2025  ALG1
#> 164        assessment         fetch_parcc     2025  ALG2
#> 165        assessment         fetch_parcc     2025   GEO
#> 166        assessment         fetch_parcc     2025    11
#> 167        assessment         fetch_parcc     2025     5
#> 168        assessment         fetch_parcc     2025     8
#> 169        assessment         fetch_parcc     2026     3
#> 170        assessment         fetch_parcc     2026     4
#> 171        assessment         fetch_parcc     2026     5
#> 172        assessment         fetch_parcc     2026     6
#> 173        assessment         fetch_parcc     2026     7
#> 174        assessment         fetch_parcc     2026     8
#> 175        assessment         fetch_parcc     2026     9
#> 176        assessment         fetch_parcc     2026     3
#> 177        assessment         fetch_parcc     2026     4
#> 178        assessment         fetch_parcc     2026     5
#> 179        assessment         fetch_parcc     2026     6
#> 180        assessment         fetch_parcc     2026     7
#> 181        assessment         fetch_parcc     2026     8
#> 182        assessment         fetch_parcc     2026  ALG1
#> 183        assessment         fetch_parcc     2026  ALG2
#> 184        assessment         fetch_parcc     2026   GEO
#> 185        assessment         fetch_parcc     2026    11
#> 186        assessment         fetch_parcc     2026     5
#> 187        assessment         fetch_parcc     2026     8
#> 188 assessment_access        fetch_access     2022   all
#> 189 assessment_access        fetch_access     2023   all
#> 190 assessment_access        fetch_access     2024   all
#> 191 assessment_access        fetch_access     2025   all
#> 192 assessment_legacy fetch_old_nj_assess     2004    11
#> 193 assessment_legacy fetch_old_nj_assess     2004     3
#> 194 assessment_legacy fetch_old_nj_assess     2004     4
#> 195 assessment_legacy fetch_old_nj_assess     2004     8
#> 196 assessment_legacy fetch_old_nj_assess     2005    11
#> 197 assessment_legacy fetch_old_nj_assess     2005     3
#> 198 assessment_legacy fetch_old_nj_assess     2005     4
#> 199 assessment_legacy fetch_old_nj_assess     2005     8
#> 200 assessment_legacy fetch_old_nj_assess     2006    11
#> 201 assessment_legacy fetch_old_nj_assess     2006     3
#> 202 assessment_legacy fetch_old_nj_assess     2006     4
#> 203 assessment_legacy fetch_old_nj_assess     2006     5
#> 204 assessment_legacy fetch_old_nj_assess     2006     6
#> 205 assessment_legacy fetch_old_nj_assess     2006     7
#> 206 assessment_legacy fetch_old_nj_assess     2006     8
#> 207 assessment_legacy fetch_old_nj_assess     2007    11
#> 208 assessment_legacy fetch_old_nj_assess     2007     3
#> 209 assessment_legacy fetch_old_nj_assess     2007     4
#> 210 assessment_legacy fetch_old_nj_assess     2007     5
#> 211 assessment_legacy fetch_old_nj_assess     2007     6
#> 212 assessment_legacy fetch_old_nj_assess     2007     7
#> 213 assessment_legacy fetch_old_nj_assess     2007     8
#> 214 assessment_legacy fetch_old_nj_assess     2008    11
#> 215 assessment_legacy fetch_old_nj_assess     2008     3
#> 216 assessment_legacy fetch_old_nj_assess     2008     4
#> 217 assessment_legacy fetch_old_nj_assess     2008     5
#> 218 assessment_legacy fetch_old_nj_assess     2008     6
#> 219 assessment_legacy fetch_old_nj_assess     2008     7
#> 220 assessment_legacy fetch_old_nj_assess     2008     8
#> 221 assessment_legacy fetch_old_nj_assess     2009    11
#> 222 assessment_legacy fetch_old_nj_assess     2009     3
#> 223 assessment_legacy fetch_old_nj_assess     2009     4
#> 224 assessment_legacy fetch_old_nj_assess     2009     5
#> 225 assessment_legacy fetch_old_nj_assess     2009     6
#> 226 assessment_legacy fetch_old_nj_assess     2009     7
#> 227 assessment_legacy fetch_old_nj_assess     2009     8
#> 228 assessment_legacy fetch_old_nj_assess     2010    11
#> 229 assessment_legacy fetch_old_nj_assess     2010     3
#> 230 assessment_legacy fetch_old_nj_assess     2010     4
#> 231 assessment_legacy fetch_old_nj_assess     2010     5
#> 232 assessment_legacy fetch_old_nj_assess     2010     6
#> 233 assessment_legacy fetch_old_nj_assess     2010     7
#> 234 assessment_legacy fetch_old_nj_assess     2010     8
#> 235 assessment_legacy fetch_old_nj_assess     2011    11
#> 236 assessment_legacy fetch_old_nj_assess     2011     3
#> 237 assessment_legacy fetch_old_nj_assess     2011     4
#> 238 assessment_legacy fetch_old_nj_assess     2011     5
#> 239 assessment_legacy fetch_old_nj_assess     2011     6
#> 240 assessment_legacy fetch_old_nj_assess     2011     7
#> 241 assessment_legacy fetch_old_nj_assess     2011     8
#> 242 assessment_legacy fetch_old_nj_assess     2012    11
#> 243 assessment_legacy fetch_old_nj_assess     2012     3
#> 244 assessment_legacy fetch_old_nj_assess     2012     4
#> 245 assessment_legacy fetch_old_nj_assess     2012     5
#> 246 assessment_legacy fetch_old_nj_assess     2012     6
#> 247 assessment_legacy fetch_old_nj_assess     2012     7
#> 248 assessment_legacy fetch_old_nj_assess     2012     8
#> 249 assessment_legacy fetch_old_nj_assess     2013    11
#> 250 assessment_legacy fetch_old_nj_assess     2013     3
#> 251 assessment_legacy fetch_old_nj_assess     2013     4
#> 252 assessment_legacy fetch_old_nj_assess     2013     5
#> 253 assessment_legacy fetch_old_nj_assess     2013     6
#> 254 assessment_legacy fetch_old_nj_assess     2013     7
#> 255 assessment_legacy fetch_old_nj_assess     2013     8
#> 256 assessment_legacy fetch_old_nj_assess     2014    11
#> 257 assessment_legacy fetch_old_nj_assess     2014     3
#> 258 assessment_legacy fetch_old_nj_assess     2014     4
#> 259 assessment_legacy fetch_old_nj_assess     2014     5
#> 260 assessment_legacy fetch_old_nj_assess     2014     6
#> 261 assessment_legacy fetch_old_nj_assess     2014     7
#> 262 assessment_legacy fetch_old_nj_assess     2014     8
#> 263  assessment_njgpa         fetch_njgpa     2022    GP
#> 264  assessment_njgpa         fetch_njgpa     2022    GP
#> 265  assessment_njgpa         fetch_njgpa     2023    GP
#> 266  assessment_njgpa         fetch_njgpa     2023    GP
#> 267  assessment_njgpa         fetch_njgpa     2024    GP
#> 268  assessment_njgpa         fetch_njgpa     2024    GP
#> 269  assessment_njgpa         fetch_njgpa     2025    GP
#> 270  assessment_njgpa         fetch_njgpa     2025    GP
#> 271  assessment_njgpa         fetch_njgpa     2026    GP
#> 272  assessment_njgpa         fetch_njgpa     2026    GP
#>                          subject
#> 1                            ela
#> 2                            ela
#> 3                            ela
#> 4                            ela
#> 5                            ela
#> 6                            ela
#> 7                            ela
#> 8                            ela
#> 9                            ela
#> 10                          math
#> 11                          math
#> 12                          math
#> 13                          math
#> 14                          math
#> 15                          math
#> 16                          math
#> 17                          math
#> 18                          math
#> 19                           ela
#> 20                           ela
#> 21                           ela
#> 22                           ela
#> 23                           ela
#> 24                           ela
#> 25                           ela
#> 26                           ela
#> 27                           ela
#> 28                          math
#> 29                          math
#> 30                          math
#> 31                          math
#> 32                          math
#> 33                          math
#> 34                          math
#> 35                          math
#> 36                          math
#> 37                           ela
#> 38                           ela
#> 39                           ela
#> 40                           ela
#> 41                           ela
#> 42                           ela
#> 43                           ela
#> 44                           ela
#> 45                           ela
#> 46                          math
#> 47                          math
#> 48                          math
#> 49                          math
#> 50                          math
#> 51                          math
#> 52                          math
#> 53                          math
#> 54                          math
#> 55                           ela
#> 56                           ela
#> 57                           ela
#> 58                           ela
#> 59                           ela
#> 60                           ela
#> 61                           ela
#> 62                           ela
#> 63                           ela
#> 64                          math
#> 65                          math
#> 66                          math
#> 67                          math
#> 68                          math
#> 69                          math
#> 70                          math
#> 71                          math
#> 72                          math
#> 73                           ela
#> 74                           ela
#> 75                           ela
#> 76                           ela
#> 77                           ela
#> 78                           ela
#> 79                           ela
#> 80                           ela
#> 81                          math
#> 82                          math
#> 83                          math
#> 84                          math
#> 85                          math
#> 86                          math
#> 87                          math
#> 88                          math
#> 89                          math
#> 90                       science
#> 91                       science
#> 92                       science
#> 93                           ela
#> 94                           ela
#> 95                           ela
#> 96                           ela
#> 97                           ela
#> 98                           ela
#> 99                           ela
#> 100                         math
#> 101                         math
#> 102                         math
#> 103                         math
#> 104                         math
#> 105                         math
#> 106                         math
#> 107                         math
#> 108                         math
#> 109                      science
#> 110                      science
#> 111                      science
#> 112                          ela
#> 113                          ela
#> 114                          ela
#> 115                          ela
#> 116                          ela
#> 117                          ela
#> 118                          ela
#> 119                         math
#> 120                         math
#> 121                         math
#> 122                         math
#> 123                         math
#> 124                         math
#> 125                         math
#> 126                         math
#> 127                         math
#> 128                      science
#> 129                      science
#> 130                      science
#> 131                          ela
#> 132                          ela
#> 133                          ela
#> 134                          ela
#> 135                          ela
#> 136                          ela
#> 137                          ela
#> 138                         math
#> 139                         math
#> 140                         math
#> 141                         math
#> 142                         math
#> 143                         math
#> 144                         math
#> 145                         math
#> 146                         math
#> 147                      science
#> 148                      science
#> 149                      science
#> 150                          ela
#> 151                          ela
#> 152                          ela
#> 153                          ela
#> 154                          ela
#> 155                          ela
#> 156                          ela
#> 157                         math
#> 158                         math
#> 159                         math
#> 160                         math
#> 161                         math
#> 162                         math
#> 163                         math
#> 164                         math
#> 165                         math
#> 166                      science
#> 167                      science
#> 168                      science
#> 169                          ela
#> 170                          ela
#> 171                          ela
#> 172                          ela
#> 173                          ela
#> 174                          ela
#> 175                          ela
#> 176                         math
#> 177                         math
#> 178                         math
#> 179                         math
#> 180                         math
#> 181                         math
#> 182                         math
#> 183                         math
#> 184                         math
#> 185                      science
#> 186                      science
#> 187                      science
#> 188 english_language_proficiency
#> 189 english_language_proficiency
#> 190 english_language_proficiency
#> 191 english_language_proficiency
#> 192                          all
#> 193                          all
#> 194                          all
#> 195                          all
#> 196                          all
#> 197                          all
#> 198                          all
#> 199                          all
#> 200                          all
#> 201                          all
#> 202                          all
#> 203                          all
#> 204                          all
#> 205                          all
#> 206                          all
#> 207                          all
#> 208                          all
#> 209                          all
#> 210                          all
#> 211                          all
#> 212                          all
#> 213                          all
#> 214                          all
#> 215                          all
#> 216                          all
#> 217                          all
#> 218                          all
#> 219                          all
#> 220                          all
#> 221                          all
#> 222                          all
#> 223                          all
#> 224                          all
#> 225                          all
#> 226                          all
#> 227                          all
#> 228                          all
#> 229                          all
#> 230                          all
#> 231                          all
#> 232                          all
#> 233                          all
#> 234                          all
#> 235                          all
#> 236                          all
#> 237                          all
#> 238                          all
#> 239                          all
#> 240                          all
#> 241                          all
#> 242                          all
#> 243                          all
#> 244                          all
#> 245                          all
#> 246                          all
#> 247                          all
#> 248                          all
#> 249                          all
#> 250                          all
#> 251                          all
#> 252                          all
#> 253                          all
#> 254                          all
#> 255                          all
#> 256                          all
#> 257                          all
#> 258                          all
#> 259                          all
#> 260                          all
#> 261                          all
#> 262                          all
#> 263                          ela
#> 264                         math
#> 265                          ela
#> 266                         math
#> 267                          ela
#> 268                         math
#> 269                          ela
#> 270                         math
#> 271                          ela
#> 272                         math
subset(get_assessment_selectors(), end_year == 2025)
#>                  type      fetcher end_year grade                      subject
#> 150        assessment  fetch_parcc     2025     3                          ela
#> 151        assessment  fetch_parcc     2025     4                          ela
#> 152        assessment  fetch_parcc     2025     5                          ela
#> 153        assessment  fetch_parcc     2025     6                          ela
#> 154        assessment  fetch_parcc     2025     7                          ela
#> 155        assessment  fetch_parcc     2025     8                          ela
#> 156        assessment  fetch_parcc     2025     9                          ela
#> 157        assessment  fetch_parcc     2025     3                         math
#> 158        assessment  fetch_parcc     2025     4                         math
#> 159        assessment  fetch_parcc     2025     5                         math
#> 160        assessment  fetch_parcc     2025     6                         math
#> 161        assessment  fetch_parcc     2025     7                         math
#> 162        assessment  fetch_parcc     2025     8                         math
#> 163        assessment  fetch_parcc     2025  ALG1                         math
#> 164        assessment  fetch_parcc     2025  ALG2                         math
#> 165        assessment  fetch_parcc     2025   GEO                         math
#> 166        assessment  fetch_parcc     2025    11                      science
#> 167        assessment  fetch_parcc     2025     5                      science
#> 168        assessment  fetch_parcc     2025     8                      science
#> 191 assessment_access fetch_access     2025   all english_language_proficiency
#> 269  assessment_njgpa  fetch_njgpa     2025    GP                          ela
#> 270  assessment_njgpa  fetch_njgpa     2025    GP                         math
subset(get_assessment_selectors(), type == "assessment_legacy")
#>                  type             fetcher end_year grade subject
#> 192 assessment_legacy fetch_old_nj_assess     2004    11     all
#> 193 assessment_legacy fetch_old_nj_assess     2004     3     all
#> 194 assessment_legacy fetch_old_nj_assess     2004     4     all
#> 195 assessment_legacy fetch_old_nj_assess     2004     8     all
#> 196 assessment_legacy fetch_old_nj_assess     2005    11     all
#> 197 assessment_legacy fetch_old_nj_assess     2005     3     all
#> 198 assessment_legacy fetch_old_nj_assess     2005     4     all
#> 199 assessment_legacy fetch_old_nj_assess     2005     8     all
#> 200 assessment_legacy fetch_old_nj_assess     2006    11     all
#> 201 assessment_legacy fetch_old_nj_assess     2006     3     all
#> 202 assessment_legacy fetch_old_nj_assess     2006     4     all
#> 203 assessment_legacy fetch_old_nj_assess     2006     5     all
#> 204 assessment_legacy fetch_old_nj_assess     2006     6     all
#> 205 assessment_legacy fetch_old_nj_assess     2006     7     all
#> 206 assessment_legacy fetch_old_nj_assess     2006     8     all
#> 207 assessment_legacy fetch_old_nj_assess     2007    11     all
#> 208 assessment_legacy fetch_old_nj_assess     2007     3     all
#> 209 assessment_legacy fetch_old_nj_assess     2007     4     all
#> 210 assessment_legacy fetch_old_nj_assess     2007     5     all
#> 211 assessment_legacy fetch_old_nj_assess     2007     6     all
#> 212 assessment_legacy fetch_old_nj_assess     2007     7     all
#> 213 assessment_legacy fetch_old_nj_assess     2007     8     all
#> 214 assessment_legacy fetch_old_nj_assess     2008    11     all
#> 215 assessment_legacy fetch_old_nj_assess     2008     3     all
#> 216 assessment_legacy fetch_old_nj_assess     2008     4     all
#> 217 assessment_legacy fetch_old_nj_assess     2008     5     all
#> 218 assessment_legacy fetch_old_nj_assess     2008     6     all
#> 219 assessment_legacy fetch_old_nj_assess     2008     7     all
#> 220 assessment_legacy fetch_old_nj_assess     2008     8     all
#> 221 assessment_legacy fetch_old_nj_assess     2009    11     all
#> 222 assessment_legacy fetch_old_nj_assess     2009     3     all
#> 223 assessment_legacy fetch_old_nj_assess     2009     4     all
#> 224 assessment_legacy fetch_old_nj_assess     2009     5     all
#> 225 assessment_legacy fetch_old_nj_assess     2009     6     all
#> 226 assessment_legacy fetch_old_nj_assess     2009     7     all
#> 227 assessment_legacy fetch_old_nj_assess     2009     8     all
#> 228 assessment_legacy fetch_old_nj_assess     2010    11     all
#> 229 assessment_legacy fetch_old_nj_assess     2010     3     all
#> 230 assessment_legacy fetch_old_nj_assess     2010     4     all
#> 231 assessment_legacy fetch_old_nj_assess     2010     5     all
#> 232 assessment_legacy fetch_old_nj_assess     2010     6     all
#> 233 assessment_legacy fetch_old_nj_assess     2010     7     all
#> 234 assessment_legacy fetch_old_nj_assess     2010     8     all
#> 235 assessment_legacy fetch_old_nj_assess     2011    11     all
#> 236 assessment_legacy fetch_old_nj_assess     2011     3     all
#> 237 assessment_legacy fetch_old_nj_assess     2011     4     all
#> 238 assessment_legacy fetch_old_nj_assess     2011     5     all
#> 239 assessment_legacy fetch_old_nj_assess     2011     6     all
#> 240 assessment_legacy fetch_old_nj_assess     2011     7     all
#> 241 assessment_legacy fetch_old_nj_assess     2011     8     all
#> 242 assessment_legacy fetch_old_nj_assess     2012    11     all
#> 243 assessment_legacy fetch_old_nj_assess     2012     3     all
#> 244 assessment_legacy fetch_old_nj_assess     2012     4     all
#> 245 assessment_legacy fetch_old_nj_assess     2012     5     all
#> 246 assessment_legacy fetch_old_nj_assess     2012     6     all
#> 247 assessment_legacy fetch_old_nj_assess     2012     7     all
#> 248 assessment_legacy fetch_old_nj_assess     2012     8     all
#> 249 assessment_legacy fetch_old_nj_assess     2013    11     all
#> 250 assessment_legacy fetch_old_nj_assess     2013     3     all
#> 251 assessment_legacy fetch_old_nj_assess     2013     4     all
#> 252 assessment_legacy fetch_old_nj_assess     2013     5     all
#> 253 assessment_legacy fetch_old_nj_assess     2013     6     all
#> 254 assessment_legacy fetch_old_nj_assess     2013     7     all
#> 255 assessment_legacy fetch_old_nj_assess     2013     8     all
#> 256 assessment_legacy fetch_old_nj_assess     2014    11     all
#> 257 assessment_legacy fetch_old_nj_assess     2014     3     all
#> 258 assessment_legacy fetch_old_nj_assess     2014     4     all
#> 259 assessment_legacy fetch_old_nj_assess     2014     5     all
#> 260 assessment_legacy fetch_old_nj_assess     2014     6     all
#> 261 assessment_legacy fetch_old_nj_assess     2014     7     all
#> 262 assessment_legacy fetch_old_nj_assess     2014     8     all
```
