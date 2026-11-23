function karty_dealer(_sprite) {
    switch (_sprite) {
        case kary_02:
            if (global.magnet >= 5) return 2;
            

        case kary_03:
            if (global.magnet >= 4) return 3;
            

        case kary_04:
            if (global.magnet >= 3) return 4;
           

        case kary_05:
            if (global.magnet >= 2) return 5;
            
        case kary_06: return 6;
        case kary_07: return 7;
        case kary_08: return 8;
        case kary_09: return 9;
        case kary_10: return 10;
        default: return 0;
    }
}
