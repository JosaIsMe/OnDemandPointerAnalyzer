; ModuleID = 'stb_image_write.h'
source_filename = "stb_image_write.h"
target datalayout = "e-m:e-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-unknown-linux4.19.0-musl"

%struct.stbi__write_context = type { ptr, ptr, ptr, [64 x i8], i32, i32 }
%struct.__va_list_tag = type { i32, i32, ptr, ptr }

@stbi_write_png_compression_level = dso_local global i32 8, align 4
@stbi_write_tga_with_rle = dso_local global i32 1, align 4
@stbi_write_force_png_filter = dso_local global i32 -1, align 4
@stbi__flip_vertically_on_write = internal global i32 0, align 4
@stbi_zlib_compress.lengthc = internal global [30 x i16] [i16 3, i16 4, i16 5, i16 6, i16 7, i16 8, i16 9, i16 10, i16 11, i16 13, i16 15, i16 17, i16 19, i16 23, i16 27, i16 31, i16 35, i16 43, i16 51, i16 59, i16 67, i16 83, i16 99, i16 115, i16 131, i16 163, i16 195, i16 227, i16 258, i16 259], align 16
@stbi_zlib_compress.lengtheb = internal global [29 x i8] c"\00\00\00\00\00\00\00\00\01\01\01\01\02\02\02\02\03\03\03\03\04\04\04\04\05\05\05\05\00", align 16
@stbi_zlib_compress.distc = internal global [31 x i16] [i16 1, i16 2, i16 3, i16 4, i16 5, i16 7, i16 9, i16 13, i16 17, i16 25, i16 33, i16 49, i16 65, i16 97, i16 129, i16 193, i16 257, i16 385, i16 513, i16 769, i16 1025, i16 1537, i16 2049, i16 3073, i16 4097, i16 6145, i16 8193, i16 12289, i16 16385, i16 24577, i16 -32768], align 16
@stbi_zlib_compress.disteb = internal global [30 x i8] c"\00\00\00\00\01\01\02\02\03\03\04\04\05\05\06\06\07\07\08\08\09\09\0A\0A\0B\0B\0C\0C\0D\0D", align 16
@__const.stbi_write_png_to_mem.ctype = private unnamed_addr constant [5 x i32] [i32 -1, i32 0, i32 4, i32 2, i32 6], align 16
@__const.stbi_write_png_to_mem.sig = private unnamed_addr constant [8 x i8] c"\89PNG\0D\0A\1A\0A", align 1
@.str = private unnamed_addr constant [5 x i8] c"IHDR\00", align 1
@.str.1 = private unnamed_addr constant [5 x i8] c"IDAT\00", align 1
@.str.2 = private unnamed_addr constant [5 x i8] c"IEND\00", align 1
@.str.3 = private unnamed_addr constant [3 x i8] c"wb\00", align 1
@.str.4 = private unnamed_addr constant [24 x i8] c"11 4 22 44 44 22 444444\00", align 1
@.str.5 = private unnamed_addr constant [47 x i8] c"11 4 22 44 44 22 444444 4444 4 444 444 444 444\00", align 1
@__const.stbiw__write_pixel.bg = private unnamed_addr constant [3 x i8] c"\FF\00\FF", align 1
@.str.6 = private unnamed_addr constant [16 x i8] c"111 221 2222 11\00", align 1
@__const.stbi_write_hdr_core.header_str_part1 = private unnamed_addr constant [40 x i8] c"EXPOSURE=          1.0000000000000\0A\0A-Y \00", align 16
@__const.stbi_write_hdr_core.header_str_part2 = private unnamed_addr constant [5 x i8] c" +X \00", align 1
@__const.stbi_write_hdr_core.header = private unnamed_addr constant [66 x i8] c"#?RADIANCE\0A# Written by stb_image_write.h\0AFORMAT=32-bit_rle_rgbe\0A\00", align 16
@__const.stbiw__write_hdr_scanline.scanlineheader = private unnamed_addr constant [4 x i8] c"\02\02\00\00", align 1
@stbiw__encode_png_line.mapping = internal global [5 x i32] [i32 0, i32 1, i32 2, i32 3, i32 4], align 16
@stbiw__encode_png_line.firstmap = internal global [5 x i32] [i32 0, i32 1, i32 0, i32 5, i32 6], align 16
@stbiw__crc32.crc_table = internal global [256 x i32] [i32 0, i32 1996959894, i32 -301047508, i32 -1727442502, i32 124634137, i32 1886057615, i32 -379345611, i32 -1637575261, i32 249268274, i32 2044508324, i32 -522852066, i32 -1747789432, i32 162941995, i32 2125561021, i32 -407360249, i32 -1866523247, i32 498536548, i32 1789927666, i32 -205950648, i32 -2067906082, i32 450548861, i32 1843258603, i32 -187386543, i32 -2083289657, i32 325883990, i32 1684777152, i32 -43845254, i32 -1973040660, i32 335633487, i32 1661365465, i32 -99664541, i32 -1928851979, i32 997073096, i32 1281953886, i32 -715111964, i32 -1570279054, i32 1006888145, i32 1258607687, i32 -770865667, i32 -1526024853, i32 901097722, i32 1119000684, i32 -608450090, i32 -1396901568, i32 853044451, i32 1172266101, i32 -589951537, i32 -1412350631, i32 651767980, i32 1373503546, i32 -925412992, i32 -1076862698, i32 565507253, i32 1454621731, i32 -809855591, i32 -1195530993, i32 671266974, i32 1594198024, i32 -972236366, i32 -1324619484, i32 795835527, i32 1483230225, i32 -1050600021, i32 -1234817731, i32 1994146192, i32 31158534, i32 -1731059524, i32 -271249366, i32 1907459465, i32 112637215, i32 -1614814043, i32 -390540237, i32 2013776290, i32 251722036, i32 -1777751922, i32 -519137256, i32 2137656763, i32 141376813, i32 -1855689577, i32 -429695999, i32 1802195444, i32 476864866, i32 -2056965928, i32 -228458418, i32 1812370925, i32 453092731, i32 -2113342271, i32 -183516073, i32 1706088902, i32 314042704, i32 -1950435094, i32 -54949764, i32 1658658271, i32 366619977, i32 -1932296973, i32 -69972891, i32 1303535960, i32 984961486, i32 -1547960204, i32 -725929758, i32 1256170817, i32 1037604311, i32 -1529756563, i32 -740887301, i32 1131014506, i32 879679996, i32 -1385723834, i32 -631195440, i32 1141124467, i32 855842277, i32 -1442165665, i32 -586318647, i32 1342533948, i32 654459306, i32 -1106571248, i32 -921952122, i32 1466479909, i32 544179635, i32 -1184443383, i32 -832445281, i32 1591671054, i32 702138776, i32 -1328506846, i32 -942167884, i32 1504918807, i32 783551873, i32 -1212326853, i32 -1061524307, i32 -306674912, i32 -1698712650, i32 62317068, i32 1957810842, i32 -355121351, i32 -1647151185, i32 81470997, i32 1943803523, i32 -480048366, i32 -1805370492, i32 225274430, i32 2053790376, i32 -468791541, i32 -1828061283, i32 167816743, i32 2097651377, i32 -267414716, i32 -2029476910, i32 503444072, i32 1762050814, i32 -144550051, i32 -2140837941, i32 426522225, i32 1852507879, i32 -19653770, i32 -1982649376, i32 282753626, i32 1742555852, i32 -105259153, i32 -1900089351, i32 397917763, i32 1622183637, i32 -690576408, i32 -1580100738, i32 953729732, i32 1340076626, i32 -776247311, i32 -1497606297, i32 1068828381, i32 1219638859, i32 -670225446, i32 -1358292148, i32 906185462, i32 1090812512, i32 -547295293, i32 -1469587627, i32 829329135, i32 1181335161, i32 -882789492, i32 -1134132454, i32 628085408, i32 1382605366, i32 -871598187, i32 -1156888829, i32 570562233, i32 1426400815, i32 -977650754, i32 -1296233688, i32 733239954, i32 1555261956, i32 -1026031705, i32 -1244606671, i32 752459403, i32 1541320221, i32 -1687895376, i32 -328994266, i32 1969922972, i32 40735498, i32 -1677130071, i32 -351390145, i32 1913087877, i32 83908371, i32 -1782625662, i32 -491226604, i32 2075208622, i32 213261112, i32 -1831694693, i32 -438977011, i32 2094854071, i32 198958881, i32 -2032938284, i32 -237706686, i32 1759359992, i32 534414190, i32 -2118248755, i32 -155638181, i32 1873836001, i32 414664567, i32 -2012718362, i32 -15766928, i32 1711684554, i32 285281116, i32 -1889165569, i32 -127750551, i32 1634467795, i32 376229701, i32 -1609899400, i32 -686959890, i32 1308918612, i32 956543938, i32 -1486412191, i32 -799009033, i32 1231636301, i32 1047427035, i32 -1362007478, i32 -640263460, i32 1088359270, i32 936918000, i32 -1447252397, i32 -558129467, i32 1202900863, i32 817233897, i32 -1111625188, i32 -893730166, i32 1404277552, i32 615818150, i32 -1160759803, i32 -841546093, i32 1423857449, i32 601450431, i32 -1285129682, i32 -1000256840, i32 1567103746, i32 711928724, i32 -1274298825, i32 -1022587231, i32 1510334235, i32 755167117], align 16
@stbi_write_jpg_core.std_dc_luminance_nrcodes = internal constant [17 x i8] c"\00\00\01\05\01\01\01\01\01\01\00\00\00\00\00\00\00", align 16
@stbi_write_jpg_core.std_dc_luminance_values = internal constant [12 x i8] c"\00\01\02\03\04\05\06\07\08\09\0A\0B", align 1
@stbi_write_jpg_core.std_ac_luminance_nrcodes = internal constant [17 x i8] c"\00\00\02\01\03\03\02\04\03\05\05\04\04\00\00\01}", align 16
@stbi_write_jpg_core.std_ac_luminance_values = internal constant [162 x i8] c"\01\02\03\00\04\11\05\12!1A\06\13Qa\07\22q\142\81\91\A1\08#B\B1\C1\15R\D1\F0$3br\82\09\0A\16\17\18\19\1A%&'()*456789:CDEFGHIJSTUVWXYZcdefghijstuvwxyz\83\84\85\86\87\88\89\8A\92\93\94\95\96\97\98\99\9A\A2\A3\A4\A5\A6\A7\A8\A9\AA\B2\B3\B4\B5\B6\B7\B8\B9\BA\C2\C3\C4\C5\C6\C7\C8\C9\CA\D2\D3\D4\D5\D6\D7\D8\D9\DA\E1\E2\E3\E4\E5\E6\E7\E8\E9\EA\F1\F2\F3\F4\F5\F6\F7\F8\F9\FA", align 16
@stbi_write_jpg_core.std_dc_chrominance_nrcodes = internal constant [17 x i8] c"\00\00\03\01\01\01\01\01\01\01\01\01\00\00\00\00\00", align 16
@stbi_write_jpg_core.std_dc_chrominance_values = internal constant [12 x i8] c"\00\01\02\03\04\05\06\07\08\09\0A\0B", align 1
@stbi_write_jpg_core.std_ac_chrominance_nrcodes = internal constant [17 x i8] c"\00\00\02\01\02\04\04\03\04\07\05\04\04\00\01\02w", align 16
@stbi_write_jpg_core.std_ac_chrominance_values = internal constant [162 x i8] c"\00\01\02\03\11\04\05!1\06\12AQ\07aq\13\222\81\08\14B\91\A1\B1\C1\09#3R\F0\15br\D1\0A\16$4\E1%\F1\17\18\19\1A&'()*56789:CDEFGHIJSTUVWXYZcdefghijstuvwxyz\82\83\84\85\86\87\88\89\8A\92\93\94\95\96\97\98\99\9A\A2\A3\A4\A5\A6\A7\A8\A9\AA\B2\B3\B4\B5\B6\B7\B8\B9\BA\C2\C3\C4\C5\C6\C7\C8\C9\CA\D2\D3\D4\D5\D6\D7\D8\D9\DA\E2\E3\E4\E5\E6\E7\E8\E9\EA\F2\F3\F4\F5\F6\F7\F8\F9\FA", align 16
@stbi_write_jpg_core.YDC_HT = internal constant <{ [12 x [2 x i16]], [244 x [2 x i16]] }> <{ [12 x [2 x i16]] [[2 x i16] [i16 0, i16 2], [2 x i16] [i16 2, i16 3], [2 x i16] [i16 3, i16 3], [2 x i16] [i16 4, i16 3], [2 x i16] [i16 5, i16 3], [2 x i16] [i16 6, i16 3], [2 x i16] [i16 14, i16 4], [2 x i16] [i16 30, i16 5], [2 x i16] [i16 62, i16 6], [2 x i16] [i16 126, i16 7], [2 x i16] [i16 254, i16 8], [2 x i16] [i16 510, i16 9]], [244 x [2 x i16]] zeroinitializer }>, align 16
@stbi_write_jpg_core.UVDC_HT = internal constant <{ [12 x [2 x i16]], [244 x [2 x i16]] }> <{ [12 x [2 x i16]] [[2 x i16] [i16 0, i16 2], [2 x i16] [i16 1, i16 2], [2 x i16] [i16 2, i16 2], [2 x i16] [i16 6, i16 3], [2 x i16] [i16 14, i16 4], [2 x i16] [i16 30, i16 5], [2 x i16] [i16 62, i16 6], [2 x i16] [i16 126, i16 7], [2 x i16] [i16 254, i16 8], [2 x i16] [i16 510, i16 9], [2 x i16] [i16 1022, i16 10], [2 x i16] [i16 2046, i16 11]], [244 x [2 x i16]] zeroinitializer }>, align 16
@stbi_write_jpg_core.YAC_HT = internal constant [256 x [2 x i16]] [[2 x i16] [i16 10, i16 4], [2 x i16] [i16 0, i16 2], [2 x i16] [i16 1, i16 2], [2 x i16] [i16 4, i16 3], [2 x i16] [i16 11, i16 4], [2 x i16] [i16 26, i16 5], [2 x i16] [i16 120, i16 7], [2 x i16] [i16 248, i16 8], [2 x i16] [i16 1014, i16 10], [2 x i16] [i16 -126, i16 16], [2 x i16] [i16 -125, i16 16], [2 x i16] zeroinitializer, [2 x i16] zeroinitializer, [2 x i16] zeroinitializer, [2 x i16] zeroinitializer, [2 x i16] zeroinitializer, [2 x i16] zeroinitializer, [2 x i16] [i16 12, i16 4], [2 x i16] [i16 27, i16 5], [2 x i16] [i16 121, i16 7], [2 x i16] [i16 502, i16 9], [2 x i16] [i16 2038, i16 11], [2 x i16] [i16 -124, i16 16], [2 x i16] [i16 -123, i16 16], [2 x i16] [i16 -122, i16 16], [2 x i16] [i16 -121, i16 16], [2 x i16] [i16 -120, i16 16], [2 x i16] zeroinitializer, [2 x i16] zeroinitializer, [2 x i16] zeroinitializer, [2 x i16] zeroinitializer, [2 x i16] zeroinitializer, [2 x i16] zeroinitializer, [2 x i16] [i16 28, i16 5], [2 x i16] [i16 249, i16 8], [2 x i16] [i16 1015, i16 10], [2 x i16] [i16 4084, i16 12], [2 x i16] [i16 -119, i16 16], [2 x i16] [i16 -118, i16 16], [2 x i16] [i16 -117, i16 16], [2 x i16] [i16 -116, i16 16], [2 x i16] [i16 -115, i16 16], [2 x i16] [i16 -114, i16 16], [2 x i16] zeroinitializer, [2 x i16] zeroinitializer, [2 x i16] zeroinitializer, [2 x i16] zeroinitializer, [2 x i16] zeroinitializer, [2 x i16] zeroinitializer, [2 x i16] [i16 58, i16 6], [2 x i16] [i16 503, i16 9], [2 x i16] [i16 4085, i16 12], [2 x i16] [i16 -113, i16 16], [2 x i16] [i16 -112, i16 16], [2 x i16] [i16 -111, i16 16], [2 x i16] [i16 -110, i16 16], [2 x i16] [i16 -109, i16 16], [2 x i16] [i16 -108, i16 16], [2 x i16] [i16 -107, i16 16], [2 x i16] zeroinitializer, [2 x i16] zeroinitializer, [2 x i16] zeroinitializer, [2 x i16] zeroinitializer, [2 x i16] zeroinitializer, [2 x i16] zeroinitializer, [2 x i16] [i16 59, i16 6], [2 x i16] [i16 1016, i16 10], [2 x i16] [i16 -106, i16 16], [2 x i16] [i16 -105, i16 16], [2 x i16] [i16 -104, i16 16], [2 x i16] [i16 -103, i16 16], [2 x i16] [i16 -102, i16 16], [2 x i16] [i16 -101, i16 16], [2 x i16] [i16 -100, i16 16], [2 x i16] [i16 -99, i16 16], [2 x i16] zeroinitializer, [2 x i16] zeroinitializer, [2 x i16] zeroinitializer, [2 x i16] zeroinitializer, [2 x i16] zeroinitializer, [2 x i16] zeroinitializer, [2 x i16] [i16 122, i16 7], [2 x i16] [i16 2039, i16 11], [2 x i16] [i16 -98, i16 16], [2 x i16] [i16 -97, i16 16], [2 x i16] [i16 -96, i16 16], [2 x i16] [i16 -95, i16 16], [2 x i16] [i16 -94, i16 16], [2 x i16] [i16 -93, i16 16], [2 x i16] [i16 -92, i16 16], [2 x i16] [i16 -91, i16 16], [2 x i16] zeroinitializer, [2 x i16] zeroinitializer, [2 x i16] zeroinitializer, [2 x i16] zeroinitializer, [2 x i16] zeroinitializer, [2 x i16] zeroinitializer, [2 x i16] [i16 123, i16 7], [2 x i16] [i16 4086, i16 12], [2 x i16] [i16 -90, i16 16], [2 x i16] [i16 -89, i16 16], [2 x i16] [i16 -88, i16 16], [2 x i16] [i16 -87, i16 16], [2 x i16] [i16 -86, i16 16], [2 x i16] [i16 -85, i16 16], [2 x i16] [i16 -84, i16 16], [2 x i16] [i16 -83, i16 16], [2 x i16] zeroinitializer, [2 x i16] zeroinitializer, [2 x i16] zeroinitializer, [2 x i16] zeroinitializer, [2 x i16] zeroinitializer, [2 x i16] zeroinitializer, [2 x i16] [i16 250, i16 8], [2 x i16] [i16 4087, i16 12], [2 x i16] [i16 -82, i16 16], [2 x i16] [i16 -81, i16 16], [2 x i16] [i16 -80, i16 16], [2 x i16] [i16 -79, i16 16], [2 x i16] [i16 -78, i16 16], [2 x i16] [i16 -77, i16 16], [2 x i16] [i16 -76, i16 16], [2 x i16] [i16 -75, i16 16], [2 x i16] zeroinitializer, [2 x i16] zeroinitializer, [2 x i16] zeroinitializer, [2 x i16] zeroinitializer, [2 x i16] zeroinitializer, [2 x i16] zeroinitializer, [2 x i16] [i16 504, i16 9], [2 x i16] [i16 32704, i16 15], [2 x i16] [i16 -74, i16 16], [2 x i16] [i16 -73, i16 16], [2 x i16] [i16 -72, i16 16], [2 x i16] [i16 -71, i16 16], [2 x i16] [i16 -70, i16 16], [2 x i16] [i16 -69, i16 16], [2 x i16] [i16 -68, i16 16], [2 x i16] [i16 -67, i16 16], [2 x i16] zeroinitializer, [2 x i16] zeroinitializer, [2 x i16] zeroinitializer, [2 x i16] zeroinitializer, [2 x i16] zeroinitializer, [2 x i16] zeroinitializer, [2 x i16] [i16 505, i16 9], [2 x i16] [i16 -66, i16 16], [2 x i16] [i16 -65, i16 16], [2 x i16] [i16 -64, i16 16], [2 x i16] [i16 -63, i16 16], [2 x i16] [i16 -62, i16 16], [2 x i16] [i16 -61, i16 16], [2 x i16] [i16 -60, i16 16], [2 x i16] [i16 -59, i16 16], [2 x i16] [i16 -58, i16 16], [2 x i16] zeroinitializer, [2 x i16] zeroinitializer, [2 x i16] zeroinitializer, [2 x i16] zeroinitializer, [2 x i16] zeroinitializer, [2 x i16] zeroinitializer, [2 x i16] [i16 506, i16 9], [2 x i16] [i16 -57, i16 16], [2 x i16] [i16 -56, i16 16], [2 x i16] [i16 -55, i16 16], [2 x i16] [i16 -54, i16 16], [2 x i16] [i16 -53, i16 16], [2 x i16] [i16 -52, i16 16], [2 x i16] [i16 -51, i16 16], [2 x i16] [i16 -50, i16 16], [2 x i16] [i16 -49, i16 16], [2 x i16] zeroinitializer, [2 x i16] zeroinitializer, [2 x i16] zeroinitializer, [2 x i16] zeroinitializer, [2 x i16] zeroinitializer, [2 x i16] zeroinitializer, [2 x i16] [i16 1017, i16 10], [2 x i16] [i16 -48, i16 16], [2 x i16] [i16 -47, i16 16], [2 x i16] [i16 -46, i16 16], [2 x i16] [i16 -45, i16 16], [2 x i16] [i16 -44, i16 16], [2 x i16] [i16 -43, i16 16], [2 x i16] [i16 -42, i16 16], [2 x i16] [i16 -41, i16 16], [2 x i16] [i16 -40, i16 16], [2 x i16] zeroinitializer, [2 x i16] zeroinitializer, [2 x i16] zeroinitializer, [2 x i16] zeroinitializer, [2 x i16] zeroinitializer, [2 x i16] zeroinitializer, [2 x i16] [i16 1018, i16 10], [2 x i16] [i16 -39, i16 16], [2 x i16] [i16 -38, i16 16], [2 x i16] [i16 -37, i16 16], [2 x i16] [i16 -36, i16 16], [2 x i16] [i16 -35, i16 16], [2 x i16] [i16 -34, i16 16], [2 x i16] [i16 -33, i16 16], [2 x i16] [i16 -32, i16 16], [2 x i16] [i16 -31, i16 16], [2 x i16] zeroinitializer, [2 x i16] zeroinitializer, [2 x i16] zeroinitializer, [2 x i16] zeroinitializer, [2 x i16] zeroinitializer, [2 x i16] zeroinitializer, [2 x i16] [i16 2040, i16 11], [2 x i16] [i16 -30, i16 16], [2 x i16] [i16 -29, i16 16], [2 x i16] [i16 -28, i16 16], [2 x i16] [i16 -27, i16 16], [2 x i16] [i16 -26, i16 16], [2 x i16] [i16 -25, i16 16], [2 x i16] [i16 -24, i16 16], [2 x i16] [i16 -23, i16 16], [2 x i16] [i16 -22, i16 16], [2 x i16] zeroinitializer, [2 x i16] zeroinitializer, [2 x i16] zeroinitializer, [2 x i16] zeroinitializer, [2 x i16] zeroinitializer, [2 x i16] zeroinitializer, [2 x i16] [i16 -21, i16 16], [2 x i16] [i16 -20, i16 16], [2 x i16] [i16 -19, i16 16], [2 x i16] [i16 -18, i16 16], [2 x i16] [i16 -17, i16 16], [2 x i16] [i16 -16, i16 16], [2 x i16] [i16 -15, i16 16], [2 x i16] [i16 -14, i16 16], [2 x i16] [i16 -13, i16 16], [2 x i16] [i16 -12, i16 16], [2 x i16] zeroinitializer, [2 x i16] zeroinitializer, [2 x i16] zeroinitializer, [2 x i16] zeroinitializer, [2 x i16] zeroinitializer, [2 x i16] [i16 2041, i16 11], [2 x i16] [i16 -11, i16 16], [2 x i16] [i16 -10, i16 16], [2 x i16] [i16 -9, i16 16], [2 x i16] [i16 -8, i16 16], [2 x i16] [i16 -7, i16 16], [2 x i16] [i16 -6, i16 16], [2 x i16] [i16 -5, i16 16], [2 x i16] [i16 -4, i16 16], [2 x i16] [i16 -3, i16 16], [2 x i16] [i16 -2, i16 16], [2 x i16] zeroinitializer, [2 x i16] zeroinitializer, [2 x i16] zeroinitializer, [2 x i16] zeroinitializer, [2 x i16] zeroinitializer], align 16
@stbi_write_jpg_core.UVAC_HT = internal constant [256 x [2 x i16]] [[2 x i16] [i16 0, i16 2], [2 x i16] [i16 1, i16 2], [2 x i16] [i16 4, i16 3], [2 x i16] [i16 10, i16 4], [2 x i16] [i16 24, i16 5], [2 x i16] [i16 25, i16 5], [2 x i16] [i16 56, i16 6], [2 x i16] [i16 120, i16 7], [2 x i16] [i16 500, i16 9], [2 x i16] [i16 1014, i16 10], [2 x i16] [i16 4084, i16 12], [2 x i16] zeroinitializer, [2 x i16] zeroinitializer, [2 x i16] zeroinitializer, [2 x i16] zeroinitializer, [2 x i16] zeroinitializer, [2 x i16] zeroinitializer, [2 x i16] [i16 11, i16 4], [2 x i16] [i16 57, i16 6], [2 x i16] [i16 246, i16 8], [2 x i16] [i16 501, i16 9], [2 x i16] [i16 2038, i16 11], [2 x i16] [i16 4085, i16 12], [2 x i16] [i16 -120, i16 16], [2 x i16] [i16 -119, i16 16], [2 x i16] [i16 -118, i16 16], [2 x i16] [i16 -117, i16 16], [2 x i16] zeroinitializer, [2 x i16] zeroinitializer, [2 x i16] zeroinitializer, [2 x i16] zeroinitializer, [2 x i16] zeroinitializer, [2 x i16] zeroinitializer, [2 x i16] [i16 26, i16 5], [2 x i16] [i16 247, i16 8], [2 x i16] [i16 1015, i16 10], [2 x i16] [i16 4086, i16 12], [2 x i16] [i16 32706, i16 15], [2 x i16] [i16 -116, i16 16], [2 x i16] [i16 -115, i16 16], [2 x i16] [i16 -114, i16 16], [2 x i16] [i16 -113, i16 16], [2 x i16] [i16 -112, i16 16], [2 x i16] zeroinitializer, [2 x i16] zeroinitializer, [2 x i16] zeroinitializer, [2 x i16] zeroinitializer, [2 x i16] zeroinitializer, [2 x i16] zeroinitializer, [2 x i16] [i16 27, i16 5], [2 x i16] [i16 248, i16 8], [2 x i16] [i16 1016, i16 10], [2 x i16] [i16 4087, i16 12], [2 x i16] [i16 -111, i16 16], [2 x i16] [i16 -110, i16 16], [2 x i16] [i16 -109, i16 16], [2 x i16] [i16 -108, i16 16], [2 x i16] [i16 -107, i16 16], [2 x i16] [i16 -106, i16 16], [2 x i16] zeroinitializer, [2 x i16] zeroinitializer, [2 x i16] zeroinitializer, [2 x i16] zeroinitializer, [2 x i16] zeroinitializer, [2 x i16] zeroinitializer, [2 x i16] [i16 58, i16 6], [2 x i16] [i16 502, i16 9], [2 x i16] [i16 -105, i16 16], [2 x i16] [i16 -104, i16 16], [2 x i16] [i16 -103, i16 16], [2 x i16] [i16 -102, i16 16], [2 x i16] [i16 -101, i16 16], [2 x i16] [i16 -100, i16 16], [2 x i16] [i16 -99, i16 16], [2 x i16] [i16 -98, i16 16], [2 x i16] zeroinitializer, [2 x i16] zeroinitializer, [2 x i16] zeroinitializer, [2 x i16] zeroinitializer, [2 x i16] zeroinitializer, [2 x i16] zeroinitializer, [2 x i16] [i16 59, i16 6], [2 x i16] [i16 1017, i16 10], [2 x i16] [i16 -97, i16 16], [2 x i16] [i16 -96, i16 16], [2 x i16] [i16 -95, i16 16], [2 x i16] [i16 -94, i16 16], [2 x i16] [i16 -93, i16 16], [2 x i16] [i16 -92, i16 16], [2 x i16] [i16 -91, i16 16], [2 x i16] [i16 -90, i16 16], [2 x i16] zeroinitializer, [2 x i16] zeroinitializer, [2 x i16] zeroinitializer, [2 x i16] zeroinitializer, [2 x i16] zeroinitializer, [2 x i16] zeroinitializer, [2 x i16] [i16 121, i16 7], [2 x i16] [i16 2039, i16 11], [2 x i16] [i16 -89, i16 16], [2 x i16] [i16 -88, i16 16], [2 x i16] [i16 -87, i16 16], [2 x i16] [i16 -86, i16 16], [2 x i16] [i16 -85, i16 16], [2 x i16] [i16 -84, i16 16], [2 x i16] [i16 -83, i16 16], [2 x i16] [i16 -82, i16 16], [2 x i16] zeroinitializer, [2 x i16] zeroinitializer, [2 x i16] zeroinitializer, [2 x i16] zeroinitializer, [2 x i16] zeroinitializer, [2 x i16] zeroinitializer, [2 x i16] [i16 122, i16 7], [2 x i16] [i16 2040, i16 11], [2 x i16] [i16 -81, i16 16], [2 x i16] [i16 -80, i16 16], [2 x i16] [i16 -79, i16 16], [2 x i16] [i16 -78, i16 16], [2 x i16] [i16 -77, i16 16], [2 x i16] [i16 -76, i16 16], [2 x i16] [i16 -75, i16 16], [2 x i16] [i16 -74, i16 16], [2 x i16] zeroinitializer, [2 x i16] zeroinitializer, [2 x i16] zeroinitializer, [2 x i16] zeroinitializer, [2 x i16] zeroinitializer, [2 x i16] zeroinitializer, [2 x i16] [i16 249, i16 8], [2 x i16] [i16 -73, i16 16], [2 x i16] [i16 -72, i16 16], [2 x i16] [i16 -71, i16 16], [2 x i16] [i16 -70, i16 16], [2 x i16] [i16 -69, i16 16], [2 x i16] [i16 -68, i16 16], [2 x i16] [i16 -67, i16 16], [2 x i16] [i16 -66, i16 16], [2 x i16] [i16 -65, i16 16], [2 x i16] zeroinitializer, [2 x i16] zeroinitializer, [2 x i16] zeroinitializer, [2 x i16] zeroinitializer, [2 x i16] zeroinitializer, [2 x i16] zeroinitializer, [2 x i16] [i16 503, i16 9], [2 x i16] [i16 -64, i16 16], [2 x i16] [i16 -63, i16 16], [2 x i16] [i16 -62, i16 16], [2 x i16] [i16 -61, i16 16], [2 x i16] [i16 -60, i16 16], [2 x i16] [i16 -59, i16 16], [2 x i16] [i16 -58, i16 16], [2 x i16] [i16 -57, i16 16], [2 x i16] [i16 -56, i16 16], [2 x i16] zeroinitializer, [2 x i16] zeroinitializer, [2 x i16] zeroinitializer, [2 x i16] zeroinitializer, [2 x i16] zeroinitializer, [2 x i16] zeroinitializer, [2 x i16] [i16 504, i16 9], [2 x i16] [i16 -55, i16 16], [2 x i16] [i16 -54, i16 16], [2 x i16] [i16 -53, i16 16], [2 x i16] [i16 -52, i16 16], [2 x i16] [i16 -51, i16 16], [2 x i16] [i16 -50, i16 16], [2 x i16] [i16 -49, i16 16], [2 x i16] [i16 -48, i16 16], [2 x i16] [i16 -47, i16 16], [2 x i16] zeroinitializer, [2 x i16] zeroinitializer, [2 x i16] zeroinitializer, [2 x i16] zeroinitializer, [2 x i16] zeroinitializer, [2 x i16] zeroinitializer, [2 x i16] [i16 505, i16 9], [2 x i16] [i16 -46, i16 16], [2 x i16] [i16 -45, i16 16], [2 x i16] [i16 -44, i16 16], [2 x i16] [i16 -43, i16 16], [2 x i16] [i16 -42, i16 16], [2 x i16] [i16 -41, i16 16], [2 x i16] [i16 -40, i16 16], [2 x i16] [i16 -39, i16 16], [2 x i16] [i16 -38, i16 16], [2 x i16] zeroinitializer, [2 x i16] zeroinitializer, [2 x i16] zeroinitializer, [2 x i16] zeroinitializer, [2 x i16] zeroinitializer, [2 x i16] zeroinitializer, [2 x i16] [i16 506, i16 9], [2 x i16] [i16 -37, i16 16], [2 x i16] [i16 -36, i16 16], [2 x i16] [i16 -35, i16 16], [2 x i16] [i16 -34, i16 16], [2 x i16] [i16 -33, i16 16], [2 x i16] [i16 -32, i16 16], [2 x i16] [i16 -31, i16 16], [2 x i16] [i16 -30, i16 16], [2 x i16] [i16 -29, i16 16], [2 x i16] zeroinitializer, [2 x i16] zeroinitializer, [2 x i16] zeroinitializer, [2 x i16] zeroinitializer, [2 x i16] zeroinitializer, [2 x i16] zeroinitializer, [2 x i16] [i16 2041, i16 11], [2 x i16] [i16 -28, i16 16], [2 x i16] [i16 -27, i16 16], [2 x i16] [i16 -26, i16 16], [2 x i16] [i16 -25, i16 16], [2 x i16] [i16 -24, i16 16], [2 x i16] [i16 -23, i16 16], [2 x i16] [i16 -22, i16 16], [2 x i16] [i16 -21, i16 16], [2 x i16] [i16 -20, i16 16], [2 x i16] zeroinitializer, [2 x i16] zeroinitializer, [2 x i16] zeroinitializer, [2 x i16] zeroinitializer, [2 x i16] zeroinitializer, [2 x i16] zeroinitializer, [2 x i16] [i16 16352, i16 14], [2 x i16] [i16 -19, i16 16], [2 x i16] [i16 -18, i16 16], [2 x i16] [i16 -17, i16 16], [2 x i16] [i16 -16, i16 16], [2 x i16] [i16 -15, i16 16], [2 x i16] [i16 -14, i16 16], [2 x i16] [i16 -13, i16 16], [2 x i16] [i16 -12, i16 16], [2 x i16] [i16 -11, i16 16], [2 x i16] zeroinitializer, [2 x i16] zeroinitializer, [2 x i16] zeroinitializer, [2 x i16] zeroinitializer, [2 x i16] zeroinitializer, [2 x i16] [i16 1018, i16 10], [2 x i16] [i16 32707, i16 15], [2 x i16] [i16 -10, i16 16], [2 x i16] [i16 -9, i16 16], [2 x i16] [i16 -8, i16 16], [2 x i16] [i16 -7, i16 16], [2 x i16] [i16 -6, i16 16], [2 x i16] [i16 -5, i16 16], [2 x i16] [i16 -4, i16 16], [2 x i16] [i16 -3, i16 16], [2 x i16] [i16 -2, i16 16], [2 x i16] zeroinitializer, [2 x i16] zeroinitializer, [2 x i16] zeroinitializer, [2 x i16] zeroinitializer, [2 x i16] zeroinitializer], align 16
@stbi_write_jpg_core.YQT = internal constant [64 x i32] [i32 16, i32 11, i32 10, i32 16, i32 24, i32 40, i32 51, i32 61, i32 12, i32 12, i32 14, i32 19, i32 26, i32 58, i32 60, i32 55, i32 14, i32 13, i32 16, i32 24, i32 40, i32 57, i32 69, i32 56, i32 14, i32 17, i32 22, i32 29, i32 51, i32 87, i32 80, i32 62, i32 18, i32 22, i32 37, i32 56, i32 68, i32 109, i32 103, i32 77, i32 24, i32 35, i32 55, i32 64, i32 81, i32 104, i32 113, i32 92, i32 49, i32 64, i32 78, i32 87, i32 103, i32 121, i32 120, i32 101, i32 72, i32 92, i32 95, i32 98, i32 112, i32 100, i32 103, i32 99], align 16
@stbi_write_jpg_core.UVQT = internal constant [64 x i32] [i32 17, i32 18, i32 24, i32 47, i32 99, i32 99, i32 99, i32 99, i32 18, i32 21, i32 26, i32 66, i32 99, i32 99, i32 99, i32 99, i32 24, i32 26, i32 56, i32 99, i32 99, i32 99, i32 99, i32 99, i32 47, i32 66, i32 99, i32 99, i32 99, i32 99, i32 99, i32 99, i32 99, i32 99, i32 99, i32 99, i32 99, i32 99, i32 99, i32 99, i32 99, i32 99, i32 99, i32 99, i32 99, i32 99, i32 99, i32 99, i32 99, i32 99, i32 99, i32 99, i32 99, i32 99, i32 99, i32 99, i32 99, i32 99, i32 99, i32 99, i32 99, i32 99, i32 99, i32 99], align 16
@stbi_write_jpg_core.aasf = internal constant [8 x float] [float 0x4006A09E60000000, float 0x400F6297E0000000, float 0x400D906BE0000000, float 0x400A9B6600000000, float 0x4006A09E60000000, float 0x4001C73B40000000, float 0x3FF87DE2A0000000, float 0x3FE8F8B840000000], align 16
@stbiw__jpg_ZigZag = internal constant [64 x i8] c"\00\01\05\06\0E\0F\1B\1C\02\04\07\0D\10\1A\1D*\03\08\0C\11\19\1E)+\09\0B\12\18\1F(,5\0A\13\17 '-46\14\16!&.37<\15\22%/28;=#$019:>?", align 16
@stbi_write_jpg_core.head0 = internal constant [25 x i8] c"\FF\D8\FF\E0\00\10JFIF\00\01\01\00\00\01\00\01\00\00\FF\DB\00\84\00", align 16
@stbi_write_jpg_core.head2 = internal constant [14 x i8] c"\FF\DA\00\0C\03\01\00\02\11\03\11\00?\00", align 1
@stbi_write_jpg_core.fillBits = internal constant [2 x i16] [i16 127, i16 7], align 2

; Function Attrs: noinline nounwind optnone uwtable
define dso_local void @stbi_flip_vertically_on_write(i32 noundef %0) #0 {
  %2 = alloca i32, align 4
  store i32 %0, ptr %2, align 4
  %3 = load i32, ptr %2, align 4
  store i32 %3, ptr @stbi__flip_vertically_on_write, align 4
  ret void
}

; Function Attrs: noinline nounwind optnone uwtable
define dso_local i32 @stbi_write_bmp_strided_to_func(ptr noundef %0, ptr noundef %1, i32 noundef %2, i32 noundef %3, i32 noundef %4, ptr noundef %5, i64 noundef %6) #0 {
  %8 = alloca ptr, align 8
  %9 = alloca ptr, align 8
  %10 = alloca i32, align 4
  %11 = alloca i32, align 4
  %12 = alloca i32, align 4
  %13 = alloca ptr, align 8
  %14 = alloca i64, align 8
  %15 = alloca %struct.stbi__write_context, align 8
  store ptr %0, ptr %8, align 8
  store ptr %1, ptr %9, align 8
  store i32 %2, ptr %10, align 4
  store i32 %3, ptr %11, align 4
  store i32 %4, ptr %12, align 4
  store ptr %5, ptr %13, align 8
  store i64 %6, ptr %14, align 8
  %16 = call ptr @memset(ptr noundef %15, i32 noundef 0, i64 noundef 96) #6
  %17 = load ptr, ptr %8, align 8
  %18 = load ptr, ptr %9, align 8
  call void @stbi__start_write_callbacks(ptr noundef %15, ptr noundef %17, ptr noundef %18) #6
  %19 = load i32, ptr %10, align 4
  %20 = load i32, ptr %11, align 4
  %21 = load i32, ptr %12, align 4
  %22 = load ptr, ptr %13, align 8
  %23 = load i64, ptr %14, align 8
  %24 = call i32 @stbi_write_bmp_core(ptr noundef %15, i32 noundef %19, i32 noundef %20, i32 noundef %21, ptr noundef %22, i64 noundef %23) #6
  ret i32 %24
}

declare dso_local ptr @memset(ptr noundef, i32 noundef, i64 noundef) #1

; Function Attrs: noinline nounwind optnone uwtable
define internal void @stbi__start_write_callbacks(ptr noundef %0, ptr noundef %1, ptr noundef %2) #0 {
  %4 = alloca ptr, align 8
  %5 = alloca ptr, align 8
  %6 = alloca ptr, align 8
  store ptr %0, ptr %4, align 8
  store ptr %1, ptr %5, align 8
  store ptr %2, ptr %6, align 8
  %7 = load ptr, ptr %5, align 8
  %8 = load ptr, ptr %4, align 8
  %9 = getelementptr inbounds %struct.stbi__write_context, ptr %8, i32 0, i32 0
  store ptr %7, ptr %9, align 8
  %10 = load ptr, ptr %6, align 8
  %11 = load ptr, ptr %4, align 8
  %12 = getelementptr inbounds %struct.stbi__write_context, ptr %11, i32 0, i32 1
  store ptr %10, ptr %12, align 8
  %13 = load ptr, ptr %4, align 8
  %14 = getelementptr inbounds %struct.stbi__write_context, ptr %13, i32 0, i32 2
  store ptr null, ptr %14, align 8
  %15 = load ptr, ptr %4, align 8
  %16 = getelementptr inbounds %struct.stbi__write_context, ptr %15, i32 0, i32 5
  store i32 1, ptr %16, align 4
  ret void
}

; Function Attrs: noinline nounwind optnone uwtable
define internal i32 @stbi_write_bmp_core(ptr noundef %0, i32 noundef %1, i32 noundef %2, i32 noundef %3, ptr noundef %4, i64 noundef %5) #0 {
  %7 = alloca i32, align 4
  %8 = alloca ptr, align 8
  %9 = alloca i32, align 4
  %10 = alloca i32, align 4
  %11 = alloca i32, align 4
  %12 = alloca ptr, align 8
  %13 = alloca i64, align 8
  %14 = alloca i32, align 4
  store ptr %0, ptr %8, align 8
  store i32 %1, ptr %9, align 4
  store i32 %2, ptr %10, align 4
  store i32 %3, ptr %11, align 4
  store ptr %4, ptr %12, align 8
  store i64 %5, ptr %13, align 8
  %15 = load i32, ptr %11, align 4
  %16 = icmp ne i32 %15, 4
  br i1 %16, label %17, label %39

17:                                               ; preds = %6
  %18 = load i32, ptr %9, align 4
  %19 = sub nsw i32 0, %18
  %20 = mul nsw i32 %19, 3
  %21 = and i32 %20, 3
  store i32 %21, ptr %14, align 4
  %22 = load ptr, ptr %8, align 8
  %23 = load i32, ptr %9, align 4
  %24 = load i32, ptr %10, align 4
  %25 = load i32, ptr %11, align 4
  %26 = load ptr, ptr %12, align 8
  %27 = load i64, ptr %13, align 8
  %28 = load i32, ptr %14, align 4
  %29 = load i32, ptr %9, align 4
  %30 = mul nsw i32 %29, 3
  %31 = load i32, ptr %14, align 4
  %32 = add nsw i32 %30, %31
  %33 = load i32, ptr %10, align 4
  %34 = mul nsw i32 %32, %33
  %35 = add nsw i32 54, %34
  %36 = load i32, ptr %9, align 4
  %37 = load i32, ptr %10, align 4
  %38 = call i32 (ptr, i32, i32, i32, i32, i32, i32, ptr, i64, i32, i32, ptr, ...) @stbiw__outfile(ptr noundef %22, i32 noundef -1, i32 noundef -1, i32 noundef %23, i32 noundef %24, i32 noundef %25, i32 noundef 1, ptr noundef %26, i64 noundef %27, i32 noundef 0, i32 noundef %28, ptr noundef @.str.4, i32 noundef 66, i32 noundef 77, i32 noundef %35, i32 noundef 0, i32 noundef 0, i32 noundef 54, i32 noundef 40, i32 noundef %36, i32 noundef %37, i32 noundef 1, i32 noundef 24, i32 noundef 0, i32 noundef 0, i32 noundef 0, i32 noundef 0, i32 noundef 0, i32 noundef 0) #6
  store i32 %38, ptr %7, align 4
  br label %54

39:                                               ; preds = %6
  %40 = load ptr, ptr %8, align 8
  %41 = load i32, ptr %9, align 4
  %42 = load i32, ptr %10, align 4
  %43 = load i32, ptr %11, align 4
  %44 = load ptr, ptr %12, align 8
  %45 = load i64, ptr %13, align 8
  %46 = load i32, ptr %9, align 4
  %47 = load i32, ptr %10, align 4
  %48 = mul nsw i32 %46, %47
  %49 = mul nsw i32 %48, 4
  %50 = add nsw i32 122, %49
  %51 = load i32, ptr %9, align 4
  %52 = load i32, ptr %10, align 4
  %53 = call i32 (ptr, i32, i32, i32, i32, i32, i32, ptr, i64, i32, i32, ptr, ...) @stbiw__outfile(ptr noundef %40, i32 noundef -1, i32 noundef -1, i32 noundef %41, i32 noundef %42, i32 noundef %43, i32 noundef 1, ptr noundef %44, i64 noundef %45, i32 noundef 1, i32 noundef 0, ptr noundef @.str.5, i32 noundef 66, i32 noundef 77, i32 noundef %50, i32 noundef 0, i32 noundef 0, i32 noundef 122, i32 noundef 108, i32 noundef %51, i32 noundef %52, i32 noundef 1, i32 noundef 32, i32 noundef 3, i32 noundef 0, i32 noundef 0, i32 noundef 0, i32 noundef 0, i32 noundef 0, i32 noundef 16711680, i32 noundef 65280, i32 noundef 255, i32 noundef -16777216, i32 noundef 1934772034, i32 noundef 0, i32 noundef 0, i32 noundef 0, i32 noundef 0, i32 noundef 0, i32 noundef 0, i32 noundef 0, i32 noundef 0, i32 noundef 0, i32 noundef 0, i32 noundef 0, i32 noundef 0) #6
  store i32 %53, ptr %7, align 4
  br label %54

54:                                               ; preds = %39, %17
  %55 = load i32, ptr %7, align 4
  ret i32 %55
}

; Function Attrs: noinline nounwind optnone uwtable
define dso_local i32 @stbi_write_bmp_to_func(ptr noundef %0, ptr noundef %1, i32 noundef %2, i32 noundef %3, i32 noundef %4, ptr noundef %5) #0 {
  %7 = alloca ptr, align 8
  %8 = alloca ptr, align 8
  %9 = alloca i32, align 4
  %10 = alloca i32, align 4
  %11 = alloca i32, align 4
  %12 = alloca ptr, align 8
  store ptr %0, ptr %7, align 8
  store ptr %1, ptr %8, align 8
  store i32 %2, ptr %9, align 4
  store i32 %3, ptr %10, align 4
  store i32 %4, ptr %11, align 4
  store ptr %5, ptr %12, align 8
  %13 = load ptr, ptr %7, align 8
  %14 = load ptr, ptr %8, align 8
  %15 = load i32, ptr %9, align 4
  %16 = load i32, ptr %10, align 4
  %17 = load i32, ptr %11, align 4
  %18 = load ptr, ptr %12, align 8
  %19 = call i32 @stbi_write_bmp_strided_to_func(ptr noundef %13, ptr noundef %14, i32 noundef %15, i32 noundef %16, i32 noundef %17, ptr noundef %18, i64 noundef 0) #6
  ret i32 %19
}

; Function Attrs: noinline nounwind optnone uwtable
define dso_local i32 @stbi_write_bmp_strided(ptr noundef %0, i32 noundef %1, i32 noundef %2, i32 noundef %3, ptr noundef %4, i64 noundef %5) #0 {
  %7 = alloca i32, align 4
  %8 = alloca ptr, align 8
  %9 = alloca i32, align 4
  %10 = alloca i32, align 4
  %11 = alloca i32, align 4
  %12 = alloca ptr, align 8
  %13 = alloca i64, align 8
  %14 = alloca %struct.stbi__write_context, align 8
  %15 = alloca i32, align 4
  store ptr %0, ptr %8, align 8
  store i32 %1, ptr %9, align 4
  store i32 %2, ptr %10, align 4
  store i32 %3, ptr %11, align 4
  store ptr %4, ptr %12, align 8
  store i64 %5, ptr %13, align 8
  %16 = call ptr @memset(ptr noundef %14, i32 noundef 0, i64 noundef 96) #6
  %17 = load ptr, ptr %8, align 8
  %18 = call i32 @stbi__start_write_file(ptr noundef %14, ptr noundef %17) #6
  %19 = icmp ne i32 %18, 0
  br i1 %19, label %20, label %29

20:                                               ; preds = %6
  %21 = load i32, ptr %9, align 4
  %22 = load i32, ptr %10, align 4
  %23 = load i32, ptr %11, align 4
  %24 = load ptr, ptr %12, align 8
  %25 = load i64, ptr %13, align 8
  %26 = call i32 @stbi_write_bmp_core(ptr noundef %14, i32 noundef %21, i32 noundef %22, i32 noundef %23, ptr noundef %24, i64 noundef %25) #6
  store i32 %26, ptr %15, align 4
  %27 = load i32, ptr %15, align 4
  %28 = call i32 @stbi__end_write_file(ptr noundef %14, i32 noundef %27) #6
  store i32 %28, ptr %7, align 4
  br label %30

29:                                               ; preds = %6
  store i32 0, ptr %7, align 4
  br label %30

30:                                               ; preds = %29, %20
  %31 = load i32, ptr %7, align 4
  ret i32 %31
}

; Function Attrs: noinline nounwind optnone uwtable
define internal i32 @stbi__start_write_file(ptr noundef %0, ptr noundef %1) #0 {
  %3 = alloca ptr, align 8
  %4 = alloca ptr, align 8
  %5 = alloca ptr, align 8
  store ptr %0, ptr %3, align 8
  store ptr %1, ptr %4, align 8
  %6 = load ptr, ptr %4, align 8
  %7 = call ptr @stbiw__fopen(ptr noundef %6, ptr noundef @.str.3) #6
  store ptr %7, ptr %5, align 8
  %8 = load ptr, ptr %3, align 8
  %9 = load ptr, ptr %3, align 8
  call void @stbi__start_write_callbacks(ptr noundef %8, ptr noundef @stbi__stdio_write, ptr noundef %9) #6
  %10 = load ptr, ptr %5, align 8
  %11 = load ptr, ptr %3, align 8
  %12 = getelementptr inbounds %struct.stbi__write_context, ptr %11, i32 0, i32 2
  store ptr %10, ptr %12, align 8
  %13 = load ptr, ptr %5, align 8
  %14 = icmp ne ptr %13, null
  %15 = zext i1 %14 to i32
  ret i32 %15
}

; Function Attrs: noinline nounwind optnone uwtable
define internal i32 @stbi__end_write_file(ptr noundef %0, i32 noundef %1) #0 {
  %3 = alloca ptr, align 8
  %4 = alloca i32, align 4
  store ptr %0, ptr %3, align 8
  store i32 %1, ptr %4, align 4
  %5 = load ptr, ptr %3, align 8
  %6 = getelementptr inbounds %struct.stbi__write_context, ptr %5, i32 0, i32 2
  %7 = load ptr, ptr %6, align 8
  %8 = call i32 @fclose(ptr noundef %7) #6
  %9 = icmp ne i32 %8, 0
  br i1 %9, label %10, label %13

10:                                               ; preds = %2
  %11 = load ptr, ptr %3, align 8
  %12 = getelementptr inbounds %struct.stbi__write_context, ptr %11, i32 0, i32 5
  store i32 0, ptr %12, align 4
  br label %13

13:                                               ; preds = %10, %2
  %14 = load ptr, ptr %3, align 8
  %15 = getelementptr inbounds %struct.stbi__write_context, ptr %14, i32 0, i32 5
  %16 = load i32, ptr %15, align 4
  %17 = icmp ne i32 %16, 0
  br i1 %17, label %18, label %20

18:                                               ; preds = %13
  %19 = load i32, ptr %4, align 4
  br label %21

20:                                               ; preds = %13
  br label %21

21:                                               ; preds = %20, %18
  %22 = phi i32 [ %19, %18 ], [ 0, %20 ]
  ret i32 %22
}

; Function Attrs: noinline nounwind optnone uwtable
define dso_local i32 @stbi_write_bmp(ptr noundef %0, i32 noundef %1, i32 noundef %2, i32 noundef %3, ptr noundef %4) #0 {
  %6 = alloca ptr, align 8
  %7 = alloca i32, align 4
  %8 = alloca i32, align 4
  %9 = alloca i32, align 4
  %10 = alloca ptr, align 8
  store ptr %0, ptr %6, align 8
  store i32 %1, ptr %7, align 4
  store i32 %2, ptr %8, align 4
  store i32 %3, ptr %9, align 4
  store ptr %4, ptr %10, align 8
  %11 = load ptr, ptr %6, align 8
  %12 = load i32, ptr %7, align 4
  %13 = load i32, ptr %8, align 4
  %14 = load i32, ptr %9, align 4
  %15 = load ptr, ptr %10, align 8
  %16 = call i32 @stbi_write_bmp_strided(ptr noundef %11, i32 noundef %12, i32 noundef %13, i32 noundef %14, ptr noundef %15, i64 noundef 0) #6
  ret i32 %16
}

; Function Attrs: noinline nounwind optnone uwtable
define dso_local i32 @stbi_write_tga_strided_to_func(ptr noundef %0, ptr noundef %1, i32 noundef %2, i32 noundef %3, i32 noundef %4, ptr noundef %5, i64 noundef %6) #0 {
  %8 = alloca ptr, align 8
  %9 = alloca ptr, align 8
  %10 = alloca i32, align 4
  %11 = alloca i32, align 4
  %12 = alloca i32, align 4
  %13 = alloca ptr, align 8
  %14 = alloca i64, align 8
  %15 = alloca %struct.stbi__write_context, align 8
  store ptr %0, ptr %8, align 8
  store ptr %1, ptr %9, align 8
  store i32 %2, ptr %10, align 4
  store i32 %3, ptr %11, align 4
  store i32 %4, ptr %12, align 4
  store ptr %5, ptr %13, align 8
  store i64 %6, ptr %14, align 8
  %16 = call ptr @memset(ptr noundef %15, i32 noundef 0, i64 noundef 96) #6
  %17 = load ptr, ptr %8, align 8
  %18 = load ptr, ptr %9, align 8
  call void @stbi__start_write_callbacks(ptr noundef %15, ptr noundef %17, ptr noundef %18) #6
  %19 = load i32, ptr %10, align 4
  %20 = load i32, ptr %11, align 4
  %21 = load i32, ptr %12, align 4
  %22 = load ptr, ptr %13, align 8
  %23 = load i64, ptr %14, align 8
  %24 = call i32 @stbi_write_tga_core(ptr noundef %15, i32 noundef %19, i32 noundef %20, i32 noundef %21, ptr noundef %22, i64 noundef %23) #6
  ret i32 %24
}

; Function Attrs: noinline nounwind optnone uwtable
define internal i32 @stbi_write_tga_core(ptr noundef %0, i32 noundef %1, i32 noundef %2, i32 noundef %3, ptr noundef %4, i64 noundef %5) #0 {
  %7 = alloca i32, align 4
  %8 = alloca ptr, align 8
  %9 = alloca i32, align 4
  %10 = alloca i32, align 4
  %11 = alloca i32, align 4
  %12 = alloca ptr, align 8
  %13 = alloca i64, align 8
  %14 = alloca i32, align 4
  %15 = alloca i32, align 4
  %16 = alloca i32, align 4
  %17 = alloca i32, align 4
  %18 = alloca i32, align 4
  %19 = alloca i32, align 4
  %20 = alloca i32, align 4
  %21 = alloca i32, align 4
  %22 = alloca ptr, align 8
  %23 = alloca i32, align 4
  %24 = alloca ptr, align 8
  %25 = alloca i32, align 4
  %26 = alloca ptr, align 8
  %27 = alloca i8, align 1
  %28 = alloca i8, align 1
  store ptr %0, ptr %8, align 8
  store i32 %1, ptr %9, align 4
  store i32 %2, ptr %10, align 4
  store i32 %3, ptr %11, align 4
  store ptr %4, ptr %12, align 8
  store i64 %5, ptr %13, align 8
  %29 = load i32, ptr %11, align 4
  %30 = icmp eq i32 %29, 2
  br i1 %30, label %34, label %31

31:                                               ; preds = %6
  %32 = load i32, ptr %11, align 4
  %33 = icmp eq i32 %32, 4
  br label %34

34:                                               ; preds = %31, %6
  %35 = phi i1 [ true, %6 ], [ %33, %31 ]
  %36 = zext i1 %35 to i32
  store i32 %36, ptr %14, align 4
  %37 = load i32, ptr %14, align 4
  %38 = icmp ne i32 %37, 0
  br i1 %38, label %39, label %42

39:                                               ; preds = %34
  %40 = load i32, ptr %11, align 4
  %41 = sub nsw i32 %40, 1
  br label %44

42:                                               ; preds = %34
  %43 = load i32, ptr %11, align 4
  br label %44

44:                                               ; preds = %42, %39
  %45 = phi i32 [ %41, %39 ], [ %43, %42 ]
  store i32 %45, ptr %15, align 4
  %46 = load i32, ptr %15, align 4
  %47 = icmp slt i32 %46, 2
  %48 = zext i1 %47 to i64
  %49 = select i1 %47, i32 3, i32 2
  store i32 %49, ptr %16, align 4
  %50 = load i32, ptr %9, align 4
  %51 = load i32, ptr %10, align 4
  %52 = load i32, ptr %11, align 4
  %53 = call i32 @stbiw__validate_dimensions(i32 noundef %50, i32 noundef %51, i32 noundef %52) #6
  %54 = icmp ne i32 %53, 0
  br i1 %54, label %56, label %55

55:                                               ; preds = %44
  store i32 0, ptr %7, align 4
  br label %273

56:                                               ; preds = %44
  %57 = load i32, ptr @stbi_write_tga_with_rle, align 4
  %58 = icmp ne i32 %57, 0
  br i1 %58, label %77, label %59

59:                                               ; preds = %56
  %60 = load ptr, ptr %8, align 8
  %61 = load i32, ptr %9, align 4
  %62 = load i32, ptr %10, align 4
  %63 = load i32, ptr %11, align 4
  %64 = load ptr, ptr %12, align 8
  %65 = load i64, ptr %13, align 8
  %66 = load i32, ptr %14, align 4
  %67 = load i32, ptr %16, align 4
  %68 = load i32, ptr %9, align 4
  %69 = load i32, ptr %10, align 4
  %70 = load i32, ptr %15, align 4
  %71 = load i32, ptr %14, align 4
  %72 = add nsw i32 %70, %71
  %73 = mul nsw i32 %72, 8
  %74 = load i32, ptr %14, align 4
  %75 = mul nsw i32 %74, 8
  %76 = call i32 (ptr, i32, i32, i32, i32, i32, i32, ptr, i64, i32, i32, ptr, ...) @stbiw__outfile(ptr noundef %60, i32 noundef -1, i32 noundef -1, i32 noundef %61, i32 noundef %62, i32 noundef %63, i32 noundef 0, ptr noundef %64, i64 noundef %65, i32 noundef %66, i32 noundef 0, ptr noundef @.str.6, i32 noundef 0, i32 noundef 0, i32 noundef %67, i32 noundef 0, i32 noundef 0, i32 noundef 0, i32 noundef 0, i32 noundef 0, i32 noundef %68, i32 noundef %69, i32 noundef %73, i32 noundef %75) #6
  store i32 %76, ptr %7, align 4
  br label %273

77:                                               ; preds = %56
  %78 = load ptr, ptr %8, align 8
  %79 = load i32, ptr %16, align 4
  %80 = add nsw i32 %79, 8
  %81 = load i32, ptr %9, align 4
  %82 = load i32, ptr %10, align 4
  %83 = load i32, ptr %15, align 4
  %84 = load i32, ptr %14, align 4
  %85 = add nsw i32 %83, %84
  %86 = mul nsw i32 %85, 8
  %87 = load i32, ptr %14, align 4
  %88 = mul nsw i32 %87, 8
  call void (ptr, ptr, ...) @stbiw__writef(ptr noundef %78, ptr noundef @.str.6, i32 noundef 0, i32 noundef 0, i32 noundef %80, i32 noundef 0, i32 noundef 0, i32 noundef 0, i32 noundef 0, i32 noundef 0, i32 noundef %81, i32 noundef %82, i32 noundef %86, i32 noundef %88) #6
  %89 = load i32, ptr @stbi__flip_vertically_on_write, align 4
  %90 = icmp ne i32 %89, 0
  br i1 %90, label %91, label %93

91:                                               ; preds = %77
  store i32 0, ptr %18, align 4
  %92 = load i32, ptr %10, align 4
  store i32 %92, ptr %20, align 4
  store i32 1, ptr %21, align 4
  br label %96

93:                                               ; preds = %77
  %94 = load i32, ptr %10, align 4
  %95 = sub nsw i32 %94, 1
  store i32 %95, ptr %18, align 4
  store i32 -1, ptr %20, align 4
  store i32 -1, ptr %21, align 4
  br label %96

96:                                               ; preds = %93, %91
  %97 = load i64, ptr %13, align 8
  %98 = icmp eq i64 %97, 0
  br i1 %98, label %99, label %104

99:                                               ; preds = %96
  %100 = load i32, ptr %9, align 4
  %101 = load i32, ptr %11, align 4
  %102 = mul nsw i32 %100, %101
  %103 = sext i32 %102 to i64
  store i64 %103, ptr %13, align 8
  br label %104

104:                                              ; preds = %99, %96
  br label %105

105:                                              ; preds = %266, %104
  %106 = load i32, ptr %18, align 4
  %107 = load i32, ptr %20, align 4
  %108 = icmp ne i32 %106, %107
  br i1 %108, label %109, label %270

109:                                              ; preds = %105
  %110 = load ptr, ptr %12, align 8
  %111 = load i32, ptr %18, align 4
  %112 = sext i32 %111 to i64
  %113 = load i64, ptr %13, align 8
  %114 = mul nsw i64 %112, %113
  %115 = getelementptr inbounds i8, ptr %110, i64 %114
  store ptr %115, ptr %22, align 8
  store i32 0, ptr %17, align 4
  br label %116

116:                                              ; preds = %261, %109
  %117 = load i32, ptr %17, align 4
  %118 = load i32, ptr %9, align 4
  %119 = icmp slt i32 %117, %118
  br i1 %119, label %120, label %265

120:                                              ; preds = %116
  %121 = load ptr, ptr %22, align 8
  %122 = load i32, ptr %17, align 4
  %123 = load i32, ptr %11, align 4
  %124 = mul nsw i32 %122, %123
  %125 = sext i32 %124 to i64
  %126 = getelementptr inbounds i8, ptr %121, i64 %125
  store ptr %126, ptr %24, align 8
  store i32 1, ptr %25, align 4
  store i32 1, ptr %23, align 4
  %127 = load i32, ptr %17, align 4
  %128 = load i32, ptr %9, align 4
  %129 = sub nsw i32 %128, 1
  %130 = icmp slt i32 %127, %129
  br i1 %130, label %131, label %221

131:                                              ; preds = %120
  %132 = load i32, ptr %23, align 4
  %133 = add nsw i32 %132, 1
  store i32 %133, ptr %23, align 4
  %134 = load ptr, ptr %24, align 8
  %135 = load ptr, ptr %22, align 8
  %136 = load i32, ptr %17, align 4
  %137 = add nsw i32 %136, 1
  %138 = load i32, ptr %11, align 4
  %139 = mul nsw i32 %137, %138
  %140 = sext i32 %139 to i64
  %141 = getelementptr inbounds i8, ptr %135, i64 %140
  %142 = load i32, ptr %11, align 4
  %143 = sext i32 %142 to i64
  %144 = call i32 @memcmp(ptr noundef %134, ptr noundef %141, i64 noundef %143) #6
  store i32 %144, ptr %25, align 4
  %145 = load i32, ptr %25, align 4
  %146 = icmp ne i32 %145, 0
  br i1 %146, label %147, label %187

147:                                              ; preds = %131
  %148 = load ptr, ptr %24, align 8
  store ptr %148, ptr %26, align 8
  %149 = load i32, ptr %17, align 4
  %150 = add nsw i32 %149, 2
  store i32 %150, ptr %19, align 4
  br label %151

151:                                              ; preds = %183, %147
  %152 = load i32, ptr %19, align 4
  %153 = load i32, ptr %9, align 4
  %154 = icmp slt i32 %152, %153
  br i1 %154, label %155, label %158

155:                                              ; preds = %151
  %156 = load i32, ptr %23, align 4
  %157 = icmp slt i32 %156, 128
  br label %158

158:                                              ; preds = %155, %151
  %159 = phi i1 [ false, %151 ], [ %157, %155 ]
  br i1 %159, label %160, label %186

160:                                              ; preds = %158
  %161 = load ptr, ptr %26, align 8
  %162 = load ptr, ptr %22, align 8
  %163 = load i32, ptr %19, align 4
  %164 = load i32, ptr %11, align 4
  %165 = mul nsw i32 %163, %164
  %166 = sext i32 %165 to i64
  %167 = getelementptr inbounds i8, ptr %162, i64 %166
  %168 = load i32, ptr %11, align 4
  %169 = sext i32 %168 to i64
  %170 = call i32 @memcmp(ptr noundef %161, ptr noundef %167, i64 noundef %169) #6
  %171 = icmp ne i32 %170, 0
  br i1 %171, label %172, label %179

172:                                              ; preds = %160
  %173 = load i32, ptr %11, align 4
  %174 = load ptr, ptr %26, align 8
  %175 = sext i32 %173 to i64
  %176 = getelementptr inbounds i8, ptr %174, i64 %175
  store ptr %176, ptr %26, align 8
  %177 = load i32, ptr %23, align 4
  %178 = add nsw i32 %177, 1
  store i32 %178, ptr %23, align 4
  br label %182

179:                                              ; preds = %160
  %180 = load i32, ptr %23, align 4
  %181 = add nsw i32 %180, -1
  store i32 %181, ptr %23, align 4
  br label %186

182:                                              ; preds = %172
  br label %183

183:                                              ; preds = %182
  %184 = load i32, ptr %19, align 4
  %185 = add nsw i32 %184, 1
  store i32 %185, ptr %19, align 4
  br label %151, !llvm.loop !5

186:                                              ; preds = %179, %158
  br label %220

187:                                              ; preds = %131
  %188 = load i32, ptr %17, align 4
  %189 = add nsw i32 %188, 2
  store i32 %189, ptr %19, align 4
  br label %190

190:                                              ; preds = %216, %187
  %191 = load i32, ptr %19, align 4
  %192 = load i32, ptr %9, align 4
  %193 = icmp slt i32 %191, %192
  br i1 %193, label %194, label %197

194:                                              ; preds = %190
  %195 = load i32, ptr %23, align 4
  %196 = icmp slt i32 %195, 128
  br label %197

197:                                              ; preds = %194, %190
  %198 = phi i1 [ false, %190 ], [ %196, %194 ]
  br i1 %198, label %199, label %219

199:                                              ; preds = %197
  %200 = load ptr, ptr %24, align 8
  %201 = load ptr, ptr %22, align 8
  %202 = load i32, ptr %19, align 4
  %203 = load i32, ptr %11, align 4
  %204 = mul nsw i32 %202, %203
  %205 = sext i32 %204 to i64
  %206 = getelementptr inbounds i8, ptr %201, i64 %205
  %207 = load i32, ptr %11, align 4
  %208 = sext i32 %207 to i64
  %209 = call i32 @memcmp(ptr noundef %200, ptr noundef %206, i64 noundef %208) #6
  %210 = icmp ne i32 %209, 0
  br i1 %210, label %214, label %211

211:                                              ; preds = %199
  %212 = load i32, ptr %23, align 4
  %213 = add nsw i32 %212, 1
  store i32 %213, ptr %23, align 4
  br label %215

214:                                              ; preds = %199
  br label %219

215:                                              ; preds = %211
  br label %216

216:                                              ; preds = %215
  %217 = load i32, ptr %19, align 4
  %218 = add nsw i32 %217, 1
  store i32 %218, ptr %19, align 4
  br label %190, !llvm.loop !7

219:                                              ; preds = %214, %197
  br label %220

220:                                              ; preds = %219, %186
  br label %221

221:                                              ; preds = %220, %120
  %222 = load i32, ptr %25, align 4
  %223 = icmp ne i32 %222, 0
  br i1 %223, label %224, label %249

224:                                              ; preds = %221
  %225 = load i32, ptr %23, align 4
  %226 = sub nsw i32 %225, 1
  %227 = and i32 %226, 255
  %228 = trunc i32 %227 to i8
  store i8 %228, ptr %27, align 1
  %229 = load ptr, ptr %8, align 8
  %230 = load i8, ptr %27, align 1
  call void @stbiw__write1(ptr noundef %229, i8 noundef zeroext %230) #6
  store i32 0, ptr %19, align 4
  br label %231

231:                                              ; preds = %245, %224
  %232 = load i32, ptr %19, align 4
  %233 = load i32, ptr %23, align 4
  %234 = icmp slt i32 %232, %233
  br i1 %234, label %235, label %248

235:                                              ; preds = %231
  %236 = load ptr, ptr %8, align 8
  %237 = load i32, ptr %11, align 4
  %238 = load i32, ptr %14, align 4
  %239 = load ptr, ptr %24, align 8
  %240 = load i32, ptr %19, align 4
  %241 = load i32, ptr %11, align 4
  %242 = mul nsw i32 %240, %241
  %243 = sext i32 %242 to i64
  %244 = getelementptr inbounds i8, ptr %239, i64 %243
  call void @stbiw__write_pixel(ptr noundef %236, i32 noundef -1, i32 noundef %237, i32 noundef %238, i32 noundef 0, ptr noundef %244) #6
  br label %245

245:                                              ; preds = %235
  %246 = load i32, ptr %19, align 4
  %247 = add nsw i32 %246, 1
  store i32 %247, ptr %19, align 4
  br label %231, !llvm.loop !8

248:                                              ; preds = %231
  br label %260

249:                                              ; preds = %221
  %250 = load i32, ptr %23, align 4
  %251 = sub nsw i32 %250, 129
  %252 = and i32 %251, 255
  %253 = trunc i32 %252 to i8
  store i8 %253, ptr %28, align 1
  %254 = load ptr, ptr %8, align 8
  %255 = load i8, ptr %28, align 1
  call void @stbiw__write1(ptr noundef %254, i8 noundef zeroext %255) #6
  %256 = load ptr, ptr %8, align 8
  %257 = load i32, ptr %11, align 4
  %258 = load i32, ptr %14, align 4
  %259 = load ptr, ptr %24, align 8
  call void @stbiw__write_pixel(ptr noundef %256, i32 noundef -1, i32 noundef %257, i32 noundef %258, i32 noundef 0, ptr noundef %259) #6
  br label %260

260:                                              ; preds = %249, %248
  br label %261

261:                                              ; preds = %260
  %262 = load i32, ptr %23, align 4
  %263 = load i32, ptr %17, align 4
  %264 = add nsw i32 %263, %262
  store i32 %264, ptr %17, align 4
  br label %116, !llvm.loop !9

265:                                              ; preds = %116
  br label %266

266:                                              ; preds = %265
  %267 = load i32, ptr %21, align 4
  %268 = load i32, ptr %18, align 4
  %269 = add nsw i32 %268, %267
  store i32 %269, ptr %18, align 4
  br label %105, !llvm.loop !10

270:                                              ; preds = %105
  %271 = load ptr, ptr %8, align 8
  call void @stbiw__write_flush(ptr noundef %271) #6
  br label %272

272:                                              ; preds = %270
  store i32 1, ptr %7, align 4
  br label %273

273:                                              ; preds = %272, %59, %55
  %274 = load i32, ptr %7, align 4
  ret i32 %274
}

; Function Attrs: noinline nounwind optnone uwtable
define dso_local i32 @stbi_write_tga_to_func(ptr noundef %0, ptr noundef %1, i32 noundef %2, i32 noundef %3, i32 noundef %4, ptr noundef %5) #0 {
  %7 = alloca ptr, align 8
  %8 = alloca ptr, align 8
  %9 = alloca i32, align 4
  %10 = alloca i32, align 4
  %11 = alloca i32, align 4
  %12 = alloca ptr, align 8
  store ptr %0, ptr %7, align 8
  store ptr %1, ptr %8, align 8
  store i32 %2, ptr %9, align 4
  store i32 %3, ptr %10, align 4
  store i32 %4, ptr %11, align 4
  store ptr %5, ptr %12, align 8
  %13 = load ptr, ptr %7, align 8
  %14 = load ptr, ptr %8, align 8
  %15 = load i32, ptr %9, align 4
  %16 = load i32, ptr %10, align 4
  %17 = load i32, ptr %11, align 4
  %18 = load ptr, ptr %12, align 8
  %19 = call i32 @stbi_write_tga_strided_to_func(ptr noundef %13, ptr noundef %14, i32 noundef %15, i32 noundef %16, i32 noundef %17, ptr noundef %18, i64 noundef 0) #6
  ret i32 %19
}

; Function Attrs: noinline nounwind optnone uwtable
define dso_local i32 @stbi_write_tga_strided(ptr noundef %0, i32 noundef %1, i32 noundef %2, i32 noundef %3, ptr noundef %4, i64 noundef %5) #0 {
  %7 = alloca i32, align 4
  %8 = alloca ptr, align 8
  %9 = alloca i32, align 4
  %10 = alloca i32, align 4
  %11 = alloca i32, align 4
  %12 = alloca ptr, align 8
  %13 = alloca i64, align 8
  %14 = alloca %struct.stbi__write_context, align 8
  %15 = alloca i32, align 4
  store ptr %0, ptr %8, align 8
  store i32 %1, ptr %9, align 4
  store i32 %2, ptr %10, align 4
  store i32 %3, ptr %11, align 4
  store ptr %4, ptr %12, align 8
  store i64 %5, ptr %13, align 8
  %16 = call ptr @memset(ptr noundef %14, i32 noundef 0, i64 noundef 96) #6
  %17 = load ptr, ptr %8, align 8
  %18 = call i32 @stbi__start_write_file(ptr noundef %14, ptr noundef %17) #6
  %19 = icmp ne i32 %18, 0
  br i1 %19, label %20, label %29

20:                                               ; preds = %6
  %21 = load i32, ptr %9, align 4
  %22 = load i32, ptr %10, align 4
  %23 = load i32, ptr %11, align 4
  %24 = load ptr, ptr %12, align 8
  %25 = load i64, ptr %13, align 8
  %26 = call i32 @stbi_write_tga_core(ptr noundef %14, i32 noundef %21, i32 noundef %22, i32 noundef %23, ptr noundef %24, i64 noundef %25) #6
  store i32 %26, ptr %15, align 4
  %27 = load i32, ptr %15, align 4
  %28 = call i32 @stbi__end_write_file(ptr noundef %14, i32 noundef %27) #6
  store i32 %28, ptr %7, align 4
  br label %30

29:                                               ; preds = %6
  store i32 0, ptr %7, align 4
  br label %30

30:                                               ; preds = %29, %20
  %31 = load i32, ptr %7, align 4
  ret i32 %31
}

; Function Attrs: noinline nounwind optnone uwtable
define dso_local i32 @stbi_write_tga(ptr noundef %0, i32 noundef %1, i32 noundef %2, i32 noundef %3, ptr noundef %4) #0 {
  %6 = alloca ptr, align 8
  %7 = alloca i32, align 4
  %8 = alloca i32, align 4
  %9 = alloca i32, align 4
  %10 = alloca ptr, align 8
  store ptr %0, ptr %6, align 8
  store i32 %1, ptr %7, align 4
  store i32 %2, ptr %8, align 4
  store i32 %3, ptr %9, align 4
  store ptr %4, ptr %10, align 8
  %11 = load ptr, ptr %6, align 8
  %12 = load i32, ptr %7, align 4
  %13 = load i32, ptr %8, align 4
  %14 = load i32, ptr %9, align 4
  %15 = load ptr, ptr %10, align 8
  %16 = call i32 @stbi_write_tga_strided(ptr noundef %11, i32 noundef %12, i32 noundef %13, i32 noundef %14, ptr noundef %15, i64 noundef 0) #6
  ret i32 %16
}

; Function Attrs: noinline nounwind optnone uwtable
define dso_local i32 @stbi_write_hdr_strided_to_func(ptr noundef %0, ptr noundef %1, i32 noundef %2, i32 noundef %3, i32 noundef %4, ptr noundef %5, i64 noundef %6) #0 {
  %8 = alloca ptr, align 8
  %9 = alloca ptr, align 8
  %10 = alloca i32, align 4
  %11 = alloca i32, align 4
  %12 = alloca i32, align 4
  %13 = alloca ptr, align 8
  %14 = alloca i64, align 8
  %15 = alloca %struct.stbi__write_context, align 8
  store ptr %0, ptr %8, align 8
  store ptr %1, ptr %9, align 8
  store i32 %2, ptr %10, align 4
  store i32 %3, ptr %11, align 4
  store i32 %4, ptr %12, align 4
  store ptr %5, ptr %13, align 8
  store i64 %6, ptr %14, align 8
  %16 = call ptr @memset(ptr noundef %15, i32 noundef 0, i64 noundef 96) #6
  %17 = load ptr, ptr %8, align 8
  %18 = load ptr, ptr %9, align 8
  call void @stbi__start_write_callbacks(ptr noundef %15, ptr noundef %17, ptr noundef %18) #6
  %19 = load i32, ptr %10, align 4
  %20 = load i32, ptr %11, align 4
  %21 = load i32, ptr %12, align 4
  %22 = load ptr, ptr %13, align 8
  %23 = load i64, ptr %14, align 8
  %24 = call i32 @stbi_write_hdr_core(ptr noundef %15, i32 noundef %19, i32 noundef %20, i32 noundef %21, ptr noundef %22, i64 noundef %23) #6
  ret i32 %24
}

; Function Attrs: noinline nounwind optnone uwtable
define internal i32 @stbi_write_hdr_core(ptr noundef %0, i32 noundef %1, i32 noundef %2, i32 noundef %3, ptr noundef %4, i64 noundef %5) #0 {
  %7 = alloca i32, align 4
  %8 = alloca ptr, align 8
  %9 = alloca i32, align 4
  %10 = alloca i32, align 4
  %11 = alloca i32, align 4
  %12 = alloca ptr, align 8
  %13 = alloca i64, align 8
  %14 = alloca [40 x i8], align 16
  %15 = alloca [5 x i8], align 1
  %16 = alloca i32, align 4
  %17 = alloca i32, align 4
  %18 = alloca ptr, align 8
  %19 = alloca i32, align 4
  %20 = alloca [128 x i8], align 16
  %21 = alloca ptr, align 8
  %22 = alloca [66 x i8], align 16
  store ptr %0, ptr %8, align 8
  store i32 %1, ptr %9, align 4
  store i32 %2, ptr %10, align 4
  store i32 %3, ptr %11, align 4
  store ptr %4, ptr %12, align 8
  store i64 %5, ptr %13, align 8
  call void @llvm.memcpy.p0.p0.i64(ptr align 16 %14, ptr align 16 @__const.stbi_write_hdr_core.header_str_part1, i64 40, i1 false)
  call void @llvm.memcpy.p0.p0.i64(ptr align 1 %15, ptr align 1 @__const.stbi_write_hdr_core.header_str_part2, i64 5, i1 false)
  store i32 39, ptr %16, align 4
  store i32 4, ptr %17, align 4
  %23 = load i32, ptr %9, align 4
  %24 = load i32, ptr %10, align 4
  %25 = load i32, ptr %11, align 4
  %26 = call i32 @stbiw__validate_dimensions(i32 noundef %23, i32 noundef %24, i32 noundef %25) #6
  %27 = icmp ne i32 %26, 0
  br i1 %27, label %28, label %31

28:                                               ; preds = %6
  %29 = load ptr, ptr %12, align 8
  %30 = icmp eq ptr %29, null
  br i1 %30, label %31, label %32

31:                                               ; preds = %28, %6
  store i32 0, ptr %7, align 4
  br label %124

32:                                               ; preds = %28
  %33 = load i32, ptr %9, align 4
  %34 = mul nsw i32 %33, 4
  %35 = sext i32 %34 to i64
  %36 = call ptr @malloc(i64 noundef %35) #6
  store ptr %36, ptr %18, align 8
  %37 = getelementptr inbounds [128 x i8], ptr %20, i64 0, i64 0
  store ptr %37, ptr %21, align 8
  call void @llvm.memcpy.p0.p0.i64(ptr align 16 %22, ptr align 16 @__const.stbi_write_hdr_core.header, i64 66, i1 false)
  %38 = load ptr, ptr %18, align 8
  %39 = icmp eq ptr %38, null
  br i1 %39, label %40, label %41

40:                                               ; preds = %32
  store i32 0, ptr %7, align 4
  br label %124

41:                                               ; preds = %32
  %42 = load ptr, ptr %8, align 8
  %43 = getelementptr inbounds %struct.stbi__write_context, ptr %42, i32 0, i32 0
  %44 = load ptr, ptr %43, align 8
  %45 = load ptr, ptr %8, align 8
  %46 = getelementptr inbounds %struct.stbi__write_context, ptr %45, i32 0, i32 1
  %47 = load ptr, ptr %46, align 8
  %48 = getelementptr inbounds [66 x i8], ptr %22, i64 0, i64 0
  call void %44(ptr noundef %47, ptr noundef %48, i32 noundef 65) #6
  %49 = load ptr, ptr %21, align 8
  %50 = getelementptr inbounds [40 x i8], ptr %14, i64 0, i64 0
  %51 = call ptr @memcpy(ptr noundef %49, ptr noundef %50, i64 noundef 39) #6
  %52 = load ptr, ptr %21, align 8
  %53 = getelementptr inbounds i8, ptr %52, i64 39
  store ptr %53, ptr %21, align 8
  %54 = load i32, ptr %10, align 4
  %55 = load ptr, ptr %21, align 8
  %56 = call i32 @stbiw__u32_to_string(i32 noundef %54, ptr noundef %55) #6
  %57 = load ptr, ptr %21, align 8
  %58 = sext i32 %56 to i64
  %59 = getelementptr inbounds i8, ptr %57, i64 %58
  store ptr %59, ptr %21, align 8
  %60 = load ptr, ptr %21, align 8
  %61 = getelementptr inbounds [5 x i8], ptr %15, i64 0, i64 0
  %62 = call ptr @memcpy(ptr noundef %60, ptr noundef %61, i64 noundef 4) #6
  %63 = load ptr, ptr %21, align 8
  %64 = getelementptr inbounds i8, ptr %63, i64 4
  store ptr %64, ptr %21, align 8
  %65 = load i32, ptr %9, align 4
  %66 = load ptr, ptr %21, align 8
  %67 = call i32 @stbiw__u32_to_string(i32 noundef %65, ptr noundef %66) #6
  %68 = load ptr, ptr %21, align 8
  %69 = sext i32 %67 to i64
  %70 = getelementptr inbounds i8, ptr %68, i64 %69
  store ptr %70, ptr %21, align 8
  %71 = load ptr, ptr %21, align 8
  %72 = getelementptr inbounds i8, ptr %71, i32 1
  store ptr %72, ptr %21, align 8
  store i8 10, ptr %71, align 1
  %73 = load ptr, ptr %8, align 8
  %74 = getelementptr inbounds %struct.stbi__write_context, ptr %73, i32 0, i32 0
  %75 = load ptr, ptr %74, align 8
  %76 = load ptr, ptr %8, align 8
  %77 = getelementptr inbounds %struct.stbi__write_context, ptr %76, i32 0, i32 1
  %78 = load ptr, ptr %77, align 8
  %79 = getelementptr inbounds [128 x i8], ptr %20, i64 0, i64 0
  %80 = load ptr, ptr %21, align 8
  %81 = getelementptr inbounds [128 x i8], ptr %20, i64 0, i64 0
  %82 = ptrtoint ptr %80 to i64
  %83 = ptrtoint ptr %81 to i64
  %84 = sub i64 %82, %83
  %85 = trunc i64 %84 to i32
  call void %75(ptr noundef %78, ptr noundef %79, i32 noundef %85) #6
  %86 = load i64, ptr %13, align 8
  %87 = icmp eq i64 %86, 0
  br i1 %87, label %88, label %93

88:                                               ; preds = %41
  %89 = load i32, ptr %11, align 4
  %90 = load i32, ptr %9, align 4
  %91 = mul nsw i32 %89, %90
  %92 = sext i32 %91 to i64
  store i64 %92, ptr %13, align 8
  br label %93

93:                                               ; preds = %88, %41
  store i32 0, ptr %19, align 4
  br label %94

94:                                               ; preds = %119, %93
  %95 = load i32, ptr %19, align 4
  %96 = load i32, ptr %10, align 4
  %97 = icmp slt i32 %95, %96
  br i1 %97, label %98, label %122

98:                                               ; preds = %94
  %99 = load ptr, ptr %8, align 8
  %100 = load i32, ptr %9, align 4
  %101 = load i32, ptr %11, align 4
  %102 = load ptr, ptr %18, align 8
  %103 = load ptr, ptr %12, align 8
  %104 = load i64, ptr %13, align 8
  %105 = load i32, ptr @stbi__flip_vertically_on_write, align 4
  %106 = icmp ne i32 %105, 0
  br i1 %106, label %107, label %112

107:                                              ; preds = %98
  %108 = load i32, ptr %10, align 4
  %109 = sub nsw i32 %108, 1
  %110 = load i32, ptr %19, align 4
  %111 = sub nsw i32 %109, %110
  br label %114

112:                                              ; preds = %98
  %113 = load i32, ptr %19, align 4
  br label %114

114:                                              ; preds = %112, %107
  %115 = phi i32 [ %111, %107 ], [ %113, %112 ]
  %116 = sext i32 %115 to i64
  %117 = mul nsw i64 %104, %116
  %118 = getelementptr inbounds float, ptr %103, i64 %117
  call void @stbiw__write_hdr_scanline(ptr noundef %99, i32 noundef %100, i32 noundef %101, ptr noundef %102, ptr noundef %118) #6
  br label %119

119:                                              ; preds = %114
  %120 = load i32, ptr %19, align 4
  %121 = add nsw i32 %120, 1
  store i32 %121, ptr %19, align 4
  br label %94, !llvm.loop !11

122:                                              ; preds = %94
  %123 = load ptr, ptr %18, align 8
  call void @free(ptr noundef %123) #6
  store i32 1, ptr %7, align 4
  br label %124

124:                                              ; preds = %122, %40, %31
  %125 = load i32, ptr %7, align 4
  ret i32 %125
}

; Function Attrs: noinline nounwind optnone uwtable
define dso_local i32 @stbi_write_hdr_to_func(ptr noundef %0, ptr noundef %1, i32 noundef %2, i32 noundef %3, i32 noundef %4, ptr noundef %5) #0 {
  %7 = alloca ptr, align 8
  %8 = alloca ptr, align 8
  %9 = alloca i32, align 4
  %10 = alloca i32, align 4
  %11 = alloca i32, align 4
  %12 = alloca ptr, align 8
  store ptr %0, ptr %7, align 8
  store ptr %1, ptr %8, align 8
  store i32 %2, ptr %9, align 4
  store i32 %3, ptr %10, align 4
  store i32 %4, ptr %11, align 4
  store ptr %5, ptr %12, align 8
  %13 = load ptr, ptr %7, align 8
  %14 = load ptr, ptr %8, align 8
  %15 = load i32, ptr %9, align 4
  %16 = load i32, ptr %10, align 4
  %17 = load i32, ptr %11, align 4
  %18 = load ptr, ptr %12, align 8
  %19 = call i32 @stbi_write_hdr_strided_to_func(ptr noundef %13, ptr noundef %14, i32 noundef %15, i32 noundef %16, i32 noundef %17, ptr noundef %18, i64 noundef 0) #6
  ret i32 %19
}

; Function Attrs: noinline nounwind optnone uwtable
define dso_local i32 @stbi_write_hdr_strided(ptr noundef %0, i32 noundef %1, i32 noundef %2, i32 noundef %3, ptr noundef %4, i64 noundef %5) #0 {
  %7 = alloca i32, align 4
  %8 = alloca ptr, align 8
  %9 = alloca i32, align 4
  %10 = alloca i32, align 4
  %11 = alloca i32, align 4
  %12 = alloca ptr, align 8
  %13 = alloca i64, align 8
  %14 = alloca %struct.stbi__write_context, align 8
  %15 = alloca i32, align 4
  store ptr %0, ptr %8, align 8
  store i32 %1, ptr %9, align 4
  store i32 %2, ptr %10, align 4
  store i32 %3, ptr %11, align 4
  store ptr %4, ptr %12, align 8
  store i64 %5, ptr %13, align 8
  %16 = call ptr @memset(ptr noundef %14, i32 noundef 0, i64 noundef 96) #6
  %17 = load ptr, ptr %8, align 8
  %18 = call i32 @stbi__start_write_file(ptr noundef %14, ptr noundef %17) #6
  %19 = icmp ne i32 %18, 0
  br i1 %19, label %20, label %29

20:                                               ; preds = %6
  %21 = load i32, ptr %9, align 4
  %22 = load i32, ptr %10, align 4
  %23 = load i32, ptr %11, align 4
  %24 = load ptr, ptr %12, align 8
  %25 = load i64, ptr %13, align 8
  %26 = call i32 @stbi_write_hdr_core(ptr noundef %14, i32 noundef %21, i32 noundef %22, i32 noundef %23, ptr noundef %24, i64 noundef %25) #6
  store i32 %26, ptr %15, align 4
  %27 = load i32, ptr %15, align 4
  %28 = call i32 @stbi__end_write_file(ptr noundef %14, i32 noundef %27) #6
  store i32 %28, ptr %7, align 4
  br label %30

29:                                               ; preds = %6
  store i32 0, ptr %7, align 4
  br label %30

30:                                               ; preds = %29, %20
  %31 = load i32, ptr %7, align 4
  ret i32 %31
}

; Function Attrs: noinline nounwind optnone uwtable
define dso_local i32 @stbi_write_hdr(ptr noundef %0, i32 noundef %1, i32 noundef %2, i32 noundef %3, ptr noundef %4) #0 {
  %6 = alloca ptr, align 8
  %7 = alloca i32, align 4
  %8 = alloca i32, align 4
  %9 = alloca i32, align 4
  %10 = alloca ptr, align 8
  store ptr %0, ptr %6, align 8
  store i32 %1, ptr %7, align 4
  store i32 %2, ptr %8, align 4
  store i32 %3, ptr %9, align 4
  store ptr %4, ptr %10, align 8
  %11 = load ptr, ptr %6, align 8
  %12 = load i32, ptr %7, align 4
  %13 = load i32, ptr %8, align 4
  %14 = load i32, ptr %9, align 4
  %15 = load ptr, ptr %10, align 8
  %16 = call i32 @stbi_write_hdr_strided(ptr noundef %11, i32 noundef %12, i32 noundef %13, i32 noundef %14, ptr noundef %15, i64 noundef 0) #6
  ret i32 %16
}

; Function Attrs: noinline nounwind optnone uwtable
define dso_local ptr @stbi_zlib_compress(ptr noundef %0, i32 noundef %1, ptr noundef %2, i32 noundef %3) #0 {
  %5 = alloca ptr, align 8
  %6 = alloca ptr, align 8
  %7 = alloca i32, align 4
  %8 = alloca ptr, align 8
  %9 = alloca i32, align 4
  %10 = alloca i32, align 4
  %11 = alloca i32, align 4
  %12 = alloca i32, align 4
  %13 = alloca i32, align 4
  %14 = alloca ptr, align 8
  %15 = alloca ptr, align 8
  %16 = alloca i32, align 4
  %17 = alloca i32, align 4
  %18 = alloca ptr, align 8
  %19 = alloca ptr, align 8
  %20 = alloca i32, align 4
  %21 = alloca i32, align 4
  %22 = alloca i32, align 4
  %23 = alloca i32, align 4
  %24 = alloca i32, align 4
  %25 = alloca i32, align 4
  %26 = alloca i32, align 4
  %27 = alloca i32, align 4
  store ptr %0, ptr %6, align 8
  store i32 %1, ptr %7, align 4
  store ptr %2, ptr %8, align 8
  store i32 %3, ptr %9, align 4
  store i32 0, ptr %10, align 4
  store i32 0, ptr %13, align 4
  store ptr null, ptr %14, align 8
  %28 = call ptr @malloc(i64 noundef 131072) #6
  store ptr %28, ptr %15, align 8
  %29 = load ptr, ptr %15, align 8
  %30 = icmp eq ptr %29, null
  br i1 %30, label %31, label %32

31:                                               ; preds = %4
  store ptr null, ptr %5, align 8
  br label %1066

32:                                               ; preds = %4
  %33 = load i32, ptr %9, align 4
  %34 = icmp slt i32 %33, 5
  br i1 %34, label %35, label %36

35:                                               ; preds = %32
  store i32 5, ptr %9, align 4
  br label %36

36:                                               ; preds = %35, %32
  %37 = load ptr, ptr %14, align 8
  %38 = icmp eq ptr %37, null
  br i1 %38, label %50, label %39

39:                                               ; preds = %36
  %40 = load ptr, ptr %14, align 8
  %41 = getelementptr inbounds i32, ptr %40, i64 -2
  %42 = getelementptr inbounds i32, ptr %41, i64 1
  %43 = load i32, ptr %42, align 4
  %44 = add nsw i32 %43, 1
  %45 = load ptr, ptr %14, align 8
  %46 = getelementptr inbounds i32, ptr %45, i64 -2
  %47 = getelementptr inbounds i32, ptr %46, i64 0
  %48 = load i32, ptr %47, align 4
  %49 = icmp sge i32 %44, %48
  br i1 %49, label %50, label %52

50:                                               ; preds = %39, %36
  %51 = call ptr @stbiw__sbgrowf(ptr noundef %14, i32 noundef 1, i32 noundef 1) #6
  br label %53

52:                                               ; preds = %39
  br label %53

53:                                               ; preds = %52, %50
  %54 = phi ptr [ %51, %50 ], [ null, %52 ]
  %55 = load ptr, ptr %14, align 8
  %56 = load ptr, ptr %14, align 8
  %57 = getelementptr inbounds i32, ptr %56, i64 -2
  %58 = getelementptr inbounds i32, ptr %57, i64 1
  %59 = load i32, ptr %58, align 4
  %60 = add nsw i32 %59, 1
  store i32 %60, ptr %58, align 4
  %61 = sext i32 %59 to i64
  %62 = getelementptr inbounds i8, ptr %55, i64 %61
  store i8 120, ptr %62, align 1
  %63 = load ptr, ptr %14, align 8
  %64 = icmp eq ptr %63, null
  br i1 %64, label %76, label %65

65:                                               ; preds = %53
  %66 = load ptr, ptr %14, align 8
  %67 = getelementptr inbounds i32, ptr %66, i64 -2
  %68 = getelementptr inbounds i32, ptr %67, i64 1
  %69 = load i32, ptr %68, align 4
  %70 = add nsw i32 %69, 1
  %71 = load ptr, ptr %14, align 8
  %72 = getelementptr inbounds i32, ptr %71, i64 -2
  %73 = getelementptr inbounds i32, ptr %72, i64 0
  %74 = load i32, ptr %73, align 4
  %75 = icmp sge i32 %70, %74
  br i1 %75, label %76, label %78

76:                                               ; preds = %65, %53
  %77 = call ptr @stbiw__sbgrowf(ptr noundef %14, i32 noundef 1, i32 noundef 1) #6
  br label %79

78:                                               ; preds = %65
  br label %79

79:                                               ; preds = %78, %76
  %80 = phi ptr [ %77, %76 ], [ null, %78 ]
  %81 = load ptr, ptr %14, align 8
  %82 = load ptr, ptr %14, align 8
  %83 = getelementptr inbounds i32, ptr %82, i64 -2
  %84 = getelementptr inbounds i32, ptr %83, i64 1
  %85 = load i32, ptr %84, align 4
  %86 = add nsw i32 %85, 1
  store i32 %86, ptr %84, align 4
  %87 = sext i32 %85 to i64
  %88 = getelementptr inbounds i8, ptr %81, i64 %87
  store i8 94, ptr %88, align 1
  %89 = load i32, ptr %13, align 4
  %90 = shl i32 1, %89
  %91 = load i32, ptr %10, align 4
  %92 = or i32 %91, %90
  store i32 %92, ptr %10, align 4
  %93 = load i32, ptr %13, align 4
  %94 = add nsw i32 %93, 1
  store i32 %94, ptr %13, align 4
  %95 = load ptr, ptr %14, align 8
  %96 = call ptr @stbiw__zlib_flushf(ptr noundef %95, ptr noundef %10, ptr noundef %13) #6
  store ptr %96, ptr %14, align 8
  %97 = load i32, ptr %13, align 4
  %98 = shl i32 1, %97
  %99 = load i32, ptr %10, align 4
  %100 = or i32 %99, %98
  store i32 %100, ptr %10, align 4
  %101 = load i32, ptr %13, align 4
  %102 = add nsw i32 %101, 2
  store i32 %102, ptr %13, align 4
  %103 = load ptr, ptr %14, align 8
  %104 = call ptr @stbiw__zlib_flushf(ptr noundef %103, ptr noundef %10, ptr noundef %13) #6
  store ptr %104, ptr %14, align 8
  store i32 0, ptr %11, align 4
  br label %105

105:                                              ; preds = %113, %79
  %106 = load i32, ptr %11, align 4
  %107 = icmp slt i32 %106, 16384
  br i1 %107, label %108, label %116

108:                                              ; preds = %105
  %109 = load ptr, ptr %15, align 8
  %110 = load i32, ptr %11, align 4
  %111 = sext i32 %110 to i64
  %112 = getelementptr inbounds ptr, ptr %109, i64 %111
  store ptr null, ptr %112, align 8
  br label %113

113:                                              ; preds = %108
  %114 = load i32, ptr %11, align 4
  %115 = add nsw i32 %114, 1
  store i32 %115, ptr %11, align 4
  br label %105, !llvm.loop !12

116:                                              ; preds = %105
  store i32 0, ptr %11, align 4
  br label %117

117:                                              ; preds = %589, %116
  %118 = load i32, ptr %11, align 4
  %119 = load i32, ptr %7, align 4
  %120 = sub nsw i32 %119, 3
  %121 = icmp slt i32 %118, %120
  br i1 %121, label %122, label %590

122:                                              ; preds = %117
  %123 = load ptr, ptr %6, align 8
  %124 = load i32, ptr %11, align 4
  %125 = sext i32 %124 to i64
  %126 = getelementptr inbounds i8, ptr %123, i64 %125
  %127 = call i32 @stbiw__zhash(ptr noundef %126) #6
  %128 = and i32 %127, 16383
  store i32 %128, ptr %16, align 4
  store i32 3, ptr %17, align 4
  store ptr null, ptr %18, align 8
  %129 = load ptr, ptr %15, align 8
  %130 = load i32, ptr %16, align 4
  %131 = sext i32 %130 to i64
  %132 = getelementptr inbounds ptr, ptr %129, i64 %131
  %133 = load ptr, ptr %132, align 8
  store ptr %133, ptr %19, align 8
  %134 = load ptr, ptr %19, align 8
  %135 = icmp ne ptr %134, null
  br i1 %135, label %136, label %141

136:                                              ; preds = %122
  %137 = load ptr, ptr %19, align 8
  %138 = getelementptr inbounds i32, ptr %137, i64 -2
  %139 = getelementptr inbounds i32, ptr %138, i64 1
  %140 = load i32, ptr %139, align 4
  br label %142

141:                                              ; preds = %122
  br label %142

142:                                              ; preds = %141, %136
  %143 = phi i32 [ %140, %136 ], [ 0, %141 ]
  store i32 %143, ptr %20, align 4
  store i32 0, ptr %12, align 4
  br label %144

144:                                              ; preds = %188, %142
  %145 = load i32, ptr %12, align 4
  %146 = load i32, ptr %20, align 4
  %147 = icmp slt i32 %145, %146
  br i1 %147, label %148, label %191

148:                                              ; preds = %144
  %149 = load ptr, ptr %19, align 8
  %150 = load i32, ptr %12, align 4
  %151 = sext i32 %150 to i64
  %152 = getelementptr inbounds ptr, ptr %149, i64 %151
  %153 = load ptr, ptr %152, align 8
  %154 = load ptr, ptr %6, align 8
  %155 = ptrtoint ptr %153 to i64
  %156 = ptrtoint ptr %154 to i64
  %157 = sub i64 %155, %156
  %158 = load i32, ptr %11, align 4
  %159 = sub nsw i32 %158, 32768
  %160 = sext i32 %159 to i64
  %161 = icmp sgt i64 %157, %160
  br i1 %161, label %162, label %187

162:                                              ; preds = %148
  %163 = load ptr, ptr %19, align 8
  %164 = load i32, ptr %12, align 4
  %165 = sext i32 %164 to i64
  %166 = getelementptr inbounds ptr, ptr %163, i64 %165
  %167 = load ptr, ptr %166, align 8
  %168 = load ptr, ptr %6, align 8
  %169 = load i32, ptr %11, align 4
  %170 = sext i32 %169 to i64
  %171 = getelementptr inbounds i8, ptr %168, i64 %170
  %172 = load i32, ptr %7, align 4
  %173 = load i32, ptr %11, align 4
  %174 = sub nsw i32 %172, %173
  %175 = call i32 @stbiw__zlib_countm(ptr noundef %167, ptr noundef %171, i32 noundef %174) #6
  store i32 %175, ptr %21, align 4
  %176 = load i32, ptr %21, align 4
  %177 = load i32, ptr %17, align 4
  %178 = icmp sge i32 %176, %177
  br i1 %178, label %179, label %186

179:                                              ; preds = %162
  %180 = load i32, ptr %21, align 4
  store i32 %180, ptr %17, align 4
  %181 = load ptr, ptr %19, align 8
  %182 = load i32, ptr %12, align 4
  %183 = sext i32 %182 to i64
  %184 = getelementptr inbounds ptr, ptr %181, i64 %183
  %185 = load ptr, ptr %184, align 8
  store ptr %185, ptr %18, align 8
  br label %186

186:                                              ; preds = %179, %162
  br label %187

187:                                              ; preds = %186, %148
  br label %188

188:                                              ; preds = %187
  %189 = load i32, ptr %12, align 4
  %190 = add nsw i32 %189, 1
  store i32 %190, ptr %12, align 4
  br label %144, !llvm.loop !13

191:                                              ; preds = %144
  %192 = load ptr, ptr %15, align 8
  %193 = load i32, ptr %16, align 4
  %194 = sext i32 %193 to i64
  %195 = getelementptr inbounds ptr, ptr %192, i64 %194
  %196 = load ptr, ptr %195, align 8
  %197 = icmp ne ptr %196, null
  br i1 %197, label %198, label %236

198:                                              ; preds = %191
  %199 = load ptr, ptr %15, align 8
  %200 = load i32, ptr %16, align 4
  %201 = sext i32 %200 to i64
  %202 = getelementptr inbounds ptr, ptr %199, i64 %201
  %203 = load ptr, ptr %202, align 8
  %204 = getelementptr inbounds i32, ptr %203, i64 -2
  %205 = getelementptr inbounds i32, ptr %204, i64 1
  %206 = load i32, ptr %205, align 4
  %207 = load i32, ptr %9, align 4
  %208 = mul nsw i32 2, %207
  %209 = icmp eq i32 %206, %208
  br i1 %209, label %210, label %236

210:                                              ; preds = %198
  %211 = load ptr, ptr %15, align 8
  %212 = load i32, ptr %16, align 4
  %213 = sext i32 %212 to i64
  %214 = getelementptr inbounds ptr, ptr %211, i64 %213
  %215 = load ptr, ptr %214, align 8
  %216 = load ptr, ptr %15, align 8
  %217 = load i32, ptr %16, align 4
  %218 = sext i32 %217 to i64
  %219 = getelementptr inbounds ptr, ptr %216, i64 %218
  %220 = load ptr, ptr %219, align 8
  %221 = load i32, ptr %9, align 4
  %222 = sext i32 %221 to i64
  %223 = getelementptr inbounds ptr, ptr %220, i64 %222
  %224 = load i32, ptr %9, align 4
  %225 = sext i32 %224 to i64
  %226 = mul i64 8, %225
  %227 = call ptr @memmove(ptr noundef %215, ptr noundef %223, i64 noundef %226) #6
  %228 = load i32, ptr %9, align 4
  %229 = load ptr, ptr %15, align 8
  %230 = load i32, ptr %16, align 4
  %231 = sext i32 %230 to i64
  %232 = getelementptr inbounds ptr, ptr %229, i64 %231
  %233 = load ptr, ptr %232, align 8
  %234 = getelementptr inbounds i32, ptr %233, i64 -2
  %235 = getelementptr inbounds i32, ptr %234, i64 1
  store i32 %228, ptr %235, align 4
  br label %236

236:                                              ; preds = %210, %198, %191
  %237 = load ptr, ptr %15, align 8
  %238 = load i32, ptr %16, align 4
  %239 = sext i32 %238 to i64
  %240 = getelementptr inbounds ptr, ptr %237, i64 %239
  %241 = load ptr, ptr %240, align 8
  %242 = icmp eq ptr %241, null
  br i1 %242, label %262, label %243

243:                                              ; preds = %236
  %244 = load ptr, ptr %15, align 8
  %245 = load i32, ptr %16, align 4
  %246 = sext i32 %245 to i64
  %247 = getelementptr inbounds ptr, ptr %244, i64 %246
  %248 = load ptr, ptr %247, align 8
  %249 = getelementptr inbounds i32, ptr %248, i64 -2
  %250 = getelementptr inbounds i32, ptr %249, i64 1
  %251 = load i32, ptr %250, align 4
  %252 = add nsw i32 %251, 1
  %253 = load ptr, ptr %15, align 8
  %254 = load i32, ptr %16, align 4
  %255 = sext i32 %254 to i64
  %256 = getelementptr inbounds ptr, ptr %253, i64 %255
  %257 = load ptr, ptr %256, align 8
  %258 = getelementptr inbounds i32, ptr %257, i64 -2
  %259 = getelementptr inbounds i32, ptr %258, i64 0
  %260 = load i32, ptr %259, align 4
  %261 = icmp sge i32 %252, %260
  br i1 %261, label %262, label %268

262:                                              ; preds = %243, %236
  %263 = load ptr, ptr %15, align 8
  %264 = load i32, ptr %16, align 4
  %265 = sext i32 %264 to i64
  %266 = getelementptr inbounds ptr, ptr %263, i64 %265
  %267 = call ptr @stbiw__sbgrowf(ptr noundef %266, i32 noundef 1, i32 noundef 8) #6
  br label %269

268:                                              ; preds = %243
  br label %269

269:                                              ; preds = %268, %262
  %270 = phi ptr [ %267, %262 ], [ null, %268 ]
  %271 = load ptr, ptr %6, align 8
  %272 = load i32, ptr %11, align 4
  %273 = sext i32 %272 to i64
  %274 = getelementptr inbounds i8, ptr %271, i64 %273
  %275 = load ptr, ptr %15, align 8
  %276 = load i32, ptr %16, align 4
  %277 = sext i32 %276 to i64
  %278 = getelementptr inbounds ptr, ptr %275, i64 %277
  %279 = load ptr, ptr %278, align 8
  %280 = load ptr, ptr %15, align 8
  %281 = load i32, ptr %16, align 4
  %282 = sext i32 %281 to i64
  %283 = getelementptr inbounds ptr, ptr %280, i64 %282
  %284 = load ptr, ptr %283, align 8
  %285 = getelementptr inbounds i32, ptr %284, i64 -2
  %286 = getelementptr inbounds i32, ptr %285, i64 1
  %287 = load i32, ptr %286, align 4
  %288 = add nsw i32 %287, 1
  store i32 %288, ptr %286, align 4
  %289 = sext i32 %287 to i64
  %290 = getelementptr inbounds ptr, ptr %279, i64 %289
  store ptr %274, ptr %290, align 8
  %291 = load ptr, ptr %18, align 8
  %292 = icmp ne ptr %291, null
  br i1 %292, label %293, label %360

293:                                              ; preds = %269
  %294 = load ptr, ptr %6, align 8
  %295 = load i32, ptr %11, align 4
  %296 = sext i32 %295 to i64
  %297 = getelementptr inbounds i8, ptr %294, i64 %296
  %298 = getelementptr inbounds i8, ptr %297, i64 1
  %299 = call i32 @stbiw__zhash(ptr noundef %298) #6
  %300 = and i32 %299, 16383
  store i32 %300, ptr %16, align 4
  %301 = load ptr, ptr %15, align 8
  %302 = load i32, ptr %16, align 4
  %303 = sext i32 %302 to i64
  %304 = getelementptr inbounds ptr, ptr %301, i64 %303
  %305 = load ptr, ptr %304, align 8
  store ptr %305, ptr %19, align 8
  %306 = load ptr, ptr %19, align 8
  %307 = icmp ne ptr %306, null
  br i1 %307, label %308, label %313

308:                                              ; preds = %293
  %309 = load ptr, ptr %19, align 8
  %310 = getelementptr inbounds i32, ptr %309, i64 -2
  %311 = getelementptr inbounds i32, ptr %310, i64 1
  %312 = load i32, ptr %311, align 4
  br label %314

313:                                              ; preds = %293
  br label %314

314:                                              ; preds = %313, %308
  %315 = phi i32 [ %312, %308 ], [ 0, %313 ]
  store i32 %315, ptr %20, align 4
  store i32 0, ptr %12, align 4
  br label %316

316:                                              ; preds = %356, %314
  %317 = load i32, ptr %12, align 4
  %318 = load i32, ptr %20, align 4
  %319 = icmp slt i32 %317, %318
  br i1 %319, label %320, label %359

320:                                              ; preds = %316
  %321 = load ptr, ptr %19, align 8
  %322 = load i32, ptr %12, align 4
  %323 = sext i32 %322 to i64
  %324 = getelementptr inbounds ptr, ptr %321, i64 %323
  %325 = load ptr, ptr %324, align 8
  %326 = load ptr, ptr %6, align 8
  %327 = ptrtoint ptr %325 to i64
  %328 = ptrtoint ptr %326 to i64
  %329 = sub i64 %327, %328
  %330 = load i32, ptr %11, align 4
  %331 = sub nsw i32 %330, 32767
  %332 = sext i32 %331 to i64
  %333 = icmp sgt i64 %329, %332
  br i1 %333, label %334, label %355

334:                                              ; preds = %320
  %335 = load ptr, ptr %19, align 8
  %336 = load i32, ptr %12, align 4
  %337 = sext i32 %336 to i64
  %338 = getelementptr inbounds ptr, ptr %335, i64 %337
  %339 = load ptr, ptr %338, align 8
  %340 = load ptr, ptr %6, align 8
  %341 = load i32, ptr %11, align 4
  %342 = sext i32 %341 to i64
  %343 = getelementptr inbounds i8, ptr %340, i64 %342
  %344 = getelementptr inbounds i8, ptr %343, i64 1
  %345 = load i32, ptr %7, align 4
  %346 = load i32, ptr %11, align 4
  %347 = sub nsw i32 %345, %346
  %348 = sub nsw i32 %347, 1
  %349 = call i32 @stbiw__zlib_countm(ptr noundef %339, ptr noundef %344, i32 noundef %348) #6
  store i32 %349, ptr %22, align 4
  %350 = load i32, ptr %22, align 4
  %351 = load i32, ptr %17, align 4
  %352 = icmp sgt i32 %350, %351
  br i1 %352, label %353, label %354

353:                                              ; preds = %334
  store ptr null, ptr %18, align 8
  br label %359

354:                                              ; preds = %334
  br label %355

355:                                              ; preds = %354, %320
  br label %356

356:                                              ; preds = %355
  %357 = load i32, ptr %12, align 4
  %358 = add nsw i32 %357, 1
  store i32 %358, ptr %12, align 4
  br label %316, !llvm.loop !14

359:                                              ; preds = %353, %316
  br label %360

360:                                              ; preds = %359, %269
  %361 = load ptr, ptr %18, align 8
  %362 = icmp ne ptr %361, null
  br i1 %362, label %363, label %542

363:                                              ; preds = %360
  %364 = load ptr, ptr %6, align 8
  %365 = load i32, ptr %11, align 4
  %366 = sext i32 %365 to i64
  %367 = getelementptr inbounds i8, ptr %364, i64 %366
  %368 = load ptr, ptr %18, align 8
  %369 = ptrtoint ptr %367 to i64
  %370 = ptrtoint ptr %368 to i64
  %371 = sub i64 %369, %370
  %372 = trunc i64 %371 to i32
  store i32 %372, ptr %23, align 4
  store i32 0, ptr %12, align 4
  br label %373

373:                                              ; preds = %384, %363
  %374 = load i32, ptr %17, align 4
  %375 = load i32, ptr %12, align 4
  %376 = add nsw i32 %375, 1
  %377 = sext i32 %376 to i64
  %378 = getelementptr inbounds [30 x i16], ptr @stbi_zlib_compress.lengthc, i64 0, i64 %377
  %379 = load i16, ptr %378, align 2
  %380 = zext i16 %379 to i32
  %381 = sub nsw i32 %380, 1
  %382 = icmp sgt i32 %374, %381
  br i1 %382, label %383, label %387

383:                                              ; preds = %373
  br label %384

384:                                              ; preds = %383
  %385 = load i32, ptr %12, align 4
  %386 = add nsw i32 %385, 1
  store i32 %386, ptr %12, align 4
  br label %373, !llvm.loop !15

387:                                              ; preds = %373
  %388 = load i32, ptr %12, align 4
  %389 = add nsw i32 %388, 257
  %390 = icmp sle i32 %389, 143
  br i1 %390, label %391, label %404

391:                                              ; preds = %387
  %392 = load i32, ptr %12, align 4
  %393 = add nsw i32 %392, 257
  %394 = add nsw i32 48, %393
  %395 = call i32 @stbiw__zlib_bitrev(i32 noundef %394, i32 noundef 8) #6
  %396 = load i32, ptr %13, align 4
  %397 = shl i32 %395, %396
  %398 = load i32, ptr %10, align 4
  %399 = or i32 %398, %397
  store i32 %399, ptr %10, align 4
  %400 = load i32, ptr %13, align 4
  %401 = add nsw i32 %400, 8
  store i32 %401, ptr %13, align 4
  %402 = load ptr, ptr %14, align 8
  %403 = call ptr @stbiw__zlib_flushf(ptr noundef %402, ptr noundef %10, ptr noundef %13) #6
  store ptr %403, ptr %14, align 8
  br label %458

404:                                              ; preds = %387
  %405 = load i32, ptr %12, align 4
  %406 = add nsw i32 %405, 257
  %407 = icmp sle i32 %406, 255
  br i1 %407, label %408, label %422

408:                                              ; preds = %404
  %409 = load i32, ptr %12, align 4
  %410 = add nsw i32 %409, 257
  %411 = add nsw i32 400, %410
  %412 = sub nsw i32 %411, 144
  %413 = call i32 @stbiw__zlib_bitrev(i32 noundef %412, i32 noundef 9) #6
  %414 = load i32, ptr %13, align 4
  %415 = shl i32 %413, %414
  %416 = load i32, ptr %10, align 4
  %417 = or i32 %416, %415
  store i32 %417, ptr %10, align 4
  %418 = load i32, ptr %13, align 4
  %419 = add nsw i32 %418, 9
  store i32 %419, ptr %13, align 4
  %420 = load ptr, ptr %14, align 8
  %421 = call ptr @stbiw__zlib_flushf(ptr noundef %420, ptr noundef %10, ptr noundef %13) #6
  store ptr %421, ptr %14, align 8
  br label %456

422:                                              ; preds = %404
  %423 = load i32, ptr %12, align 4
  %424 = add nsw i32 %423, 257
  %425 = icmp sle i32 %424, 279
  br i1 %425, label %426, label %440

426:                                              ; preds = %422
  %427 = load i32, ptr %12, align 4
  %428 = add nsw i32 %427, 257
  %429 = add nsw i32 0, %428
  %430 = sub nsw i32 %429, 256
  %431 = call i32 @stbiw__zlib_bitrev(i32 noundef %430, i32 noundef 7) #6
  %432 = load i32, ptr %13, align 4
  %433 = shl i32 %431, %432
  %434 = load i32, ptr %10, align 4
  %435 = or i32 %434, %433
  store i32 %435, ptr %10, align 4
  %436 = load i32, ptr %13, align 4
  %437 = add nsw i32 %436, 7
  store i32 %437, ptr %13, align 4
  %438 = load ptr, ptr %14, align 8
  %439 = call ptr @stbiw__zlib_flushf(ptr noundef %438, ptr noundef %10, ptr noundef %13) #6
  store ptr %439, ptr %14, align 8
  br label %454

440:                                              ; preds = %422
  %441 = load i32, ptr %12, align 4
  %442 = add nsw i32 %441, 257
  %443 = add nsw i32 192, %442
  %444 = sub nsw i32 %443, 280
  %445 = call i32 @stbiw__zlib_bitrev(i32 noundef %444, i32 noundef 8) #6
  %446 = load i32, ptr %13, align 4
  %447 = shl i32 %445, %446
  %448 = load i32, ptr %10, align 4
  %449 = or i32 %448, %447
  store i32 %449, ptr %10, align 4
  %450 = load i32, ptr %13, align 4
  %451 = add nsw i32 %450, 8
  store i32 %451, ptr %13, align 4
  %452 = load ptr, ptr %14, align 8
  %453 = call ptr @stbiw__zlib_flushf(ptr noundef %452, ptr noundef %10, ptr noundef %13) #6
  store ptr %453, ptr %14, align 8
  br label %454

454:                                              ; preds = %440, %426
  %455 = phi ptr [ %439, %426 ], [ %453, %440 ]
  br label %456

456:                                              ; preds = %454, %408
  %457 = phi ptr [ %421, %408 ], [ %455, %454 ]
  br label %458

458:                                              ; preds = %456, %391
  %459 = phi ptr [ %403, %391 ], [ %457, %456 ]
  %460 = load i32, ptr %12, align 4
  %461 = sext i32 %460 to i64
  %462 = getelementptr inbounds [29 x i8], ptr @stbi_zlib_compress.lengtheb, i64 0, i64 %461
  %463 = load i8, ptr %462, align 1
  %464 = icmp ne i8 %463, 0
  br i1 %464, label %465, label %486

465:                                              ; preds = %458
  %466 = load i32, ptr %17, align 4
  %467 = load i32, ptr %12, align 4
  %468 = sext i32 %467 to i64
  %469 = getelementptr inbounds [30 x i16], ptr @stbi_zlib_compress.lengthc, i64 0, i64 %468
  %470 = load i16, ptr %469, align 2
  %471 = zext i16 %470 to i32
  %472 = sub nsw i32 %466, %471
  %473 = load i32, ptr %13, align 4
  %474 = shl i32 %472, %473
  %475 = load i32, ptr %10, align 4
  %476 = or i32 %475, %474
  store i32 %476, ptr %10, align 4
  %477 = load i32, ptr %12, align 4
  %478 = sext i32 %477 to i64
  %479 = getelementptr inbounds [29 x i8], ptr @stbi_zlib_compress.lengtheb, i64 0, i64 %478
  %480 = load i8, ptr %479, align 1
  %481 = zext i8 %480 to i32
  %482 = load i32, ptr %13, align 4
  %483 = add nsw i32 %482, %481
  store i32 %483, ptr %13, align 4
  %484 = load ptr, ptr %14, align 8
  %485 = call ptr @stbiw__zlib_flushf(ptr noundef %484, ptr noundef %10, ptr noundef %13) #6
  store ptr %485, ptr %14, align 8
  br label %486

486:                                              ; preds = %465, %458
  store i32 0, ptr %12, align 4
  br label %487

487:                                              ; preds = %498, %486
  %488 = load i32, ptr %23, align 4
  %489 = load i32, ptr %12, align 4
  %490 = add nsw i32 %489, 1
  %491 = sext i32 %490 to i64
  %492 = getelementptr inbounds [31 x i16], ptr @stbi_zlib_compress.distc, i64 0, i64 %491
  %493 = load i16, ptr %492, align 2
  %494 = zext i16 %493 to i32
  %495 = sub nsw i32 %494, 1
  %496 = icmp sgt i32 %488, %495
  br i1 %496, label %497, label %501

497:                                              ; preds = %487
  br label %498

498:                                              ; preds = %497
  %499 = load i32, ptr %12, align 4
  %500 = add nsw i32 %499, 1
  store i32 %500, ptr %12, align 4
  br label %487, !llvm.loop !16

501:                                              ; preds = %487
  %502 = load i32, ptr %12, align 4
  %503 = call i32 @stbiw__zlib_bitrev(i32 noundef %502, i32 noundef 5) #6
  %504 = load i32, ptr %13, align 4
  %505 = shl i32 %503, %504
  %506 = load i32, ptr %10, align 4
  %507 = or i32 %506, %505
  store i32 %507, ptr %10, align 4
  %508 = load i32, ptr %13, align 4
  %509 = add nsw i32 %508, 5
  store i32 %509, ptr %13, align 4
  %510 = load ptr, ptr %14, align 8
  %511 = call ptr @stbiw__zlib_flushf(ptr noundef %510, ptr noundef %10, ptr noundef %13) #6
  store ptr %511, ptr %14, align 8
  %512 = load i32, ptr %12, align 4
  %513 = sext i32 %512 to i64
  %514 = getelementptr inbounds [30 x i8], ptr @stbi_zlib_compress.disteb, i64 0, i64 %513
  %515 = load i8, ptr %514, align 1
  %516 = icmp ne i8 %515, 0
  br i1 %516, label %517, label %538

517:                                              ; preds = %501
  %518 = load i32, ptr %23, align 4
  %519 = load i32, ptr %12, align 4
  %520 = sext i32 %519 to i64
  %521 = getelementptr inbounds [31 x i16], ptr @stbi_zlib_compress.distc, i64 0, i64 %520
  %522 = load i16, ptr %521, align 2
  %523 = zext i16 %522 to i32
  %524 = sub nsw i32 %518, %523
  %525 = load i32, ptr %13, align 4
  %526 = shl i32 %524, %525
  %527 = load i32, ptr %10, align 4
  %528 = or i32 %527, %526
  store i32 %528, ptr %10, align 4
  %529 = load i32, ptr %12, align 4
  %530 = sext i32 %529 to i64
  %531 = getelementptr inbounds [30 x i8], ptr @stbi_zlib_compress.disteb, i64 0, i64 %530
  %532 = load i8, ptr %531, align 1
  %533 = zext i8 %532 to i32
  %534 = load i32, ptr %13, align 4
  %535 = add nsw i32 %534, %533
  store i32 %535, ptr %13, align 4
  %536 = load ptr, ptr %14, align 8
  %537 = call ptr @stbiw__zlib_flushf(ptr noundef %536, ptr noundef %10, ptr noundef %13) #6
  store ptr %537, ptr %14, align 8
  br label %538

538:                                              ; preds = %517, %501
  %539 = load i32, ptr %17, align 4
  %540 = load i32, ptr %11, align 4
  %541 = add nsw i32 %540, %539
  store i32 %541, ptr %11, align 4
  br label %589

542:                                              ; preds = %360
  %543 = load ptr, ptr %6, align 8
  %544 = load i32, ptr %11, align 4
  %545 = sext i32 %544 to i64
  %546 = getelementptr inbounds i8, ptr %543, i64 %545
  %547 = load i8, ptr %546, align 1
  %548 = zext i8 %547 to i32
  %549 = icmp sle i32 %548, 143
  br i1 %549, label %550, label %567

550:                                              ; preds = %542
  %551 = load ptr, ptr %6, align 8
  %552 = load i32, ptr %11, align 4
  %553 = sext i32 %552 to i64
  %554 = getelementptr inbounds i8, ptr %551, i64 %553
  %555 = load i8, ptr %554, align 1
  %556 = zext i8 %555 to i32
  %557 = add nsw i32 48, %556
  %558 = call i32 @stbiw__zlib_bitrev(i32 noundef %557, i32 noundef 8) #6
  %559 = load i32, ptr %13, align 4
  %560 = shl i32 %558, %559
  %561 = load i32, ptr %10, align 4
  %562 = or i32 %561, %560
  store i32 %562, ptr %10, align 4
  %563 = load i32, ptr %13, align 4
  %564 = add nsw i32 %563, 8
  store i32 %564, ptr %13, align 4
  %565 = load ptr, ptr %14, align 8
  %566 = call ptr @stbiw__zlib_flushf(ptr noundef %565, ptr noundef %10, ptr noundef %13) #6
  store ptr %566, ptr %14, align 8
  br label %585

567:                                              ; preds = %542
  %568 = load ptr, ptr %6, align 8
  %569 = load i32, ptr %11, align 4
  %570 = sext i32 %569 to i64
  %571 = getelementptr inbounds i8, ptr %568, i64 %570
  %572 = load i8, ptr %571, align 1
  %573 = zext i8 %572 to i32
  %574 = add nsw i32 400, %573
  %575 = sub nsw i32 %574, 144
  %576 = call i32 @stbiw__zlib_bitrev(i32 noundef %575, i32 noundef 9) #6
  %577 = load i32, ptr %13, align 4
  %578 = shl i32 %576, %577
  %579 = load i32, ptr %10, align 4
  %580 = or i32 %579, %578
  store i32 %580, ptr %10, align 4
  %581 = load i32, ptr %13, align 4
  %582 = add nsw i32 %581, 9
  store i32 %582, ptr %13, align 4
  %583 = load ptr, ptr %14, align 8
  %584 = call ptr @stbiw__zlib_flushf(ptr noundef %583, ptr noundef %10, ptr noundef %13) #6
  store ptr %584, ptr %14, align 8
  br label %585

585:                                              ; preds = %567, %550
  %586 = phi ptr [ %566, %550 ], [ %584, %567 ]
  %587 = load i32, ptr %11, align 4
  %588 = add nsw i32 %587, 1
  store i32 %588, ptr %11, align 4
  br label %589

589:                                              ; preds = %585, %538
  br label %117, !llvm.loop !17

590:                                              ; preds = %117
  br label %591

591:                                              ; preds = %640, %590
  %592 = load i32, ptr %11, align 4
  %593 = load i32, ptr %7, align 4
  %594 = icmp slt i32 %592, %593
  br i1 %594, label %595, label %643

595:                                              ; preds = %591
  %596 = load ptr, ptr %6, align 8
  %597 = load i32, ptr %11, align 4
  %598 = sext i32 %597 to i64
  %599 = getelementptr inbounds i8, ptr %596, i64 %598
  %600 = load i8, ptr %599, align 1
  %601 = zext i8 %600 to i32
  %602 = icmp sle i32 %601, 143
  br i1 %602, label %603, label %620

603:                                              ; preds = %595
  %604 = load ptr, ptr %6, align 8
  %605 = load i32, ptr %11, align 4
  %606 = sext i32 %605 to i64
  %607 = getelementptr inbounds i8, ptr %604, i64 %606
  %608 = load i8, ptr %607, align 1
  %609 = zext i8 %608 to i32
  %610 = add nsw i32 48, %609
  %611 = call i32 @stbiw__zlib_bitrev(i32 noundef %610, i32 noundef 8) #6
  %612 = load i32, ptr %13, align 4
  %613 = shl i32 %611, %612
  %614 = load i32, ptr %10, align 4
  %615 = or i32 %614, %613
  store i32 %615, ptr %10, align 4
  %616 = load i32, ptr %13, align 4
  %617 = add nsw i32 %616, 8
  store i32 %617, ptr %13, align 4
  %618 = load ptr, ptr %14, align 8
  %619 = call ptr @stbiw__zlib_flushf(ptr noundef %618, ptr noundef %10, ptr noundef %13) #6
  store ptr %619, ptr %14, align 8
  br label %638

620:                                              ; preds = %595
  %621 = load ptr, ptr %6, align 8
  %622 = load i32, ptr %11, align 4
  %623 = sext i32 %622 to i64
  %624 = getelementptr inbounds i8, ptr %621, i64 %623
  %625 = load i8, ptr %624, align 1
  %626 = zext i8 %625 to i32
  %627 = add nsw i32 400, %626
  %628 = sub nsw i32 %627, 144
  %629 = call i32 @stbiw__zlib_bitrev(i32 noundef %628, i32 noundef 9) #6
  %630 = load i32, ptr %13, align 4
  %631 = shl i32 %629, %630
  %632 = load i32, ptr %10, align 4
  %633 = or i32 %632, %631
  store i32 %633, ptr %10, align 4
  %634 = load i32, ptr %13, align 4
  %635 = add nsw i32 %634, 9
  store i32 %635, ptr %13, align 4
  %636 = load ptr, ptr %14, align 8
  %637 = call ptr @stbiw__zlib_flushf(ptr noundef %636, ptr noundef %10, ptr noundef %13) #6
  store ptr %637, ptr %14, align 8
  br label %638

638:                                              ; preds = %620, %603
  %639 = phi ptr [ %619, %603 ], [ %637, %620 ]
  br label %640

640:                                              ; preds = %638
  %641 = load i32, ptr %11, align 4
  %642 = add nsw i32 %641, 1
  store i32 %642, ptr %11, align 4
  br label %591, !llvm.loop !18

643:                                              ; preds = %591
  %644 = call i32 @stbiw__zlib_bitrev(i32 noundef 0, i32 noundef 7) #6
  %645 = load i32, ptr %13, align 4
  %646 = shl i32 %644, %645
  %647 = load i32, ptr %10, align 4
  %648 = or i32 %647, %646
  store i32 %648, ptr %10, align 4
  %649 = load i32, ptr %13, align 4
  %650 = add nsw i32 %649, 7
  store i32 %650, ptr %13, align 4
  %651 = load ptr, ptr %14, align 8
  %652 = call ptr @stbiw__zlib_flushf(ptr noundef %651, ptr noundef %10, ptr noundef %13) #6
  store ptr %652, ptr %14, align 8
  br label %653

653:                                              ; preds = %656, %643
  %654 = load i32, ptr %13, align 4
  %655 = icmp ne i32 %654, 0
  br i1 %655, label %656, label %665

656:                                              ; preds = %653
  %657 = load i32, ptr %13, align 4
  %658 = shl i32 0, %657
  %659 = load i32, ptr %10, align 4
  %660 = or i32 %659, %658
  store i32 %660, ptr %10, align 4
  %661 = load i32, ptr %13, align 4
  %662 = add nsw i32 %661, 1
  store i32 %662, ptr %13, align 4
  %663 = load ptr, ptr %14, align 8
  %664 = call ptr @stbiw__zlib_flushf(ptr noundef %663, ptr noundef %10, ptr noundef %13) #6
  store ptr %664, ptr %14, align 8
  br label %653, !llvm.loop !19

665:                                              ; preds = %653
  store i32 0, ptr %11, align 4
  br label %666

666:                                              ; preds = %686, %665
  %667 = load i32, ptr %11, align 4
  %668 = icmp slt i32 %667, 16384
  br i1 %668, label %669, label %689

669:                                              ; preds = %666
  %670 = load ptr, ptr %15, align 8
  %671 = load i32, ptr %11, align 4
  %672 = sext i32 %671 to i64
  %673 = getelementptr inbounds ptr, ptr %670, i64 %672
  %674 = load ptr, ptr %673, align 8
  %675 = icmp ne ptr %674, null
  br i1 %675, label %676, label %683

676:                                              ; preds = %669
  %677 = load ptr, ptr %15, align 8
  %678 = load i32, ptr %11, align 4
  %679 = sext i32 %678 to i64
  %680 = getelementptr inbounds ptr, ptr %677, i64 %679
  %681 = load ptr, ptr %680, align 8
  %682 = getelementptr inbounds i32, ptr %681, i64 -2
  call void @free(ptr noundef %682) #6
  br label %684

683:                                              ; preds = %669
  br label %684

684:                                              ; preds = %683, %676
  %685 = phi i32 [ 0, %676 ], [ 0, %683 ]
  br label %686

686:                                              ; preds = %684
  %687 = load i32, ptr %11, align 4
  %688 = add nsw i32 %687, 1
  store i32 %688, ptr %11, align 4
  br label %666, !llvm.loop !20

689:                                              ; preds = %666
  %690 = load ptr, ptr %15, align 8
  call void @free(ptr noundef %690) #6
  %691 = load ptr, ptr %14, align 8
  %692 = getelementptr inbounds i32, ptr %691, i64 -2
  %693 = getelementptr inbounds i32, ptr %692, i64 1
  %694 = load i32, ptr %693, align 4
  %695 = load i32, ptr %7, align 4
  %696 = add nsw i32 %695, 2
  %697 = load i32, ptr %7, align 4
  %698 = add nsw i32 %697, 32766
  %699 = sdiv i32 %698, 32767
  %700 = mul nsw i32 %699, 5
  %701 = add nsw i32 %696, %700
  %702 = icmp sgt i32 %694, %701
  br i1 %702, label %703, label %896

703:                                              ; preds = %689
  %704 = load ptr, ptr %14, align 8
  %705 = getelementptr inbounds i32, ptr %704, i64 -2
  %706 = getelementptr inbounds i32, ptr %705, i64 1
  store i32 2, ptr %706, align 4
  store i32 0, ptr %12, align 4
  br label %707

707:                                              ; preds = %857, %703
  %708 = load i32, ptr %12, align 4
  %709 = load i32, ptr %7, align 4
  %710 = icmp slt i32 %708, %709
  br i1 %710, label %711, label %895

711:                                              ; preds = %707
  %712 = load i32, ptr %7, align 4
  %713 = load i32, ptr %12, align 4
  %714 = sub nsw i32 %712, %713
  store i32 %714, ptr %24, align 4
  %715 = load i32, ptr %24, align 4
  %716 = icmp sgt i32 %715, 32767
  br i1 %716, label %717, label %718

717:                                              ; preds = %711
  store i32 32767, ptr %24, align 4
  br label %718

718:                                              ; preds = %717, %711
  %719 = load ptr, ptr %14, align 8
  %720 = icmp eq ptr %719, null
  br i1 %720, label %732, label %721

721:                                              ; preds = %718
  %722 = load ptr, ptr %14, align 8
  %723 = getelementptr inbounds i32, ptr %722, i64 -2
  %724 = getelementptr inbounds i32, ptr %723, i64 1
  %725 = load i32, ptr %724, align 4
  %726 = add nsw i32 %725, 1
  %727 = load ptr, ptr %14, align 8
  %728 = getelementptr inbounds i32, ptr %727, i64 -2
  %729 = getelementptr inbounds i32, ptr %728, i64 0
  %730 = load i32, ptr %729, align 4
  %731 = icmp sge i32 %726, %730
  br i1 %731, label %732, label %734

732:                                              ; preds = %721, %718
  %733 = call ptr @stbiw__sbgrowf(ptr noundef %14, i32 noundef 1, i32 noundef 1) #6
  br label %735

734:                                              ; preds = %721
  br label %735

735:                                              ; preds = %734, %732
  %736 = phi ptr [ %733, %732 ], [ null, %734 ]
  %737 = load i32, ptr %7, align 4
  %738 = load i32, ptr %12, align 4
  %739 = sub nsw i32 %737, %738
  %740 = load i32, ptr %24, align 4
  %741 = icmp eq i32 %739, %740
  %742 = zext i1 %741 to i32
  %743 = trunc i32 %742 to i8
  %744 = load ptr, ptr %14, align 8
  %745 = load ptr, ptr %14, align 8
  %746 = getelementptr inbounds i32, ptr %745, i64 -2
  %747 = getelementptr inbounds i32, ptr %746, i64 1
  %748 = load i32, ptr %747, align 4
  %749 = add nsw i32 %748, 1
  store i32 %749, ptr %747, align 4
  %750 = sext i32 %748 to i64
  %751 = getelementptr inbounds i8, ptr %744, i64 %750
  store i8 %743, ptr %751, align 1
  %752 = load ptr, ptr %14, align 8
  %753 = icmp eq ptr %752, null
  br i1 %753, label %765, label %754

754:                                              ; preds = %735
  %755 = load ptr, ptr %14, align 8
  %756 = getelementptr inbounds i32, ptr %755, i64 -2
  %757 = getelementptr inbounds i32, ptr %756, i64 1
  %758 = load i32, ptr %757, align 4
  %759 = add nsw i32 %758, 1
  %760 = load ptr, ptr %14, align 8
  %761 = getelementptr inbounds i32, ptr %760, i64 -2
  %762 = getelementptr inbounds i32, ptr %761, i64 0
  %763 = load i32, ptr %762, align 4
  %764 = icmp sge i32 %759, %763
  br i1 %764, label %765, label %767

765:                                              ; preds = %754, %735
  %766 = call ptr @stbiw__sbgrowf(ptr noundef %14, i32 noundef 1, i32 noundef 1) #6
  br label %768

767:                                              ; preds = %754
  br label %768

768:                                              ; preds = %767, %765
  %769 = phi ptr [ %766, %765 ], [ null, %767 ]
  %770 = load i32, ptr %24, align 4
  %771 = and i32 %770, 255
  %772 = trunc i32 %771 to i8
  %773 = load ptr, ptr %14, align 8
  %774 = load ptr, ptr %14, align 8
  %775 = getelementptr inbounds i32, ptr %774, i64 -2
  %776 = getelementptr inbounds i32, ptr %775, i64 1
  %777 = load i32, ptr %776, align 4
  %778 = add nsw i32 %777, 1
  store i32 %778, ptr %776, align 4
  %779 = sext i32 %777 to i64
  %780 = getelementptr inbounds i8, ptr %773, i64 %779
  store i8 %772, ptr %780, align 1
  %781 = load ptr, ptr %14, align 8
  %782 = icmp eq ptr %781, null
  br i1 %782, label %794, label %783

783:                                              ; preds = %768
  %784 = load ptr, ptr %14, align 8
  %785 = getelementptr inbounds i32, ptr %784, i64 -2
  %786 = getelementptr inbounds i32, ptr %785, i64 1
  %787 = load i32, ptr %786, align 4
  %788 = add nsw i32 %787, 1
  %789 = load ptr, ptr %14, align 8
  %790 = getelementptr inbounds i32, ptr %789, i64 -2
  %791 = getelementptr inbounds i32, ptr %790, i64 0
  %792 = load i32, ptr %791, align 4
  %793 = icmp sge i32 %788, %792
  br i1 %793, label %794, label %796

794:                                              ; preds = %783, %768
  %795 = call ptr @stbiw__sbgrowf(ptr noundef %14, i32 noundef 1, i32 noundef 1) #6
  br label %797

796:                                              ; preds = %783
  br label %797

797:                                              ; preds = %796, %794
  %798 = phi ptr [ %795, %794 ], [ null, %796 ]
  %799 = load i32, ptr %24, align 4
  %800 = ashr i32 %799, 8
  %801 = and i32 %800, 255
  %802 = trunc i32 %801 to i8
  %803 = load ptr, ptr %14, align 8
  %804 = load ptr, ptr %14, align 8
  %805 = getelementptr inbounds i32, ptr %804, i64 -2
  %806 = getelementptr inbounds i32, ptr %805, i64 1
  %807 = load i32, ptr %806, align 4
  %808 = add nsw i32 %807, 1
  store i32 %808, ptr %806, align 4
  %809 = sext i32 %807 to i64
  %810 = getelementptr inbounds i8, ptr %803, i64 %809
  store i8 %802, ptr %810, align 1
  %811 = load ptr, ptr %14, align 8
  %812 = icmp eq ptr %811, null
  br i1 %812, label %824, label %813

813:                                              ; preds = %797
  %814 = load ptr, ptr %14, align 8
  %815 = getelementptr inbounds i32, ptr %814, i64 -2
  %816 = getelementptr inbounds i32, ptr %815, i64 1
  %817 = load i32, ptr %816, align 4
  %818 = add nsw i32 %817, 1
  %819 = load ptr, ptr %14, align 8
  %820 = getelementptr inbounds i32, ptr %819, i64 -2
  %821 = getelementptr inbounds i32, ptr %820, i64 0
  %822 = load i32, ptr %821, align 4
  %823 = icmp sge i32 %818, %822
  br i1 %823, label %824, label %826

824:                                              ; preds = %813, %797
  %825 = call ptr @stbiw__sbgrowf(ptr noundef %14, i32 noundef 1, i32 noundef 1) #6
  br label %827

826:                                              ; preds = %813
  br label %827

827:                                              ; preds = %826, %824
  %828 = phi ptr [ %825, %824 ], [ null, %826 ]
  %829 = load i32, ptr %24, align 4
  %830 = xor i32 %829, -1
  %831 = and i32 %830, 255
  %832 = trunc i32 %831 to i8
  %833 = load ptr, ptr %14, align 8
  %834 = load ptr, ptr %14, align 8
  %835 = getelementptr inbounds i32, ptr %834, i64 -2
  %836 = getelementptr inbounds i32, ptr %835, i64 1
  %837 = load i32, ptr %836, align 4
  %838 = add nsw i32 %837, 1
  store i32 %838, ptr %836, align 4
  %839 = sext i32 %837 to i64
  %840 = getelementptr inbounds i8, ptr %833, i64 %839
  store i8 %832, ptr %840, align 1
  %841 = load ptr, ptr %14, align 8
  %842 = icmp eq ptr %841, null
  br i1 %842, label %854, label %843

843:                                              ; preds = %827
  %844 = load ptr, ptr %14, align 8
  %845 = getelementptr inbounds i32, ptr %844, i64 -2
  %846 = getelementptr inbounds i32, ptr %845, i64 1
  %847 = load i32, ptr %846, align 4
  %848 = add nsw i32 %847, 1
  %849 = load ptr, ptr %14, align 8
  %850 = getelementptr inbounds i32, ptr %849, i64 -2
  %851 = getelementptr inbounds i32, ptr %850, i64 0
  %852 = load i32, ptr %851, align 4
  %853 = icmp sge i32 %848, %852
  br i1 %853, label %854, label %856

854:                                              ; preds = %843, %827
  %855 = call ptr @stbiw__sbgrowf(ptr noundef %14, i32 noundef 1, i32 noundef 1) #6
  br label %857

856:                                              ; preds = %843
  br label %857

857:                                              ; preds = %856, %854
  %858 = phi ptr [ %855, %854 ], [ null, %856 ]
  %859 = load i32, ptr %24, align 4
  %860 = xor i32 %859, -1
  %861 = ashr i32 %860, 8
  %862 = and i32 %861, 255
  %863 = trunc i32 %862 to i8
  %864 = load ptr, ptr %14, align 8
  %865 = load ptr, ptr %14, align 8
  %866 = getelementptr inbounds i32, ptr %865, i64 -2
  %867 = getelementptr inbounds i32, ptr %866, i64 1
  %868 = load i32, ptr %867, align 4
  %869 = add nsw i32 %868, 1
  store i32 %869, ptr %867, align 4
  %870 = sext i32 %868 to i64
  %871 = getelementptr inbounds i8, ptr %864, i64 %870
  store i8 %863, ptr %871, align 1
  %872 = load ptr, ptr %14, align 8
  %873 = load ptr, ptr %14, align 8
  %874 = getelementptr inbounds i32, ptr %873, i64 -2
  %875 = getelementptr inbounds i32, ptr %874, i64 1
  %876 = load i32, ptr %875, align 4
  %877 = sext i32 %876 to i64
  %878 = getelementptr inbounds i8, ptr %872, i64 %877
  %879 = load ptr, ptr %6, align 8
  %880 = load i32, ptr %12, align 4
  %881 = sext i32 %880 to i64
  %882 = getelementptr inbounds i8, ptr %879, i64 %881
  %883 = load i32, ptr %24, align 4
  %884 = sext i32 %883 to i64
  %885 = call ptr @memcpy(ptr noundef %878, ptr noundef %882, i64 noundef %884) #6
  %886 = load i32, ptr %24, align 4
  %887 = load ptr, ptr %14, align 8
  %888 = getelementptr inbounds i32, ptr %887, i64 -2
  %889 = getelementptr inbounds i32, ptr %888, i64 1
  %890 = load i32, ptr %889, align 4
  %891 = add nsw i32 %890, %886
  store i32 %891, ptr %889, align 4
  %892 = load i32, ptr %24, align 4
  %893 = load i32, ptr %12, align 4
  %894 = add nsw i32 %893, %892
  store i32 %894, ptr %12, align 4
  br label %707, !llvm.loop !21

895:                                              ; preds = %707
  br label %896

896:                                              ; preds = %895, %689
  store i32 1, ptr %25, align 4
  store i32 0, ptr %26, align 4
  %897 = load i32, ptr %7, align 4
  %898 = srem i32 %897, 5552
  store i32 %898, ptr %27, align 4
  store i32 0, ptr %12, align 4
  br label %899

899:                                              ; preds = %925, %896
  %900 = load i32, ptr %12, align 4
  %901 = load i32, ptr %7, align 4
  %902 = icmp slt i32 %900, %901
  br i1 %902, label %903, label %933

903:                                              ; preds = %899
  store i32 0, ptr %11, align 4
  br label %904

904:                                              ; preds = %922, %903
  %905 = load i32, ptr %11, align 4
  %906 = load i32, ptr %27, align 4
  %907 = icmp slt i32 %905, %906
  br i1 %907, label %908, label %925

908:                                              ; preds = %904
  %909 = load ptr, ptr %6, align 8
  %910 = load i32, ptr %12, align 4
  %911 = load i32, ptr %11, align 4
  %912 = add nsw i32 %910, %911
  %913 = sext i32 %912 to i64
  %914 = getelementptr inbounds i8, ptr %909, i64 %913
  %915 = load i8, ptr %914, align 1
  %916 = zext i8 %915 to i32
  %917 = load i32, ptr %25, align 4
  %918 = add i32 %917, %916
  store i32 %918, ptr %25, align 4
  %919 = load i32, ptr %25, align 4
  %920 = load i32, ptr %26, align 4
  %921 = add i32 %920, %919
  store i32 %921, ptr %26, align 4
  br label %922

922:                                              ; preds = %908
  %923 = load i32, ptr %11, align 4
  %924 = add nsw i32 %923, 1
  store i32 %924, ptr %11, align 4
  br label %904, !llvm.loop !22

925:                                              ; preds = %904
  %926 = load i32, ptr %25, align 4
  %927 = urem i32 %926, 65521
  store i32 %927, ptr %25, align 4
  %928 = load i32, ptr %26, align 4
  %929 = urem i32 %928, 65521
  store i32 %929, ptr %26, align 4
  %930 = load i32, ptr %27, align 4
  %931 = load i32, ptr %12, align 4
  %932 = add nsw i32 %931, %930
  store i32 %932, ptr %12, align 4
  store i32 5552, ptr %27, align 4
  br label %899, !llvm.loop !23

933:                                              ; preds = %899
  %934 = load ptr, ptr %14, align 8
  %935 = icmp eq ptr %934, null
  br i1 %935, label %947, label %936

936:                                              ; preds = %933
  %937 = load ptr, ptr %14, align 8
  %938 = getelementptr inbounds i32, ptr %937, i64 -2
  %939 = getelementptr inbounds i32, ptr %938, i64 1
  %940 = load i32, ptr %939, align 4
  %941 = add nsw i32 %940, 1
  %942 = load ptr, ptr %14, align 8
  %943 = getelementptr inbounds i32, ptr %942, i64 -2
  %944 = getelementptr inbounds i32, ptr %943, i64 0
  %945 = load i32, ptr %944, align 4
  %946 = icmp sge i32 %941, %945
  br i1 %946, label %947, label %949

947:                                              ; preds = %936, %933
  %948 = call ptr @stbiw__sbgrowf(ptr noundef %14, i32 noundef 1, i32 noundef 1) #6
  br label %950

949:                                              ; preds = %936
  br label %950

950:                                              ; preds = %949, %947
  %951 = phi ptr [ %948, %947 ], [ null, %949 ]
  %952 = load i32, ptr %26, align 4
  %953 = lshr i32 %952, 8
  %954 = and i32 %953, 255
  %955 = trunc i32 %954 to i8
  %956 = load ptr, ptr %14, align 8
  %957 = load ptr, ptr %14, align 8
  %958 = getelementptr inbounds i32, ptr %957, i64 -2
  %959 = getelementptr inbounds i32, ptr %958, i64 1
  %960 = load i32, ptr %959, align 4
  %961 = add nsw i32 %960, 1
  store i32 %961, ptr %959, align 4
  %962 = sext i32 %960 to i64
  %963 = getelementptr inbounds i8, ptr %956, i64 %962
  store i8 %955, ptr %963, align 1
  %964 = load ptr, ptr %14, align 8
  %965 = icmp eq ptr %964, null
  br i1 %965, label %977, label %966

966:                                              ; preds = %950
  %967 = load ptr, ptr %14, align 8
  %968 = getelementptr inbounds i32, ptr %967, i64 -2
  %969 = getelementptr inbounds i32, ptr %968, i64 1
  %970 = load i32, ptr %969, align 4
  %971 = add nsw i32 %970, 1
  %972 = load ptr, ptr %14, align 8
  %973 = getelementptr inbounds i32, ptr %972, i64 -2
  %974 = getelementptr inbounds i32, ptr %973, i64 0
  %975 = load i32, ptr %974, align 4
  %976 = icmp sge i32 %971, %975
  br i1 %976, label %977, label %979

977:                                              ; preds = %966, %950
  %978 = call ptr @stbiw__sbgrowf(ptr noundef %14, i32 noundef 1, i32 noundef 1) #6
  br label %980

979:                                              ; preds = %966
  br label %980

980:                                              ; preds = %979, %977
  %981 = phi ptr [ %978, %977 ], [ null, %979 ]
  %982 = load i32, ptr %26, align 4
  %983 = and i32 %982, 255
  %984 = trunc i32 %983 to i8
  %985 = load ptr, ptr %14, align 8
  %986 = load ptr, ptr %14, align 8
  %987 = getelementptr inbounds i32, ptr %986, i64 -2
  %988 = getelementptr inbounds i32, ptr %987, i64 1
  %989 = load i32, ptr %988, align 4
  %990 = add nsw i32 %989, 1
  store i32 %990, ptr %988, align 4
  %991 = sext i32 %989 to i64
  %992 = getelementptr inbounds i8, ptr %985, i64 %991
  store i8 %984, ptr %992, align 1
  %993 = load ptr, ptr %14, align 8
  %994 = icmp eq ptr %993, null
  br i1 %994, label %1006, label %995

995:                                              ; preds = %980
  %996 = load ptr, ptr %14, align 8
  %997 = getelementptr inbounds i32, ptr %996, i64 -2
  %998 = getelementptr inbounds i32, ptr %997, i64 1
  %999 = load i32, ptr %998, align 4
  %1000 = add nsw i32 %999, 1
  %1001 = load ptr, ptr %14, align 8
  %1002 = getelementptr inbounds i32, ptr %1001, i64 -2
  %1003 = getelementptr inbounds i32, ptr %1002, i64 0
  %1004 = load i32, ptr %1003, align 4
  %1005 = icmp sge i32 %1000, %1004
  br i1 %1005, label %1006, label %1008

1006:                                             ; preds = %995, %980
  %1007 = call ptr @stbiw__sbgrowf(ptr noundef %14, i32 noundef 1, i32 noundef 1) #6
  br label %1009

1008:                                             ; preds = %995
  br label %1009

1009:                                             ; preds = %1008, %1006
  %1010 = phi ptr [ %1007, %1006 ], [ null, %1008 ]
  %1011 = load i32, ptr %25, align 4
  %1012 = lshr i32 %1011, 8
  %1013 = and i32 %1012, 255
  %1014 = trunc i32 %1013 to i8
  %1015 = load ptr, ptr %14, align 8
  %1016 = load ptr, ptr %14, align 8
  %1017 = getelementptr inbounds i32, ptr %1016, i64 -2
  %1018 = getelementptr inbounds i32, ptr %1017, i64 1
  %1019 = load i32, ptr %1018, align 4
  %1020 = add nsw i32 %1019, 1
  store i32 %1020, ptr %1018, align 4
  %1021 = sext i32 %1019 to i64
  %1022 = getelementptr inbounds i8, ptr %1015, i64 %1021
  store i8 %1014, ptr %1022, align 1
  %1023 = load ptr, ptr %14, align 8
  %1024 = icmp eq ptr %1023, null
  br i1 %1024, label %1036, label %1025

1025:                                             ; preds = %1009
  %1026 = load ptr, ptr %14, align 8
  %1027 = getelementptr inbounds i32, ptr %1026, i64 -2
  %1028 = getelementptr inbounds i32, ptr %1027, i64 1
  %1029 = load i32, ptr %1028, align 4
  %1030 = add nsw i32 %1029, 1
  %1031 = load ptr, ptr %14, align 8
  %1032 = getelementptr inbounds i32, ptr %1031, i64 -2
  %1033 = getelementptr inbounds i32, ptr %1032, i64 0
  %1034 = load i32, ptr %1033, align 4
  %1035 = icmp sge i32 %1030, %1034
  br i1 %1035, label %1036, label %1038

1036:                                             ; preds = %1025, %1009
  %1037 = call ptr @stbiw__sbgrowf(ptr noundef %14, i32 noundef 1, i32 noundef 1) #6
  br label %1039

1038:                                             ; preds = %1025
  br label %1039

1039:                                             ; preds = %1038, %1036
  %1040 = phi ptr [ %1037, %1036 ], [ null, %1038 ]
  %1041 = load i32, ptr %25, align 4
  %1042 = and i32 %1041, 255
  %1043 = trunc i32 %1042 to i8
  %1044 = load ptr, ptr %14, align 8
  %1045 = load ptr, ptr %14, align 8
  %1046 = getelementptr inbounds i32, ptr %1045, i64 -2
  %1047 = getelementptr inbounds i32, ptr %1046, i64 1
  %1048 = load i32, ptr %1047, align 4
  %1049 = add nsw i32 %1048, 1
  store i32 %1049, ptr %1047, align 4
  %1050 = sext i32 %1048 to i64
  %1051 = getelementptr inbounds i8, ptr %1044, i64 %1050
  store i8 %1043, ptr %1051, align 1
  %1052 = load ptr, ptr %14, align 8
  %1053 = getelementptr inbounds i32, ptr %1052, i64 -2
  %1054 = getelementptr inbounds i32, ptr %1053, i64 1
  %1055 = load i32, ptr %1054, align 4
  %1056 = load ptr, ptr %8, align 8
  store i32 %1055, ptr %1056, align 4
  %1057 = load ptr, ptr %14, align 8
  %1058 = getelementptr inbounds i32, ptr %1057, i64 -2
  %1059 = load ptr, ptr %14, align 8
  %1060 = load ptr, ptr %8, align 8
  %1061 = load i32, ptr %1060, align 4
  %1062 = sext i32 %1061 to i64
  %1063 = call ptr @memmove(ptr noundef %1058, ptr noundef %1059, i64 noundef %1062) #6
  %1064 = load ptr, ptr %14, align 8
  %1065 = getelementptr inbounds i32, ptr %1064, i64 -2
  store ptr %1065, ptr %5, align 8
  br label %1066

1066:                                             ; preds = %1039, %31
  %1067 = load ptr, ptr %5, align 8
  ret ptr %1067
}

declare dso_local ptr @malloc(i64 noundef) #1

; Function Attrs: noinline nounwind optnone uwtable
define internal ptr @stbiw__sbgrowf(ptr noundef %0, i32 noundef %1, i32 noundef %2) #0 {
  %4 = alloca ptr, align 8
  %5 = alloca i32, align 4
  %6 = alloca i32, align 4
  %7 = alloca i32, align 4
  %8 = alloca ptr, align 8
  store ptr %0, ptr %4, align 8
  store i32 %1, ptr %5, align 4
  store i32 %2, ptr %6, align 4
  %9 = load ptr, ptr %4, align 8
  %10 = load ptr, ptr %9, align 8
  %11 = icmp eq ptr %10, null
  br i1 %11, label %21, label %12

12:                                               ; preds = %3
  %13 = load ptr, ptr %4, align 8
  %14 = load ptr, ptr %13, align 8
  %15 = getelementptr inbounds i32, ptr %14, i64 -2
  %16 = getelementptr inbounds i32, ptr %15, i64 0
  %17 = load i32, ptr %16, align 4
  %18 = load i32, ptr %5, align 4
  %19 = call i32 @stbiw__mad2sizes_valid(i32 noundef 2, i32 noundef %17, i32 noundef %18) #6
  %20 = icmp ne i32 %19, 0
  br i1 %20, label %21, label %82

21:                                               ; preds = %12, %3
  %22 = load ptr, ptr %4, align 8
  %23 = load ptr, ptr %22, align 8
  %24 = icmp ne ptr %23, null
  br i1 %24, label %25, label %34

25:                                               ; preds = %21
  %26 = load ptr, ptr %4, align 8
  %27 = load ptr, ptr %26, align 8
  %28 = getelementptr inbounds i32, ptr %27, i64 -2
  %29 = getelementptr inbounds i32, ptr %28, i64 0
  %30 = load i32, ptr %29, align 4
  %31 = mul nsw i32 2, %30
  %32 = load i32, ptr %5, align 4
  %33 = add nsw i32 %31, %32
  br label %37

34:                                               ; preds = %21
  %35 = load i32, ptr %5, align 4
  %36 = add nsw i32 %35, 1
  br label %37

37:                                               ; preds = %34, %25
  %38 = phi i32 [ %33, %25 ], [ %36, %34 ]
  store i32 %38, ptr %7, align 4
  %39 = load i32, ptr %6, align 4
  %40 = load i32, ptr %7, align 4
  %41 = call i32 @stbiw__mad2sizes_valid(i32 noundef %39, i32 noundef %40, i32 noundef 8) #6
  %42 = icmp ne i32 %41, 0
  br i1 %42, label %43, label %79

43:                                               ; preds = %37
  %44 = load ptr, ptr %4, align 8
  %45 = load ptr, ptr %44, align 8
  %46 = icmp ne ptr %45, null
  br i1 %46, label %47, label %51

47:                                               ; preds = %43
  %48 = load ptr, ptr %4, align 8
  %49 = load ptr, ptr %48, align 8
  %50 = getelementptr inbounds i32, ptr %49, i64 -2
  br label %52

51:                                               ; preds = %43
  br label %52

52:                                               ; preds = %51, %47
  %53 = phi ptr [ %50, %47 ], [ null, %51 ]
  %54 = load i32, ptr %6, align 4
  %55 = load i32, ptr %7, align 4
  %56 = mul nsw i32 %54, %55
  %57 = sext i32 %56 to i64
  %58 = add i64 %57, 8
  %59 = call ptr @realloc(ptr noundef %53, i64 noundef %58) #6
  store ptr %59, ptr %8, align 8
  %60 = load ptr, ptr %8, align 8
  %61 = icmp ne ptr %60, null
  br i1 %61, label %62, label %78

62:                                               ; preds = %52
  %63 = load ptr, ptr %4, align 8
  %64 = load ptr, ptr %63, align 8
  %65 = icmp ne ptr %64, null
  br i1 %65, label %69, label %66

66:                                               ; preds = %62
  %67 = load ptr, ptr %8, align 8
  %68 = getelementptr inbounds i32, ptr %67, i64 1
  store i32 0, ptr %68, align 4
  br label %69

69:                                               ; preds = %66, %62
  %70 = load ptr, ptr %8, align 8
  %71 = getelementptr inbounds i32, ptr %70, i64 2
  %72 = load ptr, ptr %4, align 8
  store ptr %71, ptr %72, align 8
  %73 = load i32, ptr %7, align 4
  %74 = load ptr, ptr %4, align 8
  %75 = load ptr, ptr %74, align 8
  %76 = getelementptr inbounds i32, ptr %75, i64 -2
  %77 = getelementptr inbounds i32, ptr %76, i64 0
  store i32 %73, ptr %77, align 4
  br label %78

78:                                               ; preds = %69, %52
  br label %81

79:                                               ; preds = %37
  %80 = load ptr, ptr %4, align 8
  store ptr null, ptr %80, align 8
  br label %81

81:                                               ; preds = %79, %78
  br label %84

82:                                               ; preds = %12
  %83 = load ptr, ptr %4, align 8
  store ptr null, ptr %83, align 8
  br label %84

84:                                               ; preds = %82, %81
  %85 = load ptr, ptr %4, align 8
  %86 = load ptr, ptr %85, align 8
  ret ptr %86
}

; Function Attrs: noinline nounwind optnone uwtable
define internal ptr @stbiw__zlib_flushf(ptr noundef %0, ptr noundef %1, ptr noundef %2) #0 {
  %4 = alloca ptr, align 8
  %5 = alloca ptr, align 8
  %6 = alloca ptr, align 8
  store ptr %0, ptr %4, align 8
  store ptr %1, ptr %5, align 8
  store ptr %2, ptr %6, align 8
  br label %7

7:                                                ; preds = %28, %3
  %8 = load ptr, ptr %6, align 8
  %9 = load i32, ptr %8, align 4
  %10 = icmp sge i32 %9, 8
  br i1 %10, label %11, label %48

11:                                               ; preds = %7
  %12 = load ptr, ptr %4, align 8
  %13 = icmp eq ptr %12, null
  br i1 %13, label %25, label %14

14:                                               ; preds = %11
  %15 = load ptr, ptr %4, align 8
  %16 = getelementptr inbounds i32, ptr %15, i64 -2
  %17 = getelementptr inbounds i32, ptr %16, i64 1
  %18 = load i32, ptr %17, align 4
  %19 = add nsw i32 %18, 1
  %20 = load ptr, ptr %4, align 8
  %21 = getelementptr inbounds i32, ptr %20, i64 -2
  %22 = getelementptr inbounds i32, ptr %21, i64 0
  %23 = load i32, ptr %22, align 4
  %24 = icmp sge i32 %19, %23
  br i1 %24, label %25, label %27

25:                                               ; preds = %14, %11
  %26 = call ptr @stbiw__sbgrowf(ptr noundef %4, i32 noundef 1, i32 noundef 1) #6
  br label %28

27:                                               ; preds = %14
  br label %28

28:                                               ; preds = %27, %25
  %29 = phi ptr [ %26, %25 ], [ null, %27 ]
  %30 = load ptr, ptr %5, align 8
  %31 = load i32, ptr %30, align 4
  %32 = and i32 %31, 255
  %33 = trunc i32 %32 to i8
  %34 = load ptr, ptr %4, align 8
  %35 = load ptr, ptr %4, align 8
  %36 = getelementptr inbounds i32, ptr %35, i64 -2
  %37 = getelementptr inbounds i32, ptr %36, i64 1
  %38 = load i32, ptr %37, align 4
  %39 = add nsw i32 %38, 1
  store i32 %39, ptr %37, align 4
  %40 = sext i32 %38 to i64
  %41 = getelementptr inbounds i8, ptr %34, i64 %40
  store i8 %33, ptr %41, align 1
  %42 = load ptr, ptr %5, align 8
  %43 = load i32, ptr %42, align 4
  %44 = lshr i32 %43, 8
  store i32 %44, ptr %42, align 4
  %45 = load ptr, ptr %6, align 8
  %46 = load i32, ptr %45, align 4
  %47 = sub nsw i32 %46, 8
  store i32 %47, ptr %45, align 4
  br label %7, !llvm.loop !24

48:                                               ; preds = %7
  %49 = load ptr, ptr %4, align 8
  ret ptr %49
}

; Function Attrs: noinline nounwind optnone uwtable
define internal i32 @stbiw__zhash(ptr noundef %0) #0 {
  %2 = alloca ptr, align 8
  %3 = alloca i32, align 4
  store ptr %0, ptr %2, align 8
  %4 = load ptr, ptr %2, align 8
  %5 = getelementptr inbounds i8, ptr %4, i64 0
  %6 = load i8, ptr %5, align 1
  %7 = zext i8 %6 to i32
  %8 = load ptr, ptr %2, align 8
  %9 = getelementptr inbounds i8, ptr %8, i64 1
  %10 = load i8, ptr %9, align 1
  %11 = zext i8 %10 to i32
  %12 = shl i32 %11, 8
  %13 = add nsw i32 %7, %12
  %14 = load ptr, ptr %2, align 8
  %15 = getelementptr inbounds i8, ptr %14, i64 2
  %16 = load i8, ptr %15, align 1
  %17 = zext i8 %16 to i32
  %18 = shl i32 %17, 16
  %19 = add nsw i32 %13, %18
  store i32 %19, ptr %3, align 4
  %20 = load i32, ptr %3, align 4
  %21 = shl i32 %20, 3
  %22 = load i32, ptr %3, align 4
  %23 = xor i32 %22, %21
  store i32 %23, ptr %3, align 4
  %24 = load i32, ptr %3, align 4
  %25 = lshr i32 %24, 5
  %26 = load i32, ptr %3, align 4
  %27 = add i32 %26, %25
  store i32 %27, ptr %3, align 4
  %28 = load i32, ptr %3, align 4
  %29 = shl i32 %28, 4
  %30 = load i32, ptr %3, align 4
  %31 = xor i32 %30, %29
  store i32 %31, ptr %3, align 4
  %32 = load i32, ptr %3, align 4
  %33 = lshr i32 %32, 17
  %34 = load i32, ptr %3, align 4
  %35 = add i32 %34, %33
  store i32 %35, ptr %3, align 4
  %36 = load i32, ptr %3, align 4
  %37 = shl i32 %36, 25
  %38 = load i32, ptr %3, align 4
  %39 = xor i32 %38, %37
  store i32 %39, ptr %3, align 4
  %40 = load i32, ptr %3, align 4
  %41 = lshr i32 %40, 6
  %42 = load i32, ptr %3, align 4
  %43 = add i32 %42, %41
  store i32 %43, ptr %3, align 4
  %44 = load i32, ptr %3, align 4
  ret i32 %44
}

; Function Attrs: noinline nounwind optnone uwtable
define internal i32 @stbiw__zlib_countm(ptr noundef %0, ptr noundef %1, i32 noundef %2) #0 {
  %4 = alloca ptr, align 8
  %5 = alloca ptr, align 8
  %6 = alloca i32, align 4
  %7 = alloca i32, align 4
  store ptr %0, ptr %4, align 8
  store ptr %1, ptr %5, align 8
  store i32 %2, ptr %6, align 4
  store i32 0, ptr %7, align 4
  br label %8

8:                                                ; preds = %33, %3
  %9 = load i32, ptr %7, align 4
  %10 = load i32, ptr %6, align 4
  %11 = icmp slt i32 %9, %10
  br i1 %11, label %12, label %15

12:                                               ; preds = %8
  %13 = load i32, ptr %7, align 4
  %14 = icmp slt i32 %13, 258
  br label %15

15:                                               ; preds = %12, %8
  %16 = phi i1 [ false, %8 ], [ %14, %12 ]
  br i1 %16, label %17, label %36

17:                                               ; preds = %15
  %18 = load ptr, ptr %4, align 8
  %19 = load i32, ptr %7, align 4
  %20 = sext i32 %19 to i64
  %21 = getelementptr inbounds i8, ptr %18, i64 %20
  %22 = load i8, ptr %21, align 1
  %23 = zext i8 %22 to i32
  %24 = load ptr, ptr %5, align 8
  %25 = load i32, ptr %7, align 4
  %26 = sext i32 %25 to i64
  %27 = getelementptr inbounds i8, ptr %24, i64 %26
  %28 = load i8, ptr %27, align 1
  %29 = zext i8 %28 to i32
  %30 = icmp ne i32 %23, %29
  br i1 %30, label %31, label %32

31:                                               ; preds = %17
  br label %36

32:                                               ; preds = %17
  br label %33

33:                                               ; preds = %32
  %34 = load i32, ptr %7, align 4
  %35 = add nsw i32 %34, 1
  store i32 %35, ptr %7, align 4
  br label %8, !llvm.loop !25

36:                                               ; preds = %31, %15
  %37 = load i32, ptr %7, align 4
  ret i32 %37
}

declare dso_local ptr @memmove(ptr noundef, ptr noundef, i64 noundef) #1

; Function Attrs: noinline nounwind optnone uwtable
define internal i32 @stbiw__zlib_bitrev(i32 noundef %0, i32 noundef %1) #0 {
  %3 = alloca i32, align 4
  %4 = alloca i32, align 4
  %5 = alloca i32, align 4
  store i32 %0, ptr %3, align 4
  store i32 %1, ptr %4, align 4
  store i32 0, ptr %5, align 4
  br label %6

6:                                                ; preds = %10, %2
  %7 = load i32, ptr %4, align 4
  %8 = add nsw i32 %7, -1
  store i32 %8, ptr %4, align 4
  %9 = icmp ne i32 %7, 0
  br i1 %9, label %10, label %18

10:                                               ; preds = %6
  %11 = load i32, ptr %5, align 4
  %12 = shl i32 %11, 1
  %13 = load i32, ptr %3, align 4
  %14 = and i32 %13, 1
  %15 = or i32 %12, %14
  store i32 %15, ptr %5, align 4
  %16 = load i32, ptr %3, align 4
  %17 = ashr i32 %16, 1
  store i32 %17, ptr %3, align 4
  br label %6, !llvm.loop !26

18:                                               ; preds = %6
  %19 = load i32, ptr %5, align 4
  ret i32 %19
}

declare dso_local void @free(ptr noundef) #1

declare dso_local ptr @memcpy(ptr noundef, ptr noundef, i64 noundef) #1

; Function Attrs: noinline nounwind optnone uwtable
define dso_local ptr @stbi_write_png_to_mem(ptr noundef %0, i64 noundef %1, i32 noundef %2, i32 noundef %3, i32 noundef %4, ptr noundef %5) #0 {
  %7 = alloca ptr, align 8
  %8 = alloca ptr, align 8
  %9 = alloca i64, align 8
  %10 = alloca i32, align 4
  %11 = alloca i32, align 4
  %12 = alloca i32, align 4
  %13 = alloca ptr, align 8
  %14 = alloca i32, align 4
  %15 = alloca [5 x i32], align 16
  %16 = alloca [8 x i8], align 1
  %17 = alloca ptr, align 8
  %18 = alloca ptr, align 8
  %19 = alloca ptr, align 8
  %20 = alloca ptr, align 8
  %21 = alloca ptr, align 8
  %22 = alloca i32, align 4
  %23 = alloca i32, align 4
  %24 = alloca i32, align 4
  %25 = alloca i32, align 4
  %26 = alloca i32, align 4
  %27 = alloca i32, align 4
  %28 = alloca i32, align 4
  store ptr %0, ptr %8, align 8
  store i64 %1, ptr %9, align 8
  store i32 %2, ptr %10, align 4
  store i32 %3, ptr %11, align 4
  store i32 %4, ptr %12, align 4
  store ptr %5, ptr %13, align 8
  %29 = load i32, ptr @stbi_write_force_png_filter, align 4
  store i32 %29, ptr %14, align 4
  call void @llvm.memcpy.p0.p0.i64(ptr align 16 %15, ptr align 16 @__const.stbi_write_png_to_mem.ctype, i64 20, i1 false)
  call void @llvm.memcpy.p0.p0.i64(ptr align 1 %16, ptr align 1 @__const.stbi_write_png_to_mem.sig, i64 8, i1 false)
  %30 = load i32, ptr %10, align 4
  %31 = load i32, ptr %11, align 4
  %32 = load i32, ptr %12, align 4
  %33 = call i32 @stbiw__validate_dimensions(i32 noundef %30, i32 noundef %31, i32 noundef %32) #6
  %34 = icmp ne i32 %33, 0
  br i1 %34, label %36, label %35

35:                                               ; preds = %6
  store ptr null, ptr %7, align 8
  br label %429

36:                                               ; preds = %6
  %37 = load i64, ptr %9, align 8
  %38 = icmp eq i64 %37, 0
  br i1 %38, label %39, label %44

39:                                               ; preds = %36
  %40 = load i32, ptr %10, align 4
  %41 = load i32, ptr %12, align 4
  %42 = mul nsw i32 %40, %41
  %43 = sext i32 %42 to i64
  store i64 %43, ptr %9, align 8
  br label %44

44:                                               ; preds = %39, %36
  %45 = load i32, ptr %14, align 4
  %46 = icmp sge i32 %45, 5
  br i1 %46, label %47, label %48

47:                                               ; preds = %44
  store i32 -1, ptr %14, align 4
  br label %48

48:                                               ; preds = %47, %44
  %49 = load i32, ptr %10, align 4
  %50 = load i32, ptr %12, align 4
  %51 = call i32 @stbiw__mad2sizes_valid(i32 noundef %49, i32 noundef %50, i32 noundef 1) #6
  %52 = icmp ne i32 %51, 0
  br i1 %52, label %54, label %53

53:                                               ; preds = %48
  store ptr null, ptr %7, align 8
  br label %429

54:                                               ; preds = %48
  %55 = load i32, ptr %10, align 4
  %56 = load i32, ptr %12, align 4
  %57 = mul nsw i32 %55, %56
  %58 = add nsw i32 %57, 1
  %59 = load i32, ptr %11, align 4
  %60 = call i32 @stbiw__mul2sizes_valid(i32 noundef %58, i32 noundef %59) #6
  %61 = icmp ne i32 %60, 0
  br i1 %61, label %63, label %62

62:                                               ; preds = %54
  store ptr null, ptr %7, align 8
  br label %429

63:                                               ; preds = %54
  %64 = load i32, ptr %10, align 4
  %65 = load i32, ptr %12, align 4
  %66 = mul nsw i32 %64, %65
  %67 = add nsw i32 %66, 1
  %68 = load i32, ptr %11, align 4
  %69 = mul nsw i32 %67, %68
  %70 = sext i32 %69 to i64
  %71 = call ptr @malloc(i64 noundef %70) #6
  store ptr %71, ptr %19, align 8
  %72 = load ptr, ptr %19, align 8
  %73 = icmp ne ptr %72, null
  br i1 %73, label %75, label %74

74:                                               ; preds = %63
  store ptr null, ptr %7, align 8
  br label %429

75:                                               ; preds = %63
  %76 = load i32, ptr %10, align 4
  %77 = load i32, ptr %12, align 4
  %78 = mul nsw i32 %76, %77
  %79 = sext i32 %78 to i64
  %80 = call ptr @malloc(i64 noundef %79) #6
  store ptr %80, ptr %21, align 8
  %81 = load ptr, ptr %21, align 8
  %82 = icmp ne ptr %81, null
  br i1 %82, label %85, label %83

83:                                               ; preds = %75
  %84 = load ptr, ptr %19, align 8
  call void @free(ptr noundef %84) #6
  store ptr null, ptr %7, align 8
  br label %429

85:                                               ; preds = %75
  store i32 0, ptr %22, align 4
  br label %86

86:                                               ; preds = %189, %85
  %87 = load i32, ptr %22, align 4
  %88 = load i32, ptr %11, align 4
  %89 = icmp slt i32 %87, %88
  br i1 %89, label %90, label %192

90:                                               ; preds = %86
  %91 = load i32, ptr %14, align 4
  %92 = icmp sgt i32 %91, -1
  br i1 %92, label %93, label %103

93:                                               ; preds = %90
  %94 = load i32, ptr %14, align 4
  store i32 %94, ptr %24, align 4
  %95 = load ptr, ptr %8, align 8
  %96 = load i64, ptr %9, align 8
  %97 = load i32, ptr %10, align 4
  %98 = load i32, ptr %11, align 4
  %99 = load i32, ptr %22, align 4
  %100 = load i32, ptr %12, align 4
  %101 = load i32, ptr %14, align 4
  %102 = load ptr, ptr %21, align 8
  call void @stbiw__encode_png_line(ptr noundef %95, i64 noundef %96, i32 noundef %97, i32 noundef %98, i32 noundef %99, i32 noundef %100, i32 noundef %101, ptr noundef %102) #6
  br label %161

103:                                              ; preds = %90
  store i32 0, ptr %25, align 4
  store i32 2147483647, ptr %26, align 4
  store i32 0, ptr %24, align 4
  br label %104

104:                                              ; preds = %143, %103
  %105 = load i32, ptr %24, align 4
  %106 = icmp slt i32 %105, 5
  br i1 %106, label %107, label %146

107:                                              ; preds = %104
  %108 = load ptr, ptr %8, align 8
  %109 = load i64, ptr %9, align 8
  %110 = load i32, ptr %10, align 4
  %111 = load i32, ptr %11, align 4
  %112 = load i32, ptr %22, align 4
  %113 = load i32, ptr %12, align 4
  %114 = load i32, ptr %24, align 4
  %115 = load ptr, ptr %21, align 8
  call void @stbiw__encode_png_line(ptr noundef %108, i64 noundef %109, i32 noundef %110, i32 noundef %111, i32 noundef %112, i32 noundef %113, i32 noundef %114, ptr noundef %115) #6
  store i32 0, ptr %27, align 4
  store i32 0, ptr %28, align 4
  br label %116

116:                                              ; preds = %132, %107
  %117 = load i32, ptr %28, align 4
  %118 = load i32, ptr %10, align 4
  %119 = load i32, ptr %12, align 4
  %120 = mul nsw i32 %118, %119
  %121 = icmp slt i32 %117, %120
  br i1 %121, label %122, label %135

122:                                              ; preds = %116
  %123 = load ptr, ptr %21, align 8
  %124 = load i32, ptr %28, align 4
  %125 = sext i32 %124 to i64
  %126 = getelementptr inbounds i8, ptr %123, i64 %125
  %127 = load i8, ptr %126, align 1
  %128 = sext i8 %127 to i32
  %129 = call i32 @abs(i32 noundef %128) #6
  %130 = load i32, ptr %27, align 4
  %131 = add nsw i32 %130, %129
  store i32 %131, ptr %27, align 4
  br label %132

132:                                              ; preds = %122
  %133 = load i32, ptr %28, align 4
  %134 = add nsw i32 %133, 1
  store i32 %134, ptr %28, align 4
  br label %116, !llvm.loop !27

135:                                              ; preds = %116
  %136 = load i32, ptr %27, align 4
  %137 = load i32, ptr %26, align 4
  %138 = icmp slt i32 %136, %137
  br i1 %138, label %139, label %142

139:                                              ; preds = %135
  %140 = load i32, ptr %27, align 4
  store i32 %140, ptr %26, align 4
  %141 = load i32, ptr %24, align 4
  store i32 %141, ptr %25, align 4
  br label %142

142:                                              ; preds = %139, %135
  br label %143

143:                                              ; preds = %142
  %144 = load i32, ptr %24, align 4
  %145 = add nsw i32 %144, 1
  store i32 %145, ptr %24, align 4
  br label %104, !llvm.loop !28

146:                                              ; preds = %104
  %147 = load i32, ptr %24, align 4
  %148 = load i32, ptr %25, align 4
  %149 = icmp ne i32 %147, %148
  br i1 %149, label %150, label %160

150:                                              ; preds = %146
  %151 = load ptr, ptr %8, align 8
  %152 = load i64, ptr %9, align 8
  %153 = load i32, ptr %10, align 4
  %154 = load i32, ptr %11, align 4
  %155 = load i32, ptr %22, align 4
  %156 = load i32, ptr %12, align 4
  %157 = load i32, ptr %25, align 4
  %158 = load ptr, ptr %21, align 8
  call void @stbiw__encode_png_line(ptr noundef %151, i64 noundef %152, i32 noundef %153, i32 noundef %154, i32 noundef %155, i32 noundef %156, i32 noundef %157, ptr noundef %158) #6
  %159 = load i32, ptr %25, align 4
  store i32 %159, ptr %24, align 4
  br label %160

160:                                              ; preds = %150, %146
  br label %161

161:                                              ; preds = %160, %93
  %162 = load i32, ptr %24, align 4
  %163 = trunc i32 %162 to i8
  %164 = load ptr, ptr %19, align 8
  %165 = load i32, ptr %22, align 4
  %166 = load i32, ptr %10, align 4
  %167 = load i32, ptr %12, align 4
  %168 = mul nsw i32 %166, %167
  %169 = add nsw i32 %168, 1
  %170 = mul nsw i32 %165, %169
  %171 = sext i32 %170 to i64
  %172 = getelementptr inbounds i8, ptr %164, i64 %171
  store i8 %163, ptr %172, align 1
  %173 = load ptr, ptr %19, align 8
  %174 = load i32, ptr %22, align 4
  %175 = load i32, ptr %10, align 4
  %176 = load i32, ptr %12, align 4
  %177 = mul nsw i32 %175, %176
  %178 = add nsw i32 %177, 1
  %179 = mul nsw i32 %174, %178
  %180 = sext i32 %179 to i64
  %181 = getelementptr inbounds i8, ptr %173, i64 %180
  %182 = getelementptr inbounds i8, ptr %181, i64 1
  %183 = load ptr, ptr %21, align 8
  %184 = load i32, ptr %10, align 4
  %185 = load i32, ptr %12, align 4
  %186 = mul nsw i32 %184, %185
  %187 = sext i32 %186 to i64
  %188 = call ptr @memmove(ptr noundef %182, ptr noundef %183, i64 noundef %187) #6
  br label %189

189:                                              ; preds = %161
  %190 = load i32, ptr %22, align 4
  %191 = add nsw i32 %190, 1
  store i32 %191, ptr %22, align 4
  br label %86, !llvm.loop !29

192:                                              ; preds = %86
  %193 = load ptr, ptr %21, align 8
  call void @free(ptr noundef %193) #6
  %194 = load ptr, ptr %19, align 8
  %195 = load i32, ptr %11, align 4
  %196 = load i32, ptr %10, align 4
  %197 = load i32, ptr %12, align 4
  %198 = mul nsw i32 %196, %197
  %199 = add nsw i32 %198, 1
  %200 = mul nsw i32 %195, %199
  %201 = load i32, ptr @stbi_write_png_compression_level, align 4
  %202 = call ptr @stbi_zlib_compress(ptr noundef %194, i32 noundef %200, ptr noundef %23, i32 noundef %201) #6
  store ptr %202, ptr %20, align 8
  %203 = load ptr, ptr %19, align 8
  call void @free(ptr noundef %203) #6
  %204 = load ptr, ptr %20, align 8
  %205 = icmp ne ptr %204, null
  br i1 %205, label %207, label %206

206:                                              ; preds = %192
  store ptr null, ptr %7, align 8
  br label %429

207:                                              ; preds = %192
  %208 = load i32, ptr %23, align 4
  %209 = add nsw i32 45, %208
  %210 = add nsw i32 %209, 12
  %211 = sext i32 %210 to i64
  %212 = call ptr @malloc(i64 noundef %211) #6
  store ptr %212, ptr %17, align 8
  %213 = load ptr, ptr %17, align 8
  %214 = icmp ne ptr %213, null
  br i1 %214, label %217, label %215

215:                                              ; preds = %207
  %216 = load ptr, ptr %20, align 8
  call void @free(ptr noundef %216) #6
  store ptr null, ptr %7, align 8
  br label %429

217:                                              ; preds = %207
  %218 = load i32, ptr %23, align 4
  %219 = add nsw i32 45, %218
  %220 = add nsw i32 %219, 12
  %221 = load ptr, ptr %13, align 8
  store i32 %220, ptr %221, align 4
  %222 = load ptr, ptr %17, align 8
  store ptr %222, ptr %18, align 8
  %223 = load ptr, ptr %18, align 8
  %224 = getelementptr inbounds [8 x i8], ptr %16, i64 0, i64 0
  %225 = call ptr @memmove(ptr noundef %223, ptr noundef %224, i64 noundef 8) #6
  %226 = load ptr, ptr %18, align 8
  %227 = getelementptr inbounds i8, ptr %226, i64 8
  store ptr %227, ptr %18, align 8
  %228 = load ptr, ptr %18, align 8
  %229 = getelementptr inbounds i8, ptr %228, i64 0
  store i8 0, ptr %229, align 1
  %230 = load ptr, ptr %18, align 8
  %231 = getelementptr inbounds i8, ptr %230, i64 1
  store i8 0, ptr %231, align 1
  %232 = load ptr, ptr %18, align 8
  %233 = getelementptr inbounds i8, ptr %232, i64 2
  store i8 0, ptr %233, align 1
  %234 = load ptr, ptr %18, align 8
  %235 = getelementptr inbounds i8, ptr %234, i64 3
  store i8 13, ptr %235, align 1
  %236 = load ptr, ptr %18, align 8
  %237 = getelementptr inbounds i8, ptr %236, i64 4
  store ptr %237, ptr %18, align 8
  %238 = load i8, ptr @.str, align 1
  %239 = sext i8 %238 to i32
  %240 = and i32 %239, 255
  %241 = trunc i32 %240 to i8
  %242 = load ptr, ptr %18, align 8
  %243 = getelementptr inbounds i8, ptr %242, i64 0
  store i8 %241, ptr %243, align 1
  %244 = load i8, ptr getelementptr inbounds ([5 x i8], ptr @.str, i64 0, i64 1), align 1
  %245 = sext i8 %244 to i32
  %246 = and i32 %245, 255
  %247 = trunc i32 %246 to i8
  %248 = load ptr, ptr %18, align 8
  %249 = getelementptr inbounds i8, ptr %248, i64 1
  store i8 %247, ptr %249, align 1
  %250 = load i8, ptr getelementptr inbounds ([5 x i8], ptr @.str, i64 0, i64 2), align 1
  %251 = sext i8 %250 to i32
  %252 = and i32 %251, 255
  %253 = trunc i32 %252 to i8
  %254 = load ptr, ptr %18, align 8
  %255 = getelementptr inbounds i8, ptr %254, i64 2
  store i8 %253, ptr %255, align 1
  %256 = load i8, ptr getelementptr inbounds ([5 x i8], ptr @.str, i64 0, i64 3), align 1
  %257 = sext i8 %256 to i32
  %258 = and i32 %257, 255
  %259 = trunc i32 %258 to i8
  %260 = load ptr, ptr %18, align 8
  %261 = getelementptr inbounds i8, ptr %260, i64 3
  store i8 %259, ptr %261, align 1
  %262 = load ptr, ptr %18, align 8
  %263 = getelementptr inbounds i8, ptr %262, i64 4
  store ptr %263, ptr %18, align 8
  %264 = load i32, ptr %10, align 4
  %265 = ashr i32 %264, 24
  %266 = and i32 %265, 255
  %267 = trunc i32 %266 to i8
  %268 = load ptr, ptr %18, align 8
  %269 = getelementptr inbounds i8, ptr %268, i64 0
  store i8 %267, ptr %269, align 1
  %270 = load i32, ptr %10, align 4
  %271 = ashr i32 %270, 16
  %272 = and i32 %271, 255
  %273 = trunc i32 %272 to i8
  %274 = load ptr, ptr %18, align 8
  %275 = getelementptr inbounds i8, ptr %274, i64 1
  store i8 %273, ptr %275, align 1
  %276 = load i32, ptr %10, align 4
  %277 = ashr i32 %276, 8
  %278 = and i32 %277, 255
  %279 = trunc i32 %278 to i8
  %280 = load ptr, ptr %18, align 8
  %281 = getelementptr inbounds i8, ptr %280, i64 2
  store i8 %279, ptr %281, align 1
  %282 = load i32, ptr %10, align 4
  %283 = and i32 %282, 255
  %284 = trunc i32 %283 to i8
  %285 = load ptr, ptr %18, align 8
  %286 = getelementptr inbounds i8, ptr %285, i64 3
  store i8 %284, ptr %286, align 1
  %287 = load ptr, ptr %18, align 8
  %288 = getelementptr inbounds i8, ptr %287, i64 4
  store ptr %288, ptr %18, align 8
  %289 = load i32, ptr %11, align 4
  %290 = ashr i32 %289, 24
  %291 = and i32 %290, 255
  %292 = trunc i32 %291 to i8
  %293 = load ptr, ptr %18, align 8
  %294 = getelementptr inbounds i8, ptr %293, i64 0
  store i8 %292, ptr %294, align 1
  %295 = load i32, ptr %11, align 4
  %296 = ashr i32 %295, 16
  %297 = and i32 %296, 255
  %298 = trunc i32 %297 to i8
  %299 = load ptr, ptr %18, align 8
  %300 = getelementptr inbounds i8, ptr %299, i64 1
  store i8 %298, ptr %300, align 1
  %301 = load i32, ptr %11, align 4
  %302 = ashr i32 %301, 8
  %303 = and i32 %302, 255
  %304 = trunc i32 %303 to i8
  %305 = load ptr, ptr %18, align 8
  %306 = getelementptr inbounds i8, ptr %305, i64 2
  store i8 %304, ptr %306, align 1
  %307 = load i32, ptr %11, align 4
  %308 = and i32 %307, 255
  %309 = trunc i32 %308 to i8
  %310 = load ptr, ptr %18, align 8
  %311 = getelementptr inbounds i8, ptr %310, i64 3
  store i8 %309, ptr %311, align 1
  %312 = load ptr, ptr %18, align 8
  %313 = getelementptr inbounds i8, ptr %312, i64 4
  store ptr %313, ptr %18, align 8
  %314 = load ptr, ptr %18, align 8
  %315 = getelementptr inbounds i8, ptr %314, i32 1
  store ptr %315, ptr %18, align 8
  store i8 8, ptr %314, align 1
  %316 = load i32, ptr %12, align 4
  %317 = sext i32 %316 to i64
  %318 = getelementptr inbounds [5 x i32], ptr %15, i64 0, i64 %317
  %319 = load i32, ptr %318, align 4
  %320 = and i32 %319, 255
  %321 = trunc i32 %320 to i8
  %322 = load ptr, ptr %18, align 8
  %323 = getelementptr inbounds i8, ptr %322, i32 1
  store ptr %323, ptr %18, align 8
  store i8 %321, ptr %322, align 1
  %324 = load ptr, ptr %18, align 8
  %325 = getelementptr inbounds i8, ptr %324, i32 1
  store ptr %325, ptr %18, align 8
  store i8 0, ptr %324, align 1
  %326 = load ptr, ptr %18, align 8
  %327 = getelementptr inbounds i8, ptr %326, i32 1
  store ptr %327, ptr %18, align 8
  store i8 0, ptr %326, align 1
  %328 = load ptr, ptr %18, align 8
  %329 = getelementptr inbounds i8, ptr %328, i32 1
  store ptr %329, ptr %18, align 8
  store i8 0, ptr %328, align 1
  call void @stbiw__wpcrc(ptr noundef %18, i32 noundef 13) #6
  %330 = load i32, ptr %23, align 4
  %331 = ashr i32 %330, 24
  %332 = and i32 %331, 255
  %333 = trunc i32 %332 to i8
  %334 = load ptr, ptr %18, align 8
  %335 = getelementptr inbounds i8, ptr %334, i64 0
  store i8 %333, ptr %335, align 1
  %336 = load i32, ptr %23, align 4
  %337 = ashr i32 %336, 16
  %338 = and i32 %337, 255
  %339 = trunc i32 %338 to i8
  %340 = load ptr, ptr %18, align 8
  %341 = getelementptr inbounds i8, ptr %340, i64 1
  store i8 %339, ptr %341, align 1
  %342 = load i32, ptr %23, align 4
  %343 = ashr i32 %342, 8
  %344 = and i32 %343, 255
  %345 = trunc i32 %344 to i8
  %346 = load ptr, ptr %18, align 8
  %347 = getelementptr inbounds i8, ptr %346, i64 2
  store i8 %345, ptr %347, align 1
  %348 = load i32, ptr %23, align 4
  %349 = and i32 %348, 255
  %350 = trunc i32 %349 to i8
  %351 = load ptr, ptr %18, align 8
  %352 = getelementptr inbounds i8, ptr %351, i64 3
  store i8 %350, ptr %352, align 1
  %353 = load ptr, ptr %18, align 8
  %354 = getelementptr inbounds i8, ptr %353, i64 4
  store ptr %354, ptr %18, align 8
  %355 = load i8, ptr @.str.1, align 1
  %356 = sext i8 %355 to i32
  %357 = and i32 %356, 255
  %358 = trunc i32 %357 to i8
  %359 = load ptr, ptr %18, align 8
  %360 = getelementptr inbounds i8, ptr %359, i64 0
  store i8 %358, ptr %360, align 1
  %361 = load i8, ptr getelementptr inbounds ([5 x i8], ptr @.str.1, i64 0, i64 1), align 1
  %362 = sext i8 %361 to i32
  %363 = and i32 %362, 255
  %364 = trunc i32 %363 to i8
  %365 = load ptr, ptr %18, align 8
  %366 = getelementptr inbounds i8, ptr %365, i64 1
  store i8 %364, ptr %366, align 1
  %367 = load i8, ptr getelementptr inbounds ([5 x i8], ptr @.str.1, i64 0, i64 2), align 1
  %368 = sext i8 %367 to i32
  %369 = and i32 %368, 255
  %370 = trunc i32 %369 to i8
  %371 = load ptr, ptr %18, align 8
  %372 = getelementptr inbounds i8, ptr %371, i64 2
  store i8 %370, ptr %372, align 1
  %373 = load i8, ptr getelementptr inbounds ([5 x i8], ptr @.str.1, i64 0, i64 3), align 1
  %374 = sext i8 %373 to i32
  %375 = and i32 %374, 255
  %376 = trunc i32 %375 to i8
  %377 = load ptr, ptr %18, align 8
  %378 = getelementptr inbounds i8, ptr %377, i64 3
  store i8 %376, ptr %378, align 1
  %379 = load ptr, ptr %18, align 8
  %380 = getelementptr inbounds i8, ptr %379, i64 4
  store ptr %380, ptr %18, align 8
  %381 = load ptr, ptr %18, align 8
  %382 = load ptr, ptr %20, align 8
  %383 = load i32, ptr %23, align 4
  %384 = sext i32 %383 to i64
  %385 = call ptr @memmove(ptr noundef %381, ptr noundef %382, i64 noundef %384) #6
  %386 = load i32, ptr %23, align 4
  %387 = load ptr, ptr %18, align 8
  %388 = sext i32 %386 to i64
  %389 = getelementptr inbounds i8, ptr %387, i64 %388
  store ptr %389, ptr %18, align 8
  %390 = load ptr, ptr %20, align 8
  call void @free(ptr noundef %390) #6
  %391 = load i32, ptr %23, align 4
  call void @stbiw__wpcrc(ptr noundef %18, i32 noundef %391) #6
  %392 = load ptr, ptr %18, align 8
  %393 = getelementptr inbounds i8, ptr %392, i64 0
  store i8 0, ptr %393, align 1
  %394 = load ptr, ptr %18, align 8
  %395 = getelementptr inbounds i8, ptr %394, i64 1
  store i8 0, ptr %395, align 1
  %396 = load ptr, ptr %18, align 8
  %397 = getelementptr inbounds i8, ptr %396, i64 2
  store i8 0, ptr %397, align 1
  %398 = load ptr, ptr %18, align 8
  %399 = getelementptr inbounds i8, ptr %398, i64 3
  store i8 0, ptr %399, align 1
  %400 = load ptr, ptr %18, align 8
  %401 = getelementptr inbounds i8, ptr %400, i64 4
  store ptr %401, ptr %18, align 8
  %402 = load i8, ptr @.str.2, align 1
  %403 = sext i8 %402 to i32
  %404 = and i32 %403, 255
  %405 = trunc i32 %404 to i8
  %406 = load ptr, ptr %18, align 8
  %407 = getelementptr inbounds i8, ptr %406, i64 0
  store i8 %405, ptr %407, align 1
  %408 = load i8, ptr getelementptr inbounds ([5 x i8], ptr @.str.2, i64 0, i64 1), align 1
  %409 = sext i8 %408 to i32
  %410 = and i32 %409, 255
  %411 = trunc i32 %410 to i8
  %412 = load ptr, ptr %18, align 8
  %413 = getelementptr inbounds i8, ptr %412, i64 1
  store i8 %411, ptr %413, align 1
  %414 = load i8, ptr getelementptr inbounds ([5 x i8], ptr @.str.2, i64 0, i64 2), align 1
  %415 = sext i8 %414 to i32
  %416 = and i32 %415, 255
  %417 = trunc i32 %416 to i8
  %418 = load ptr, ptr %18, align 8
  %419 = getelementptr inbounds i8, ptr %418, i64 2
  store i8 %417, ptr %419, align 1
  %420 = load i8, ptr getelementptr inbounds ([5 x i8], ptr @.str.2, i64 0, i64 3), align 1
  %421 = sext i8 %420 to i32
  %422 = and i32 %421, 255
  %423 = trunc i32 %422 to i8
  %424 = load ptr, ptr %18, align 8
  %425 = getelementptr inbounds i8, ptr %424, i64 3
  store i8 %423, ptr %425, align 1
  %426 = load ptr, ptr %18, align 8
  %427 = getelementptr inbounds i8, ptr %426, i64 4
  store ptr %427, ptr %18, align 8
  call void @stbiw__wpcrc(ptr noundef %18, i32 noundef 0) #6
  %428 = load ptr, ptr %17, align 8
  store ptr %428, ptr %7, align 8
  br label %429

429:                                              ; preds = %217, %215, %206, %83, %74, %62, %53, %35
  %430 = load ptr, ptr %7, align 8
  ret ptr %430
}

; Function Attrs: nocallback nofree nounwind willreturn memory(argmem: readwrite)
declare void @llvm.memcpy.p0.p0.i64(ptr noalias nocapture writeonly, ptr noalias nocapture readonly, i64, i1 immarg) #2

; Function Attrs: noinline nounwind optnone uwtable
define internal i32 @stbiw__validate_dimensions(i32 noundef %0, i32 noundef %1, i32 noundef %2) #0 {
  %4 = alloca i32, align 4
  %5 = alloca i32, align 4
  %6 = alloca i32, align 4
  %7 = alloca i32, align 4
  store i32 %0, ptr %5, align 4
  store i32 %1, ptr %6, align 4
  store i32 %2, ptr %7, align 4
  %8 = load i32, ptr %7, align 4
  %9 = icmp slt i32 %8, 1
  br i1 %9, label %13, label %10

10:                                               ; preds = %3
  %11 = load i32, ptr %7, align 4
  %12 = icmp sgt i32 %11, 4
  br i1 %12, label %13, label %14

13:                                               ; preds = %10, %3
  store i32 0, ptr %4, align 4
  br label %29

14:                                               ; preds = %10
  %15 = load i32, ptr %5, align 4
  %16 = icmp sle i32 %15, 0
  br i1 %16, label %20, label %17

17:                                               ; preds = %14
  %18 = load i32, ptr %5, align 4
  %19 = icmp sgt i32 %18, 536870911
  br i1 %19, label %20, label %21

20:                                               ; preds = %17, %14
  store i32 0, ptr %4, align 4
  br label %29

21:                                               ; preds = %17
  %22 = load i32, ptr %6, align 4
  %23 = icmp sle i32 %22, 0
  br i1 %23, label %27, label %24

24:                                               ; preds = %21
  %25 = load i32, ptr %6, align 4
  %26 = icmp sgt i32 %25, 536870911
  br i1 %26, label %27, label %28

27:                                               ; preds = %24, %21
  store i32 0, ptr %4, align 4
  br label %29

28:                                               ; preds = %24
  store i32 1, ptr %4, align 4
  br label %29

29:                                               ; preds = %28, %27, %20, %13
  %30 = load i32, ptr %4, align 4
  ret i32 %30
}

; Function Attrs: noinline nounwind optnone uwtable
define internal i32 @stbiw__mad2sizes_valid(i32 noundef %0, i32 noundef %1, i32 noundef %2) #0 {
  %4 = alloca i32, align 4
  %5 = alloca i32, align 4
  %6 = alloca i32, align 4
  store i32 %0, ptr %4, align 4
  store i32 %1, ptr %5, align 4
  store i32 %2, ptr %6, align 4
  %7 = load i32, ptr %4, align 4
  %8 = load i32, ptr %5, align 4
  %9 = call i32 @stbiw__mul2sizes_valid(i32 noundef %7, i32 noundef %8) #6
  %10 = icmp ne i32 %9, 0
  br i1 %10, label %11, label %18

11:                                               ; preds = %3
  %12 = load i32, ptr %4, align 4
  %13 = load i32, ptr %5, align 4
  %14 = mul nsw i32 %12, %13
  %15 = load i32, ptr %6, align 4
  %16 = call i32 @stbiw__addsizes_valid(i32 noundef %14, i32 noundef %15) #6
  %17 = icmp ne i32 %16, 0
  br label %18

18:                                               ; preds = %11, %3
  %19 = phi i1 [ false, %3 ], [ %17, %11 ]
  %20 = zext i1 %19 to i32
  ret i32 %20
}

; Function Attrs: noinline nounwind optnone uwtable
define internal i32 @stbiw__mul2sizes_valid(i32 noundef %0, i32 noundef %1) #0 {
  %3 = alloca i32, align 4
  %4 = alloca i32, align 4
  %5 = alloca i32, align 4
  store i32 %0, ptr %4, align 4
  store i32 %1, ptr %5, align 4
  %6 = load i32, ptr %4, align 4
  %7 = icmp slt i32 %6, 0
  br i1 %7, label %11, label %8

8:                                                ; preds = %2
  %9 = load i32, ptr %5, align 4
  %10 = icmp slt i32 %9, 0
  br i1 %10, label %11, label %12

11:                                               ; preds = %8, %2
  store i32 0, ptr %3, align 4
  br label %22

12:                                               ; preds = %8
  %13 = load i32, ptr %5, align 4
  %14 = icmp eq i32 %13, 0
  br i1 %14, label %15, label %16

15:                                               ; preds = %12
  store i32 1, ptr %3, align 4
  br label %22

16:                                               ; preds = %12
  %17 = load i32, ptr %4, align 4
  %18 = load i32, ptr %5, align 4
  %19 = sdiv i32 2147483647, %18
  %20 = icmp sle i32 %17, %19
  %21 = zext i1 %20 to i32
  store i32 %21, ptr %3, align 4
  br label %22

22:                                               ; preds = %16, %15, %11
  %23 = load i32, ptr %3, align 4
  ret i32 %23
}

; Function Attrs: noinline nounwind optnone uwtable
define internal void @stbiw__encode_png_line(ptr noundef %0, i64 noundef %1, i32 noundef %2, i32 noundef %3, i32 noundef %4, i32 noundef %5, i32 noundef %6, ptr noundef %7) #0 {
  %9 = alloca ptr, align 8
  %10 = alloca i64, align 8
  %11 = alloca i32, align 4
  %12 = alloca i32, align 4
  %13 = alloca i32, align 4
  %14 = alloca i32, align 4
  %15 = alloca i32, align 4
  %16 = alloca ptr, align 8
  %17 = alloca ptr, align 8
  %18 = alloca i32, align 4
  %19 = alloca i32, align 4
  %20 = alloca ptr, align 8
  %21 = alloca i64, align 8
  store ptr %0, ptr %9, align 8
  store i64 %1, ptr %10, align 8
  store i32 %2, ptr %11, align 4
  store i32 %3, ptr %12, align 4
  store i32 %4, ptr %13, align 4
  store i32 %5, ptr %14, align 4
  store i32 %6, ptr %15, align 4
  store ptr %7, ptr %16, align 8
  %22 = load i32, ptr %13, align 4
  %23 = icmp ne i32 %22, 0
  %24 = zext i1 %23 to i64
  %25 = select i1 %23, ptr @stbiw__encode_png_line.mapping, ptr @stbiw__encode_png_line.firstmap
  store ptr %25, ptr %17, align 8
  %26 = load ptr, ptr %17, align 8
  %27 = load i32, ptr %15, align 4
  %28 = sext i32 %27 to i64
  %29 = getelementptr inbounds i32, ptr %26, i64 %28
  %30 = load i32, ptr %29, align 4
  store i32 %30, ptr %19, align 4
  %31 = load ptr, ptr %9, align 8
  %32 = load i64, ptr %10, align 8
  %33 = load i32, ptr @stbi__flip_vertically_on_write, align 4
  %34 = icmp ne i32 %33, 0
  br i1 %34, label %35, label %40

35:                                               ; preds = %8
  %36 = load i32, ptr %12, align 4
  %37 = sub nsw i32 %36, 1
  %38 = load i32, ptr %13, align 4
  %39 = sub nsw i32 %37, %38
  br label %42

40:                                               ; preds = %8
  %41 = load i32, ptr %13, align 4
  br label %42

42:                                               ; preds = %40, %35
  %43 = phi i32 [ %39, %35 ], [ %41, %40 ]
  %44 = sext i32 %43 to i64
  %45 = mul nsw i64 %32, %44
  %46 = getelementptr inbounds i8, ptr %31, i64 %45
  store ptr %46, ptr %20, align 8
  %47 = load i32, ptr @stbi__flip_vertically_on_write, align 4
  %48 = icmp ne i32 %47, 0
  br i1 %48, label %49, label %52

49:                                               ; preds = %42
  %50 = load i64, ptr %10, align 8
  %51 = sub nsw i64 0, %50
  br label %54

52:                                               ; preds = %42
  %53 = load i64, ptr %10, align 8
  br label %54

54:                                               ; preds = %52, %49
  %55 = phi i64 [ %51, %49 ], [ %53, %52 ]
  store i64 %55, ptr %21, align 8
  %56 = load i32, ptr %19, align 4
  %57 = icmp eq i32 %56, 0
  br i1 %57, label %58, label %66

58:                                               ; preds = %54
  %59 = load ptr, ptr %16, align 8
  %60 = load ptr, ptr %20, align 8
  %61 = load i32, ptr %11, align 4
  %62 = load i32, ptr %14, align 4
  %63 = mul nsw i32 %61, %62
  %64 = sext i32 %63 to i64
  %65 = call ptr @memcpy(ptr noundef %59, ptr noundef %60, i64 noundef %64) #6
  br label %407

66:                                               ; preds = %54
  store i32 0, ptr %18, align 4
  br label %67

67:                                               ; preds = %170, %66
  %68 = load i32, ptr %18, align 4
  %69 = load i32, ptr %14, align 4
  %70 = icmp slt i32 %68, %69
  br i1 %70, label %71, label %173

71:                                               ; preds = %67
  %72 = load i32, ptr %19, align 4
  switch i32 %72, label %169 [
    i32 1, label %73
    i32 2, label %83
    i32 3, label %104
    i32 4, label %126
    i32 5, label %149
    i32 6, label %159
  ]

73:                                               ; preds = %71
  %74 = load ptr, ptr %20, align 8
  %75 = load i32, ptr %18, align 4
  %76 = sext i32 %75 to i64
  %77 = getelementptr inbounds i8, ptr %74, i64 %76
  %78 = load i8, ptr %77, align 1
  %79 = load ptr, ptr %16, align 8
  %80 = load i32, ptr %18, align 4
  %81 = sext i32 %80 to i64
  %82 = getelementptr inbounds i8, ptr %79, i64 %81
  store i8 %78, ptr %82, align 1
  br label %169

83:                                               ; preds = %71
  %84 = load ptr, ptr %20, align 8
  %85 = load i32, ptr %18, align 4
  %86 = sext i32 %85 to i64
  %87 = getelementptr inbounds i8, ptr %84, i64 %86
  %88 = load i8, ptr %87, align 1
  %89 = zext i8 %88 to i32
  %90 = load ptr, ptr %20, align 8
  %91 = load i32, ptr %18, align 4
  %92 = sext i32 %91 to i64
  %93 = load i64, ptr %21, align 8
  %94 = sub nsw i64 %92, %93
  %95 = getelementptr inbounds i8, ptr %90, i64 %94
  %96 = load i8, ptr %95, align 1
  %97 = zext i8 %96 to i32
  %98 = sub nsw i32 %89, %97
  %99 = trunc i32 %98 to i8
  %100 = load ptr, ptr %16, align 8
  %101 = load i32, ptr %18, align 4
  %102 = sext i32 %101 to i64
  %103 = getelementptr inbounds i8, ptr %100, i64 %102
  store i8 %99, ptr %103, align 1
  br label %169

104:                                              ; preds = %71
  %105 = load ptr, ptr %20, align 8
  %106 = load i32, ptr %18, align 4
  %107 = sext i32 %106 to i64
  %108 = getelementptr inbounds i8, ptr %105, i64 %107
  %109 = load i8, ptr %108, align 1
  %110 = zext i8 %109 to i32
  %111 = load ptr, ptr %20, align 8
  %112 = load i32, ptr %18, align 4
  %113 = sext i32 %112 to i64
  %114 = load i64, ptr %21, align 8
  %115 = sub nsw i64 %113, %114
  %116 = getelementptr inbounds i8, ptr %111, i64 %115
  %117 = load i8, ptr %116, align 1
  %118 = zext i8 %117 to i32
  %119 = ashr i32 %118, 1
  %120 = sub nsw i32 %110, %119
  %121 = trunc i32 %120 to i8
  %122 = load ptr, ptr %16, align 8
  %123 = load i32, ptr %18, align 4
  %124 = sext i32 %123 to i64
  %125 = getelementptr inbounds i8, ptr %122, i64 %124
  store i8 %121, ptr %125, align 1
  br label %169

126:                                              ; preds = %71
  %127 = load ptr, ptr %20, align 8
  %128 = load i32, ptr %18, align 4
  %129 = sext i32 %128 to i64
  %130 = getelementptr inbounds i8, ptr %127, i64 %129
  %131 = load i8, ptr %130, align 1
  %132 = zext i8 %131 to i32
  %133 = load ptr, ptr %20, align 8
  %134 = load i32, ptr %18, align 4
  %135 = sext i32 %134 to i64
  %136 = load i64, ptr %21, align 8
  %137 = sub nsw i64 %135, %136
  %138 = getelementptr inbounds i8, ptr %133, i64 %137
  %139 = load i8, ptr %138, align 1
  %140 = zext i8 %139 to i32
  %141 = call zeroext i8 @stbiw__paeth(i32 noundef 0, i32 noundef %140, i32 noundef 0) #6
  %142 = zext i8 %141 to i32
  %143 = sub nsw i32 %132, %142
  %144 = trunc i32 %143 to i8
  %145 = load ptr, ptr %16, align 8
  %146 = load i32, ptr %18, align 4
  %147 = sext i32 %146 to i64
  %148 = getelementptr inbounds i8, ptr %145, i64 %147
  store i8 %144, ptr %148, align 1
  br label %169

149:                                              ; preds = %71
  %150 = load ptr, ptr %20, align 8
  %151 = load i32, ptr %18, align 4
  %152 = sext i32 %151 to i64
  %153 = getelementptr inbounds i8, ptr %150, i64 %152
  %154 = load i8, ptr %153, align 1
  %155 = load ptr, ptr %16, align 8
  %156 = load i32, ptr %18, align 4
  %157 = sext i32 %156 to i64
  %158 = getelementptr inbounds i8, ptr %155, i64 %157
  store i8 %154, ptr %158, align 1
  br label %169

159:                                              ; preds = %71
  %160 = load ptr, ptr %20, align 8
  %161 = load i32, ptr %18, align 4
  %162 = sext i32 %161 to i64
  %163 = getelementptr inbounds i8, ptr %160, i64 %162
  %164 = load i8, ptr %163, align 1
  %165 = load ptr, ptr %16, align 8
  %166 = load i32, ptr %18, align 4
  %167 = sext i32 %166 to i64
  %168 = getelementptr inbounds i8, ptr %165, i64 %167
  store i8 %164, ptr %168, align 1
  br label %169

169:                                              ; preds = %71, %159, %149, %126, %104, %83, %73
  br label %170

170:                                              ; preds = %169
  %171 = load i32, ptr %18, align 4
  %172 = add nsw i32 %171, 1
  store i32 %172, ptr %18, align 4
  br label %67, !llvm.loop !30

173:                                              ; preds = %67
  %174 = load i32, ptr %19, align 4
  switch i32 %174, label %407 [
    i32 1, label %175
    i32 2, label %208
    i32 3, label %241
    i32 4, label %284
    i32 5, label %338
    i32 6, label %372
  ]

175:                                              ; preds = %173
  %176 = load i32, ptr %14, align 4
  store i32 %176, ptr %18, align 4
  br label %177

177:                                              ; preds = %204, %175
  %178 = load i32, ptr %18, align 4
  %179 = load i32, ptr %11, align 4
  %180 = load i32, ptr %14, align 4
  %181 = mul nsw i32 %179, %180
  %182 = icmp slt i32 %178, %181
  br i1 %182, label %183, label %207

183:                                              ; preds = %177
  %184 = load ptr, ptr %20, align 8
  %185 = load i32, ptr %18, align 4
  %186 = sext i32 %185 to i64
  %187 = getelementptr inbounds i8, ptr %184, i64 %186
  %188 = load i8, ptr %187, align 1
  %189 = zext i8 %188 to i32
  %190 = load ptr, ptr %20, align 8
  %191 = load i32, ptr %18, align 4
  %192 = load i32, ptr %14, align 4
  %193 = sub nsw i32 %191, %192
  %194 = sext i32 %193 to i64
  %195 = getelementptr inbounds i8, ptr %190, i64 %194
  %196 = load i8, ptr %195, align 1
  %197 = zext i8 %196 to i32
  %198 = sub nsw i32 %189, %197
  %199 = trunc i32 %198 to i8
  %200 = load ptr, ptr %16, align 8
  %201 = load i32, ptr %18, align 4
  %202 = sext i32 %201 to i64
  %203 = getelementptr inbounds i8, ptr %200, i64 %202
  store i8 %199, ptr %203, align 1
  br label %204

204:                                              ; preds = %183
  %205 = load i32, ptr %18, align 4
  %206 = add nsw i32 %205, 1
  store i32 %206, ptr %18, align 4
  br label %177, !llvm.loop !31

207:                                              ; preds = %177
  br label %407

208:                                              ; preds = %173
  %209 = load i32, ptr %14, align 4
  store i32 %209, ptr %18, align 4
  br label %210

210:                                              ; preds = %237, %208
  %211 = load i32, ptr %18, align 4
  %212 = load i32, ptr %11, align 4
  %213 = load i32, ptr %14, align 4
  %214 = mul nsw i32 %212, %213
  %215 = icmp slt i32 %211, %214
  br i1 %215, label %216, label %240

216:                                              ; preds = %210
  %217 = load ptr, ptr %20, align 8
  %218 = load i32, ptr %18, align 4
  %219 = sext i32 %218 to i64
  %220 = getelementptr inbounds i8, ptr %217, i64 %219
  %221 = load i8, ptr %220, align 1
  %222 = zext i8 %221 to i32
  %223 = load ptr, ptr %20, align 8
  %224 = load i32, ptr %18, align 4
  %225 = sext i32 %224 to i64
  %226 = load i64, ptr %21, align 8
  %227 = sub nsw i64 %225, %226
  %228 = getelementptr inbounds i8, ptr %223, i64 %227
  %229 = load i8, ptr %228, align 1
  %230 = zext i8 %229 to i32
  %231 = sub nsw i32 %222, %230
  %232 = trunc i32 %231 to i8
  %233 = load ptr, ptr %16, align 8
  %234 = load i32, ptr %18, align 4
  %235 = sext i32 %234 to i64
  %236 = getelementptr inbounds i8, ptr %233, i64 %235
  store i8 %232, ptr %236, align 1
  br label %237

237:                                              ; preds = %216
  %238 = load i32, ptr %18, align 4
  %239 = add nsw i32 %238, 1
  store i32 %239, ptr %18, align 4
  br label %210, !llvm.loop !32

240:                                              ; preds = %210
  br label %407

241:                                              ; preds = %173
  %242 = load i32, ptr %14, align 4
  store i32 %242, ptr %18, align 4
  br label %243

243:                                              ; preds = %280, %241
  %244 = load i32, ptr %18, align 4
  %245 = load i32, ptr %11, align 4
  %246 = load i32, ptr %14, align 4
  %247 = mul nsw i32 %245, %246
  %248 = icmp slt i32 %244, %247
  br i1 %248, label %249, label %283

249:                                              ; preds = %243
  %250 = load ptr, ptr %20, align 8
  %251 = load i32, ptr %18, align 4
  %252 = sext i32 %251 to i64
  %253 = getelementptr inbounds i8, ptr %250, i64 %252
  %254 = load i8, ptr %253, align 1
  %255 = zext i8 %254 to i32
  %256 = load ptr, ptr %20, align 8
  %257 = load i32, ptr %18, align 4
  %258 = load i32, ptr %14, align 4
  %259 = sub nsw i32 %257, %258
  %260 = sext i32 %259 to i64
  %261 = getelementptr inbounds i8, ptr %256, i64 %260
  %262 = load i8, ptr %261, align 1
  %263 = zext i8 %262 to i32
  %264 = load ptr, ptr %20, align 8
  %265 = load i32, ptr %18, align 4
  %266 = sext i32 %265 to i64
  %267 = load i64, ptr %21, align 8
  %268 = sub nsw i64 %266, %267
  %269 = getelementptr inbounds i8, ptr %264, i64 %268
  %270 = load i8, ptr %269, align 1
  %271 = zext i8 %270 to i32
  %272 = add nsw i32 %263, %271
  %273 = ashr i32 %272, 1
  %274 = sub nsw i32 %255, %273
  %275 = trunc i32 %274 to i8
  %276 = load ptr, ptr %16, align 8
  %277 = load i32, ptr %18, align 4
  %278 = sext i32 %277 to i64
  %279 = getelementptr inbounds i8, ptr %276, i64 %278
  store i8 %275, ptr %279, align 1
  br label %280

280:                                              ; preds = %249
  %281 = load i32, ptr %18, align 4
  %282 = add nsw i32 %281, 1
  store i32 %282, ptr %18, align 4
  br label %243, !llvm.loop !33

283:                                              ; preds = %243
  br label %407

284:                                              ; preds = %173
  %285 = load i32, ptr %14, align 4
  store i32 %285, ptr %18, align 4
  br label %286

286:                                              ; preds = %334, %284
  %287 = load i32, ptr %18, align 4
  %288 = load i32, ptr %11, align 4
  %289 = load i32, ptr %14, align 4
  %290 = mul nsw i32 %288, %289
  %291 = icmp slt i32 %287, %290
  br i1 %291, label %292, label %337

292:                                              ; preds = %286
  %293 = load ptr, ptr %20, align 8
  %294 = load i32, ptr %18, align 4
  %295 = sext i32 %294 to i64
  %296 = getelementptr inbounds i8, ptr %293, i64 %295
  %297 = load i8, ptr %296, align 1
  %298 = zext i8 %297 to i32
  %299 = load ptr, ptr %20, align 8
  %300 = load i32, ptr %18, align 4
  %301 = load i32, ptr %14, align 4
  %302 = sub nsw i32 %300, %301
  %303 = sext i32 %302 to i64
  %304 = getelementptr inbounds i8, ptr %299, i64 %303
  %305 = load i8, ptr %304, align 1
  %306 = zext i8 %305 to i32
  %307 = load ptr, ptr %20, align 8
  %308 = load i32, ptr %18, align 4
  %309 = sext i32 %308 to i64
  %310 = load i64, ptr %21, align 8
  %311 = sub nsw i64 %309, %310
  %312 = getelementptr inbounds i8, ptr %307, i64 %311
  %313 = load i8, ptr %312, align 1
  %314 = zext i8 %313 to i32
  %315 = load ptr, ptr %20, align 8
  %316 = load i32, ptr %18, align 4
  %317 = sext i32 %316 to i64
  %318 = load i64, ptr %21, align 8
  %319 = sub nsw i64 %317, %318
  %320 = load i32, ptr %14, align 4
  %321 = sext i32 %320 to i64
  %322 = sub nsw i64 %319, %321
  %323 = getelementptr inbounds i8, ptr %315, i64 %322
  %324 = load i8, ptr %323, align 1
  %325 = zext i8 %324 to i32
  %326 = call zeroext i8 @stbiw__paeth(i32 noundef %306, i32 noundef %314, i32 noundef %325) #6
  %327 = zext i8 %326 to i32
  %328 = sub nsw i32 %298, %327
  %329 = trunc i32 %328 to i8
  %330 = load ptr, ptr %16, align 8
  %331 = load i32, ptr %18, align 4
  %332 = sext i32 %331 to i64
  %333 = getelementptr inbounds i8, ptr %330, i64 %332
  store i8 %329, ptr %333, align 1
  br label %334

334:                                              ; preds = %292
  %335 = load i32, ptr %18, align 4
  %336 = add nsw i32 %335, 1
  store i32 %336, ptr %18, align 4
  br label %286, !llvm.loop !34

337:                                              ; preds = %286
  br label %407

338:                                              ; preds = %173
  %339 = load i32, ptr %14, align 4
  store i32 %339, ptr %18, align 4
  br label %340

340:                                              ; preds = %368, %338
  %341 = load i32, ptr %18, align 4
  %342 = load i32, ptr %11, align 4
  %343 = load i32, ptr %14, align 4
  %344 = mul nsw i32 %342, %343
  %345 = icmp slt i32 %341, %344
  br i1 %345, label %346, label %371

346:                                              ; preds = %340
  %347 = load ptr, ptr %20, align 8
  %348 = load i32, ptr %18, align 4
  %349 = sext i32 %348 to i64
  %350 = getelementptr inbounds i8, ptr %347, i64 %349
  %351 = load i8, ptr %350, align 1
  %352 = zext i8 %351 to i32
  %353 = load ptr, ptr %20, align 8
  %354 = load i32, ptr %18, align 4
  %355 = load i32, ptr %14, align 4
  %356 = sub nsw i32 %354, %355
  %357 = sext i32 %356 to i64
  %358 = getelementptr inbounds i8, ptr %353, i64 %357
  %359 = load i8, ptr %358, align 1
  %360 = zext i8 %359 to i32
  %361 = ashr i32 %360, 1
  %362 = sub nsw i32 %352, %361
  %363 = trunc i32 %362 to i8
  %364 = load ptr, ptr %16, align 8
  %365 = load i32, ptr %18, align 4
  %366 = sext i32 %365 to i64
  %367 = getelementptr inbounds i8, ptr %364, i64 %366
  store i8 %363, ptr %367, align 1
  br label %368

368:                                              ; preds = %346
  %369 = load i32, ptr %18, align 4
  %370 = add nsw i32 %369, 1
  store i32 %370, ptr %18, align 4
  br label %340, !llvm.loop !35

371:                                              ; preds = %340
  br label %407

372:                                              ; preds = %173
  %373 = load i32, ptr %14, align 4
  store i32 %373, ptr %18, align 4
  br label %374

374:                                              ; preds = %403, %372
  %375 = load i32, ptr %18, align 4
  %376 = load i32, ptr %11, align 4
  %377 = load i32, ptr %14, align 4
  %378 = mul nsw i32 %376, %377
  %379 = icmp slt i32 %375, %378
  br i1 %379, label %380, label %406

380:                                              ; preds = %374
  %381 = load ptr, ptr %20, align 8
  %382 = load i32, ptr %18, align 4
  %383 = sext i32 %382 to i64
  %384 = getelementptr inbounds i8, ptr %381, i64 %383
  %385 = load i8, ptr %384, align 1
  %386 = zext i8 %385 to i32
  %387 = load ptr, ptr %20, align 8
  %388 = load i32, ptr %18, align 4
  %389 = load i32, ptr %14, align 4
  %390 = sub nsw i32 %388, %389
  %391 = sext i32 %390 to i64
  %392 = getelementptr inbounds i8, ptr %387, i64 %391
  %393 = load i8, ptr %392, align 1
  %394 = zext i8 %393 to i32
  %395 = call zeroext i8 @stbiw__paeth(i32 noundef %394, i32 noundef 0, i32 noundef 0) #6
  %396 = zext i8 %395 to i32
  %397 = sub nsw i32 %386, %396
  %398 = trunc i32 %397 to i8
  %399 = load ptr, ptr %16, align 8
  %400 = load i32, ptr %18, align 4
  %401 = sext i32 %400 to i64
  %402 = getelementptr inbounds i8, ptr %399, i64 %401
  store i8 %398, ptr %402, align 1
  br label %403

403:                                              ; preds = %380
  %404 = load i32, ptr %18, align 4
  %405 = add nsw i32 %404, 1
  store i32 %405, ptr %18, align 4
  br label %374, !llvm.loop !36

406:                                              ; preds = %374
  br label %407

407:                                              ; preds = %58, %173, %406, %371, %337, %283, %240, %207
  ret void
}

declare dso_local i32 @abs(i32 noundef) #1

; Function Attrs: noinline nounwind optnone uwtable
define internal void @stbiw__wpcrc(ptr noundef %0, i32 noundef %1) #0 {
  %3 = alloca ptr, align 8
  %4 = alloca i32, align 4
  %5 = alloca i32, align 4
  store ptr %0, ptr %3, align 8
  store i32 %1, ptr %4, align 4
  %6 = load ptr, ptr %3, align 8
  %7 = load ptr, ptr %6, align 8
  %8 = load i32, ptr %4, align 4
  %9 = sext i32 %8 to i64
  %10 = sub i64 0, %9
  %11 = getelementptr inbounds i8, ptr %7, i64 %10
  %12 = getelementptr inbounds i8, ptr %11, i64 -4
  %13 = load i32, ptr %4, align 4
  %14 = add nsw i32 %13, 4
  %15 = call i32 @stbiw__crc32(ptr noundef %12, i32 noundef %14) #6
  store i32 %15, ptr %5, align 4
  %16 = load i32, ptr %5, align 4
  %17 = lshr i32 %16, 24
  %18 = and i32 %17, 255
  %19 = trunc i32 %18 to i8
  %20 = load ptr, ptr %3, align 8
  %21 = load ptr, ptr %20, align 8
  %22 = getelementptr inbounds i8, ptr %21, i64 0
  store i8 %19, ptr %22, align 1
  %23 = load i32, ptr %5, align 4
  %24 = lshr i32 %23, 16
  %25 = and i32 %24, 255
  %26 = trunc i32 %25 to i8
  %27 = load ptr, ptr %3, align 8
  %28 = load ptr, ptr %27, align 8
  %29 = getelementptr inbounds i8, ptr %28, i64 1
  store i8 %26, ptr %29, align 1
  %30 = load i32, ptr %5, align 4
  %31 = lshr i32 %30, 8
  %32 = and i32 %31, 255
  %33 = trunc i32 %32 to i8
  %34 = load ptr, ptr %3, align 8
  %35 = load ptr, ptr %34, align 8
  %36 = getelementptr inbounds i8, ptr %35, i64 2
  store i8 %33, ptr %36, align 1
  %37 = load i32, ptr %5, align 4
  %38 = and i32 %37, 255
  %39 = trunc i32 %38 to i8
  %40 = load ptr, ptr %3, align 8
  %41 = load ptr, ptr %40, align 8
  %42 = getelementptr inbounds i8, ptr %41, i64 3
  store i8 %39, ptr %42, align 1
  %43 = load ptr, ptr %3, align 8
  %44 = load ptr, ptr %43, align 8
  %45 = getelementptr inbounds i8, ptr %44, i64 4
  store ptr %45, ptr %43, align 8
  ret void
}

; Function Attrs: noinline nounwind optnone uwtable
define dso_local i32 @stbi_write_png(ptr noundef %0, i32 noundef %1, i32 noundef %2, i32 noundef %3, ptr noundef %4, i64 noundef %5) #0 {
  %7 = alloca i32, align 4
  %8 = alloca ptr, align 8
  %9 = alloca i32, align 4
  %10 = alloca i32, align 4
  %11 = alloca i32, align 4
  %12 = alloca ptr, align 8
  %13 = alloca i64, align 8
  %14 = alloca ptr, align 8
  %15 = alloca i32, align 4
  %16 = alloca ptr, align 8
  store ptr %0, ptr %8, align 8
  store i32 %1, ptr %9, align 4
  store i32 %2, ptr %10, align 4
  store i32 %3, ptr %11, align 4
  store ptr %4, ptr %12, align 8
  store i64 %5, ptr %13, align 8
  %17 = load ptr, ptr %12, align 8
  %18 = load i64, ptr %13, align 8
  %19 = load i32, ptr %9, align 4
  %20 = load i32, ptr %10, align 4
  %21 = load i32, ptr %11, align 4
  %22 = call ptr @stbi_write_png_to_mem(ptr noundef %17, i64 noundef %18, i32 noundef %19, i32 noundef %20, i32 noundef %21, ptr noundef %15) #6
  store ptr %22, ptr %16, align 8
  %23 = load ptr, ptr %16, align 8
  %24 = icmp eq ptr %23, null
  br i1 %24, label %25, label %26

25:                                               ; preds = %6
  store i32 0, ptr %7, align 4
  br label %42

26:                                               ; preds = %6
  %27 = load ptr, ptr %8, align 8
  %28 = call ptr @stbiw__fopen(ptr noundef %27, ptr noundef @.str.3) #6
  store ptr %28, ptr %14, align 8
  %29 = load ptr, ptr %14, align 8
  %30 = icmp ne ptr %29, null
  br i1 %30, label %33, label %31

31:                                               ; preds = %26
  %32 = load ptr, ptr %16, align 8
  call void @free(ptr noundef %32) #6
  store i32 0, ptr %7, align 4
  br label %42

33:                                               ; preds = %26
  %34 = load ptr, ptr %16, align 8
  %35 = load i32, ptr %15, align 4
  %36 = sext i32 %35 to i64
  %37 = load ptr, ptr %14, align 8
  %38 = call i64 @fwrite(ptr noundef %34, i64 noundef 1, i64 noundef %36, ptr noundef %37) #6
  %39 = load ptr, ptr %14, align 8
  %40 = call i32 @fclose(ptr noundef %39) #6
  %41 = load ptr, ptr %16, align 8
  call void @free(ptr noundef %41) #6
  store i32 1, ptr %7, align 4
  br label %42

42:                                               ; preds = %33, %31, %25
  %43 = load i32, ptr %7, align 4
  ret i32 %43
}

; Function Attrs: noinline nounwind optnone uwtable
define internal ptr @stbiw__fopen(ptr noundef %0, ptr noundef %1) #0 {
  %3 = alloca ptr, align 8
  %4 = alloca ptr, align 8
  %5 = alloca ptr, align 8
  store ptr %0, ptr %3, align 8
  store ptr %1, ptr %4, align 8
  %6 = load ptr, ptr %3, align 8
  %7 = load ptr, ptr %4, align 8
  %8 = call ptr @fopen(ptr noundef %6, ptr noundef %7) #6
  store ptr %8, ptr %5, align 8
  %9 = load ptr, ptr %5, align 8
  ret ptr %9
}

declare dso_local i64 @fwrite(ptr noundef, i64 noundef, i64 noundef, ptr noundef) #1

declare dso_local i32 @fclose(ptr noundef) #1

; Function Attrs: noinline nounwind optnone uwtable
define dso_local i32 @stbi_write_png_to_func(ptr noundef %0, ptr noundef %1, i32 noundef %2, i32 noundef %3, i32 noundef %4, ptr noundef %5, i64 noundef %6) #0 {
  %8 = alloca i32, align 4
  %9 = alloca ptr, align 8
  %10 = alloca ptr, align 8
  %11 = alloca i32, align 4
  %12 = alloca i32, align 4
  %13 = alloca i32, align 4
  %14 = alloca ptr, align 8
  %15 = alloca i64, align 8
  %16 = alloca i32, align 4
  %17 = alloca ptr, align 8
  store ptr %0, ptr %9, align 8
  store ptr %1, ptr %10, align 8
  store i32 %2, ptr %11, align 4
  store i32 %3, ptr %12, align 4
  store i32 %4, ptr %13, align 4
  store ptr %5, ptr %14, align 8
  store i64 %6, ptr %15, align 8
  %18 = load ptr, ptr %14, align 8
  %19 = load i64, ptr %15, align 8
  %20 = load i32, ptr %11, align 4
  %21 = load i32, ptr %12, align 4
  %22 = load i32, ptr %13, align 4
  %23 = call ptr @stbi_write_png_to_mem(ptr noundef %18, i64 noundef %19, i32 noundef %20, i32 noundef %21, i32 noundef %22, ptr noundef %16) #6
  store ptr %23, ptr %17, align 8
  %24 = load ptr, ptr %17, align 8
  %25 = icmp eq ptr %24, null
  br i1 %25, label %26, label %27

26:                                               ; preds = %7
  store i32 0, ptr %8, align 4
  br label %33

27:                                               ; preds = %7
  %28 = load ptr, ptr %9, align 8
  %29 = load ptr, ptr %10, align 8
  %30 = load ptr, ptr %17, align 8
  %31 = load i32, ptr %16, align 4
  call void %28(ptr noundef %29, ptr noundef %30, i32 noundef %31) #6
  %32 = load ptr, ptr %17, align 8
  call void @free(ptr noundef %32) #6
  store i32 1, ptr %8, align 4
  br label %33

33:                                               ; preds = %27, %26
  %34 = load i32, ptr %8, align 4
  ret i32 %34
}

; Function Attrs: noinline nounwind optnone uwtable
define dso_local i32 @stbi_write_jpg_strided_to_func(ptr noundef %0, ptr noundef %1, i32 noundef %2, i32 noundef %3, i32 noundef %4, ptr noundef %5, i64 noundef %6, i32 noundef %7) #0 {
  %9 = alloca ptr, align 8
  %10 = alloca ptr, align 8
  %11 = alloca i32, align 4
  %12 = alloca i32, align 4
  %13 = alloca i32, align 4
  %14 = alloca ptr, align 8
  %15 = alloca i64, align 8
  %16 = alloca i32, align 4
  %17 = alloca %struct.stbi__write_context, align 8
  store ptr %0, ptr %9, align 8
  store ptr %1, ptr %10, align 8
  store i32 %2, ptr %11, align 4
  store i32 %3, ptr %12, align 4
  store i32 %4, ptr %13, align 4
  store ptr %5, ptr %14, align 8
  store i64 %6, ptr %15, align 8
  store i32 %7, ptr %16, align 4
  %18 = call ptr @memset(ptr noundef %17, i32 noundef 0, i64 noundef 96) #6
  %19 = load ptr, ptr %9, align 8
  %20 = load ptr, ptr %10, align 8
  call void @stbi__start_write_callbacks(ptr noundef %17, ptr noundef %19, ptr noundef %20) #6
  %21 = load i32, ptr %11, align 4
  %22 = load i32, ptr %12, align 4
  %23 = load i32, ptr %13, align 4
  %24 = load ptr, ptr %14, align 8
  %25 = load i32, ptr %16, align 4
  %26 = load i64, ptr %15, align 8
  %27 = call i32 @stbi_write_jpg_core(ptr noundef %17, i32 noundef %21, i32 noundef %22, i32 noundef %23, ptr noundef %24, i32 noundef %25, i64 noundef %26) #6
  ret i32 %27
}

; Function Attrs: noinline nounwind optnone uwtable
define internal i32 @stbi_write_jpg_core(ptr noundef %0, i32 noundef %1, i32 noundef %2, i32 noundef %3, ptr noundef %4, i32 noundef %5, i64 noundef %6) #0 {
  %8 = alloca i32, align 4
  %9 = alloca ptr, align 8
  %10 = alloca i32, align 4
  %11 = alloca i32, align 4
  %12 = alloca i32, align 4
  %13 = alloca ptr, align 8
  %14 = alloca i32, align 4
  %15 = alloca i64, align 8
  %16 = alloca i32, align 4
  %17 = alloca i32, align 4
  %18 = alloca i32, align 4
  %19 = alloca i32, align 4
  %20 = alloca i32, align 4
  %21 = alloca [64 x float], align 16
  %22 = alloca [64 x float], align 16
  %23 = alloca [64 x i8], align 16
  %24 = alloca [64 x i8], align 16
  %25 = alloca i32, align 4
  %26 = alloca i32, align 4
  %27 = alloca [24 x i8], align 16
  %28 = alloca i32, align 4
  %29 = alloca i32, align 4
  %30 = alloca i32, align 4
  %31 = alloca i32, align 4
  %32 = alloca i32, align 4
  %33 = alloca i32, align 4
  %34 = alloca i32, align 4
  %35 = alloca ptr, align 8
  %36 = alloca ptr, align 8
  %37 = alloca ptr, align 8
  %38 = alloca i32, align 4
  %39 = alloca i32, align 4
  %40 = alloca i32, align 4
  %41 = alloca [256 x float], align 16
  %42 = alloca [256 x float], align 16
  %43 = alloca [256 x float], align 16
  %44 = alloca i32, align 4
  %45 = alloca i64, align 8
  %46 = alloca i64, align 8
  %47 = alloca float, align 4
  %48 = alloca float, align 4
  %49 = alloca float, align 4
  %50 = alloca [64 x float], align 16
  %51 = alloca [64 x float], align 16
  %52 = alloca i32, align 4
  %53 = alloca i32, align 4
  %54 = alloca i32, align 4
  %55 = alloca [64 x float], align 16
  %56 = alloca [64 x float], align 16
  %57 = alloca [64 x float], align 16
  %58 = alloca i32, align 4
  %59 = alloca i64, align 8
  %60 = alloca i64, align 8
  %61 = alloca float, align 4
  %62 = alloca float, align 4
  %63 = alloca float, align 4
  store ptr %0, ptr %9, align 8
  store i32 %1, ptr %10, align 4
  store i32 %2, ptr %11, align 4
  store i32 %3, ptr %12, align 4
  store ptr %4, ptr %13, align 8
  store i32 %5, ptr %14, align 4
  store i64 %6, ptr %15, align 8
  %64 = load ptr, ptr %13, align 8
  %65 = icmp ne ptr %64, null
  br i1 %65, label %66, label %72

66:                                               ; preds = %7
  %67 = load i32, ptr %10, align 4
  %68 = load i32, ptr %11, align 4
  %69 = load i32, ptr %12, align 4
  %70 = call i32 @stbiw__validate_dimensions(i32 noundef %67, i32 noundef %68, i32 noundef %69) #6
  %71 = icmp ne i32 %70, 0
  br i1 %71, label %73, label %72

72:                                               ; preds = %66, %7
  store i32 0, ptr %8, align 4
  br label %773

73:                                               ; preds = %66
  %74 = load i64, ptr %15, align 8
  %75 = icmp eq i64 %74, 0
  br i1 %75, label %76, label %81

76:                                               ; preds = %73
  %77 = load i32, ptr %12, align 4
  %78 = load i32, ptr %10, align 4
  %79 = mul nsw i32 %77, %78
  %80 = sext i32 %79 to i64
  store i64 %80, ptr %15, align 8
  br label %81

81:                                               ; preds = %76, %73
  %82 = load i32, ptr %14, align 4
  %83 = icmp ne i32 %82, 0
  br i1 %83, label %84, label %86

84:                                               ; preds = %81
  %85 = load i32, ptr %14, align 4
  br label %87

86:                                               ; preds = %81
  br label %87

87:                                               ; preds = %86, %84
  %88 = phi i32 [ %85, %84 ], [ 90, %86 ]
  store i32 %88, ptr %14, align 4
  %89 = load i32, ptr %14, align 4
  %90 = icmp sle i32 %89, 90
  %91 = zext i1 %90 to i64
  %92 = select i1 %90, i32 1, i32 0
  store i32 %92, ptr %20, align 4
  %93 = load i32, ptr %14, align 4
  %94 = icmp slt i32 %93, 1
  br i1 %94, label %95, label %96

95:                                               ; preds = %87
  br label %104

96:                                               ; preds = %87
  %97 = load i32, ptr %14, align 4
  %98 = icmp sgt i32 %97, 100
  br i1 %98, label %99, label %100

99:                                               ; preds = %96
  br label %102

100:                                              ; preds = %96
  %101 = load i32, ptr %14, align 4
  br label %102

102:                                              ; preds = %100, %99
  %103 = phi i32 [ 100, %99 ], [ %101, %100 ]
  br label %104

104:                                              ; preds = %102, %95
  %105 = phi i32 [ 1, %95 ], [ %103, %102 ]
  store i32 %105, ptr %14, align 4
  %106 = load i32, ptr %14, align 4
  %107 = icmp slt i32 %106, 50
  br i1 %107, label %108, label %111

108:                                              ; preds = %104
  %109 = load i32, ptr %14, align 4
  %110 = sdiv i32 5000, %109
  br label %115

111:                                              ; preds = %104
  %112 = load i32, ptr %14, align 4
  %113 = mul nsw i32 %112, 2
  %114 = sub nsw i32 200, %113
  br label %115

115:                                              ; preds = %111, %108
  %116 = phi i32 [ %110, %108 ], [ %114, %111 ]
  store i32 %116, ptr %14, align 4
  store i32 0, ptr %18, align 4
  br label %117

117:                                              ; preds = %177, %115
  %118 = load i32, ptr %18, align 4
  %119 = icmp slt i32 %118, 64
  br i1 %119, label %120, label %180

120:                                              ; preds = %117
  %121 = load i32, ptr %18, align 4
  %122 = sext i32 %121 to i64
  %123 = getelementptr inbounds [64 x i32], ptr @stbi_write_jpg_core.YQT, i64 0, i64 %122
  %124 = load i32, ptr %123, align 4
  %125 = load i32, ptr %14, align 4
  %126 = mul nsw i32 %124, %125
  %127 = add nsw i32 %126, 50
  %128 = sdiv i32 %127, 100
  store i32 %128, ptr %26, align 4
  %129 = load i32, ptr %26, align 4
  %130 = icmp slt i32 %129, 1
  br i1 %130, label %131, label %132

131:                                              ; preds = %120
  br label %140

132:                                              ; preds = %120
  %133 = load i32, ptr %26, align 4
  %134 = icmp sgt i32 %133, 255
  br i1 %134, label %135, label %136

135:                                              ; preds = %132
  br label %138

136:                                              ; preds = %132
  %137 = load i32, ptr %26, align 4
  br label %138

138:                                              ; preds = %136, %135
  %139 = phi i32 [ 255, %135 ], [ %137, %136 ]
  br label %140

140:                                              ; preds = %138, %131
  %141 = phi i32 [ 1, %131 ], [ %139, %138 ]
  %142 = trunc i32 %141 to i8
  %143 = load i32, ptr %18, align 4
  %144 = sext i32 %143 to i64
  %145 = getelementptr inbounds [64 x i8], ptr @stbiw__jpg_ZigZag, i64 0, i64 %144
  %146 = load i8, ptr %145, align 1
  %147 = zext i8 %146 to i64
  %148 = getelementptr inbounds [64 x i8], ptr %23, i64 0, i64 %147
  store i8 %142, ptr %148, align 1
  %149 = load i32, ptr %18, align 4
  %150 = sext i32 %149 to i64
  %151 = getelementptr inbounds [64 x i32], ptr @stbi_write_jpg_core.UVQT, i64 0, i64 %150
  %152 = load i32, ptr %151, align 4
  %153 = load i32, ptr %14, align 4
  %154 = mul nsw i32 %152, %153
  %155 = add nsw i32 %154, 50
  %156 = sdiv i32 %155, 100
  store i32 %156, ptr %25, align 4
  %157 = load i32, ptr %25, align 4
  %158 = icmp slt i32 %157, 1
  br i1 %158, label %159, label %160

159:                                              ; preds = %140
  br label %168

160:                                              ; preds = %140
  %161 = load i32, ptr %25, align 4
  %162 = icmp sgt i32 %161, 255
  br i1 %162, label %163, label %164

163:                                              ; preds = %160
  br label %166

164:                                              ; preds = %160
  %165 = load i32, ptr %25, align 4
  br label %166

166:                                              ; preds = %164, %163
  %167 = phi i32 [ 255, %163 ], [ %165, %164 ]
  br label %168

168:                                              ; preds = %166, %159
  %169 = phi i32 [ 1, %159 ], [ %167, %166 ]
  %170 = trunc i32 %169 to i8
  %171 = load i32, ptr %18, align 4
  %172 = sext i32 %171 to i64
  %173 = getelementptr inbounds [64 x i8], ptr @stbiw__jpg_ZigZag, i64 0, i64 %172
  %174 = load i8, ptr %173, align 1
  %175 = zext i8 %174 to i64
  %176 = getelementptr inbounds [64 x i8], ptr %24, i64 0, i64 %175
  store i8 %170, ptr %176, align 1
  br label %177

177:                                              ; preds = %168
  %178 = load i32, ptr %18, align 4
  %179 = add nsw i32 %178, 1
  store i32 %179, ptr %18, align 4
  br label %117, !llvm.loop !37

180:                                              ; preds = %117
  store i32 0, ptr %16, align 4
  store i32 0, ptr %19, align 4
  br label %181

181:                                              ; preds = %241, %180
  %182 = load i32, ptr %16, align 4
  %183 = icmp slt i32 %182, 8
  br i1 %183, label %184, label %244

184:                                              ; preds = %181
  store i32 0, ptr %17, align 4
  br label %185

185:                                              ; preds = %235, %184
  %186 = load i32, ptr %17, align 4
  %187 = icmp slt i32 %186, 8
  br i1 %187, label %188, label %240

188:                                              ; preds = %185
  %189 = load i32, ptr %19, align 4
  %190 = sext i32 %189 to i64
  %191 = getelementptr inbounds [64 x i8], ptr @stbiw__jpg_ZigZag, i64 0, i64 %190
  %192 = load i8, ptr %191, align 1
  %193 = zext i8 %192 to i64
  %194 = getelementptr inbounds [64 x i8], ptr %23, i64 0, i64 %193
  %195 = load i8, ptr %194, align 1
  %196 = zext i8 %195 to i32
  %197 = sitofp i32 %196 to float
  %198 = load i32, ptr %16, align 4
  %199 = sext i32 %198 to i64
  %200 = getelementptr inbounds [8 x float], ptr @stbi_write_jpg_core.aasf, i64 0, i64 %199
  %201 = load float, ptr %200, align 4
  %202 = fmul float %197, %201
  %203 = load i32, ptr %17, align 4
  %204 = sext i32 %203 to i64
  %205 = getelementptr inbounds [8 x float], ptr @stbi_write_jpg_core.aasf, i64 0, i64 %204
  %206 = load float, ptr %205, align 4
  %207 = fmul float %202, %206
  %208 = fdiv float 1.000000e+00, %207
  %209 = load i32, ptr %19, align 4
  %210 = sext i32 %209 to i64
  %211 = getelementptr inbounds [64 x float], ptr %21, i64 0, i64 %210
  store float %208, ptr %211, align 4
  %212 = load i32, ptr %19, align 4
  %213 = sext i32 %212 to i64
  %214 = getelementptr inbounds [64 x i8], ptr @stbiw__jpg_ZigZag, i64 0, i64 %213
  %215 = load i8, ptr %214, align 1
  %216 = zext i8 %215 to i64
  %217 = getelementptr inbounds [64 x i8], ptr %24, i64 0, i64 %216
  %218 = load i8, ptr %217, align 1
  %219 = zext i8 %218 to i32
  %220 = sitofp i32 %219 to float
  %221 = load i32, ptr %16, align 4
  %222 = sext i32 %221 to i64
  %223 = getelementptr inbounds [8 x float], ptr @stbi_write_jpg_core.aasf, i64 0, i64 %222
  %224 = load float, ptr %223, align 4
  %225 = fmul float %220, %224
  %226 = load i32, ptr %17, align 4
  %227 = sext i32 %226 to i64
  %228 = getelementptr inbounds [8 x float], ptr @stbi_write_jpg_core.aasf, i64 0, i64 %227
  %229 = load float, ptr %228, align 4
  %230 = fmul float %225, %229
  %231 = fdiv float 1.000000e+00, %230
  %232 = load i32, ptr %19, align 4
  %233 = sext i32 %232 to i64
  %234 = getelementptr inbounds [64 x float], ptr %22, i64 0, i64 %233
  store float %231, ptr %234, align 4
  br label %235

235:                                              ; preds = %188
  %236 = load i32, ptr %17, align 4
  %237 = add nsw i32 %236, 1
  store i32 %237, ptr %17, align 4
  %238 = load i32, ptr %19, align 4
  %239 = add nsw i32 %238, 1
  store i32 %239, ptr %19, align 4
  br label %185, !llvm.loop !38

240:                                              ; preds = %185
  br label %241

241:                                              ; preds = %240
  %242 = load i32, ptr %16, align 4
  %243 = add nsw i32 %242, 1
  store i32 %243, ptr %16, align 4
  br label %181, !llvm.loop !39

244:                                              ; preds = %181
  store i8 -1, ptr %27, align 1
  %245 = getelementptr inbounds i8, ptr %27, i64 1
  store i8 -64, ptr %245, align 1
  %246 = getelementptr inbounds i8, ptr %27, i64 2
  store i8 0, ptr %246, align 1
  %247 = getelementptr inbounds i8, ptr %27, i64 3
  store i8 17, ptr %247, align 1
  %248 = getelementptr inbounds i8, ptr %27, i64 4
  store i8 8, ptr %248, align 1
  %249 = getelementptr inbounds i8, ptr %27, i64 5
  %250 = load i32, ptr %11, align 4
  %251 = ashr i32 %250, 8
  %252 = trunc i32 %251 to i8
  store i8 %252, ptr %249, align 1
  %253 = getelementptr inbounds i8, ptr %27, i64 6
  %254 = load i32, ptr %11, align 4
  %255 = and i32 %254, 255
  %256 = trunc i32 %255 to i8
  store i8 %256, ptr %253, align 1
  %257 = getelementptr inbounds i8, ptr %27, i64 7
  %258 = load i32, ptr %10, align 4
  %259 = ashr i32 %258, 8
  %260 = trunc i32 %259 to i8
  store i8 %260, ptr %257, align 1
  %261 = getelementptr inbounds i8, ptr %27, i64 8
  %262 = load i32, ptr %10, align 4
  %263 = and i32 %262, 255
  %264 = trunc i32 %263 to i8
  store i8 %264, ptr %261, align 1
  %265 = getelementptr inbounds i8, ptr %27, i64 9
  store i8 3, ptr %265, align 1
  %266 = getelementptr inbounds i8, ptr %27, i64 10
  store i8 1, ptr %266, align 1
  %267 = getelementptr inbounds i8, ptr %27, i64 11
  %268 = load i32, ptr %20, align 4
  %269 = icmp ne i32 %268, 0
  %270 = zext i1 %269 to i64
  %271 = select i1 %269, i32 34, i32 17
  %272 = trunc i32 %271 to i8
  store i8 %272, ptr %267, align 1
  %273 = getelementptr inbounds i8, ptr %27, i64 12
  store i8 0, ptr %273, align 1
  %274 = getelementptr inbounds i8, ptr %27, i64 13
  store i8 2, ptr %274, align 1
  %275 = getelementptr inbounds i8, ptr %27, i64 14
  store i8 17, ptr %275, align 1
  %276 = getelementptr inbounds i8, ptr %27, i64 15
  store i8 1, ptr %276, align 1
  %277 = getelementptr inbounds i8, ptr %27, i64 16
  store i8 3, ptr %277, align 1
  %278 = getelementptr inbounds i8, ptr %27, i64 17
  store i8 17, ptr %278, align 1
  %279 = getelementptr inbounds i8, ptr %27, i64 18
  store i8 1, ptr %279, align 1
  %280 = getelementptr inbounds i8, ptr %27, i64 19
  store i8 -1, ptr %280, align 1
  %281 = getelementptr inbounds i8, ptr %27, i64 20
  store i8 -60, ptr %281, align 1
  %282 = getelementptr inbounds i8, ptr %27, i64 21
  store i8 1, ptr %282, align 1
  %283 = getelementptr inbounds i8, ptr %27, i64 22
  store i8 -94, ptr %283, align 1
  %284 = getelementptr inbounds i8, ptr %27, i64 23
  store i8 0, ptr %284, align 1
  %285 = load ptr, ptr %9, align 8
  %286 = getelementptr inbounds %struct.stbi__write_context, ptr %285, i32 0, i32 0
  %287 = load ptr, ptr %286, align 8
  %288 = load ptr, ptr %9, align 8
  %289 = getelementptr inbounds %struct.stbi__write_context, ptr %288, i32 0, i32 1
  %290 = load ptr, ptr %289, align 8
  call void %287(ptr noundef %290, ptr noundef @stbi_write_jpg_core.head0, i32 noundef 25) #6
  %291 = load ptr, ptr %9, align 8
  %292 = getelementptr inbounds %struct.stbi__write_context, ptr %291, i32 0, i32 0
  %293 = load ptr, ptr %292, align 8
  %294 = load ptr, ptr %9, align 8
  %295 = getelementptr inbounds %struct.stbi__write_context, ptr %294, i32 0, i32 1
  %296 = load ptr, ptr %295, align 8
  %297 = getelementptr inbounds [64 x i8], ptr %23, i64 0, i64 0
  call void %293(ptr noundef %296, ptr noundef %297, i32 noundef 64) #6
  %298 = load ptr, ptr %9, align 8
  call void @stbiw__putc(ptr noundef %298, i8 noundef zeroext 1) #6
  %299 = load ptr, ptr %9, align 8
  %300 = getelementptr inbounds %struct.stbi__write_context, ptr %299, i32 0, i32 0
  %301 = load ptr, ptr %300, align 8
  %302 = load ptr, ptr %9, align 8
  %303 = getelementptr inbounds %struct.stbi__write_context, ptr %302, i32 0, i32 1
  %304 = load ptr, ptr %303, align 8
  %305 = getelementptr inbounds [64 x i8], ptr %24, i64 0, i64 0
  call void %301(ptr noundef %304, ptr noundef %305, i32 noundef 64) #6
  %306 = load ptr, ptr %9, align 8
  %307 = getelementptr inbounds %struct.stbi__write_context, ptr %306, i32 0, i32 0
  %308 = load ptr, ptr %307, align 8
  %309 = load ptr, ptr %9, align 8
  %310 = getelementptr inbounds %struct.stbi__write_context, ptr %309, i32 0, i32 1
  %311 = load ptr, ptr %310, align 8
  %312 = getelementptr inbounds [24 x i8], ptr %27, i64 0, i64 0
  call void %308(ptr noundef %311, ptr noundef %312, i32 noundef 24) #6
  %313 = load ptr, ptr %9, align 8
  %314 = getelementptr inbounds %struct.stbi__write_context, ptr %313, i32 0, i32 0
  %315 = load ptr, ptr %314, align 8
  %316 = load ptr, ptr %9, align 8
  %317 = getelementptr inbounds %struct.stbi__write_context, ptr %316, i32 0, i32 1
  %318 = load ptr, ptr %317, align 8
  call void %315(ptr noundef %318, ptr noundef getelementptr inbounds (i8, ptr @stbi_write_jpg_core.std_dc_luminance_nrcodes, i64 1), i32 noundef 16) #6
  %319 = load ptr, ptr %9, align 8
  %320 = getelementptr inbounds %struct.stbi__write_context, ptr %319, i32 0, i32 0
  %321 = load ptr, ptr %320, align 8
  %322 = load ptr, ptr %9, align 8
  %323 = getelementptr inbounds %struct.stbi__write_context, ptr %322, i32 0, i32 1
  %324 = load ptr, ptr %323, align 8
  call void %321(ptr noundef %324, ptr noundef @stbi_write_jpg_core.std_dc_luminance_values, i32 noundef 12) #6
  %325 = load ptr, ptr %9, align 8
  call void @stbiw__putc(ptr noundef %325, i8 noundef zeroext 16) #6
  %326 = load ptr, ptr %9, align 8
  %327 = getelementptr inbounds %struct.stbi__write_context, ptr %326, i32 0, i32 0
  %328 = load ptr, ptr %327, align 8
  %329 = load ptr, ptr %9, align 8
  %330 = getelementptr inbounds %struct.stbi__write_context, ptr %329, i32 0, i32 1
  %331 = load ptr, ptr %330, align 8
  call void %328(ptr noundef %331, ptr noundef getelementptr inbounds (i8, ptr @stbi_write_jpg_core.std_ac_luminance_nrcodes, i64 1), i32 noundef 16) #6
  %332 = load ptr, ptr %9, align 8
  %333 = getelementptr inbounds %struct.stbi__write_context, ptr %332, i32 0, i32 0
  %334 = load ptr, ptr %333, align 8
  %335 = load ptr, ptr %9, align 8
  %336 = getelementptr inbounds %struct.stbi__write_context, ptr %335, i32 0, i32 1
  %337 = load ptr, ptr %336, align 8
  call void %334(ptr noundef %337, ptr noundef @stbi_write_jpg_core.std_ac_luminance_values, i32 noundef 162) #6
  %338 = load ptr, ptr %9, align 8
  call void @stbiw__putc(ptr noundef %338, i8 noundef zeroext 1) #6
  %339 = load ptr, ptr %9, align 8
  %340 = getelementptr inbounds %struct.stbi__write_context, ptr %339, i32 0, i32 0
  %341 = load ptr, ptr %340, align 8
  %342 = load ptr, ptr %9, align 8
  %343 = getelementptr inbounds %struct.stbi__write_context, ptr %342, i32 0, i32 1
  %344 = load ptr, ptr %343, align 8
  call void %341(ptr noundef %344, ptr noundef getelementptr inbounds (i8, ptr @stbi_write_jpg_core.std_dc_chrominance_nrcodes, i64 1), i32 noundef 16) #6
  %345 = load ptr, ptr %9, align 8
  %346 = getelementptr inbounds %struct.stbi__write_context, ptr %345, i32 0, i32 0
  %347 = load ptr, ptr %346, align 8
  %348 = load ptr, ptr %9, align 8
  %349 = getelementptr inbounds %struct.stbi__write_context, ptr %348, i32 0, i32 1
  %350 = load ptr, ptr %349, align 8
  call void %347(ptr noundef %350, ptr noundef @stbi_write_jpg_core.std_dc_chrominance_values, i32 noundef 12) #6
  %351 = load ptr, ptr %9, align 8
  call void @stbiw__putc(ptr noundef %351, i8 noundef zeroext 17) #6
  %352 = load ptr, ptr %9, align 8
  %353 = getelementptr inbounds %struct.stbi__write_context, ptr %352, i32 0, i32 0
  %354 = load ptr, ptr %353, align 8
  %355 = load ptr, ptr %9, align 8
  %356 = getelementptr inbounds %struct.stbi__write_context, ptr %355, i32 0, i32 1
  %357 = load ptr, ptr %356, align 8
  call void %354(ptr noundef %357, ptr noundef getelementptr inbounds (i8, ptr @stbi_write_jpg_core.std_ac_chrominance_nrcodes, i64 1), i32 noundef 16) #6
  %358 = load ptr, ptr %9, align 8
  %359 = getelementptr inbounds %struct.stbi__write_context, ptr %358, i32 0, i32 0
  %360 = load ptr, ptr %359, align 8
  %361 = load ptr, ptr %9, align 8
  %362 = getelementptr inbounds %struct.stbi__write_context, ptr %361, i32 0, i32 1
  %363 = load ptr, ptr %362, align 8
  call void %360(ptr noundef %363, ptr noundef @stbi_write_jpg_core.std_ac_chrominance_values, i32 noundef 162) #6
  %364 = load ptr, ptr %9, align 8
  %365 = getelementptr inbounds %struct.stbi__write_context, ptr %364, i32 0, i32 0
  %366 = load ptr, ptr %365, align 8
  %367 = load ptr, ptr %9, align 8
  %368 = getelementptr inbounds %struct.stbi__write_context, ptr %367, i32 0, i32 1
  %369 = load ptr, ptr %368, align 8
  call void %366(ptr noundef %369, ptr noundef @stbi_write_jpg_core.head2, i32 noundef 14) #6
  store i32 0, ptr %28, align 4
  store i32 0, ptr %29, align 4
  store i32 0, ptr %30, align 4
  store i32 0, ptr %31, align 4
  store i32 0, ptr %32, align 4
  %370 = load i32, ptr %12, align 4
  %371 = icmp sgt i32 %370, 2
  %372 = zext i1 %371 to i64
  %373 = select i1 %371, i32 1, i32 0
  store i32 %373, ptr %33, align 4
  %374 = load i32, ptr %12, align 4
  %375 = icmp sgt i32 %374, 2
  %376 = zext i1 %375 to i64
  %377 = select i1 %375, i32 2, i32 0
  store i32 %377, ptr %34, align 4
  %378 = load ptr, ptr %13, align 8
  store ptr %378, ptr %35, align 8
  %379 = load ptr, ptr %35, align 8
  %380 = load i32, ptr %33, align 4
  %381 = sext i32 %380 to i64
  %382 = getelementptr inbounds i8, ptr %379, i64 %381
  store ptr %382, ptr %36, align 8
  %383 = load ptr, ptr %35, align 8
  %384 = load i32, ptr %34, align 4
  %385 = sext i32 %384 to i64
  %386 = getelementptr inbounds i8, ptr %383, i64 %385
  store ptr %386, ptr %37, align 8
  %387 = load i32, ptr %20, align 4
  %388 = icmp ne i32 %387, 0
  br i1 %388, label %389, label %627

389:                                              ; preds = %244
  store i32 0, ptr %39, align 4
  br label %390

390:                                              ; preds = %623, %389
  %391 = load i32, ptr %39, align 4
  %392 = load i32, ptr %11, align 4
  %393 = icmp slt i32 %391, %392
  br i1 %393, label %394, label %626

394:                                              ; preds = %390
  store i32 0, ptr %38, align 4
  br label %395

395:                                              ; preds = %619, %394
  %396 = load i32, ptr %38, align 4
  %397 = load i32, ptr %10, align 4
  %398 = icmp slt i32 %396, %397
  br i1 %398, label %399, label %622

399:                                              ; preds = %395
  %400 = load i32, ptr %39, align 4
  store i32 %400, ptr %16, align 4
  store i32 0, ptr %40, align 4
  br label %401

401:                                              ; preds = %504, %399
  %402 = load i32, ptr %16, align 4
  %403 = load i32, ptr %39, align 4
  %404 = add nsw i32 %403, 16
  %405 = icmp slt i32 %402, %404
  br i1 %405, label %406, label %507

406:                                              ; preds = %401
  %407 = load i32, ptr %16, align 4
  %408 = load i32, ptr %11, align 4
  %409 = icmp slt i32 %407, %408
  br i1 %409, label %410, label %412

410:                                              ; preds = %406
  %411 = load i32, ptr %16, align 4
  br label %415

412:                                              ; preds = %406
  %413 = load i32, ptr %11, align 4
  %414 = sub nsw i32 %413, 1
  br label %415

415:                                              ; preds = %412, %410
  %416 = phi i32 [ %411, %410 ], [ %414, %412 ]
  store i32 %416, ptr %44, align 4
  %417 = load i32, ptr @stbi__flip_vertically_on_write, align 4
  %418 = icmp ne i32 %417, 0
  br i1 %418, label %419, label %424

419:                                              ; preds = %415
  %420 = load i32, ptr %11, align 4
  %421 = sub nsw i32 %420, 1
  %422 = load i32, ptr %44, align 4
  %423 = sub nsw i32 %421, %422
  br label %426

424:                                              ; preds = %415
  %425 = load i32, ptr %44, align 4
  br label %426

426:                                              ; preds = %424, %419
  %427 = phi i32 [ %423, %419 ], [ %425, %424 ]
  %428 = sext i32 %427 to i64
  %429 = load i64, ptr %15, align 8
  %430 = mul nsw i64 %428, %429
  store i64 %430, ptr %45, align 8
  %431 = load i32, ptr %38, align 4
  store i32 %431, ptr %17, align 4
  br label %432

432:                                              ; preds = %498, %426
  %433 = load i32, ptr %17, align 4
  %434 = load i32, ptr %38, align 4
  %435 = add nsw i32 %434, 16
  %436 = icmp slt i32 %433, %435
  br i1 %436, label %437, label %503

437:                                              ; preds = %432
  %438 = load i64, ptr %45, align 8
  %439 = load i32, ptr %17, align 4
  %440 = load i32, ptr %10, align 4
  %441 = icmp slt i32 %439, %440
  br i1 %441, label %442, label %444

442:                                              ; preds = %437
  %443 = load i32, ptr %17, align 4
  br label %447

444:                                              ; preds = %437
  %445 = load i32, ptr %10, align 4
  %446 = sub nsw i32 %445, 1
  br label %447

447:                                              ; preds = %444, %442
  %448 = phi i32 [ %443, %442 ], [ %446, %444 ]
  %449 = load i32, ptr %12, align 4
  %450 = mul nsw i32 %448, %449
  %451 = sext i32 %450 to i64
  %452 = add nsw i64 %438, %451
  store i64 %452, ptr %46, align 8
  %453 = load ptr, ptr %35, align 8
  %454 = load i64, ptr %46, align 8
  %455 = getelementptr inbounds i8, ptr %453, i64 %454
  %456 = load i8, ptr %455, align 1
  %457 = uitofp i8 %456 to float
  store float %457, ptr %47, align 4
  %458 = load ptr, ptr %36, align 8
  %459 = load i64, ptr %46, align 8
  %460 = getelementptr inbounds i8, ptr %458, i64 %459
  %461 = load i8, ptr %460, align 1
  %462 = uitofp i8 %461 to float
  store float %462, ptr %48, align 4
  %463 = load ptr, ptr %37, align 8
  %464 = load i64, ptr %46, align 8
  %465 = getelementptr inbounds i8, ptr %463, i64 %464
  %466 = load i8, ptr %465, align 1
  %467 = uitofp i8 %466 to float
  store float %467, ptr %49, align 4
  %468 = load float, ptr %47, align 4
  %469 = load float, ptr %48, align 4
  %470 = fmul float 0x3FE2C8B440000000, %469
  %471 = call float @llvm.fmuladd.f32(float 0x3FD322D0E0000000, float %468, float %470)
  %472 = load float, ptr %49, align 4
  %473 = call float @llvm.fmuladd.f32(float 0x3FBD2F1AA0000000, float %472, float %471)
  %474 = fsub float %473, 1.280000e+02
  %475 = load i32, ptr %40, align 4
  %476 = sext i32 %475 to i64
  %477 = getelementptr inbounds [256 x float], ptr %41, i64 0, i64 %476
  store float %474, ptr %477, align 4
  %478 = load float, ptr %47, align 4
  %479 = load float, ptr %48, align 4
  %480 = fmul float 0x3FD5335D20000000, %479
  %481 = fneg float %480
  %482 = call float @llvm.fmuladd.f32(float 0xBFC59945C0000000, float %478, float %481)
  %483 = load float, ptr %49, align 4
  %484 = call float @llvm.fmuladd.f32(float 5.000000e-01, float %483, float %482)
  %485 = load i32, ptr %40, align 4
  %486 = sext i32 %485 to i64
  %487 = getelementptr inbounds [256 x float], ptr %42, i64 0, i64 %486
  store float %484, ptr %487, align 4
  %488 = load float, ptr %47, align 4
  %489 = load float, ptr %48, align 4
  %490 = fmul float 0x3FDACBD120000000, %489
  %491 = fneg float %490
  %492 = call float @llvm.fmuladd.f32(float 5.000000e-01, float %488, float %491)
  %493 = load float, ptr %49, align 4
  %494 = call float @llvm.fmuladd.f32(float 0xBFB4D0BB60000000, float %493, float %492)
  %495 = load i32, ptr %40, align 4
  %496 = sext i32 %495 to i64
  %497 = getelementptr inbounds [256 x float], ptr %43, i64 0, i64 %496
  store float %494, ptr %497, align 4
  br label %498

498:                                              ; preds = %447
  %499 = load i32, ptr %17, align 4
  %500 = add nsw i32 %499, 1
  store i32 %500, ptr %17, align 4
  %501 = load i32, ptr %40, align 4
  %502 = add nsw i32 %501, 1
  store i32 %502, ptr %40, align 4
  br label %432, !llvm.loop !40

503:                                              ; preds = %432
  br label %504

504:                                              ; preds = %503
  %505 = load i32, ptr %16, align 4
  %506 = add nsw i32 %505, 1
  store i32 %506, ptr %16, align 4
  br label %401, !llvm.loop !41

507:                                              ; preds = %401
  %508 = load ptr, ptr %9, align 8
  %509 = getelementptr inbounds [256 x float], ptr %41, i64 0, i64 0
  %510 = getelementptr inbounds float, ptr %509, i64 0
  %511 = getelementptr inbounds [64 x float], ptr %21, i64 0, i64 0
  %512 = load i32, ptr %28, align 4
  %513 = call i32 @stbiw__jpg_processDU(ptr noundef %508, ptr noundef %31, ptr noundef %32, ptr noundef %510, i32 noundef 16, ptr noundef %511, i32 noundef %512, ptr noundef @stbi_write_jpg_core.YDC_HT, ptr noundef @stbi_write_jpg_core.YAC_HT) #6
  store i32 %513, ptr %28, align 4
  %514 = load ptr, ptr %9, align 8
  %515 = getelementptr inbounds [256 x float], ptr %41, i64 0, i64 0
  %516 = getelementptr inbounds float, ptr %515, i64 8
  %517 = getelementptr inbounds [64 x float], ptr %21, i64 0, i64 0
  %518 = load i32, ptr %28, align 4
  %519 = call i32 @stbiw__jpg_processDU(ptr noundef %514, ptr noundef %31, ptr noundef %32, ptr noundef %516, i32 noundef 16, ptr noundef %517, i32 noundef %518, ptr noundef @stbi_write_jpg_core.YDC_HT, ptr noundef @stbi_write_jpg_core.YAC_HT) #6
  store i32 %519, ptr %28, align 4
  %520 = load ptr, ptr %9, align 8
  %521 = getelementptr inbounds [256 x float], ptr %41, i64 0, i64 0
  %522 = getelementptr inbounds float, ptr %521, i64 128
  %523 = getelementptr inbounds [64 x float], ptr %21, i64 0, i64 0
  %524 = load i32, ptr %28, align 4
  %525 = call i32 @stbiw__jpg_processDU(ptr noundef %520, ptr noundef %31, ptr noundef %32, ptr noundef %522, i32 noundef 16, ptr noundef %523, i32 noundef %524, ptr noundef @stbi_write_jpg_core.YDC_HT, ptr noundef @stbi_write_jpg_core.YAC_HT) #6
  store i32 %525, ptr %28, align 4
  %526 = load ptr, ptr %9, align 8
  %527 = getelementptr inbounds [256 x float], ptr %41, i64 0, i64 0
  %528 = getelementptr inbounds float, ptr %527, i64 136
  %529 = getelementptr inbounds [64 x float], ptr %21, i64 0, i64 0
  %530 = load i32, ptr %28, align 4
  %531 = call i32 @stbiw__jpg_processDU(ptr noundef %526, ptr noundef %31, ptr noundef %32, ptr noundef %528, i32 noundef 16, ptr noundef %529, i32 noundef %530, ptr noundef @stbi_write_jpg_core.YDC_HT, ptr noundef @stbi_write_jpg_core.YAC_HT) #6
  store i32 %531, ptr %28, align 4
  store i32 0, ptr %52, align 4
  store i32 0, ptr %40, align 4
  br label %532

532:                                              ; preds = %605, %507
  %533 = load i32, ptr %52, align 4
  %534 = icmp slt i32 %533, 8
  br i1 %534, label %535, label %608

535:                                              ; preds = %532
  store i32 0, ptr %53, align 4
  br label %536

536:                                              ; preds = %599, %535
  %537 = load i32, ptr %53, align 4
  %538 = icmp slt i32 %537, 8
  br i1 %538, label %539, label %604

539:                                              ; preds = %536
  %540 = load i32, ptr %52, align 4
  %541 = mul nsw i32 %540, 32
  %542 = load i32, ptr %53, align 4
  %543 = mul nsw i32 %542, 2
  %544 = add nsw i32 %541, %543
  store i32 %544, ptr %54, align 4
  %545 = load i32, ptr %54, align 4
  %546 = add nsw i32 %545, 0
  %547 = sext i32 %546 to i64
  %548 = getelementptr inbounds [256 x float], ptr %42, i64 0, i64 %547
  %549 = load float, ptr %548, align 4
  %550 = load i32, ptr %54, align 4
  %551 = add nsw i32 %550, 1
  %552 = sext i32 %551 to i64
  %553 = getelementptr inbounds [256 x float], ptr %42, i64 0, i64 %552
  %554 = load float, ptr %553, align 4
  %555 = fadd float %549, %554
  %556 = load i32, ptr %54, align 4
  %557 = add nsw i32 %556, 16
  %558 = sext i32 %557 to i64
  %559 = getelementptr inbounds [256 x float], ptr %42, i64 0, i64 %558
  %560 = load float, ptr %559, align 4
  %561 = fadd float %555, %560
  %562 = load i32, ptr %54, align 4
  %563 = add nsw i32 %562, 17
  %564 = sext i32 %563 to i64
  %565 = getelementptr inbounds [256 x float], ptr %42, i64 0, i64 %564
  %566 = load float, ptr %565, align 4
  %567 = fadd float %561, %566
  %568 = fmul float %567, 2.500000e-01
  %569 = load i32, ptr %40, align 4
  %570 = sext i32 %569 to i64
  %571 = getelementptr inbounds [64 x float], ptr %50, i64 0, i64 %570
  store float %568, ptr %571, align 4
  %572 = load i32, ptr %54, align 4
  %573 = add nsw i32 %572, 0
  %574 = sext i32 %573 to i64
  %575 = getelementptr inbounds [256 x float], ptr %43, i64 0, i64 %574
  %576 = load float, ptr %575, align 4
  %577 = load i32, ptr %54, align 4
  %578 = add nsw i32 %577, 1
  %579 = sext i32 %578 to i64
  %580 = getelementptr inbounds [256 x float], ptr %43, i64 0, i64 %579
  %581 = load float, ptr %580, align 4
  %582 = fadd float %576, %581
  %583 = load i32, ptr %54, align 4
  %584 = add nsw i32 %583, 16
  %585 = sext i32 %584 to i64
  %586 = getelementptr inbounds [256 x float], ptr %43, i64 0, i64 %585
  %587 = load float, ptr %586, align 4
  %588 = fadd float %582, %587
  %589 = load i32, ptr %54, align 4
  %590 = add nsw i32 %589, 17
  %591 = sext i32 %590 to i64
  %592 = getelementptr inbounds [256 x float], ptr %43, i64 0, i64 %591
  %593 = load float, ptr %592, align 4
  %594 = fadd float %588, %593
  %595 = fmul float %594, 2.500000e-01
  %596 = load i32, ptr %40, align 4
  %597 = sext i32 %596 to i64
  %598 = getelementptr inbounds [64 x float], ptr %51, i64 0, i64 %597
  store float %595, ptr %598, align 4
  br label %599

599:                                              ; preds = %539
  %600 = load i32, ptr %53, align 4
  %601 = add nsw i32 %600, 1
  store i32 %601, ptr %53, align 4
  %602 = load i32, ptr %40, align 4
  %603 = add nsw i32 %602, 1
  store i32 %603, ptr %40, align 4
  br label %536, !llvm.loop !42

604:                                              ; preds = %536
  br label %605

605:                                              ; preds = %604
  %606 = load i32, ptr %52, align 4
  %607 = add nsw i32 %606, 1
  store i32 %607, ptr %52, align 4
  br label %532, !llvm.loop !43

608:                                              ; preds = %532
  %609 = load ptr, ptr %9, align 8
  %610 = getelementptr inbounds [64 x float], ptr %50, i64 0, i64 0
  %611 = getelementptr inbounds [64 x float], ptr %22, i64 0, i64 0
  %612 = load i32, ptr %29, align 4
  %613 = call i32 @stbiw__jpg_processDU(ptr noundef %609, ptr noundef %31, ptr noundef %32, ptr noundef %610, i32 noundef 8, ptr noundef %611, i32 noundef %612, ptr noundef @stbi_write_jpg_core.UVDC_HT, ptr noundef @stbi_write_jpg_core.UVAC_HT) #6
  store i32 %613, ptr %29, align 4
  %614 = load ptr, ptr %9, align 8
  %615 = getelementptr inbounds [64 x float], ptr %51, i64 0, i64 0
  %616 = getelementptr inbounds [64 x float], ptr %22, i64 0, i64 0
  %617 = load i32, ptr %30, align 4
  %618 = call i32 @stbiw__jpg_processDU(ptr noundef %614, ptr noundef %31, ptr noundef %32, ptr noundef %615, i32 noundef 8, ptr noundef %616, i32 noundef %617, ptr noundef @stbi_write_jpg_core.UVDC_HT, ptr noundef @stbi_write_jpg_core.UVAC_HT) #6
  store i32 %618, ptr %30, align 4
  br label %619

619:                                              ; preds = %608
  %620 = load i32, ptr %38, align 4
  %621 = add nsw i32 %620, 16
  store i32 %621, ptr %38, align 4
  br label %395, !llvm.loop !44

622:                                              ; preds = %395
  br label %623

623:                                              ; preds = %622
  %624 = load i32, ptr %39, align 4
  %625 = add nsw i32 %624, 16
  store i32 %625, ptr %39, align 4
  br label %390, !llvm.loop !45

626:                                              ; preds = %390
  br label %769

627:                                              ; preds = %244
  store i32 0, ptr %39, align 4
  br label %628

628:                                              ; preds = %765, %627
  %629 = load i32, ptr %39, align 4
  %630 = load i32, ptr %11, align 4
  %631 = icmp slt i32 %629, %630
  br i1 %631, label %632, label %768

632:                                              ; preds = %628
  store i32 0, ptr %38, align 4
  br label %633

633:                                              ; preds = %761, %632
  %634 = load i32, ptr %38, align 4
  %635 = load i32, ptr %10, align 4
  %636 = icmp slt i32 %634, %635
  br i1 %636, label %637, label %764

637:                                              ; preds = %633
  %638 = load i32, ptr %39, align 4
  store i32 %638, ptr %16, align 4
  store i32 0, ptr %40, align 4
  br label %639

639:                                              ; preds = %742, %637
  %640 = load i32, ptr %16, align 4
  %641 = load i32, ptr %39, align 4
  %642 = add nsw i32 %641, 8
  %643 = icmp slt i32 %640, %642
  br i1 %643, label %644, label %745

644:                                              ; preds = %639
  %645 = load i32, ptr %16, align 4
  %646 = load i32, ptr %11, align 4
  %647 = icmp slt i32 %645, %646
  br i1 %647, label %648, label %650

648:                                              ; preds = %644
  %649 = load i32, ptr %16, align 4
  br label %653

650:                                              ; preds = %644
  %651 = load i32, ptr %11, align 4
  %652 = sub nsw i32 %651, 1
  br label %653

653:                                              ; preds = %650, %648
  %654 = phi i32 [ %649, %648 ], [ %652, %650 ]
  store i32 %654, ptr %58, align 4
  %655 = load i32, ptr @stbi__flip_vertically_on_write, align 4
  %656 = icmp ne i32 %655, 0
  br i1 %656, label %657, label %662

657:                                              ; preds = %653
  %658 = load i32, ptr %11, align 4
  %659 = sub nsw i32 %658, 1
  %660 = load i32, ptr %58, align 4
  %661 = sub nsw i32 %659, %660
  br label %664

662:                                              ; preds = %653
  %663 = load i32, ptr %58, align 4
  br label %664

664:                                              ; preds = %662, %657
  %665 = phi i32 [ %661, %657 ], [ %663, %662 ]
  %666 = sext i32 %665 to i64
  %667 = load i64, ptr %15, align 8
  %668 = mul nsw i64 %666, %667
  store i64 %668, ptr %59, align 8
  %669 = load i32, ptr %38, align 4
  store i32 %669, ptr %17, align 4
  br label %670

670:                                              ; preds = %736, %664
  %671 = load i32, ptr %17, align 4
  %672 = load i32, ptr %38, align 4
  %673 = add nsw i32 %672, 8
  %674 = icmp slt i32 %671, %673
  br i1 %674, label %675, label %741

675:                                              ; preds = %670
  %676 = load i64, ptr %59, align 8
  %677 = load i32, ptr %17, align 4
  %678 = load i32, ptr %10, align 4
  %679 = icmp slt i32 %677, %678
  br i1 %679, label %680, label %682

680:                                              ; preds = %675
  %681 = load i32, ptr %17, align 4
  br label %685

682:                                              ; preds = %675
  %683 = load i32, ptr %10, align 4
  %684 = sub nsw i32 %683, 1
  br label %685

685:                                              ; preds = %682, %680
  %686 = phi i32 [ %681, %680 ], [ %684, %682 ]
  %687 = load i32, ptr %12, align 4
  %688 = mul nsw i32 %686, %687
  %689 = sext i32 %688 to i64
  %690 = add nsw i64 %676, %689
  store i64 %690, ptr %60, align 8
  %691 = load ptr, ptr %35, align 8
  %692 = load i64, ptr %60, align 8
  %693 = getelementptr inbounds i8, ptr %691, i64 %692
  %694 = load i8, ptr %693, align 1
  %695 = uitofp i8 %694 to float
  store float %695, ptr %61, align 4
  %696 = load ptr, ptr %36, align 8
  %697 = load i64, ptr %60, align 8
  %698 = getelementptr inbounds i8, ptr %696, i64 %697
  %699 = load i8, ptr %698, align 1
  %700 = uitofp i8 %699 to float
  store float %700, ptr %62, align 4
  %701 = load ptr, ptr %37, align 8
  %702 = load i64, ptr %60, align 8
  %703 = getelementptr inbounds i8, ptr %701, i64 %702
  %704 = load i8, ptr %703, align 1
  %705 = uitofp i8 %704 to float
  store float %705, ptr %63, align 4
  %706 = load float, ptr %61, align 4
  %707 = load float, ptr %62, align 4
  %708 = fmul float 0x3FE2C8B440000000, %707
  %709 = call float @llvm.fmuladd.f32(float 0x3FD322D0E0000000, float %706, float %708)
  %710 = load float, ptr %63, align 4
  %711 = call float @llvm.fmuladd.f32(float 0x3FBD2F1AA0000000, float %710, float %709)
  %712 = fsub float %711, 1.280000e+02
  %713 = load i32, ptr %40, align 4
  %714 = sext i32 %713 to i64
  %715 = getelementptr inbounds [64 x float], ptr %55, i64 0, i64 %714
  store float %712, ptr %715, align 4
  %716 = load float, ptr %61, align 4
  %717 = load float, ptr %62, align 4
  %718 = fmul float 0x3FD5335D20000000, %717
  %719 = fneg float %718
  %720 = call float @llvm.fmuladd.f32(float 0xBFC59945C0000000, float %716, float %719)
  %721 = load float, ptr %63, align 4
  %722 = call float @llvm.fmuladd.f32(float 5.000000e-01, float %721, float %720)
  %723 = load i32, ptr %40, align 4
  %724 = sext i32 %723 to i64
  %725 = getelementptr inbounds [64 x float], ptr %56, i64 0, i64 %724
  store float %722, ptr %725, align 4
  %726 = load float, ptr %61, align 4
  %727 = load float, ptr %62, align 4
  %728 = fmul float 0x3FDACBD120000000, %727
  %729 = fneg float %728
  %730 = call float @llvm.fmuladd.f32(float 5.000000e-01, float %726, float %729)
  %731 = load float, ptr %63, align 4
  %732 = call float @llvm.fmuladd.f32(float 0xBFB4D0BB60000000, float %731, float %730)
  %733 = load i32, ptr %40, align 4
  %734 = sext i32 %733 to i64
  %735 = getelementptr inbounds [64 x float], ptr %57, i64 0, i64 %734
  store float %732, ptr %735, align 4
  br label %736

736:                                              ; preds = %685
  %737 = load i32, ptr %17, align 4
  %738 = add nsw i32 %737, 1
  store i32 %738, ptr %17, align 4
  %739 = load i32, ptr %40, align 4
  %740 = add nsw i32 %739, 1
  store i32 %740, ptr %40, align 4
  br label %670, !llvm.loop !46

741:                                              ; preds = %670
  br label %742

742:                                              ; preds = %741
  %743 = load i32, ptr %16, align 4
  %744 = add nsw i32 %743, 1
  store i32 %744, ptr %16, align 4
  br label %639, !llvm.loop !47

745:                                              ; preds = %639
  %746 = load ptr, ptr %9, align 8
  %747 = getelementptr inbounds [64 x float], ptr %55, i64 0, i64 0
  %748 = getelementptr inbounds [64 x float], ptr %21, i64 0, i64 0
  %749 = load i32, ptr %28, align 4
  %750 = call i32 @stbiw__jpg_processDU(ptr noundef %746, ptr noundef %31, ptr noundef %32, ptr noundef %747, i32 noundef 8, ptr noundef %748, i32 noundef %749, ptr noundef @stbi_write_jpg_core.YDC_HT, ptr noundef @stbi_write_jpg_core.YAC_HT) #6
  store i32 %750, ptr %28, align 4
  %751 = load ptr, ptr %9, align 8
  %752 = getelementptr inbounds [64 x float], ptr %56, i64 0, i64 0
  %753 = getelementptr inbounds [64 x float], ptr %22, i64 0, i64 0
  %754 = load i32, ptr %29, align 4
  %755 = call i32 @stbiw__jpg_processDU(ptr noundef %751, ptr noundef %31, ptr noundef %32, ptr noundef %752, i32 noundef 8, ptr noundef %753, i32 noundef %754, ptr noundef @stbi_write_jpg_core.UVDC_HT, ptr noundef @stbi_write_jpg_core.UVAC_HT) #6
  store i32 %755, ptr %29, align 4
  %756 = load ptr, ptr %9, align 8
  %757 = getelementptr inbounds [64 x float], ptr %57, i64 0, i64 0
  %758 = getelementptr inbounds [64 x float], ptr %22, i64 0, i64 0
  %759 = load i32, ptr %30, align 4
  %760 = call i32 @stbiw__jpg_processDU(ptr noundef %756, ptr noundef %31, ptr noundef %32, ptr noundef %757, i32 noundef 8, ptr noundef %758, i32 noundef %759, ptr noundef @stbi_write_jpg_core.UVDC_HT, ptr noundef @stbi_write_jpg_core.UVAC_HT) #6
  store i32 %760, ptr %30, align 4
  br label %761

761:                                              ; preds = %745
  %762 = load i32, ptr %38, align 4
  %763 = add nsw i32 %762, 8
  store i32 %763, ptr %38, align 4
  br label %633, !llvm.loop !48

764:                                              ; preds = %633
  br label %765

765:                                              ; preds = %764
  %766 = load i32, ptr %39, align 4
  %767 = add nsw i32 %766, 8
  store i32 %767, ptr %39, align 4
  br label %628, !llvm.loop !49

768:                                              ; preds = %628
  br label %769

769:                                              ; preds = %768, %626
  %770 = load ptr, ptr %9, align 8
  call void @stbiw__jpg_writeBits(ptr noundef %770, ptr noundef %31, ptr noundef %32, ptr noundef @stbi_write_jpg_core.fillBits) #6
  %771 = load ptr, ptr %9, align 8
  call void @stbiw__putc(ptr noundef %771, i8 noundef zeroext -1) #6
  %772 = load ptr, ptr %9, align 8
  call void @stbiw__putc(ptr noundef %772, i8 noundef zeroext -39) #6
  store i32 1, ptr %8, align 4
  br label %773

773:                                              ; preds = %769, %72
  %774 = load i32, ptr %8, align 4
  ret i32 %774
}

; Function Attrs: noinline nounwind optnone uwtable
define dso_local i32 @stbi_write_jpg_to_func(ptr noundef %0, ptr noundef %1, i32 noundef %2, i32 noundef %3, i32 noundef %4, ptr noundef %5, i32 noundef %6) #0 {
  %8 = alloca ptr, align 8
  %9 = alloca ptr, align 8
  %10 = alloca i32, align 4
  %11 = alloca i32, align 4
  %12 = alloca i32, align 4
  %13 = alloca ptr, align 8
  %14 = alloca i32, align 4
  store ptr %0, ptr %8, align 8
  store ptr %1, ptr %9, align 8
  store i32 %2, ptr %10, align 4
  store i32 %3, ptr %11, align 4
  store i32 %4, ptr %12, align 4
  store ptr %5, ptr %13, align 8
  store i32 %6, ptr %14, align 4
  %15 = load ptr, ptr %8, align 8
  %16 = load ptr, ptr %9, align 8
  %17 = load i32, ptr %10, align 4
  %18 = load i32, ptr %11, align 4
  %19 = load i32, ptr %12, align 4
  %20 = load ptr, ptr %13, align 8
  %21 = load i32, ptr %14, align 4
  %22 = call i32 @stbi_write_jpg_strided_to_func(ptr noundef %15, ptr noundef %16, i32 noundef %17, i32 noundef %18, i32 noundef %19, ptr noundef %20, i64 noundef 0, i32 noundef %21) #6
  ret i32 %22
}

; Function Attrs: noinline nounwind optnone uwtable
define dso_local i32 @stbi_write_jpg_strided(ptr noundef %0, i32 noundef %1, i32 noundef %2, i32 noundef %3, ptr noundef %4, i64 noundef %5, i32 noundef %6) #0 {
  %8 = alloca i32, align 4
  %9 = alloca ptr, align 8
  %10 = alloca i32, align 4
  %11 = alloca i32, align 4
  %12 = alloca i32, align 4
  %13 = alloca ptr, align 8
  %14 = alloca i64, align 8
  %15 = alloca i32, align 4
  %16 = alloca %struct.stbi__write_context, align 8
  %17 = alloca i32, align 4
  store ptr %0, ptr %9, align 8
  store i32 %1, ptr %10, align 4
  store i32 %2, ptr %11, align 4
  store i32 %3, ptr %12, align 4
  store ptr %4, ptr %13, align 8
  store i64 %5, ptr %14, align 8
  store i32 %6, ptr %15, align 4
  %18 = call ptr @memset(ptr noundef %16, i32 noundef 0, i64 noundef 96) #6
  %19 = load ptr, ptr %9, align 8
  %20 = call i32 @stbi__start_write_file(ptr noundef %16, ptr noundef %19) #6
  %21 = icmp ne i32 %20, 0
  br i1 %21, label %22, label %32

22:                                               ; preds = %7
  %23 = load i32, ptr %10, align 4
  %24 = load i32, ptr %11, align 4
  %25 = load i32, ptr %12, align 4
  %26 = load ptr, ptr %13, align 8
  %27 = load i32, ptr %15, align 4
  %28 = load i64, ptr %14, align 8
  %29 = call i32 @stbi_write_jpg_core(ptr noundef %16, i32 noundef %23, i32 noundef %24, i32 noundef %25, ptr noundef %26, i32 noundef %27, i64 noundef %28) #6
  store i32 %29, ptr %17, align 4
  %30 = load i32, ptr %17, align 4
  %31 = call i32 @stbi__end_write_file(ptr noundef %16, i32 noundef %30) #6
  store i32 %31, ptr %8, align 4
  br label %33

32:                                               ; preds = %7
  store i32 0, ptr %8, align 4
  br label %33

33:                                               ; preds = %32, %22
  %34 = load i32, ptr %8, align 4
  ret i32 %34
}

; Function Attrs: noinline nounwind optnone uwtable
define dso_local i32 @stbi_write_jpg(ptr noundef %0, i32 noundef %1, i32 noundef %2, i32 noundef %3, ptr noundef %4, i32 noundef %5) #0 {
  %7 = alloca ptr, align 8
  %8 = alloca i32, align 4
  %9 = alloca i32, align 4
  %10 = alloca i32, align 4
  %11 = alloca ptr, align 8
  %12 = alloca i32, align 4
  store ptr %0, ptr %7, align 8
  store i32 %1, ptr %8, align 4
  store i32 %2, ptr %9, align 4
  store i32 %3, ptr %10, align 4
  store ptr %4, ptr %11, align 8
  store i32 %5, ptr %12, align 4
  %13 = load ptr, ptr %7, align 8
  %14 = load i32, ptr %8, align 4
  %15 = load i32, ptr %9, align 4
  %16 = load i32, ptr %10, align 4
  %17 = load ptr, ptr %11, align 8
  %18 = load i32, ptr %12, align 4
  %19 = call i32 @stbi_write_jpg_strided(ptr noundef %13, i32 noundef %14, i32 noundef %15, i32 noundef %16, ptr noundef %17, i64 noundef 0, i32 noundef %18) #6
  ret i32 %19
}

; Function Attrs: noinline nounwind optnone uwtable
define internal i32 @stbiw__outfile(ptr noundef %0, i32 noundef %1, i32 noundef %2, i32 noundef %3, i32 noundef %4, i32 noundef %5, i32 noundef %6, ptr noundef %7, i64 noundef %8, i32 noundef %9, i32 noundef %10, ptr noundef %11, ...) #0 {
  %13 = alloca i32, align 4
  %14 = alloca ptr, align 8
  %15 = alloca i32, align 4
  %16 = alloca i32, align 4
  %17 = alloca i32, align 4
  %18 = alloca i32, align 4
  %19 = alloca i32, align 4
  %20 = alloca i32, align 4
  %21 = alloca ptr, align 8
  %22 = alloca i64, align 8
  %23 = alloca i32, align 4
  %24 = alloca i32, align 4
  %25 = alloca ptr, align 8
  %26 = alloca [1 x %struct.__va_list_tag], align 16
  store ptr %0, ptr %14, align 8
  store i32 %1, ptr %15, align 4
  store i32 %2, ptr %16, align 4
  store i32 %3, ptr %17, align 4
  store i32 %4, ptr %18, align 4
  store i32 %5, ptr %19, align 4
  store i32 %6, ptr %20, align 4
  store ptr %7, ptr %21, align 8
  store i64 %8, ptr %22, align 8
  store i32 %9, ptr %23, align 4
  store i32 %10, ptr %24, align 4
  store ptr %11, ptr %25, align 8
  %27 = load i32, ptr %18, align 4
  %28 = icmp slt i32 %27, 0
  br i1 %28, label %32, label %29

29:                                               ; preds = %12
  %30 = load i32, ptr %17, align 4
  %31 = icmp slt i32 %30, 0
  br i1 %31, label %32, label %33

32:                                               ; preds = %29, %12
  store i32 0, ptr %13, align 4
  br label %50

33:                                               ; preds = %29
  %34 = getelementptr inbounds [1 x %struct.__va_list_tag], ptr %26, i64 0, i64 0
  call void @llvm.va_start.p0(ptr %34)
  %35 = load ptr, ptr %14, align 8
  %36 = load ptr, ptr %25, align 8
  %37 = getelementptr inbounds [1 x %struct.__va_list_tag], ptr %26, i64 0, i64 0
  call void @stbiw__writefv(ptr noundef %35, ptr noundef %36, ptr noundef %37) #6
  %38 = getelementptr inbounds [1 x %struct.__va_list_tag], ptr %26, i64 0, i64 0
  call void @llvm.va_end.p0(ptr %38)
  %39 = load ptr, ptr %14, align 8
  %40 = load i32, ptr %15, align 4
  %41 = load i32, ptr %16, align 4
  %42 = load i32, ptr %17, align 4
  %43 = load i32, ptr %18, align 4
  %44 = load i32, ptr %19, align 4
  %45 = load ptr, ptr %21, align 8
  %46 = load i64, ptr %22, align 8
  %47 = load i32, ptr %23, align 4
  %48 = load i32, ptr %24, align 4
  %49 = load i32, ptr %20, align 4
  call void @stbiw__write_pixels(ptr noundef %39, i32 noundef %40, i32 noundef %41, i32 noundef %42, i32 noundef %43, i32 noundef %44, ptr noundef %45, i64 noundef %46, i32 noundef %47, i32 noundef %48, i32 noundef %49) #6
  store i32 1, ptr %13, align 4
  br label %50

50:                                               ; preds = %33, %32
  %51 = load i32, ptr %13, align 4
  ret i32 %51
}

; Function Attrs: nocallback nofree nosync nounwind willreturn
declare void @llvm.va_start.p0(ptr) #3

; Function Attrs: noinline nounwind optnone uwtable
define internal void @stbiw__writefv(ptr noundef %0, ptr noundef %1, ptr noundef %2) #0 {
  %4 = alloca ptr, align 8
  %5 = alloca ptr, align 8
  %6 = alloca ptr, align 8
  %7 = alloca i8, align 1
  %8 = alloca i32, align 4
  %9 = alloca [2 x i8], align 1
  %10 = alloca i32, align 4
  %11 = alloca [4 x i8], align 1
  store ptr %0, ptr %4, align 8
  store ptr %1, ptr %5, align 8
  store ptr %2, ptr %6, align 8
  br label %12

12:                                               ; preds = %124, %3
  %13 = load ptr, ptr %5, align 8
  %14 = load i8, ptr %13, align 1
  %15 = icmp ne i8 %14, 0
  br i1 %15, label %16, label %125

16:                                               ; preds = %12
  %17 = load ptr, ptr %5, align 8
  %18 = getelementptr inbounds i8, ptr %17, i32 1
  store ptr %18, ptr %5, align 8
  %19 = load i8, ptr %17, align 1
  %20 = sext i8 %19 to i32
  switch i32 %20, label %123 [
    i32 32, label %21
    i32 49, label %22
    i32 50, label %47
    i32 52, label %80
  ]

21:                                               ; preds = %16
  br label %124

22:                                               ; preds = %16
  %23 = load ptr, ptr %6, align 8
  %24 = getelementptr inbounds %struct.__va_list_tag, ptr %23, i32 0, i32 0
  %25 = load i32, ptr %24, align 8
  %26 = icmp ule i32 %25, 40
  br i1 %26, label %27, label %32

27:                                               ; preds = %22
  %28 = getelementptr inbounds %struct.__va_list_tag, ptr %23, i32 0, i32 3
  %29 = load ptr, ptr %28, align 8
  %30 = getelementptr i8, ptr %29, i32 %25
  %31 = add i32 %25, 8
  store i32 %31, ptr %24, align 8
  br label %36

32:                                               ; preds = %22
  %33 = getelementptr inbounds %struct.__va_list_tag, ptr %23, i32 0, i32 2
  %34 = load ptr, ptr %33, align 8
  %35 = getelementptr i8, ptr %34, i32 8
  store ptr %35, ptr %33, align 8
  br label %36

36:                                               ; preds = %32, %27
  %37 = phi ptr [ %30, %27 ], [ %34, %32 ]
  %38 = load i32, ptr %37, align 4
  %39 = and i32 %38, 255
  %40 = trunc i32 %39 to i8
  store i8 %40, ptr %7, align 1
  %41 = load ptr, ptr %4, align 8
  %42 = getelementptr inbounds %struct.stbi__write_context, ptr %41, i32 0, i32 0
  %43 = load ptr, ptr %42, align 8
  %44 = load ptr, ptr %4, align 8
  %45 = getelementptr inbounds %struct.stbi__write_context, ptr %44, i32 0, i32 1
  %46 = load ptr, ptr %45, align 8
  call void %43(ptr noundef %46, ptr noundef %7, i32 noundef 1) #6
  br label %124

47:                                               ; preds = %16
  %48 = load ptr, ptr %6, align 8
  %49 = getelementptr inbounds %struct.__va_list_tag, ptr %48, i32 0, i32 0
  %50 = load i32, ptr %49, align 8
  %51 = icmp ule i32 %50, 40
  br i1 %51, label %52, label %57

52:                                               ; preds = %47
  %53 = getelementptr inbounds %struct.__va_list_tag, ptr %48, i32 0, i32 3
  %54 = load ptr, ptr %53, align 8
  %55 = getelementptr i8, ptr %54, i32 %50
  %56 = add i32 %50, 8
  store i32 %56, ptr %49, align 8
  br label %61

57:                                               ; preds = %47
  %58 = getelementptr inbounds %struct.__va_list_tag, ptr %48, i32 0, i32 2
  %59 = load ptr, ptr %58, align 8
  %60 = getelementptr i8, ptr %59, i32 8
  store ptr %60, ptr %58, align 8
  br label %61

61:                                               ; preds = %57, %52
  %62 = phi ptr [ %55, %52 ], [ %59, %57 ]
  %63 = load i32, ptr %62, align 4
  store i32 %63, ptr %8, align 4
  %64 = load i32, ptr %8, align 4
  %65 = and i32 %64, 255
  %66 = trunc i32 %65 to i8
  %67 = getelementptr inbounds [2 x i8], ptr %9, i64 0, i64 0
  store i8 %66, ptr %67, align 1
  %68 = load i32, ptr %8, align 4
  %69 = ashr i32 %68, 8
  %70 = and i32 %69, 255
  %71 = trunc i32 %70 to i8
  %72 = getelementptr inbounds [2 x i8], ptr %9, i64 0, i64 1
  store i8 %71, ptr %72, align 1
  %73 = load ptr, ptr %4, align 8
  %74 = getelementptr inbounds %struct.stbi__write_context, ptr %73, i32 0, i32 0
  %75 = load ptr, ptr %74, align 8
  %76 = load ptr, ptr %4, align 8
  %77 = getelementptr inbounds %struct.stbi__write_context, ptr %76, i32 0, i32 1
  %78 = load ptr, ptr %77, align 8
  %79 = getelementptr inbounds [2 x i8], ptr %9, i64 0, i64 0
  call void %75(ptr noundef %78, ptr noundef %79, i32 noundef 2) #6
  br label %124

80:                                               ; preds = %16
  %81 = load ptr, ptr %6, align 8
  %82 = getelementptr inbounds %struct.__va_list_tag, ptr %81, i32 0, i32 0
  %83 = load i32, ptr %82, align 8
  %84 = icmp ule i32 %83, 40
  br i1 %84, label %85, label %90

85:                                               ; preds = %80
  %86 = getelementptr inbounds %struct.__va_list_tag, ptr %81, i32 0, i32 3
  %87 = load ptr, ptr %86, align 8
  %88 = getelementptr i8, ptr %87, i32 %83
  %89 = add i32 %83, 8
  store i32 %89, ptr %82, align 8
  br label %94

90:                                               ; preds = %80
  %91 = getelementptr inbounds %struct.__va_list_tag, ptr %81, i32 0, i32 2
  %92 = load ptr, ptr %91, align 8
  %93 = getelementptr i8, ptr %92, i32 8
  store ptr %93, ptr %91, align 8
  br label %94

94:                                               ; preds = %90, %85
  %95 = phi ptr [ %88, %85 ], [ %92, %90 ]
  %96 = load i32, ptr %95, align 4
  store i32 %96, ptr %10, align 4
  %97 = load i32, ptr %10, align 4
  %98 = and i32 %97, 255
  %99 = trunc i32 %98 to i8
  %100 = getelementptr inbounds [4 x i8], ptr %11, i64 0, i64 0
  store i8 %99, ptr %100, align 1
  %101 = load i32, ptr %10, align 4
  %102 = lshr i32 %101, 8
  %103 = and i32 %102, 255
  %104 = trunc i32 %103 to i8
  %105 = getelementptr inbounds [4 x i8], ptr %11, i64 0, i64 1
  store i8 %104, ptr %105, align 1
  %106 = load i32, ptr %10, align 4
  %107 = lshr i32 %106, 16
  %108 = and i32 %107, 255
  %109 = trunc i32 %108 to i8
  %110 = getelementptr inbounds [4 x i8], ptr %11, i64 0, i64 2
  store i8 %109, ptr %110, align 1
  %111 = load i32, ptr %10, align 4
  %112 = lshr i32 %111, 24
  %113 = and i32 %112, 255
  %114 = trunc i32 %113 to i8
  %115 = getelementptr inbounds [4 x i8], ptr %11, i64 0, i64 3
  store i8 %114, ptr %115, align 1
  %116 = load ptr, ptr %4, align 8
  %117 = getelementptr inbounds %struct.stbi__write_context, ptr %116, i32 0, i32 0
  %118 = load ptr, ptr %117, align 8
  %119 = load ptr, ptr %4, align 8
  %120 = getelementptr inbounds %struct.stbi__write_context, ptr %119, i32 0, i32 1
  %121 = load ptr, ptr %120, align 8
  %122 = getelementptr inbounds [4 x i8], ptr %11, i64 0, i64 0
  call void %118(ptr noundef %121, ptr noundef %122, i32 noundef 4) #6
  br label %124

123:                                              ; preds = %16
  br label %125

124:                                              ; preds = %94, %61, %36, %21
  br label %12, !llvm.loop !50

125:                                              ; preds = %123, %12
  ret void
}

; Function Attrs: nocallback nofree nosync nounwind willreturn
declare void @llvm.va_end.p0(ptr) #3

; Function Attrs: noinline nounwind optnone uwtable
define internal void @stbiw__write_pixels(ptr noundef %0, i32 noundef %1, i32 noundef %2, i32 noundef %3, i32 noundef %4, i32 noundef %5, ptr noundef %6, i64 noundef %7, i32 noundef %8, i32 noundef %9, i32 noundef %10) #0 {
  %12 = alloca ptr, align 8
  %13 = alloca i32, align 4
  %14 = alloca i32, align 4
  %15 = alloca i32, align 4
  %16 = alloca i32, align 4
  %17 = alloca i32, align 4
  %18 = alloca ptr, align 8
  %19 = alloca i64, align 8
  %20 = alloca i32, align 4
  %21 = alloca i32, align 4
  %22 = alloca i32, align 4
  %23 = alloca i32, align 4
  %24 = alloca i32, align 4
  %25 = alloca i32, align 4
  %26 = alloca i32, align 4
  %27 = alloca ptr, align 8
  store ptr %0, ptr %12, align 8
  store i32 %1, ptr %13, align 4
  store i32 %2, ptr %14, align 4
  store i32 %3, ptr %15, align 4
  store i32 %4, ptr %16, align 4
  store i32 %5, ptr %17, align 4
  store ptr %6, ptr %18, align 8
  store i64 %7, ptr %19, align 8
  store i32 %8, ptr %20, align 4
  store i32 %9, ptr %21, align 4
  store i32 %10, ptr %22, align 4
  store i32 0, ptr %23, align 4
  %28 = load i32, ptr %15, align 4
  %29 = load i32, ptr %16, align 4
  %30 = load i32, ptr %17, align 4
  %31 = call i32 @stbiw__validate_dimensions(i32 noundef %28, i32 noundef %29, i32 noundef %30) #6
  %32 = icmp ne i32 %31, 0
  br i1 %32, label %34, label %33

33:                                               ; preds = %11
  br label %100

34:                                               ; preds = %11
  %35 = load i32, ptr @stbi__flip_vertically_on_write, align 4
  %36 = icmp ne i32 %35, 0
  br i1 %36, label %37, label %40

37:                                               ; preds = %34
  %38 = load i32, ptr %14, align 4
  %39 = mul nsw i32 %38, -1
  store i32 %39, ptr %14, align 4
  br label %40

40:                                               ; preds = %37, %34
  %41 = load i32, ptr %14, align 4
  %42 = icmp slt i32 %41, 0
  br i1 %42, label %43, label %46

43:                                               ; preds = %40
  store i32 -1, ptr %26, align 4
  %44 = load i32, ptr %16, align 4
  %45 = sub nsw i32 %44, 1
  store i32 %45, ptr %25, align 4
  br label %48

46:                                               ; preds = %40
  %47 = load i32, ptr %16, align 4
  store i32 %47, ptr %26, align 4
  store i32 0, ptr %25, align 4
  br label %48

48:                                               ; preds = %46, %43
  %49 = load i64, ptr %19, align 8
  %50 = icmp eq i64 %49, 0
  br i1 %50, label %51, label %56

51:                                               ; preds = %48
  %52 = load i32, ptr %15, align 4
  %53 = load i32, ptr %17, align 4
  %54 = mul nsw i32 %52, %53
  %55 = sext i32 %54 to i64
  store i64 %55, ptr %19, align 8
  br label %56

56:                                               ; preds = %51, %48
  br label %57

57:                                               ; preds = %96, %56
  %58 = load i32, ptr %25, align 4
  %59 = load i32, ptr %26, align 4
  %60 = icmp ne i32 %58, %59
  br i1 %60, label %61, label %100

61:                                               ; preds = %57
  store i32 0, ptr %24, align 4
  br label %62

62:                                               ; preds = %84, %61
  %63 = load i32, ptr %24, align 4
  %64 = load i32, ptr %15, align 4
  %65 = icmp slt i32 %63, %64
  br i1 %65, label %66, label %87

66:                                               ; preds = %62
  %67 = load ptr, ptr %18, align 8
  %68 = load i32, ptr %25, align 4
  %69 = sext i32 %68 to i64
  %70 = load i64, ptr %19, align 8
  %71 = mul nsw i64 %69, %70
  %72 = getelementptr inbounds i8, ptr %67, i64 %71
  %73 = load i32, ptr %24, align 4
  %74 = load i32, ptr %17, align 4
  %75 = mul nsw i32 %73, %74
  %76 = sext i32 %75 to i64
  %77 = getelementptr inbounds i8, ptr %72, i64 %76
  store ptr %77, ptr %27, align 8
  %78 = load ptr, ptr %12, align 8
  %79 = load i32, ptr %13, align 4
  %80 = load i32, ptr %17, align 4
  %81 = load i32, ptr %20, align 4
  %82 = load i32, ptr %22, align 4
  %83 = load ptr, ptr %27, align 8
  call void @stbiw__write_pixel(ptr noundef %78, i32 noundef %79, i32 noundef %80, i32 noundef %81, i32 noundef %82, ptr noundef %83) #6
  br label %84

84:                                               ; preds = %66
  %85 = load i32, ptr %24, align 4
  %86 = add nsw i32 %85, 1
  store i32 %86, ptr %24, align 4
  br label %62, !llvm.loop !51

87:                                               ; preds = %62
  %88 = load ptr, ptr %12, align 8
  call void @stbiw__write_flush(ptr noundef %88) #6
  %89 = load ptr, ptr %12, align 8
  %90 = getelementptr inbounds %struct.stbi__write_context, ptr %89, i32 0, i32 0
  %91 = load ptr, ptr %90, align 8
  %92 = load ptr, ptr %12, align 8
  %93 = getelementptr inbounds %struct.stbi__write_context, ptr %92, i32 0, i32 1
  %94 = load ptr, ptr %93, align 8
  %95 = load i32, ptr %21, align 4
  call void %91(ptr noundef %94, ptr noundef %23, i32 noundef %95) #6
  br label %96

96:                                               ; preds = %87
  %97 = load i32, ptr %14, align 4
  %98 = load i32, ptr %25, align 4
  %99 = add nsw i32 %98, %97
  store i32 %99, ptr %25, align 4
  br label %57, !llvm.loop !52

100:                                              ; preds = %33, %57
  ret void
}

; Function Attrs: noinline nounwind optnone uwtable
define internal void @stbiw__write_pixel(ptr noundef %0, i32 noundef %1, i32 noundef %2, i32 noundef %3, i32 noundef %4, ptr noundef %5) #0 {
  %7 = alloca ptr, align 8
  %8 = alloca i32, align 4
  %9 = alloca i32, align 4
  %10 = alloca i32, align 4
  %11 = alloca i32, align 4
  %12 = alloca ptr, align 8
  %13 = alloca [3 x i8], align 1
  %14 = alloca [3 x i8], align 1
  %15 = alloca i32, align 4
  store ptr %0, ptr %7, align 8
  store i32 %1, ptr %8, align 4
  store i32 %2, ptr %9, align 4
  store i32 %3, ptr %10, align 4
  store i32 %4, ptr %11, align 4
  store ptr %5, ptr %12, align 8
  call void @llvm.memcpy.p0.p0.i64(ptr align 1 %13, ptr align 1 @__const.stbiw__write_pixel.bg, i64 3, i1 false)
  %16 = load i32, ptr %10, align 4
  %17 = icmp slt i32 %16, 0
  br i1 %17, label %18, label %26

18:                                               ; preds = %6
  %19 = load ptr, ptr %7, align 8
  %20 = load ptr, ptr %12, align 8
  %21 = load i32, ptr %9, align 4
  %22 = sub nsw i32 %21, 1
  %23 = sext i32 %22 to i64
  %24 = getelementptr inbounds i8, ptr %20, i64 %23
  %25 = load i8, ptr %24, align 1
  call void @stbiw__write1(ptr noundef %19, i8 noundef zeroext %25) #6
  br label %26

26:                                               ; preds = %18, %6
  %27 = load i32, ptr %9, align 4
  switch i32 %27, label %119 [
    i32 2, label %28
    i32 1, label %28
    i32 4, label %48
    i32 3, label %102
  ]

28:                                               ; preds = %26, %26
  %29 = load i32, ptr %11, align 4
  %30 = icmp ne i32 %29, 0
  br i1 %30, label %31, label %42

31:                                               ; preds = %28
  %32 = load ptr, ptr %7, align 8
  %33 = load ptr, ptr %12, align 8
  %34 = getelementptr inbounds i8, ptr %33, i64 0
  %35 = load i8, ptr %34, align 1
  %36 = load ptr, ptr %12, align 8
  %37 = getelementptr inbounds i8, ptr %36, i64 0
  %38 = load i8, ptr %37, align 1
  %39 = load ptr, ptr %12, align 8
  %40 = getelementptr inbounds i8, ptr %39, i64 0
  %41 = load i8, ptr %40, align 1
  call void @stbiw__write3(ptr noundef %32, i8 noundef zeroext %35, i8 noundef zeroext %38, i8 noundef zeroext %41) #6
  br label %47

42:                                               ; preds = %28
  %43 = load ptr, ptr %7, align 8
  %44 = load ptr, ptr %12, align 8
  %45 = getelementptr inbounds i8, ptr %44, i64 0
  %46 = load i8, ptr %45, align 1
  call void @stbiw__write1(ptr noundef %43, i8 noundef zeroext %46) #6
  br label %47

47:                                               ; preds = %42, %31
  br label %119

48:                                               ; preds = %26
  %49 = load i32, ptr %10, align 4
  %50 = icmp ne i32 %49, 0
  br i1 %50, label %101, label %51

51:                                               ; preds = %48
  store i32 0, ptr %15, align 4
  br label %52

52:                                               ; preds = %84, %51
  %53 = load i32, ptr %15, align 4
  %54 = icmp slt i32 %53, 3
  br i1 %54, label %55, label %87

55:                                               ; preds = %52
  %56 = load i32, ptr %15, align 4
  %57 = sext i32 %56 to i64
  %58 = getelementptr inbounds [3 x i8], ptr %13, i64 0, i64 %57
  %59 = load i8, ptr %58, align 1
  %60 = zext i8 %59 to i32
  %61 = load ptr, ptr %12, align 8
  %62 = load i32, ptr %15, align 4
  %63 = sext i32 %62 to i64
  %64 = getelementptr inbounds i8, ptr %61, i64 %63
  %65 = load i8, ptr %64, align 1
  %66 = zext i8 %65 to i32
  %67 = load i32, ptr %15, align 4
  %68 = sext i32 %67 to i64
  %69 = getelementptr inbounds [3 x i8], ptr %13, i64 0, i64 %68
  %70 = load i8, ptr %69, align 1
  %71 = zext i8 %70 to i32
  %72 = sub nsw i32 %66, %71
  %73 = load ptr, ptr %12, align 8
  %74 = getelementptr inbounds i8, ptr %73, i64 3
  %75 = load i8, ptr %74, align 1
  %76 = zext i8 %75 to i32
  %77 = mul nsw i32 %72, %76
  %78 = sdiv i32 %77, 255
  %79 = add nsw i32 %60, %78
  %80 = trunc i32 %79 to i8
  %81 = load i32, ptr %15, align 4
  %82 = sext i32 %81 to i64
  %83 = getelementptr inbounds [3 x i8], ptr %14, i64 0, i64 %82
  store i8 %80, ptr %83, align 1
  br label %84

84:                                               ; preds = %55
  %85 = load i32, ptr %15, align 4
  %86 = add nsw i32 %85, 1
  store i32 %86, ptr %15, align 4
  br label %52, !llvm.loop !53

87:                                               ; preds = %52
  %88 = load ptr, ptr %7, align 8
  %89 = load i32, ptr %8, align 4
  %90 = sub nsw i32 1, %89
  %91 = sext i32 %90 to i64
  %92 = getelementptr inbounds [3 x i8], ptr %14, i64 0, i64 %91
  %93 = load i8, ptr %92, align 1
  %94 = getelementptr inbounds [3 x i8], ptr %14, i64 0, i64 1
  %95 = load i8, ptr %94, align 1
  %96 = load i32, ptr %8, align 4
  %97 = add nsw i32 1, %96
  %98 = sext i32 %97 to i64
  %99 = getelementptr inbounds [3 x i8], ptr %14, i64 0, i64 %98
  %100 = load i8, ptr %99, align 1
  call void @stbiw__write3(ptr noundef %88, i8 noundef zeroext %93, i8 noundef zeroext %95, i8 noundef zeroext %100) #6
  br label %119

101:                                              ; preds = %48
  br label %102

102:                                              ; preds = %26, %101
  %103 = load ptr, ptr %7, align 8
  %104 = load ptr, ptr %12, align 8
  %105 = load i32, ptr %8, align 4
  %106 = sub nsw i32 1, %105
  %107 = sext i32 %106 to i64
  %108 = getelementptr inbounds i8, ptr %104, i64 %107
  %109 = load i8, ptr %108, align 1
  %110 = load ptr, ptr %12, align 8
  %111 = getelementptr inbounds i8, ptr %110, i64 1
  %112 = load i8, ptr %111, align 1
  %113 = load ptr, ptr %12, align 8
  %114 = load i32, ptr %8, align 4
  %115 = add nsw i32 1, %114
  %116 = sext i32 %115 to i64
  %117 = getelementptr inbounds i8, ptr %113, i64 %116
  %118 = load i8, ptr %117, align 1
  call void @stbiw__write3(ptr noundef %103, i8 noundef zeroext %109, i8 noundef zeroext %112, i8 noundef zeroext %118) #6
  br label %119

119:                                              ; preds = %26, %102, %87, %47
  %120 = load i32, ptr %10, align 4
  %121 = icmp sgt i32 %120, 0
  br i1 %121, label %122, label %130

122:                                              ; preds = %119
  %123 = load ptr, ptr %7, align 8
  %124 = load ptr, ptr %12, align 8
  %125 = load i32, ptr %9, align 4
  %126 = sub nsw i32 %125, 1
  %127 = sext i32 %126 to i64
  %128 = getelementptr inbounds i8, ptr %124, i64 %127
  %129 = load i8, ptr %128, align 1
  call void @stbiw__write1(ptr noundef %123, i8 noundef zeroext %129) #6
  br label %130

130:                                              ; preds = %122, %119
  ret void
}

; Function Attrs: noinline nounwind optnone uwtable
define internal void @stbiw__write_flush(ptr noundef %0) #0 {
  %2 = alloca ptr, align 8
  store ptr %0, ptr %2, align 8
  %3 = load ptr, ptr %2, align 8
  %4 = getelementptr inbounds %struct.stbi__write_context, ptr %3, i32 0, i32 4
  %5 = load i32, ptr %4, align 8
  %6 = icmp ne i32 %5, 0
  br i1 %6, label %7, label %21

7:                                                ; preds = %1
  %8 = load ptr, ptr %2, align 8
  %9 = getelementptr inbounds %struct.stbi__write_context, ptr %8, i32 0, i32 0
  %10 = load ptr, ptr %9, align 8
  %11 = load ptr, ptr %2, align 8
  %12 = getelementptr inbounds %struct.stbi__write_context, ptr %11, i32 0, i32 1
  %13 = load ptr, ptr %12, align 8
  %14 = load ptr, ptr %2, align 8
  %15 = getelementptr inbounds %struct.stbi__write_context, ptr %14, i32 0, i32 3
  %16 = load ptr, ptr %2, align 8
  %17 = getelementptr inbounds %struct.stbi__write_context, ptr %16, i32 0, i32 4
  %18 = load i32, ptr %17, align 8
  call void %10(ptr noundef %13, ptr noundef %15, i32 noundef %18) #6
  %19 = load ptr, ptr %2, align 8
  %20 = getelementptr inbounds %struct.stbi__write_context, ptr %19, i32 0, i32 4
  store i32 0, ptr %20, align 8
  br label %21

21:                                               ; preds = %7, %1
  ret void
}

; Function Attrs: noinline nounwind optnone uwtable
define internal void @stbiw__write1(ptr noundef %0, i8 noundef zeroext %1) #0 {
  %3 = alloca ptr, align 8
  %4 = alloca i8, align 1
  store ptr %0, ptr %3, align 8
  store i8 %1, ptr %4, align 1
  %5 = load ptr, ptr %3, align 8
  %6 = getelementptr inbounds %struct.stbi__write_context, ptr %5, i32 0, i32 4
  %7 = load i32, ptr %6, align 8
  %8 = sext i32 %7 to i64
  %9 = add i64 %8, 1
  %10 = icmp ugt i64 %9, 64
  br i1 %10, label %11, label %13

11:                                               ; preds = %2
  %12 = load ptr, ptr %3, align 8
  call void @stbiw__write_flush(ptr noundef %12) #6
  br label %13

13:                                               ; preds = %11, %2
  %14 = load i8, ptr %4, align 1
  %15 = load ptr, ptr %3, align 8
  %16 = getelementptr inbounds %struct.stbi__write_context, ptr %15, i32 0, i32 3
  %17 = load ptr, ptr %3, align 8
  %18 = getelementptr inbounds %struct.stbi__write_context, ptr %17, i32 0, i32 4
  %19 = load i32, ptr %18, align 8
  %20 = add nsw i32 %19, 1
  store i32 %20, ptr %18, align 8
  %21 = sext i32 %19 to i64
  %22 = getelementptr inbounds [64 x i8], ptr %16, i64 0, i64 %21
  store i8 %14, ptr %22, align 1
  ret void
}

; Function Attrs: noinline nounwind optnone uwtable
define internal void @stbiw__write3(ptr noundef %0, i8 noundef zeroext %1, i8 noundef zeroext %2, i8 noundef zeroext %3) #0 {
  %5 = alloca ptr, align 8
  %6 = alloca i8, align 1
  %7 = alloca i8, align 1
  %8 = alloca i8, align 1
  %9 = alloca i32, align 4
  store ptr %0, ptr %5, align 8
  store i8 %1, ptr %6, align 1
  store i8 %2, ptr %7, align 1
  store i8 %3, ptr %8, align 1
  %10 = load ptr, ptr %5, align 8
  %11 = getelementptr inbounds %struct.stbi__write_context, ptr %10, i32 0, i32 4
  %12 = load i32, ptr %11, align 8
  %13 = sext i32 %12 to i64
  %14 = add i64 %13, 3
  %15 = icmp ugt i64 %14, 64
  br i1 %15, label %16, label %18

16:                                               ; preds = %4
  %17 = load ptr, ptr %5, align 8
  call void @stbiw__write_flush(ptr noundef %17) #6
  br label %18

18:                                               ; preds = %16, %4
  %19 = load ptr, ptr %5, align 8
  %20 = getelementptr inbounds %struct.stbi__write_context, ptr %19, i32 0, i32 4
  %21 = load i32, ptr %20, align 8
  store i32 %21, ptr %9, align 4
  %22 = load i32, ptr %9, align 4
  %23 = add nsw i32 %22, 3
  %24 = load ptr, ptr %5, align 8
  %25 = getelementptr inbounds %struct.stbi__write_context, ptr %24, i32 0, i32 4
  store i32 %23, ptr %25, align 8
  %26 = load i8, ptr %6, align 1
  %27 = load ptr, ptr %5, align 8
  %28 = getelementptr inbounds %struct.stbi__write_context, ptr %27, i32 0, i32 3
  %29 = load i32, ptr %9, align 4
  %30 = add nsw i32 %29, 0
  %31 = sext i32 %30 to i64
  %32 = getelementptr inbounds [64 x i8], ptr %28, i64 0, i64 %31
  store i8 %26, ptr %32, align 1
  %33 = load i8, ptr %7, align 1
  %34 = load ptr, ptr %5, align 8
  %35 = getelementptr inbounds %struct.stbi__write_context, ptr %34, i32 0, i32 3
  %36 = load i32, ptr %9, align 4
  %37 = add nsw i32 %36, 1
  %38 = sext i32 %37 to i64
  %39 = getelementptr inbounds [64 x i8], ptr %35, i64 0, i64 %38
  store i8 %33, ptr %39, align 1
  %40 = load i8, ptr %8, align 1
  %41 = load ptr, ptr %5, align 8
  %42 = getelementptr inbounds %struct.stbi__write_context, ptr %41, i32 0, i32 3
  %43 = load i32, ptr %9, align 4
  %44 = add nsw i32 %43, 2
  %45 = sext i32 %44 to i64
  %46 = getelementptr inbounds [64 x i8], ptr %42, i64 0, i64 %45
  store i8 %40, ptr %46, align 1
  ret void
}

; Function Attrs: noinline nounwind optnone uwtable
define internal void @stbi__stdio_write(ptr noundef %0, ptr noundef %1, i32 noundef %2) #0 {
  %4 = alloca ptr, align 8
  %5 = alloca ptr, align 8
  %6 = alloca i32, align 4
  %7 = alloca ptr, align 8
  store ptr %0, ptr %4, align 8
  store ptr %1, ptr %5, align 8
  store i32 %2, ptr %6, align 4
  %8 = load ptr, ptr %4, align 8
  store ptr %8, ptr %7, align 8
  %9 = load ptr, ptr %5, align 8
  %10 = load i32, ptr %6, align 4
  %11 = sext i32 %10 to i64
  %12 = load ptr, ptr %7, align 8
  %13 = getelementptr inbounds %struct.stbi__write_context, ptr %12, i32 0, i32 2
  %14 = load ptr, ptr %13, align 8
  %15 = call i64 @fwrite(ptr noundef %9, i64 noundef 1, i64 noundef %11, ptr noundef %14) #6
  %16 = load i32, ptr %6, align 4
  %17 = sext i32 %16 to i64
  %18 = icmp ne i64 %15, %17
  br i1 %18, label %19, label %22

19:                                               ; preds = %3
  %20 = load ptr, ptr %7, align 8
  %21 = getelementptr inbounds %struct.stbi__write_context, ptr %20, i32 0, i32 5
  store i32 0, ptr %21, align 4
  br label %22

22:                                               ; preds = %19, %3
  ret void
}

; Function Attrs: noinline nounwind optnone uwtable
define internal void @stbiw__writef(ptr noundef %0, ptr noundef %1, ...) #0 {
  %3 = alloca ptr, align 8
  %4 = alloca ptr, align 8
  %5 = alloca [1 x %struct.__va_list_tag], align 16
  store ptr %0, ptr %3, align 8
  store ptr %1, ptr %4, align 8
  %6 = getelementptr inbounds [1 x %struct.__va_list_tag], ptr %5, i64 0, i64 0
  call void @llvm.va_start.p0(ptr %6)
  %7 = load ptr, ptr %3, align 8
  %8 = load ptr, ptr %4, align 8
  %9 = getelementptr inbounds [1 x %struct.__va_list_tag], ptr %5, i64 0, i64 0
  call void @stbiw__writefv(ptr noundef %7, ptr noundef %8, ptr noundef %9) #6
  %10 = getelementptr inbounds [1 x %struct.__va_list_tag], ptr %5, i64 0, i64 0
  call void @llvm.va_end.p0(ptr %10)
  ret void
}

declare dso_local i32 @memcmp(ptr noundef, ptr noundef, i64 noundef) #1

; Function Attrs: noinline nounwind optnone uwtable
define internal i32 @stbiw__u32_to_string(i32 noundef %0, ptr noundef %1) #0 {
  %3 = alloca i32, align 4
  %4 = alloca ptr, align 8
  %5 = alloca [12 x i8], align 1
  %6 = alloca ptr, align 8
  %7 = alloca i32, align 4
  store i32 %0, ptr %3, align 4
  store ptr %1, ptr %4, align 8
  call void @llvm.memset.p0.i64(ptr align 1 %5, i8 0, i64 12, i1 false)
  %8 = getelementptr inbounds [12 x i8], ptr %5, i64 0, i64 11
  store ptr %8, ptr %6, align 8
  store i32 0, ptr %7, align 4
  br label %9

9:                                                ; preds = %18, %2
  %10 = load i32, ptr %3, align 4
  %11 = urem i32 %10, 10
  %12 = add i32 48, %11
  %13 = trunc i32 %12 to i8
  %14 = load ptr, ptr %6, align 8
  %15 = getelementptr inbounds i8, ptr %14, i32 -1
  store ptr %15, ptr %6, align 8
  store i8 %13, ptr %15, align 1
  %16 = load i32, ptr %3, align 4
  %17 = udiv i32 %16, 10
  store i32 %17, ptr %3, align 4
  br label %18

18:                                               ; preds = %9
  %19 = load i32, ptr %3, align 4
  %20 = icmp ne i32 %19, 0
  br i1 %20, label %9, label %21, !llvm.loop !54

21:                                               ; preds = %18
  %22 = load ptr, ptr %6, align 8
  %23 = getelementptr inbounds [12 x i8], ptr %5, i64 0, i64 0
  %24 = ptrtoint ptr %22 to i64
  %25 = ptrtoint ptr %23 to i64
  %26 = sub i64 %24, %25
  %27 = sub nsw i64 11, %26
  %28 = trunc i64 %27 to i32
  store i32 %28, ptr %7, align 4
  %29 = load ptr, ptr %4, align 8
  %30 = load ptr, ptr %6, align 8
  %31 = load i32, ptr %7, align 4
  %32 = sext i32 %31 to i64
  %33 = call ptr @memcpy(ptr noundef %29, ptr noundef %30, i64 noundef %32) #6
  %34 = load i32, ptr %7, align 4
  ret i32 %34
}

; Function Attrs: noinline nounwind optnone uwtable
define internal void @stbiw__write_hdr_scanline(ptr noundef %0, i32 noundef %1, i32 noundef %2, ptr noundef %3, ptr noundef %4) #0 {
  %6 = alloca ptr, align 8
  %7 = alloca i32, align 4
  %8 = alloca i32, align 4
  %9 = alloca ptr, align 8
  %10 = alloca ptr, align 8
  %11 = alloca [4 x i8], align 1
  %12 = alloca [4 x i8], align 1
  %13 = alloca i32, align 4
  %14 = alloca i32, align 4
  %15 = alloca i32, align 4
  %16 = alloca ptr, align 8
  %17 = alloca i32, align 4
  %18 = alloca i32, align 4
  store ptr %0, ptr %6, align 8
  store i32 %1, ptr %7, align 4
  store i32 %2, ptr %8, align 4
  store ptr %3, ptr %9, align 8
  store ptr %4, ptr %10, align 8
  call void @llvm.memcpy.p0.p0.i64(ptr align 1 %11, ptr align 1 @__const.stbiw__write_hdr_scanline.scanlineheader, i64 4, i1 false)
  %19 = load i32, ptr %7, align 4
  %20 = and i32 %19, 65280
  %21 = ashr i32 %20, 8
  %22 = trunc i32 %21 to i8
  %23 = getelementptr inbounds [4 x i8], ptr %11, i64 0, i64 2
  store i8 %22, ptr %23, align 1
  %24 = load i32, ptr %7, align 4
  %25 = and i32 %24, 255
  %26 = trunc i32 %25 to i8
  %27 = getelementptr inbounds [4 x i8], ptr %11, i64 0, i64 3
  store i8 %26, ptr %27, align 1
  %28 = load i32, ptr %7, align 4
  %29 = icmp slt i32 %28, 8
  br i1 %29, label %33, label %30

30:                                               ; preds = %5
  %31 = load i32, ptr %7, align 4
  %32 = icmp sge i32 %31, 32768
  br i1 %32, label %33, label %58

33:                                               ; preds = %30, %5
  store i32 0, ptr %13, align 4
  br label %34

34:                                               ; preds = %54, %33
  %35 = load i32, ptr %13, align 4
  %36 = load i32, ptr %7, align 4
  %37 = icmp slt i32 %35, %36
  br i1 %37, label %38, label %57

38:                                               ; preds = %34
  %39 = getelementptr inbounds [4 x i8], ptr %12, i64 0, i64 0
  %40 = load ptr, ptr %10, align 8
  %41 = load i32, ptr %13, align 4
  %42 = load i32, ptr %8, align 4
  %43 = mul nsw i32 %41, %42
  %44 = sext i32 %43 to i64
  %45 = getelementptr inbounds float, ptr %40, i64 %44
  %46 = load i32, ptr %8, align 4
  call void @stbiw__linear_to_rgbe(ptr noundef %39, ptr noundef %45, i32 noundef %46) #6
  %47 = load ptr, ptr %6, align 8
  %48 = getelementptr inbounds %struct.stbi__write_context, ptr %47, i32 0, i32 0
  %49 = load ptr, ptr %48, align 8
  %50 = load ptr, ptr %6, align 8
  %51 = getelementptr inbounds %struct.stbi__write_context, ptr %50, i32 0, i32 1
  %52 = load ptr, ptr %51, align 8
  %53 = getelementptr inbounds [4 x i8], ptr %12, i64 0, i64 0
  call void %49(ptr noundef %52, ptr noundef %53, i32 noundef 4) #6
  br label %54

54:                                               ; preds = %38
  %55 = load i32, ptr %13, align 4
  %56 = add nsw i32 %55, 1
  store i32 %56, ptr %13, align 4
  br label %34, !llvm.loop !55

57:                                               ; preds = %34
  br label %262

58:                                               ; preds = %30
  store i32 0, ptr %13, align 4
  br label %59

59:                                               ; preds = %108, %58
  %60 = load i32, ptr %13, align 4
  %61 = load i32, ptr %7, align 4
  %62 = icmp slt i32 %60, %61
  br i1 %62, label %63, label %111

63:                                               ; preds = %59
  %64 = getelementptr inbounds [4 x i8], ptr %12, i64 0, i64 0
  %65 = load ptr, ptr %10, align 8
  %66 = load i32, ptr %13, align 4
  %67 = load i32, ptr %8, align 4
  %68 = mul nsw i32 %66, %67
  %69 = sext i32 %68 to i64
  %70 = getelementptr inbounds float, ptr %65, i64 %69
  %71 = load i32, ptr %8, align 4
  call void @stbiw__linear_to_rgbe(ptr noundef %64, ptr noundef %70, i32 noundef %71) #6
  %72 = getelementptr inbounds [4 x i8], ptr %12, i64 0, i64 0
  %73 = load i8, ptr %72, align 1
  %74 = load ptr, ptr %9, align 8
  %75 = load i32, ptr %13, align 4
  %76 = load i32, ptr %7, align 4
  %77 = mul nsw i32 %76, 0
  %78 = add nsw i32 %75, %77
  %79 = sext i32 %78 to i64
  %80 = getelementptr inbounds i8, ptr %74, i64 %79
  store i8 %73, ptr %80, align 1
  %81 = getelementptr inbounds [4 x i8], ptr %12, i64 0, i64 1
  %82 = load i8, ptr %81, align 1
  %83 = load ptr, ptr %9, align 8
  %84 = load i32, ptr %13, align 4
  %85 = load i32, ptr %7, align 4
  %86 = mul nsw i32 %85, 1
  %87 = add nsw i32 %84, %86
  %88 = sext i32 %87 to i64
  %89 = getelementptr inbounds i8, ptr %83, i64 %88
  store i8 %82, ptr %89, align 1
  %90 = getelementptr inbounds [4 x i8], ptr %12, i64 0, i64 2
  %91 = load i8, ptr %90, align 1
  %92 = load ptr, ptr %9, align 8
  %93 = load i32, ptr %13, align 4
  %94 = load i32, ptr %7, align 4
  %95 = mul nsw i32 %94, 2
  %96 = add nsw i32 %93, %95
  %97 = sext i32 %96 to i64
  %98 = getelementptr inbounds i8, ptr %92, i64 %97
  store i8 %91, ptr %98, align 1
  %99 = getelementptr inbounds [4 x i8], ptr %12, i64 0, i64 3
  %100 = load i8, ptr %99, align 1
  %101 = load ptr, ptr %9, align 8
  %102 = load i32, ptr %13, align 4
  %103 = load i32, ptr %7, align 4
  %104 = mul nsw i32 %103, 3
  %105 = add nsw i32 %102, %104
  %106 = sext i32 %105 to i64
  %107 = getelementptr inbounds i8, ptr %101, i64 %106
  store i8 %100, ptr %107, align 1
  br label %108

108:                                              ; preds = %63
  %109 = load i32, ptr %13, align 4
  %110 = add nsw i32 %109, 1
  store i32 %110, ptr %13, align 4
  br label %59, !llvm.loop !56

111:                                              ; preds = %59
  %112 = load ptr, ptr %6, align 8
  %113 = getelementptr inbounds %struct.stbi__write_context, ptr %112, i32 0, i32 0
  %114 = load ptr, ptr %113, align 8
  %115 = load ptr, ptr %6, align 8
  %116 = getelementptr inbounds %struct.stbi__write_context, ptr %115, i32 0, i32 1
  %117 = load ptr, ptr %116, align 8
  %118 = getelementptr inbounds [4 x i8], ptr %11, i64 0, i64 0
  call void %114(ptr noundef %117, ptr noundef %118, i32 noundef 4) #6
  store i32 0, ptr %14, align 4
  br label %119

119:                                              ; preds = %258, %111
  %120 = load i32, ptr %14, align 4
  %121 = icmp slt i32 %120, 4
  br i1 %121, label %122, label %261

122:                                              ; preds = %119
  %123 = load ptr, ptr %9, align 8
  %124 = load i32, ptr %7, align 4
  %125 = load i32, ptr %14, align 4
  %126 = mul nsw i32 %124, %125
  %127 = sext i32 %126 to i64
  %128 = getelementptr inbounds i8, ptr %123, i64 %127
  store ptr %128, ptr %16, align 8
  store i32 0, ptr %13, align 4
  br label %129

129:                                              ; preds = %256, %122
  %130 = load i32, ptr %13, align 4
  %131 = load i32, ptr %7, align 4
  %132 = icmp slt i32 %130, %131
  br i1 %132, label %133, label %257

133:                                              ; preds = %129
  %134 = load i32, ptr %13, align 4
  store i32 %134, ptr %15, align 4
  br label %135

135:                                              ; preds = %171, %133
  %136 = load i32, ptr %15, align 4
  %137 = add nsw i32 %136, 2
  %138 = load i32, ptr %7, align 4
  %139 = icmp slt i32 %137, %138
  br i1 %139, label %140, label %174

140:                                              ; preds = %135
  %141 = load ptr, ptr %16, align 8
  %142 = load i32, ptr %15, align 4
  %143 = sext i32 %142 to i64
  %144 = getelementptr inbounds i8, ptr %141, i64 %143
  %145 = load i8, ptr %144, align 1
  %146 = zext i8 %145 to i32
  %147 = load ptr, ptr %16, align 8
  %148 = load i32, ptr %15, align 4
  %149 = add nsw i32 %148, 1
  %150 = sext i32 %149 to i64
  %151 = getelementptr inbounds i8, ptr %147, i64 %150
  %152 = load i8, ptr %151, align 1
  %153 = zext i8 %152 to i32
  %154 = icmp eq i32 %146, %153
  br i1 %154, label %155, label %171

155:                                              ; preds = %140
  %156 = load ptr, ptr %16, align 8
  %157 = load i32, ptr %15, align 4
  %158 = sext i32 %157 to i64
  %159 = getelementptr inbounds i8, ptr %156, i64 %158
  %160 = load i8, ptr %159, align 1
  %161 = zext i8 %160 to i32
  %162 = load ptr, ptr %16, align 8
  %163 = load i32, ptr %15, align 4
  %164 = add nsw i32 %163, 2
  %165 = sext i32 %164 to i64
  %166 = getelementptr inbounds i8, ptr %162, i64 %165
  %167 = load i8, ptr %166, align 1
  %168 = zext i8 %167 to i32
  %169 = icmp eq i32 %161, %168
  br i1 %169, label %170, label %171

170:                                              ; preds = %155
  br label %174

171:                                              ; preds = %155, %140
  %172 = load i32, ptr %15, align 4
  %173 = add nsw i32 %172, 1
  store i32 %173, ptr %15, align 4
  br label %135, !llvm.loop !57

174:                                              ; preds = %170, %135
  %175 = load i32, ptr %15, align 4
  %176 = add nsw i32 %175, 2
  %177 = load i32, ptr %7, align 4
  %178 = icmp sge i32 %176, %177
  br i1 %178, label %179, label %181

179:                                              ; preds = %174
  %180 = load i32, ptr %7, align 4
  store i32 %180, ptr %15, align 4
  br label %181

181:                                              ; preds = %179, %174
  br label %182

182:                                              ; preds = %193, %181
  %183 = load i32, ptr %13, align 4
  %184 = load i32, ptr %15, align 4
  %185 = icmp slt i32 %183, %184
  br i1 %185, label %186, label %203

186:                                              ; preds = %182
  %187 = load i32, ptr %15, align 4
  %188 = load i32, ptr %13, align 4
  %189 = sub nsw i32 %187, %188
  store i32 %189, ptr %17, align 4
  %190 = load i32, ptr %17, align 4
  %191 = icmp sgt i32 %190, 128
  br i1 %191, label %192, label %193

192:                                              ; preds = %186
  store i32 128, ptr %17, align 4
  br label %193

193:                                              ; preds = %192, %186
  %194 = load ptr, ptr %6, align 8
  %195 = load i32, ptr %17, align 4
  %196 = load ptr, ptr %16, align 8
  %197 = load i32, ptr %13, align 4
  %198 = sext i32 %197 to i64
  %199 = getelementptr inbounds i8, ptr %196, i64 %198
  call void @stbiw__write_dump_data(ptr noundef %194, i32 noundef %195, ptr noundef %199) #6
  %200 = load i32, ptr %17, align 4
  %201 = load i32, ptr %13, align 4
  %202 = add nsw i32 %201, %200
  store i32 %202, ptr %13, align 4
  br label %182, !llvm.loop !58

203:                                              ; preds = %182
  %204 = load i32, ptr %15, align 4
  %205 = add nsw i32 %204, 2
  %206 = load i32, ptr %7, align 4
  %207 = icmp slt i32 %205, %206
  br i1 %207, label %208, label %256

208:                                              ; preds = %203
  br label %209

209:                                              ; preds = %229, %208
  %210 = load i32, ptr %15, align 4
  %211 = load i32, ptr %7, align 4
  %212 = icmp slt i32 %210, %211
  br i1 %212, label %213, label %227

213:                                              ; preds = %209
  %214 = load ptr, ptr %16, align 8
  %215 = load i32, ptr %15, align 4
  %216 = sext i32 %215 to i64
  %217 = getelementptr inbounds i8, ptr %214, i64 %216
  %218 = load i8, ptr %217, align 1
  %219 = zext i8 %218 to i32
  %220 = load ptr, ptr %16, align 8
  %221 = load i32, ptr %13, align 4
  %222 = sext i32 %221 to i64
  %223 = getelementptr inbounds i8, ptr %220, i64 %222
  %224 = load i8, ptr %223, align 1
  %225 = zext i8 %224 to i32
  %226 = icmp eq i32 %219, %225
  br label %227

227:                                              ; preds = %213, %209
  %228 = phi i1 [ false, %209 ], [ %226, %213 ]
  br i1 %228, label %229, label %232

229:                                              ; preds = %227
  %230 = load i32, ptr %15, align 4
  %231 = add nsw i32 %230, 1
  store i32 %231, ptr %15, align 4
  br label %209, !llvm.loop !59

232:                                              ; preds = %227
  br label %233

233:                                              ; preds = %244, %232
  %234 = load i32, ptr %13, align 4
  %235 = load i32, ptr %15, align 4
  %236 = icmp slt i32 %234, %235
  br i1 %236, label %237, label %255

237:                                              ; preds = %233
  %238 = load i32, ptr %15, align 4
  %239 = load i32, ptr %13, align 4
  %240 = sub nsw i32 %238, %239
  store i32 %240, ptr %18, align 4
  %241 = load i32, ptr %18, align 4
  %242 = icmp sgt i32 %241, 127
  br i1 %242, label %243, label %244

243:                                              ; preds = %237
  store i32 127, ptr %18, align 4
  br label %244

244:                                              ; preds = %243, %237
  %245 = load ptr, ptr %6, align 8
  %246 = load i32, ptr %18, align 4
  %247 = load ptr, ptr %16, align 8
  %248 = load i32, ptr %13, align 4
  %249 = sext i32 %248 to i64
  %250 = getelementptr inbounds i8, ptr %247, i64 %249
  %251 = load i8, ptr %250, align 1
  call void @stbiw__write_run_data(ptr noundef %245, i32 noundef %246, i8 noundef zeroext %251) #6
  %252 = load i32, ptr %18, align 4
  %253 = load i32, ptr %13, align 4
  %254 = add nsw i32 %253, %252
  store i32 %254, ptr %13, align 4
  br label %233, !llvm.loop !60

255:                                              ; preds = %233
  br label %256

256:                                              ; preds = %255, %203
  br label %129, !llvm.loop !61

257:                                              ; preds = %129
  br label %258

258:                                              ; preds = %257
  %259 = load i32, ptr %14, align 4
  %260 = add nsw i32 %259, 1
  store i32 %260, ptr %14, align 4
  br label %119, !llvm.loop !62

261:                                              ; preds = %119
  br label %262

262:                                              ; preds = %261, %57
  ret void
}

; Function Attrs: nocallback nofree nounwind willreturn memory(argmem: write)
declare void @llvm.memset.p0.i64(ptr nocapture writeonly, i8, i64, i1 immarg) #4

; Function Attrs: noinline nounwind optnone uwtable
define internal void @stbiw__linear_to_rgbe(ptr noundef %0, ptr noundef %1, i32 noundef %2) #0 {
  %4 = alloca ptr, align 8
  %5 = alloca ptr, align 8
  %6 = alloca i32, align 4
  %7 = alloca i32, align 4
  %8 = alloca float, align 4
  %9 = alloca float, align 4
  %10 = alloca float, align 4
  %11 = alloca float, align 4
  %12 = alloca float, align 4
  store ptr %0, ptr %4, align 8
  store ptr %1, ptr %5, align 8
  store i32 %2, ptr %6, align 4
  %13 = load i32, ptr %6, align 4
  %14 = icmp sge i32 %13, 3
  br i1 %14, label %15, label %43

15:                                               ; preds = %3
  %16 = load ptr, ptr %5, align 8
  %17 = getelementptr inbounds float, ptr %16, i64 0
  %18 = load float, ptr %17, align 4
  store float %18, ptr %8, align 4
  %19 = load ptr, ptr %5, align 8
  %20 = getelementptr inbounds float, ptr %19, i64 1
  %21 = load float, ptr %20, align 4
  store float %21, ptr %9, align 4
  %22 = load ptr, ptr %5, align 8
  %23 = getelementptr inbounds float, ptr %22, i64 2
  %24 = load float, ptr %23, align 4
  store float %24, ptr %10, align 4
  %25 = load float, ptr %8, align 4
  %26 = load float, ptr %9, align 4
  %27 = fcmp ogt float %25, %26
  br i1 %27, label %28, label %30

28:                                               ; preds = %15
  %29 = load float, ptr %8, align 4
  br label %32

30:                                               ; preds = %15
  %31 = load float, ptr %9, align 4
  br label %32

32:                                               ; preds = %30, %28
  %33 = phi float [ %29, %28 ], [ %31, %30 ]
  store float %33, ptr %11, align 4
  %34 = load float, ptr %11, align 4
  %35 = load float, ptr %10, align 4
  %36 = fcmp ogt float %34, %35
  br i1 %36, label %37, label %39

37:                                               ; preds = %32
  %38 = load float, ptr %11, align 4
  br label %41

39:                                               ; preds = %32
  %40 = load float, ptr %10, align 4
  br label %41

41:                                               ; preds = %39, %37
  %42 = phi float [ %38, %37 ], [ %40, %39 ]
  store float %42, ptr %11, align 4
  br label %47

43:                                               ; preds = %3
  %44 = load ptr, ptr %5, align 8
  %45 = getelementptr inbounds float, ptr %44, i64 0
  %46 = load float, ptr %45, align 4
  store float %46, ptr %11, align 4
  store float %46, ptr %10, align 4
  store float %46, ptr %9, align 4
  store float %46, ptr %8, align 4
  br label %47

47:                                               ; preds = %43, %41
  %48 = load float, ptr %11, align 4
  %49 = fcmp oge float %48, 0x47EFFFFFE0000000
  br i1 %49, label %50, label %72

50:                                               ; preds = %47
  %51 = load float, ptr %8, align 4
  %52 = fcmp olt float %51, 0x47EFFFFFE0000000
  br i1 %52, label %53, label %55

53:                                               ; preds = %50
  %54 = load float, ptr %8, align 4
  br label %56

55:                                               ; preds = %50
  br label %56

56:                                               ; preds = %55, %53
  %57 = phi float [ %54, %53 ], [ 0x47EFFFFFE0000000, %55 ]
  store float %57, ptr %8, align 4
  %58 = load float, ptr %9, align 4
  %59 = fcmp olt float %58, 0x47EFFFFFE0000000
  br i1 %59, label %60, label %62

60:                                               ; preds = %56
  %61 = load float, ptr %9, align 4
  br label %63

62:                                               ; preds = %56
  br label %63

63:                                               ; preds = %62, %60
  %64 = phi float [ %61, %60 ], [ 0x47EFFFFFE0000000, %62 ]
  store float %64, ptr %9, align 4
  %65 = load float, ptr %10, align 4
  %66 = fcmp olt float %65, 0x47EFFFFFE0000000
  br i1 %66, label %67, label %69

67:                                               ; preds = %63
  %68 = load float, ptr %10, align 4
  br label %70

69:                                               ; preds = %63
  br label %70

70:                                               ; preds = %69, %67
  %71 = phi float [ %68, %67 ], [ 0x47EFFFFFE0000000, %69 ]
  store float %71, ptr %10, align 4
  store float 0x47EFFFFFE0000000, ptr %11, align 4
  br label %72

72:                                               ; preds = %70, %47
  %73 = load float, ptr %11, align 4
  %74 = fcmp ole float %73, 0x3949F623E0000000
  br i1 %74, label %75, label %84

75:                                               ; preds = %72
  %76 = load ptr, ptr %4, align 8
  %77 = getelementptr inbounds i8, ptr %76, i64 3
  store i8 0, ptr %77, align 1
  %78 = load ptr, ptr %4, align 8
  %79 = getelementptr inbounds i8, ptr %78, i64 2
  store i8 0, ptr %79, align 1
  %80 = load ptr, ptr %4, align 8
  %81 = getelementptr inbounds i8, ptr %80, i64 1
  store i8 0, ptr %81, align 1
  %82 = load ptr, ptr %4, align 8
  %83 = getelementptr inbounds i8, ptr %82, i64 0
  store i8 0, ptr %83, align 1
  br label %133

84:                                               ; preds = %72
  %85 = load float, ptr %11, align 4
  %86 = fpext float %85 to double
  %87 = call double @frexp(double noundef %86, ptr noundef %7) #6
  %88 = fmul double %87, 2.560000e+02
  %89 = fptrunc double %88 to float
  %90 = load float, ptr %11, align 4
  %91 = fdiv float %89, %90
  store float %91, ptr %12, align 4
  %92 = load float, ptr %8, align 4
  %93 = fcmp ogt float %92, 0.000000e+00
  br i1 %93, label %94, label %98

94:                                               ; preds = %84
  %95 = load float, ptr %8, align 4
  %96 = load float, ptr %12, align 4
  %97 = fmul float %95, %96
  br label %99

98:                                               ; preds = %84
  br label %99

99:                                               ; preds = %98, %94
  %100 = phi float [ %97, %94 ], [ 0.000000e+00, %98 ]
  %101 = fptoui float %100 to i8
  %102 = load ptr, ptr %4, align 8
  %103 = getelementptr inbounds i8, ptr %102, i64 0
  store i8 %101, ptr %103, align 1
  %104 = load float, ptr %9, align 4
  %105 = fcmp ogt float %104, 0.000000e+00
  br i1 %105, label %106, label %110

106:                                              ; preds = %99
  %107 = load float, ptr %9, align 4
  %108 = load float, ptr %12, align 4
  %109 = fmul float %107, %108
  br label %111

110:                                              ; preds = %99
  br label %111

111:                                              ; preds = %110, %106
  %112 = phi float [ %109, %106 ], [ 0.000000e+00, %110 ]
  %113 = fptoui float %112 to i8
  %114 = load ptr, ptr %4, align 8
  %115 = getelementptr inbounds i8, ptr %114, i64 1
  store i8 %113, ptr %115, align 1
  %116 = load float, ptr %10, align 4
  %117 = fcmp ogt float %116, 0.000000e+00
  br i1 %117, label %118, label %122

118:                                              ; preds = %111
  %119 = load float, ptr %10, align 4
  %120 = load float, ptr %12, align 4
  %121 = fmul float %119, %120
  br label %123

122:                                              ; preds = %111
  br label %123

123:                                              ; preds = %122, %118
  %124 = phi float [ %121, %118 ], [ 0.000000e+00, %122 ]
  %125 = fptoui float %124 to i8
  %126 = load ptr, ptr %4, align 8
  %127 = getelementptr inbounds i8, ptr %126, i64 2
  store i8 %125, ptr %127, align 1
  %128 = load i32, ptr %7, align 4
  %129 = add nsw i32 %128, 128
  %130 = trunc i32 %129 to i8
  %131 = load ptr, ptr %4, align 8
  %132 = getelementptr inbounds i8, ptr %131, i64 3
  store i8 %130, ptr %132, align 1
  br label %133

133:                                              ; preds = %123, %75
  ret void
}

; Function Attrs: noinline nounwind optnone uwtable
define internal void @stbiw__write_dump_data(ptr noundef %0, i32 noundef %1, ptr noundef %2) #0 {
  %4 = alloca ptr, align 8
  %5 = alloca i32, align 4
  %6 = alloca ptr, align 8
  %7 = alloca i8, align 1
  store ptr %0, ptr %4, align 8
  store i32 %1, ptr %5, align 4
  store ptr %2, ptr %6, align 8
  %8 = load i32, ptr %5, align 4
  %9 = and i32 %8, 255
  %10 = trunc i32 %9 to i8
  store i8 %10, ptr %7, align 1
  %11 = load ptr, ptr %4, align 8
  %12 = getelementptr inbounds %struct.stbi__write_context, ptr %11, i32 0, i32 0
  %13 = load ptr, ptr %12, align 8
  %14 = load ptr, ptr %4, align 8
  %15 = getelementptr inbounds %struct.stbi__write_context, ptr %14, i32 0, i32 1
  %16 = load ptr, ptr %15, align 8
  call void %13(ptr noundef %16, ptr noundef %7, i32 noundef 1) #6
  %17 = load ptr, ptr %4, align 8
  %18 = getelementptr inbounds %struct.stbi__write_context, ptr %17, i32 0, i32 0
  %19 = load ptr, ptr %18, align 8
  %20 = load ptr, ptr %4, align 8
  %21 = getelementptr inbounds %struct.stbi__write_context, ptr %20, i32 0, i32 1
  %22 = load ptr, ptr %21, align 8
  %23 = load ptr, ptr %6, align 8
  %24 = load i32, ptr %5, align 4
  call void %19(ptr noundef %22, ptr noundef %23, i32 noundef %24) #6
  ret void
}

; Function Attrs: noinline nounwind optnone uwtable
define internal void @stbiw__write_run_data(ptr noundef %0, i32 noundef %1, i8 noundef zeroext %2) #0 {
  %4 = alloca ptr, align 8
  %5 = alloca i32, align 4
  %6 = alloca i8, align 1
  %7 = alloca i8, align 1
  store ptr %0, ptr %4, align 8
  store i32 %1, ptr %5, align 4
  store i8 %2, ptr %6, align 1
  %8 = load i32, ptr %5, align 4
  %9 = add nsw i32 %8, 128
  %10 = and i32 %9, 255
  %11 = trunc i32 %10 to i8
  store i8 %11, ptr %7, align 1
  %12 = load ptr, ptr %4, align 8
  %13 = getelementptr inbounds %struct.stbi__write_context, ptr %12, i32 0, i32 0
  %14 = load ptr, ptr %13, align 8
  %15 = load ptr, ptr %4, align 8
  %16 = getelementptr inbounds %struct.stbi__write_context, ptr %15, i32 0, i32 1
  %17 = load ptr, ptr %16, align 8
  call void %14(ptr noundef %17, ptr noundef %7, i32 noundef 1) #6
  %18 = load ptr, ptr %4, align 8
  %19 = getelementptr inbounds %struct.stbi__write_context, ptr %18, i32 0, i32 0
  %20 = load ptr, ptr %19, align 8
  %21 = load ptr, ptr %4, align 8
  %22 = getelementptr inbounds %struct.stbi__write_context, ptr %21, i32 0, i32 1
  %23 = load ptr, ptr %22, align 8
  call void %20(ptr noundef %23, ptr noundef %6, i32 noundef 1) #6
  ret void
}

declare dso_local double @frexp(double noundef, ptr noundef) #1

declare dso_local ptr @realloc(ptr noundef, i64 noundef) #1

; Function Attrs: noinline nounwind optnone uwtable
define internal i32 @stbiw__addsizes_valid(i32 noundef %0, i32 noundef %1) #0 {
  %3 = alloca i32, align 4
  %4 = alloca i32, align 4
  %5 = alloca i32, align 4
  store i32 %0, ptr %4, align 4
  store i32 %1, ptr %5, align 4
  %6 = load i32, ptr %5, align 4
  %7 = icmp slt i32 %6, 0
  br i1 %7, label %8, label %9

8:                                                ; preds = %2
  store i32 0, ptr %3, align 4
  br label %15

9:                                                ; preds = %2
  %10 = load i32, ptr %4, align 4
  %11 = load i32, ptr %5, align 4
  %12 = sub nsw i32 2147483647, %11
  %13 = icmp sle i32 %10, %12
  %14 = zext i1 %13 to i32
  store i32 %14, ptr %3, align 4
  br label %15

15:                                               ; preds = %9, %8
  %16 = load i32, ptr %3, align 4
  ret i32 %16
}

; Function Attrs: noinline nounwind optnone uwtable
define internal zeroext i8 @stbiw__paeth(i32 noundef %0, i32 noundef %1, i32 noundef %2) #0 {
  %4 = alloca i8, align 1
  %5 = alloca i32, align 4
  %6 = alloca i32, align 4
  %7 = alloca i32, align 4
  %8 = alloca i32, align 4
  %9 = alloca i32, align 4
  %10 = alloca i32, align 4
  %11 = alloca i32, align 4
  store i32 %0, ptr %5, align 4
  store i32 %1, ptr %6, align 4
  store i32 %2, ptr %7, align 4
  %12 = load i32, ptr %5, align 4
  %13 = load i32, ptr %6, align 4
  %14 = add nsw i32 %12, %13
  %15 = load i32, ptr %7, align 4
  %16 = sub nsw i32 %14, %15
  store i32 %16, ptr %8, align 4
  %17 = load i32, ptr %8, align 4
  %18 = load i32, ptr %5, align 4
  %19 = sub nsw i32 %17, %18
  %20 = call i32 @abs(i32 noundef %19) #6
  store i32 %20, ptr %9, align 4
  %21 = load i32, ptr %8, align 4
  %22 = load i32, ptr %6, align 4
  %23 = sub nsw i32 %21, %22
  %24 = call i32 @abs(i32 noundef %23) #6
  store i32 %24, ptr %10, align 4
  %25 = load i32, ptr %8, align 4
  %26 = load i32, ptr %7, align 4
  %27 = sub nsw i32 %25, %26
  %28 = call i32 @abs(i32 noundef %27) #6
  store i32 %28, ptr %11, align 4
  %29 = load i32, ptr %9, align 4
  %30 = load i32, ptr %10, align 4
  %31 = icmp sle i32 %29, %30
  br i1 %31, label %32, label %40

32:                                               ; preds = %3
  %33 = load i32, ptr %9, align 4
  %34 = load i32, ptr %11, align 4
  %35 = icmp sle i32 %33, %34
  br i1 %35, label %36, label %40

36:                                               ; preds = %32
  %37 = load i32, ptr %5, align 4
  %38 = and i32 %37, 255
  %39 = trunc i32 %38 to i8
  store i8 %39, ptr %4, align 1
  br label %52

40:                                               ; preds = %32, %3
  %41 = load i32, ptr %10, align 4
  %42 = load i32, ptr %11, align 4
  %43 = icmp sle i32 %41, %42
  br i1 %43, label %44, label %48

44:                                               ; preds = %40
  %45 = load i32, ptr %6, align 4
  %46 = and i32 %45, 255
  %47 = trunc i32 %46 to i8
  store i8 %47, ptr %4, align 1
  br label %52

48:                                               ; preds = %40
  %49 = load i32, ptr %7, align 4
  %50 = and i32 %49, 255
  %51 = trunc i32 %50 to i8
  store i8 %51, ptr %4, align 1
  br label %52

52:                                               ; preds = %48, %44, %36
  %53 = load i8, ptr %4, align 1
  ret i8 %53
}

; Function Attrs: noinline nounwind optnone uwtable
define internal i32 @stbiw__crc32(ptr noundef %0, i32 noundef %1) #0 {
  %3 = alloca ptr, align 8
  %4 = alloca i32, align 4
  %5 = alloca i32, align 4
  %6 = alloca i32, align 4
  store ptr %0, ptr %3, align 8
  store i32 %1, ptr %4, align 4
  store i32 -1, ptr %5, align 4
  store i32 0, ptr %6, align 4
  br label %7

7:                                                ; preds = %27, %2
  %8 = load i32, ptr %6, align 4
  %9 = load i32, ptr %4, align 4
  %10 = icmp slt i32 %8, %9
  br i1 %10, label %11, label %30

11:                                               ; preds = %7
  %12 = load i32, ptr %5, align 4
  %13 = lshr i32 %12, 8
  %14 = load ptr, ptr %3, align 8
  %15 = load i32, ptr %6, align 4
  %16 = sext i32 %15 to i64
  %17 = getelementptr inbounds i8, ptr %14, i64 %16
  %18 = load i8, ptr %17, align 1
  %19 = zext i8 %18 to i32
  %20 = load i32, ptr %5, align 4
  %21 = and i32 %20, 255
  %22 = xor i32 %19, %21
  %23 = zext i32 %22 to i64
  %24 = getelementptr inbounds [256 x i32], ptr @stbiw__crc32.crc_table, i64 0, i64 %23
  %25 = load i32, ptr %24, align 4
  %26 = xor i32 %13, %25
  store i32 %26, ptr %5, align 4
  br label %27

27:                                               ; preds = %11
  %28 = load i32, ptr %6, align 4
  %29 = add nsw i32 %28, 1
  store i32 %29, ptr %6, align 4
  br label %7, !llvm.loop !63

30:                                               ; preds = %7
  %31 = load i32, ptr %5, align 4
  %32 = xor i32 %31, -1
  ret i32 %32
}

declare dso_local ptr @fopen(ptr noundef, ptr noundef) #1

; Function Attrs: noinline nounwind optnone uwtable
define internal void @stbiw__putc(ptr noundef %0, i8 noundef zeroext %1) #0 {
  %3 = alloca ptr, align 8
  %4 = alloca i8, align 1
  store ptr %0, ptr %3, align 8
  store i8 %1, ptr %4, align 1
  %5 = load ptr, ptr %3, align 8
  %6 = getelementptr inbounds %struct.stbi__write_context, ptr %5, i32 0, i32 0
  %7 = load ptr, ptr %6, align 8
  %8 = load ptr, ptr %3, align 8
  %9 = getelementptr inbounds %struct.stbi__write_context, ptr %8, i32 0, i32 1
  %10 = load ptr, ptr %9, align 8
  call void %7(ptr noundef %10, ptr noundef %4, i32 noundef 1) #6
  ret void
}

; Function Attrs: nocallback nofree nosync nounwind speculatable willreturn memory(none)
declare float @llvm.fmuladd.f32(float, float, float) #5

; Function Attrs: noinline nounwind optnone uwtable
define internal i32 @stbiw__jpg_processDU(ptr noundef %0, ptr noundef %1, ptr noundef %2, ptr noundef %3, i32 noundef %4, ptr noundef %5, i32 noundef %6, ptr noundef %7, ptr noundef %8) #0 {
  %10 = alloca i32, align 4
  %11 = alloca ptr, align 8
  %12 = alloca ptr, align 8
  %13 = alloca ptr, align 8
  %14 = alloca ptr, align 8
  %15 = alloca i32, align 4
  %16 = alloca ptr, align 8
  %17 = alloca i32, align 4
  %18 = alloca ptr, align 8
  %19 = alloca ptr, align 8
  %20 = alloca [2 x i16], align 2
  %21 = alloca [2 x i16], align 2
  %22 = alloca i32, align 4
  %23 = alloca i32, align 4
  %24 = alloca i32, align 4
  %25 = alloca i32, align 4
  %26 = alloca i32, align 4
  %27 = alloca i32, align 4
  %28 = alloca i32, align 4
  %29 = alloca i32, align 4
  %30 = alloca [64 x i32], align 16
  %31 = alloca float, align 4
  %32 = alloca [2 x i16], align 2
  %33 = alloca i32, align 4
  %34 = alloca i32, align 4
  %35 = alloca [2 x i16], align 2
  %36 = alloca i32, align 4
  %37 = alloca i32, align 4
  store ptr %0, ptr %11, align 8
  store ptr %1, ptr %12, align 8
  store ptr %2, ptr %13, align 8
  store ptr %3, ptr %14, align 8
  store i32 %4, ptr %15, align 4
  store ptr %5, ptr %16, align 8
  store i32 %6, ptr %17, align 4
  store ptr %7, ptr %18, align 8
  store ptr %8, ptr %19, align 8
  %38 = load ptr, ptr %19, align 8
  %39 = getelementptr inbounds [2 x i16], ptr %38, i64 0
  %40 = getelementptr inbounds [2 x i16], ptr %39, i64 0, i64 0
  %41 = load i16, ptr %40, align 2
  store i16 %41, ptr %20, align 2
  %42 = getelementptr inbounds i16, ptr %20, i64 1
  %43 = load ptr, ptr %19, align 8
  %44 = getelementptr inbounds [2 x i16], ptr %43, i64 0
  %45 = getelementptr inbounds [2 x i16], ptr %44, i64 0, i64 1
  %46 = load i16, ptr %45, align 2
  store i16 %46, ptr %42, align 2
  %47 = load ptr, ptr %19, align 8
  %48 = getelementptr inbounds [2 x i16], ptr %47, i64 240
  %49 = getelementptr inbounds [2 x i16], ptr %48, i64 0, i64 0
  %50 = load i16, ptr %49, align 2
  store i16 %50, ptr %21, align 2
  %51 = getelementptr inbounds i16, ptr %21, i64 1
  %52 = load ptr, ptr %19, align 8
  %53 = getelementptr inbounds [2 x i16], ptr %52, i64 240
  %54 = getelementptr inbounds [2 x i16], ptr %53, i64 0, i64 1
  %55 = load i16, ptr %54, align 2
  store i16 %55, ptr %51, align 2
  store i32 0, ptr %22, align 4
  %56 = load i32, ptr %15, align 4
  %57 = mul nsw i32 %56, 8
  store i32 %57, ptr %25, align 4
  br label %58

58:                                               ; preds = %102, %9
  %59 = load i32, ptr %22, align 4
  %60 = load i32, ptr %25, align 4
  %61 = icmp slt i32 %59, %60
  br i1 %61, label %62, label %106

62:                                               ; preds = %58
  %63 = load ptr, ptr %14, align 8
  %64 = load i32, ptr %22, align 4
  %65 = sext i32 %64 to i64
  %66 = getelementptr inbounds float, ptr %63, i64 %65
  %67 = load ptr, ptr %14, align 8
  %68 = load i32, ptr %22, align 4
  %69 = add nsw i32 %68, 1
  %70 = sext i32 %69 to i64
  %71 = getelementptr inbounds float, ptr %67, i64 %70
  %72 = load ptr, ptr %14, align 8
  %73 = load i32, ptr %22, align 4
  %74 = add nsw i32 %73, 2
  %75 = sext i32 %74 to i64
  %76 = getelementptr inbounds float, ptr %72, i64 %75
  %77 = load ptr, ptr %14, align 8
  %78 = load i32, ptr %22, align 4
  %79 = add nsw i32 %78, 3
  %80 = sext i32 %79 to i64
  %81 = getelementptr inbounds float, ptr %77, i64 %80
  %82 = load ptr, ptr %14, align 8
  %83 = load i32, ptr %22, align 4
  %84 = add nsw i32 %83, 4
  %85 = sext i32 %84 to i64
  %86 = getelementptr inbounds float, ptr %82, i64 %85
  %87 = load ptr, ptr %14, align 8
  %88 = load i32, ptr %22, align 4
  %89 = add nsw i32 %88, 5
  %90 = sext i32 %89 to i64
  %91 = getelementptr inbounds float, ptr %87, i64 %90
  %92 = load ptr, ptr %14, align 8
  %93 = load i32, ptr %22, align 4
  %94 = add nsw i32 %93, 6
  %95 = sext i32 %94 to i64
  %96 = getelementptr inbounds float, ptr %92, i64 %95
  %97 = load ptr, ptr %14, align 8
  %98 = load i32, ptr %22, align 4
  %99 = add nsw i32 %98, 7
  %100 = sext i32 %99 to i64
  %101 = getelementptr inbounds float, ptr %97, i64 %100
  call void @stbiw__jpg_DCT(ptr noundef %66, ptr noundef %71, ptr noundef %76, ptr noundef %81, ptr noundef %86, ptr noundef %91, ptr noundef %96, ptr noundef %101) #6
  br label %102

102:                                              ; preds = %62
  %103 = load i32, ptr %15, align 4
  %104 = load i32, ptr %22, align 4
  %105 = add nsw i32 %104, %103
  store i32 %105, ptr %22, align 4
  br label %58, !llvm.loop !64

106:                                              ; preds = %58
  store i32 0, ptr %22, align 4
  br label %107

107:                                              ; preds = %163, %106
  %108 = load i32, ptr %22, align 4
  %109 = icmp slt i32 %108, 8
  br i1 %109, label %110, label %166

110:                                              ; preds = %107
  %111 = load ptr, ptr %14, align 8
  %112 = load i32, ptr %22, align 4
  %113 = sext i32 %112 to i64
  %114 = getelementptr inbounds float, ptr %111, i64 %113
  %115 = load ptr, ptr %14, align 8
  %116 = load i32, ptr %22, align 4
  %117 = load i32, ptr %15, align 4
  %118 = add nsw i32 %116, %117
  %119 = sext i32 %118 to i64
  %120 = getelementptr inbounds float, ptr %115, i64 %119
  %121 = load ptr, ptr %14, align 8
  %122 = load i32, ptr %22, align 4
  %123 = load i32, ptr %15, align 4
  %124 = mul nsw i32 %123, 2
  %125 = add nsw i32 %122, %124
  %126 = sext i32 %125 to i64
  %127 = getelementptr inbounds float, ptr %121, i64 %126
  %128 = load ptr, ptr %14, align 8
  %129 = load i32, ptr %22, align 4
  %130 = load i32, ptr %15, align 4
  %131 = mul nsw i32 %130, 3
  %132 = add nsw i32 %129, %131
  %133 = sext i32 %132 to i64
  %134 = getelementptr inbounds float, ptr %128, i64 %133
  %135 = load ptr, ptr %14, align 8
  %136 = load i32, ptr %22, align 4
  %137 = load i32, ptr %15, align 4
  %138 = mul nsw i32 %137, 4
  %139 = add nsw i32 %136, %138
  %140 = sext i32 %139 to i64
  %141 = getelementptr inbounds float, ptr %135, i64 %140
  %142 = load ptr, ptr %14, align 8
  %143 = load i32, ptr %22, align 4
  %144 = load i32, ptr %15, align 4
  %145 = mul nsw i32 %144, 5
  %146 = add nsw i32 %143, %145
  %147 = sext i32 %146 to i64
  %148 = getelementptr inbounds float, ptr %142, i64 %147
  %149 = load ptr, ptr %14, align 8
  %150 = load i32, ptr %22, align 4
  %151 = load i32, ptr %15, align 4
  %152 = mul nsw i32 %151, 6
  %153 = add nsw i32 %150, %152
  %154 = sext i32 %153 to i64
  %155 = getelementptr inbounds float, ptr %149, i64 %154
  %156 = load ptr, ptr %14, align 8
  %157 = load i32, ptr %22, align 4
  %158 = load i32, ptr %15, align 4
  %159 = mul nsw i32 %158, 7
  %160 = add nsw i32 %157, %159
  %161 = sext i32 %160 to i64
  %162 = getelementptr inbounds float, ptr %156, i64 %161
  call void @stbiw__jpg_DCT(ptr noundef %114, ptr noundef %120, ptr noundef %127, ptr noundef %134, ptr noundef %141, ptr noundef %148, ptr noundef %155, ptr noundef %162) #6
  br label %163

163:                                              ; preds = %110
  %164 = load i32, ptr %22, align 4
  %165 = add nsw i32 %164, 1
  store i32 %165, ptr %22, align 4
  br label %107, !llvm.loop !65

166:                                              ; preds = %107
  store i32 0, ptr %29, align 4
  store i32 0, ptr %24, align 4
  br label %167

167:                                              ; preds = %214, %166
  %168 = load i32, ptr %29, align 4
  %169 = icmp slt i32 %168, 8
  br i1 %169, label %170, label %217

170:                                              ; preds = %167
  store i32 0, ptr %28, align 4
  br label %171

171:                                              ; preds = %208, %170
  %172 = load i32, ptr %28, align 4
  %173 = icmp slt i32 %172, 8
  br i1 %173, label %174, label %213

174:                                              ; preds = %171
  %175 = load i32, ptr %29, align 4
  %176 = load i32, ptr %15, align 4
  %177 = mul nsw i32 %175, %176
  %178 = load i32, ptr %28, align 4
  %179 = add nsw i32 %177, %178
  store i32 %179, ptr %23, align 4
  %180 = load ptr, ptr %14, align 8
  %181 = load i32, ptr %23, align 4
  %182 = sext i32 %181 to i64
  %183 = getelementptr inbounds float, ptr %180, i64 %182
  %184 = load float, ptr %183, align 4
  %185 = load ptr, ptr %16, align 8
  %186 = load i32, ptr %24, align 4
  %187 = sext i32 %186 to i64
  %188 = getelementptr inbounds float, ptr %185, i64 %187
  %189 = load float, ptr %188, align 4
  %190 = fmul float %184, %189
  store float %190, ptr %31, align 4
  %191 = load float, ptr %31, align 4
  %192 = fcmp olt float %191, 0.000000e+00
  br i1 %192, label %193, label %196

193:                                              ; preds = %174
  %194 = load float, ptr %31, align 4
  %195 = fsub float %194, 5.000000e-01
  br label %199

196:                                              ; preds = %174
  %197 = load float, ptr %31, align 4
  %198 = fadd float %197, 5.000000e-01
  br label %199

199:                                              ; preds = %196, %193
  %200 = phi float [ %195, %193 ], [ %198, %196 ]
  %201 = fptosi float %200 to i32
  %202 = load i32, ptr %24, align 4
  %203 = sext i32 %202 to i64
  %204 = getelementptr inbounds [64 x i8], ptr @stbiw__jpg_ZigZag, i64 0, i64 %203
  %205 = load i8, ptr %204, align 1
  %206 = zext i8 %205 to i64
  %207 = getelementptr inbounds [64 x i32], ptr %30, i64 0, i64 %206
  store i32 %201, ptr %207, align 4
  br label %208

208:                                              ; preds = %199
  %209 = load i32, ptr %28, align 4
  %210 = add nsw i32 %209, 1
  store i32 %210, ptr %28, align 4
  %211 = load i32, ptr %24, align 4
  %212 = add nsw i32 %211, 1
  store i32 %212, ptr %24, align 4
  br label %171, !llvm.loop !66

213:                                              ; preds = %171
  br label %214

214:                                              ; preds = %213
  %215 = load i32, ptr %29, align 4
  %216 = add nsw i32 %215, 1
  store i32 %216, ptr %29, align 4
  br label %167, !llvm.loop !67

217:                                              ; preds = %167
  %218 = getelementptr inbounds [64 x i32], ptr %30, i64 0, i64 0
  %219 = load i32, ptr %218, align 16
  %220 = load i32, ptr %17, align 4
  %221 = sub nsw i32 %219, %220
  store i32 %221, ptr %26, align 4
  %222 = load i32, ptr %26, align 4
  %223 = icmp eq i32 %222, 0
  br i1 %223, label %224, label %231

224:                                              ; preds = %217
  %225 = load ptr, ptr %11, align 8
  %226 = load ptr, ptr %12, align 8
  %227 = load ptr, ptr %13, align 8
  %228 = load ptr, ptr %18, align 8
  %229 = getelementptr inbounds [2 x i16], ptr %228, i64 0
  %230 = getelementptr inbounds [2 x i16], ptr %229, i64 0, i64 0
  call void @stbiw__jpg_writeBits(ptr noundef %225, ptr noundef %226, ptr noundef %227, ptr noundef %230) #6
  br label %247

231:                                              ; preds = %217
  %232 = load i32, ptr %26, align 4
  %233 = getelementptr inbounds [2 x i16], ptr %32, i64 0, i64 0
  call void @stbiw__jpg_calcBits(i32 noundef %232, ptr noundef %233) #6
  %234 = load ptr, ptr %11, align 8
  %235 = load ptr, ptr %12, align 8
  %236 = load ptr, ptr %13, align 8
  %237 = load ptr, ptr %18, align 8
  %238 = getelementptr inbounds [2 x i16], ptr %32, i64 0, i64 1
  %239 = load i16, ptr %238, align 2
  %240 = zext i16 %239 to i64
  %241 = getelementptr inbounds [2 x i16], ptr %237, i64 %240
  %242 = getelementptr inbounds [2 x i16], ptr %241, i64 0, i64 0
  call void @stbiw__jpg_writeBits(ptr noundef %234, ptr noundef %235, ptr noundef %236, ptr noundef %242) #6
  %243 = load ptr, ptr %11, align 8
  %244 = load ptr, ptr %12, align 8
  %245 = load ptr, ptr %13, align 8
  %246 = getelementptr inbounds [2 x i16], ptr %32, i64 0, i64 0
  call void @stbiw__jpg_writeBits(ptr noundef %243, ptr noundef %244, ptr noundef %245, ptr noundef %246) #6
  br label %247

247:                                              ; preds = %231, %224
  store i32 63, ptr %27, align 4
  br label %248

248:                                              ; preds = %260, %247
  %249 = load i32, ptr %27, align 4
  %250 = icmp sgt i32 %249, 0
  br i1 %250, label %251, label %257

251:                                              ; preds = %248
  %252 = load i32, ptr %27, align 4
  %253 = sext i32 %252 to i64
  %254 = getelementptr inbounds [64 x i32], ptr %30, i64 0, i64 %253
  %255 = load i32, ptr %254, align 4
  %256 = icmp eq i32 %255, 0
  br label %257

257:                                              ; preds = %251, %248
  %258 = phi i1 [ false, %248 ], [ %256, %251 ]
  br i1 %258, label %259, label %263

259:                                              ; preds = %257
  br label %260

260:                                              ; preds = %259
  %261 = load i32, ptr %27, align 4
  %262 = add nsw i32 %261, -1
  store i32 %262, ptr %27, align 4
  br label %248, !llvm.loop !68

263:                                              ; preds = %257
  %264 = load i32, ptr %27, align 4
  %265 = icmp eq i32 %264, 0
  br i1 %265, label %266, label %273

266:                                              ; preds = %263
  %267 = load ptr, ptr %11, align 8
  %268 = load ptr, ptr %12, align 8
  %269 = load ptr, ptr %13, align 8
  %270 = getelementptr inbounds [2 x i16], ptr %20, i64 0, i64 0
  call void @stbiw__jpg_writeBits(ptr noundef %267, ptr noundef %268, ptr noundef %269, ptr noundef %270) #6
  %271 = getelementptr inbounds [64 x i32], ptr %30, i64 0, i64 0
  %272 = load i32, ptr %271, align 16
  store i32 %272, ptr %10, align 4
  br label %357

273:                                              ; preds = %263
  store i32 1, ptr %23, align 4
  br label %274

274:                                              ; preds = %343, %273
  %275 = load i32, ptr %23, align 4
  %276 = load i32, ptr %27, align 4
  %277 = icmp sle i32 %275, %276
  br i1 %277, label %278, label %346

278:                                              ; preds = %274
  %279 = load i32, ptr %23, align 4
  store i32 %279, ptr %33, align 4
  br label %280

280:                                              ; preds = %293, %278
  %281 = load i32, ptr %23, align 4
  %282 = sext i32 %281 to i64
  %283 = getelementptr inbounds [64 x i32], ptr %30, i64 0, i64 %282
  %284 = load i32, ptr %283, align 4
  %285 = icmp eq i32 %284, 0
  br i1 %285, label %286, label %290

286:                                              ; preds = %280
  %287 = load i32, ptr %23, align 4
  %288 = load i32, ptr %27, align 4
  %289 = icmp sle i32 %287, %288
  br label %290

290:                                              ; preds = %286, %280
  %291 = phi i1 [ false, %280 ], [ %289, %286 ]
  br i1 %291, label %292, label %296

292:                                              ; preds = %290
  br label %293

293:                                              ; preds = %292
  %294 = load i32, ptr %23, align 4
  %295 = add nsw i32 %294, 1
  store i32 %295, ptr %23, align 4
  br label %280, !llvm.loop !69

296:                                              ; preds = %290
  %297 = load i32, ptr %23, align 4
  %298 = load i32, ptr %33, align 4
  %299 = sub nsw i32 %297, %298
  store i32 %299, ptr %34, align 4
  %300 = load i32, ptr %34, align 4
  %301 = icmp sge i32 %300, 16
  br i1 %301, label %302, label %320

302:                                              ; preds = %296
  %303 = load i32, ptr %34, align 4
  %304 = ashr i32 %303, 4
  store i32 %304, ptr %36, align 4
  store i32 1, ptr %37, align 4
  br label %305

305:                                              ; preds = %314, %302
  %306 = load i32, ptr %37, align 4
  %307 = load i32, ptr %36, align 4
  %308 = icmp sle i32 %306, %307
  br i1 %308, label %309, label %317

309:                                              ; preds = %305
  %310 = load ptr, ptr %11, align 8
  %311 = load ptr, ptr %12, align 8
  %312 = load ptr, ptr %13, align 8
  %313 = getelementptr inbounds [2 x i16], ptr %21, i64 0, i64 0
  call void @stbiw__jpg_writeBits(ptr noundef %310, ptr noundef %311, ptr noundef %312, ptr noundef %313) #6
  br label %314

314:                                              ; preds = %309
  %315 = load i32, ptr %37, align 4
  %316 = add nsw i32 %315, 1
  store i32 %316, ptr %37, align 4
  br label %305, !llvm.loop !70

317:                                              ; preds = %305
  %318 = load i32, ptr %34, align 4
  %319 = and i32 %318, 15
  store i32 %319, ptr %34, align 4
  br label %320

320:                                              ; preds = %317, %296
  %321 = load i32, ptr %23, align 4
  %322 = sext i32 %321 to i64
  %323 = getelementptr inbounds [64 x i32], ptr %30, i64 0, i64 %322
  %324 = load i32, ptr %323, align 4
  %325 = getelementptr inbounds [2 x i16], ptr %35, i64 0, i64 0
  call void @stbiw__jpg_calcBits(i32 noundef %324, ptr noundef %325) #6
  %326 = load ptr, ptr %11, align 8
  %327 = load ptr, ptr %12, align 8
  %328 = load ptr, ptr %13, align 8
  %329 = load ptr, ptr %19, align 8
  %330 = load i32, ptr %34, align 4
  %331 = shl i32 %330, 4
  %332 = getelementptr inbounds [2 x i16], ptr %35, i64 0, i64 1
  %333 = load i16, ptr %332, align 2
  %334 = zext i16 %333 to i32
  %335 = add nsw i32 %331, %334
  %336 = sext i32 %335 to i64
  %337 = getelementptr inbounds [2 x i16], ptr %329, i64 %336
  %338 = getelementptr inbounds [2 x i16], ptr %337, i64 0, i64 0
  call void @stbiw__jpg_writeBits(ptr noundef %326, ptr noundef %327, ptr noundef %328, ptr noundef %338) #6
  %339 = load ptr, ptr %11, align 8
  %340 = load ptr, ptr %12, align 8
  %341 = load ptr, ptr %13, align 8
  %342 = getelementptr inbounds [2 x i16], ptr %35, i64 0, i64 0
  call void @stbiw__jpg_writeBits(ptr noundef %339, ptr noundef %340, ptr noundef %341, ptr noundef %342) #6
  br label %343

343:                                              ; preds = %320
  %344 = load i32, ptr %23, align 4
  %345 = add nsw i32 %344, 1
  store i32 %345, ptr %23, align 4
  br label %274, !llvm.loop !71

346:                                              ; preds = %274
  %347 = load i32, ptr %27, align 4
  %348 = icmp ne i32 %347, 63
  br i1 %348, label %349, label %354

349:                                              ; preds = %346
  %350 = load ptr, ptr %11, align 8
  %351 = load ptr, ptr %12, align 8
  %352 = load ptr, ptr %13, align 8
  %353 = getelementptr inbounds [2 x i16], ptr %20, i64 0, i64 0
  call void @stbiw__jpg_writeBits(ptr noundef %350, ptr noundef %351, ptr noundef %352, ptr noundef %353) #6
  br label %354

354:                                              ; preds = %349, %346
  %355 = getelementptr inbounds [64 x i32], ptr %30, i64 0, i64 0
  %356 = load i32, ptr %355, align 16
  store i32 %356, ptr %10, align 4
  br label %357

357:                                              ; preds = %354, %266
  %358 = load i32, ptr %10, align 4
  ret i32 %358
}

; Function Attrs: noinline nounwind optnone uwtable
define internal void @stbiw__jpg_writeBits(ptr noundef %0, ptr noundef %1, ptr noundef %2, ptr noundef %3) #0 {
  %5 = alloca ptr, align 8
  %6 = alloca ptr, align 8
  %7 = alloca ptr, align 8
  %8 = alloca ptr, align 8
  %9 = alloca i32, align 4
  %10 = alloca i32, align 4
  %11 = alloca i8, align 1
  store ptr %0, ptr %5, align 8
  store ptr %1, ptr %6, align 8
  store ptr %2, ptr %7, align 8
  store ptr %3, ptr %8, align 8
  %12 = load ptr, ptr %6, align 8
  %13 = load i32, ptr %12, align 4
  store i32 %13, ptr %9, align 4
  %14 = load ptr, ptr %7, align 8
  %15 = load i32, ptr %14, align 4
  store i32 %15, ptr %10, align 4
  %16 = load ptr, ptr %8, align 8
  %17 = getelementptr inbounds i16, ptr %16, i64 1
  %18 = load i16, ptr %17, align 2
  %19 = zext i16 %18 to i32
  %20 = load i32, ptr %10, align 4
  %21 = add nsw i32 %20, %19
  store i32 %21, ptr %10, align 4
  %22 = load ptr, ptr %8, align 8
  %23 = getelementptr inbounds i16, ptr %22, i64 0
  %24 = load i16, ptr %23, align 2
  %25 = zext i16 %24 to i32
  %26 = load i32, ptr %10, align 4
  %27 = sub nsw i32 24, %26
  %28 = shl i32 %25, %27
  %29 = load i32, ptr %9, align 4
  %30 = or i32 %29, %28
  store i32 %30, ptr %9, align 4
  br label %31

31:                                               ; preds = %46, %4
  %32 = load i32, ptr %10, align 4
  %33 = icmp sge i32 %32, 8
  br i1 %33, label %34, label %51

34:                                               ; preds = %31
  %35 = load i32, ptr %9, align 4
  %36 = lshr i32 %35, 16
  %37 = and i32 %36, 255
  %38 = trunc i32 %37 to i8
  store i8 %38, ptr %11, align 1
  %39 = load ptr, ptr %5, align 8
  %40 = load i8, ptr %11, align 1
  call void @stbiw__putc(ptr noundef %39, i8 noundef zeroext %40) #6
  %41 = load i8, ptr %11, align 1
  %42 = zext i8 %41 to i32
  %43 = icmp eq i32 %42, 255
  br i1 %43, label %44, label %46

44:                                               ; preds = %34
  %45 = load ptr, ptr %5, align 8
  call void @stbiw__putc(ptr noundef %45, i8 noundef zeroext 0) #6
  br label %46

46:                                               ; preds = %44, %34
  %47 = load i32, ptr %9, align 4
  %48 = shl i32 %47, 8
  store i32 %48, ptr %9, align 4
  %49 = load i32, ptr %10, align 4
  %50 = sub nsw i32 %49, 8
  store i32 %50, ptr %10, align 4
  br label %31, !llvm.loop !72

51:                                               ; preds = %31
  %52 = load i32, ptr %9, align 4
  %53 = load ptr, ptr %6, align 8
  store i32 %52, ptr %53, align 4
  %54 = load i32, ptr %10, align 4
  %55 = load ptr, ptr %7, align 8
  store i32 %54, ptr %55, align 4
  ret void
}

; Function Attrs: noinline nounwind optnone uwtable
define internal void @stbiw__jpg_DCT(ptr noundef %0, ptr noundef %1, ptr noundef %2, ptr noundef %3, ptr noundef %4, ptr noundef %5, ptr noundef %6, ptr noundef %7) #0 {
  %9 = alloca ptr, align 8
  %10 = alloca ptr, align 8
  %11 = alloca ptr, align 8
  %12 = alloca ptr, align 8
  %13 = alloca ptr, align 8
  %14 = alloca ptr, align 8
  %15 = alloca ptr, align 8
  %16 = alloca ptr, align 8
  %17 = alloca float, align 4
  %18 = alloca float, align 4
  %19 = alloca float, align 4
  %20 = alloca float, align 4
  %21 = alloca float, align 4
  %22 = alloca float, align 4
  %23 = alloca float, align 4
  %24 = alloca float, align 4
  %25 = alloca float, align 4
  %26 = alloca float, align 4
  %27 = alloca float, align 4
  %28 = alloca float, align 4
  %29 = alloca float, align 4
  %30 = alloca float, align 4
  %31 = alloca float, align 4
  %32 = alloca float, align 4
  %33 = alloca float, align 4
  %34 = alloca float, align 4
  %35 = alloca float, align 4
  %36 = alloca float, align 4
  %37 = alloca float, align 4
  %38 = alloca float, align 4
  %39 = alloca float, align 4
  %40 = alloca float, align 4
  %41 = alloca float, align 4
  %42 = alloca float, align 4
  %43 = alloca float, align 4
  store ptr %0, ptr %9, align 8
  store ptr %1, ptr %10, align 8
  store ptr %2, ptr %11, align 8
  store ptr %3, ptr %12, align 8
  store ptr %4, ptr %13, align 8
  store ptr %5, ptr %14, align 8
  store ptr %6, ptr %15, align 8
  store ptr %7, ptr %16, align 8
  %44 = load ptr, ptr %9, align 8
  %45 = load float, ptr %44, align 4
  store float %45, ptr %17, align 4
  %46 = load ptr, ptr %10, align 8
  %47 = load float, ptr %46, align 4
  store float %47, ptr %18, align 4
  %48 = load ptr, ptr %11, align 8
  %49 = load float, ptr %48, align 4
  store float %49, ptr %19, align 4
  %50 = load ptr, ptr %12, align 8
  %51 = load float, ptr %50, align 4
  store float %51, ptr %20, align 4
  %52 = load ptr, ptr %13, align 8
  %53 = load float, ptr %52, align 4
  store float %53, ptr %21, align 4
  %54 = load ptr, ptr %14, align 8
  %55 = load float, ptr %54, align 4
  store float %55, ptr %22, align 4
  %56 = load ptr, ptr %15, align 8
  %57 = load float, ptr %56, align 4
  store float %57, ptr %23, align 4
  %58 = load ptr, ptr %16, align 8
  %59 = load float, ptr %58, align 4
  store float %59, ptr %24, align 4
  %60 = load float, ptr %17, align 4
  %61 = load float, ptr %24, align 4
  %62 = fadd float %60, %61
  store float %62, ptr %32, align 4
  %63 = load float, ptr %17, align 4
  %64 = load float, ptr %24, align 4
  %65 = fsub float %63, %64
  store float %65, ptr %33, align 4
  %66 = load float, ptr %18, align 4
  %67 = load float, ptr %23, align 4
  %68 = fadd float %66, %67
  store float %68, ptr %34, align 4
  %69 = load float, ptr %18, align 4
  %70 = load float, ptr %23, align 4
  %71 = fsub float %69, %70
  store float %71, ptr %35, align 4
  %72 = load float, ptr %19, align 4
  %73 = load float, ptr %22, align 4
  %74 = fadd float %72, %73
  store float %74, ptr %36, align 4
  %75 = load float, ptr %19, align 4
  %76 = load float, ptr %22, align 4
  %77 = fsub float %75, %76
  store float %77, ptr %37, align 4
  %78 = load float, ptr %20, align 4
  %79 = load float, ptr %21, align 4
  %80 = fadd float %78, %79
  store float %80, ptr %38, align 4
  %81 = load float, ptr %20, align 4
  %82 = load float, ptr %21, align 4
  %83 = fsub float %81, %82
  store float %83, ptr %39, align 4
  %84 = load float, ptr %32, align 4
  %85 = load float, ptr %38, align 4
  %86 = fadd float %84, %85
  store float %86, ptr %40, align 4
  %87 = load float, ptr %32, align 4
  %88 = load float, ptr %38, align 4
  %89 = fsub float %87, %88
  store float %89, ptr %41, align 4
  %90 = load float, ptr %34, align 4
  %91 = load float, ptr %36, align 4
  %92 = fadd float %90, %91
  store float %92, ptr %42, align 4
  %93 = load float, ptr %34, align 4
  %94 = load float, ptr %36, align 4
  %95 = fsub float %93, %94
  store float %95, ptr %43, align 4
  %96 = load float, ptr %40, align 4
  %97 = load float, ptr %42, align 4
  %98 = fadd float %96, %97
  store float %98, ptr %17, align 4
  %99 = load float, ptr %40, align 4
  %100 = load float, ptr %42, align 4
  %101 = fsub float %99, %100
  store float %101, ptr %21, align 4
  %102 = load float, ptr %43, align 4
  %103 = load float, ptr %41, align 4
  %104 = fadd float %102, %103
  %105 = fmul float %104, 0x3FE6A09E60000000
  store float %105, ptr %25, align 4
  %106 = load float, ptr %41, align 4
  %107 = load float, ptr %25, align 4
  %108 = fadd float %106, %107
  store float %108, ptr %19, align 4
  %109 = load float, ptr %41, align 4
  %110 = load float, ptr %25, align 4
  %111 = fsub float %109, %110
  store float %111, ptr %23, align 4
  %112 = load float, ptr %39, align 4
  %113 = load float, ptr %37, align 4
  %114 = fadd float %112, %113
  store float %114, ptr %40, align 4
  %115 = load float, ptr %37, align 4
  %116 = load float, ptr %35, align 4
  %117 = fadd float %115, %116
  store float %117, ptr %42, align 4
  %118 = load float, ptr %35, align 4
  %119 = load float, ptr %33, align 4
  %120 = fadd float %118, %119
  store float %120, ptr %43, align 4
  %121 = load float, ptr %40, align 4
  %122 = load float, ptr %43, align 4
  %123 = fsub float %121, %122
  %124 = fmul float %123, 0x3FD87DE2A0000000
  store float %124, ptr %29, align 4
  %125 = load float, ptr %40, align 4
  %126 = load float, ptr %29, align 4
  %127 = call float @llvm.fmuladd.f32(float %125, float 0x3FE1517A80000000, float %126)
  store float %127, ptr %26, align 4
  %128 = load float, ptr %43, align 4
  %129 = load float, ptr %29, align 4
  %130 = call float @llvm.fmuladd.f32(float %128, float 0x3FF4E7AEA0000000, float %129)
  store float %130, ptr %28, align 4
  %131 = load float, ptr %42, align 4
  %132 = fmul float %131, 0x3FE6A09E60000000
  store float %132, ptr %27, align 4
  %133 = load float, ptr %33, align 4
  %134 = load float, ptr %27, align 4
  %135 = fadd float %133, %134
  store float %135, ptr %30, align 4
  %136 = load float, ptr %33, align 4
  %137 = load float, ptr %27, align 4
  %138 = fsub float %136, %137
  store float %138, ptr %31, align 4
  %139 = load float, ptr %31, align 4
  %140 = load float, ptr %26, align 4
  %141 = fadd float %139, %140
  %142 = load ptr, ptr %14, align 8
  store float %141, ptr %142, align 4
  %143 = load float, ptr %31, align 4
  %144 = load float, ptr %26, align 4
  %145 = fsub float %143, %144
  %146 = load ptr, ptr %12, align 8
  store float %145, ptr %146, align 4
  %147 = load float, ptr %30, align 4
  %148 = load float, ptr %28, align 4
  %149 = fadd float %147, %148
  %150 = load ptr, ptr %10, align 8
  store float %149, ptr %150, align 4
  %151 = load float, ptr %30, align 4
  %152 = load float, ptr %28, align 4
  %153 = fsub float %151, %152
  %154 = load ptr, ptr %16, align 8
  store float %153, ptr %154, align 4
  %155 = load float, ptr %17, align 4
  %156 = load ptr, ptr %9, align 8
  store float %155, ptr %156, align 4
  %157 = load float, ptr %19, align 4
  %158 = load ptr, ptr %11, align 8
  store float %157, ptr %158, align 4
  %159 = load float, ptr %21, align 4
  %160 = load ptr, ptr %13, align 8
  store float %159, ptr %160, align 4
  %161 = load float, ptr %23, align 4
  %162 = load ptr, ptr %15, align 8
  store float %161, ptr %162, align 4
  ret void
}

; Function Attrs: noinline nounwind optnone uwtable
define internal void @stbiw__jpg_calcBits(i32 noundef %0, ptr noundef %1) #0 {
  %3 = alloca i32, align 4
  %4 = alloca ptr, align 8
  %5 = alloca i32, align 4
  store i32 %0, ptr %3, align 4
  store ptr %1, ptr %4, align 8
  %6 = load i32, ptr %3, align 4
  %7 = icmp slt i32 %6, 0
  br i1 %7, label %8, label %11

8:                                                ; preds = %2
  %9 = load i32, ptr %3, align 4
  %10 = sub nsw i32 0, %9
  br label %13

11:                                               ; preds = %2
  %12 = load i32, ptr %3, align 4
  br label %13

13:                                               ; preds = %11, %8
  %14 = phi i32 [ %10, %8 ], [ %12, %11 ]
  store i32 %14, ptr %5, align 4
  %15 = load i32, ptr %3, align 4
  %16 = icmp slt i32 %15, 0
  br i1 %16, label %17, label %20

17:                                               ; preds = %13
  %18 = load i32, ptr %3, align 4
  %19 = sub nsw i32 %18, 1
  br label %22

20:                                               ; preds = %13
  %21 = load i32, ptr %3, align 4
  br label %22

22:                                               ; preds = %20, %17
  %23 = phi i32 [ %19, %17 ], [ %21, %20 ]
  store i32 %23, ptr %3, align 4
  %24 = load ptr, ptr %4, align 8
  %25 = getelementptr inbounds i16, ptr %24, i64 1
  store i16 1, ptr %25, align 2
  br label %26

26:                                               ; preds = %30, %22
  %27 = load i32, ptr %5, align 4
  %28 = ashr i32 %27, 1
  store i32 %28, ptr %5, align 4
  %29 = icmp ne i32 %28, 0
  br i1 %29, label %30, label %35

30:                                               ; preds = %26
  %31 = load ptr, ptr %4, align 8
  %32 = getelementptr inbounds i16, ptr %31, i64 1
  %33 = load i16, ptr %32, align 2
  %34 = add i16 %33, 1
  store i16 %34, ptr %32, align 2
  br label %26, !llvm.loop !73

35:                                               ; preds = %26
  %36 = load i32, ptr %3, align 4
  %37 = load ptr, ptr %4, align 8
  %38 = getelementptr inbounds i16, ptr %37, i64 1
  %39 = load i16, ptr %38, align 2
  %40 = zext i16 %39 to i32
  %41 = shl i32 1, %40
  %42 = sub nsw i32 %41, 1
  %43 = and i32 %36, %42
  %44 = trunc i32 %43 to i16
  %45 = load ptr, ptr %4, align 8
  %46 = getelementptr inbounds i16, ptr %45, i64 0
  store i16 %44, ptr %46, align 2
  ret void
}

attributes #0 = { noinline nounwind optnone uwtable "frame-pointer"="all" "min-legal-vector-width"="0" "no-builtins" "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="x86-64" "target-features"="+64bit,+cmov,+cx8,+fxsr,+idivq-to-divl,+macrofusion,+mmx,+nopl,+slow-3ops-lea,+slow-incdec,+sse,+sse2,+vzeroupper,+x87,-16bit-mode,-32bit-mode,-adx,-aes,-allow-light-256-bit,-amx-bf16,-amx-complex,-amx-fp16,-amx-int8,-amx-tile,-avx,-avx10.1-256,-avx10.1-512,-avx2,-avx512bf16,-avx512bitalg,-avx512bw,-avx512cd,-avx512dq,-avx512f,-avx512fp16,-avx512ifma,-avx512vbmi,-avx512vbmi2,-avx512vl,-avx512vnni,-avx512vp2intersect,-avx512vpopcntdq,-avxifma,-avxneconvert,-avxvnni,-avxvnniint16,-avxvnniint8,-bmi,-bmi2,-branch-hint,-branchfusion,-ccmp,-cf,-cldemote,-clflushopt,-clwb,-clzero,-cmpccxadd,-crc32,-cx16,-egpr,-enqcmd,-ermsb,-f16c,-false-deps-getmant,-false-deps-lzcnt-tzcnt,-false-deps-mulc,-false-deps-mullq,-false-deps-perm,-false-deps-popcnt,-false-deps-range,-fast-11bytenop,-fast-15bytenop,-fast-7bytenop,-fast-bextr,-fast-dpwssd,-fast-gather,-fast-hops,-fast-imm16,-fast-lzcnt,-fast-movbe,-fast-scalar-fsqrt,-fast-scalar-shift-masks,-fast-shld-rotate,-fast-variable-crosslane-shuffle,-fast-variable-perlane-shuffle,-fast-vector-fsqrt,-fast-vector-shift-masks,-faster-shift-than-shuffle,-fma,-fma4,-fsgsbase,-fsrm,-gfni,-harden-sls-ijmp,-harden-sls-ret,-hreset,-idivl-to-divb,-inline-asm-use-gpr32,-invpcid,-kl,-lea-sp,-lea-uses-ag,-lvi-cfi,-lvi-load-hardening,-lwp,-lzcnt,-movbe,-movdir64b,-movdiri,-mwaitx,-ndd,-nf,-no-bypass-delay,-no-bypass-delay-blend,-no-bypass-delay-mov,-no-bypass-delay-shuffle,-pad-short-functions,-pclmul,-pconfig,-pku,-popcnt,-ppx,-prefer-128-bit,-prefer-256-bit,-prefer-mask-registers,-prefer-movmsk-over-vtest,-prefer-no-gather,-prefer-no-scatter,-prefetchi,-prfchw,-ptwrite,-push2pop2,-raoint,-rdpid,-rdpru,-rdrnd,-rdseed,-retpoline,-retpoline-external-thunk,-retpoline-indirect-branches,-retpoline-indirect-calls,-rtm,-sahf,-sbb-dep-breaking,-serialize,-seses,-sgx,-sha,-sha512,-shstk,-slow-lea,-slow-pmaddwd,-slow-pmulld,-slow-shld,-slow-two-mem-ops,-slow-unaligned-mem-16,-slow-unaligned-mem-32,-sm3,-sm4,-sse-unaligned-mem,-sse3,-sse4.1,-sse4.2,-sse4a,-ssse3,-tagged-globals,-tbm,-tsxldtrk,-tuning-fast-imm-vector-shift,-uintr,-use-glm-div-sqrt-costs,-use-slm-arith-costs,-usermsr,-vaes,-vpclmulqdq,-waitpkg,-wbnoinvd,-widekl,-xop,-xsave,-xsavec,-xsaveopt,-xsaves,-zu" "tune-cpu"="generic" }
attributes #1 = { "frame-pointer"="all" "no-builtins" "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="x86-64" "target-features"="+64bit,+cmov,+cx8,+fxsr,+idivq-to-divl,+macrofusion,+mmx,+nopl,+slow-3ops-lea,+slow-incdec,+sse,+sse2,+vzeroupper,+x87,-16bit-mode,-32bit-mode,-adx,-aes,-allow-light-256-bit,-amx-bf16,-amx-complex,-amx-fp16,-amx-int8,-amx-tile,-avx,-avx10.1-256,-avx10.1-512,-avx2,-avx512bf16,-avx512bitalg,-avx512bw,-avx512cd,-avx512dq,-avx512f,-avx512fp16,-avx512ifma,-avx512vbmi,-avx512vbmi2,-avx512vl,-avx512vnni,-avx512vp2intersect,-avx512vpopcntdq,-avxifma,-avxneconvert,-avxvnni,-avxvnniint16,-avxvnniint8,-bmi,-bmi2,-branch-hint,-branchfusion,-ccmp,-cf,-cldemote,-clflushopt,-clwb,-clzero,-cmpccxadd,-crc32,-cx16,-egpr,-enqcmd,-ermsb,-f16c,-false-deps-getmant,-false-deps-lzcnt-tzcnt,-false-deps-mulc,-false-deps-mullq,-false-deps-perm,-false-deps-popcnt,-false-deps-range,-fast-11bytenop,-fast-15bytenop,-fast-7bytenop,-fast-bextr,-fast-dpwssd,-fast-gather,-fast-hops,-fast-imm16,-fast-lzcnt,-fast-movbe,-fast-scalar-fsqrt,-fast-scalar-shift-masks,-fast-shld-rotate,-fast-variable-crosslane-shuffle,-fast-variable-perlane-shuffle,-fast-vector-fsqrt,-fast-vector-shift-masks,-faster-shift-than-shuffle,-fma,-fma4,-fsgsbase,-fsrm,-gfni,-harden-sls-ijmp,-harden-sls-ret,-hreset,-idivl-to-divb,-inline-asm-use-gpr32,-invpcid,-kl,-lea-sp,-lea-uses-ag,-lvi-cfi,-lvi-load-hardening,-lwp,-lzcnt,-movbe,-movdir64b,-movdiri,-mwaitx,-ndd,-nf,-no-bypass-delay,-no-bypass-delay-blend,-no-bypass-delay-mov,-no-bypass-delay-shuffle,-pad-short-functions,-pclmul,-pconfig,-pku,-popcnt,-ppx,-prefer-128-bit,-prefer-256-bit,-prefer-mask-registers,-prefer-movmsk-over-vtest,-prefer-no-gather,-prefer-no-scatter,-prefetchi,-prfchw,-ptwrite,-push2pop2,-raoint,-rdpid,-rdpru,-rdrnd,-rdseed,-retpoline,-retpoline-external-thunk,-retpoline-indirect-branches,-retpoline-indirect-calls,-rtm,-sahf,-sbb-dep-breaking,-serialize,-seses,-sgx,-sha,-sha512,-shstk,-slow-lea,-slow-pmaddwd,-slow-pmulld,-slow-shld,-slow-two-mem-ops,-slow-unaligned-mem-16,-slow-unaligned-mem-32,-sm3,-sm4,-sse-unaligned-mem,-sse3,-sse4.1,-sse4.2,-sse4a,-ssse3,-tagged-globals,-tbm,-tsxldtrk,-tuning-fast-imm-vector-shift,-uintr,-use-glm-div-sqrt-costs,-use-slm-arith-costs,-usermsr,-vaes,-vpclmulqdq,-waitpkg,-wbnoinvd,-widekl,-xop,-xsave,-xsavec,-xsaveopt,-xsaves,-zu" "tune-cpu"="generic" }
attributes #2 = { nocallback nofree nounwind willreturn memory(argmem: readwrite) }
attributes #3 = { nocallback nofree nosync nounwind willreturn }
attributes #4 = { nocallback nofree nounwind willreturn memory(argmem: write) }
attributes #5 = { nocallback nofree nosync nounwind speculatable willreturn memory(none) }
attributes #6 = { nobuiltin "no-builtins" }

!llvm.module.flags = !{!0, !1, !2, !3}
!llvm.ident = !{!4}

!0 = !{i32 7, !"Dwarf Version", i32 4}
!1 = !{i32 1, !"wchar_size", i32 4}
!2 = !{i32 7, !"uwtable", i32 2}
!3 = !{i32 7, !"frame-pointer", i32 2}
!4 = !{!"clang version 19.1.7 (https://github.com/ziglang/zig-bootstrap de1b01a8c1dddf75a560123ac1c2ab182b4830da)"}
!5 = distinct !{!5, !6}
!6 = !{!"llvm.loop.mustprogress"}
!7 = distinct !{!7, !6}
!8 = distinct !{!8, !6}
!9 = distinct !{!9, !6}
!10 = distinct !{!10, !6}
!11 = distinct !{!11, !6}
!12 = distinct !{!12, !6}
!13 = distinct !{!13, !6}
!14 = distinct !{!14, !6}
!15 = distinct !{!15, !6}
!16 = distinct !{!16, !6}
!17 = distinct !{!17, !6}
!18 = distinct !{!18, !6}
!19 = distinct !{!19, !6}
!20 = distinct !{!20, !6}
!21 = distinct !{!21, !6}
!22 = distinct !{!22, !6}
!23 = distinct !{!23, !6}
!24 = distinct !{!24, !6}
!25 = distinct !{!25, !6}
!26 = distinct !{!26, !6}
!27 = distinct !{!27, !6}
!28 = distinct !{!28, !6}
!29 = distinct !{!29, !6}
!30 = distinct !{!30, !6}
!31 = distinct !{!31, !6}
!32 = distinct !{!32, !6}
!33 = distinct !{!33, !6}
!34 = distinct !{!34, !6}
!35 = distinct !{!35, !6}
!36 = distinct !{!36, !6}
!37 = distinct !{!37, !6}
!38 = distinct !{!38, !6}
!39 = distinct !{!39, !6}
!40 = distinct !{!40, !6}
!41 = distinct !{!41, !6}
!42 = distinct !{!42, !6}
!43 = distinct !{!43, !6}
!44 = distinct !{!44, !6}
!45 = distinct !{!45, !6}
!46 = distinct !{!46, !6}
!47 = distinct !{!47, !6}
!48 = distinct !{!48, !6}
!49 = distinct !{!49, !6}
!50 = distinct !{!50, !6}
!51 = distinct !{!51, !6}
!52 = distinct !{!52, !6}
!53 = distinct !{!53, !6}
!54 = distinct !{!54, !6}
!55 = distinct !{!55, !6}
!56 = distinct !{!56, !6}
!57 = distinct !{!57, !6}
!58 = distinct !{!58, !6}
!59 = distinct !{!59, !6}
!60 = distinct !{!60, !6}
!61 = distinct !{!61, !6}
!62 = distinct !{!62, !6}
!63 = distinct !{!63, !6}
!64 = distinct !{!64, !6}
!65 = distinct !{!65, !6}
!66 = distinct !{!66, !6}
!67 = distinct !{!67, !6}
!68 = distinct !{!68, !6}
!69 = distinct !{!69, !6}
!70 = distinct !{!70, !6}
!71 = distinct !{!71, !6}
!72 = distinct !{!72, !6}
!73 = distinct !{!73, !6}
