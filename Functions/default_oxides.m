function [oxides, isotopes] = default_oxides()
% DEFAULT_OXIDES  Built-in list of elements and oxides for the Total Oxides calculation.
%
% oxides   - struct in the form stored in session.oxides. Every element is
%            included in the total. The preferred isotope only decides which
%            isotope is used when several isotopes of the element were measured;
%            "" means the first measured isotope is used.
% isotopes - the natural isotopes of each element, one string per row, separated
%            by spaces. Only used for the preferred isotope dropdown in the
%            oxide editor, not stored in the session.

%   Element Oxide     Factor   Preferred Show as  Natural isotopes
%                              isotope   oxide
list = {
    "Ag",  "Ag2O",   1.0742,  "",       "No",    "Ag107 Ag109"
    "Al",  "Al2O3",  1.8894,  "Al27",   "Yes",   "Al27"
    "As",  "As2O3",  1.3203,  "",       "No",    "As75"
    "Au",  "Au2O3",  1.1218,  "",       "No",    "Au197"
    "B",   "B2O3",   3.22,    "",       "No",    "B10 B11"
    "Ba",  "BaO",    1.1165,  "",       "No",    "Ba130 Ba132 Ba134 Ba135 Ba136 Ba137 Ba138"
    "Be",  "BeO",    2.7753,  "",       "No",    "Be9"
    "Bi",  "Bi2O3",  1.1148,  "",       "No",    "Bi209"
    "Br",  "Br",     1,       "Br79",   "No",    "Br79 Br81"
    "Ca",  "CaO",    1.3992,  "Ca43",   "Yes",   "Ca40 Ca42 Ca43 Ca44 Ca46 Ca48"
    "Cd",  "CdO",    1.1423,  "",       "No",    "Cd106 Cd108 Cd110 Cd111 Cd112 Cd113 Cd114 Cd116"
    "Ce",  "CeO2",   1.2284,  "",       "No",    "Ce136 Ce138 Ce140 Ce142"
    "Cl",  "Cl",     1,       "Cl35",   "No",    "Cl35 Cl37"
    "Co",  "CoO",    1.2715,  "",       "No",    "Co59"
    "Cr",  "Cr2O3",  1.4615,  "Cr53",   "Yes",   "Cr50 Cr52 Cr53 Cr54"
    "Cs",  "Cs2O",   1.0602,  "",       "No",    "Cs133"
    "Cu",  "CuO",    1.2518,  "",       "No",    "Cu63 Cu65"
    "Dy",  "Dy2O3",  1.1477,  "",       "No",    "Dy156 Dy158 Dy160 Dy161 Dy162 Dy163 Dy164"
    "Er",  "Er2O3",  1.1435,  "",       "No",    "Er162 Er164 Er166 Er167 Er168 Er170"
    "Eu",  "Eu2O3",  1.1579,  "",       "No",    "Eu151 Eu153"
    "Fe",  "FeO",    1.2865,  "Fe57",   "Yes",   "Fe54 Fe56 Fe57 Fe58"
    "Ga",  "Ga2O3",  1.3442,  "",       "No",    "Ga69 Ga71"
    "Gd",  "Gd2O3",  1.1526,  "",       "No",    "Gd152 Gd154 Gd155 Gd156 Gd157 Gd158 Gd160"
    "Ge",  "GeO2",   1.4406,  "",       "No",    "Ge70 Ge72 Ge73 Ge74 Ge76"
    "Hf",  "HfO2",   1.1793,  "",       "No",    "Hf174 Hf176 Hf177 Hf178 Hf179 Hf180"
    "Ho",  "Ho2O3",  1.1455,  "",       "No",    "Ho165"
    "In",  "In2O3",  1.209,   "",       "No",    "In113 In115"
    "Ir",  "IrO2",   1.1665,  "",       "No",    "Ir191 Ir193"
    "K",   "K2O",    1.2046,  "K39",    "Yes",   "K39 K40 K41"
    "La",  "La2O3",  1.1728,  "",       "No",    "La138 La139"
    "Li",  "Li2O",   2.1428,  "",       "No",    "Li6 Li7"
    "Lu",  "Lu2O3",  1.1372,  "",       "No",    "Lu175 Lu176"
    "Mg",  "MgO",    1.6583,  "Mg25",   "Yes",   "Mg24 Mg25 Mg26"
    "Mn",  "MnO",    1.2912,  "",       "Yes",   "Mn55"
    "Mo",  "MoO3",   1.5002,  "Mo95",   "No",    "Mo92 Mo94 Mo95 Mo96 Mo97 Mo98 Mo100"
    "Na",  "Na2O",   1.348,   "Na23",   "Yes",   "Na23"
    "Nb",  "Nb2O5",  1.4305,  "",       "No",    "Nb93"
    "Nd",  "Nd2O3",  1.1664,  "",       "No",    "Nd142 Nd143 Nd144 Nd145 Nd146 Nd148 Nd150"
    "Ni",  "NiO",    1.2726,  "Ni62",   "No",    "Ni58 Ni60 Ni61 Ni62 Ni64"
    "P",   "P2O5",   2.2913,  "",       "No",    "P31"
    "Pb",  "PbO",    1.0773,  "Pb208",  "No",    "Pb204 Pb206 Pb207 Pb208"
    "Pd",  "PdO",    1.1503,  "",       "No",    "Pd102 Pd104 Pd105 Pd106 Pd108 Pd110"
    "Pr",  "Pr2O3",  1.1703,  "",       "No",    "Pr141"
    "Pt",  "PtO2",   1.164,   "",       "No",    "Pt190 Pt192 Pt194 Pt195 Pt196 Pt198"
    "Rb",  "Rb2O",   1.0936,  "",       "No",    "Rb85 Rb87"
    "Re",  "Re2O7",  1.3007,  "",       "No",    "Re185 Re187"
    "Rh",  "Rh2O3",  1.2332,  "",       "No",    "Rh103"
    "S",   "SO3",    2.4966,  "S34",    "No",    "S32 S33 S34 S36"
    "Sb",  "Sb2O3",  1.1971,  "",       "No",    "Sb121 Sb123"
    "Sc",  "Sc2O3",  1.5338,  "",       "No",    "Sc45"
    "Se",  "SeO2",   1.4052,  "",       "No",    "Se74 Se76 Se77 Se78 Se80 Se82"
    "Si",  "SiO2",   2.1393,  "Si29",   "Yes",   "Si28 Si29 Si30"
    "Sm",  "Sm2O3",  1.1596,  "",       "No",    "Sm144 Sm147 Sm148 Sm149 Sm150 Sm152 Sm154"
    "Sn",  "SnO2",   1.2695,  "",       "No",    "Sn112 Sn114 Sn115 Sn116 Sn117 Sn118 Sn119 Sn120 Sn122 Sn124"
    "Sr",  "SrO",    1.1826,  "Sr88",   "No",    "Sr84 Sr86 Sr87 Sr88"
    "Ta",  "Ta2O5",  1.221,   "",       "No",    "Ta180 Ta181"
    "Tb",  "Tb2O3",  1.151,   "",       "No",    "Tb159"
    "Te",  "TeO2",   1.2508,  "",       "No",    "Te120 Te122 Te123 Te124 Te125 Te126 Te128 Te130"
    "Th",  "ThO2",   1.1379,  "",       "No",    "Th232"
    "Ti",  "TiO2",   1.6685,  "Ti49",   "Yes",   "Ti46 Ti47 Ti48 Ti49 Ti50"
    "Tl",  "Tl2O3",  1.1174,  "",       "No",    "Tl203 Tl205"
    "Tm",  "Tm2O3",  1.1421,  "",       "No",    "Tm169"
    "U",   "UO2",    1.1344,  "",       "No",    "U234 U235 U238"
    "V",   "V2O5",   1.7852,  "",       "No",    "V50 V51"
    "W",   "WO3",    1.2611,  "",       "No",    "W180 W182 W183 W184 W186"
    "Y",   "Y2O3",   1.2699,  "",       "No",    "Y89"
    "Yb",  "Yb2O3",  1.1387,  "",       "No",    "Yb168 Yb170 Yb171 Yb172 Yb173 Yb174 Yb176"
    "Zn",  "ZnO",    1.2446,  "",       "No",    "Zn64 Zn66 Zn67 Zn68 Zn70"
    "Zr",  "ZrO2",   1.3508,  "",       "No",    "Zr90 Zr91 Zr92 Zr94 Zr96"
    };

oxides.conversion_factor_values = cell2mat(list(:, 3));
oxides.oxide_names              = string(list(:, 2));
oxides.element_names            = string(list(:, 1));
oxides.preferred_isotopes       = string(list(:, 4));
oxides.considered_major         = string(list(:, 5));
oxides.include_in_total         = repmat("Yes", size(list, 1), 1);

isotopes = string(list(:, 6));

end
