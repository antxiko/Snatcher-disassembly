# El mapa (spoilers)

> **Aviso: esta p&aacute;gina destripa el juego entero.** Est&aacute;n todas las escenas, con sus dibujos y sus frases, tambi&eacute;n las del final. Si vas a jugarlo, vuelve despu&eacute;s.

El guion de Snatcher est&aacute; partido en **escenas**: cada una es un registro del fichero 17 del disco en el que est&aacute; (0x200 bytes desde su posici&oacute;n) con &oacute;rdenes del int&eacute;rprete del motor: qu&eacute; dibujo poner (orden 0x65), qu&eacute; men&uacute; ense&ntilde;ar (0x5F), qu&eacute; p&aacute;ginas de texto (0x57) y a qu&eacute; escena pasar (0x60). Este mapa sale de leer esas &oacute;rdenes en los discos (tools/guion.py): de cada escena, las escenas a las que lleva, ella misma o la opci&oacute;n de su men&uacute; que se elija. Los dibujos los pinta el propio motor (tools/dibujos.py), y la frase es la primera de la primera p&aacute;gina que pide la escena, con su traducci&oacute;n. Que una escena lleve a otra no dice *cu&aacute;ndo*: muchas salidas dependen de variables del guion (lo que ya se ha visto o hablado). En el esquema de cada disco, las cajas naranjas son las 11 entradas de su cabecera, las azules tienen dibujo y las grises no; se pincha una caja para ir a su ficha.

## Disco 1: 76 escenas

El primero: el arranque (aviso, dedicatoria, t&iacute;tulo) y la apertura empiezan en la escena 0D00; la 0F2C, al final de la apertura, pide el disco 2. Lleva tambi&eacute;n escenas de Neo Kobe que vuelven a pedir el disco 2 (1338 y 17A2).

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 972 2588" style="width:100%;max-width:972px;height:auto;background:#10141c;border-radius:6px" font-family="monospace" font-size="10"><defs><marker id="f1" markerWidth="6" markerHeight="6" refX="5" refY="3" orient="auto"><path d="M0,0 L6,3 L0,6 z" fill="#6c7a96"/></marker></defs><line x1="486" y1="40" x2="486" y2="76" stroke="#3d4a63" stroke-width="1" marker-end="url(#f1)"/><line x1="486" y1="98" x2="486" y2="134" stroke="#3d4a63" stroke-width="1" marker-end="url(#f1)"/><line x1="486" y1="156" x2="486" y2="192" stroke="#3d4a63" stroke-width="1" marker-end="url(#f1)"/><line x1="486" y1="214" x2="449" y2="250" stroke="#3d4a63" stroke-width="1" marker-end="url(#f1)"/><line x1="486" y1="214" x2="523" y2="250" stroke="#3d4a63" stroke-width="1" marker-end="url(#f1)"/><line x1="449" y1="272" x2="523" y2="308" stroke="#3d4a63" stroke-width="1" marker-end="url(#f1)"/><line x1="449" y1="272" x2="449" y2="308" stroke="#3d4a63" stroke-width="1" marker-end="url(#f1)"/><line x1="523" y1="272" x2="486" y2="192" stroke="#3d4a63" stroke-width="1" marker-end="url(#f1)"/><line x1="449" y1="330" x2="486" y2="366" stroke="#3d4a63" stroke-width="1" marker-end="url(#f1)"/><line x1="523" y1="330" x2="449" y2="308" stroke="#3d4a63" stroke-width="1" marker-end="url(#f1)"/><line x1="523" y1="330" x2="449" y2="250" stroke="#3d4a63" stroke-width="1" marker-end="url(#f1)"/><line x1="486" y1="388" x2="486" y2="424" stroke="#3d4a63" stroke-width="1" marker-end="url(#f1)"/><line x1="486" y1="446" x2="486" y2="482" stroke="#3d4a63" stroke-width="1" marker-end="url(#f1)"/><line x1="486" y1="504" x2="486" y2="540" stroke="#3d4a63" stroke-width="1" marker-end="url(#f1)"/><line x1="486" y1="562" x2="486" y2="598" stroke="#3d4a63" stroke-width="1" marker-end="url(#f1)"/><line x1="486" y1="620" x2="486" y2="656" stroke="#3d4a63" stroke-width="1" marker-end="url(#f1)"/><line x1="486" y1="678" x2="412" y2="714" stroke="#3d4a63" stroke-width="1" marker-end="url(#f1)"/><line x1="486" y1="678" x2="560" y2="714" stroke="#3d4a63" stroke-width="1" marker-end="url(#f1)"/><line x1="486" y1="678" x2="486" y2="714" stroke="#3d4a63" stroke-width="1" marker-end="url(#f1)"/><line x1="412" y1="736" x2="227" y2="772" stroke="#3d4a63" stroke-width="1" marker-end="url(#f1)"/><line x1="412" y1="736" x2="301" y2="772" stroke="#3d4a63" stroke-width="1" marker-end="url(#f1)"/><line x1="412" y1="736" x2="523" y2="772" stroke="#3d4a63" stroke-width="1" marker-end="url(#f1)"/><line x1="412" y1="736" x2="375" y2="772" stroke="#3d4a63" stroke-width="1" marker-end="url(#f1)"/><line x1="412" y1="736" x2="745" y2="772" stroke="#3d4a63" stroke-width="1" marker-end="url(#f1)"/><line x1="412" y1="736" x2="449" y2="772" stroke="#3d4a63" stroke-width="1" marker-end="url(#f1)"/><line x1="412" y1="736" x2="597" y2="772" stroke="#3d4a63" stroke-width="1" marker-end="url(#f1)"/><line x1="412" y1="736" x2="671" y2="772" stroke="#3d4a63" stroke-width="1" marker-end="url(#f1)"/><line x1="486" y1="736" x2="597" y2="772" stroke="#3d4a63" stroke-width="1" marker-end="url(#f1)"/><line x1="560" y1="736" x2="597" y2="772" stroke="#3d4a63" stroke-width="1" marker-end="url(#f1)"/><line x1="227" y1="794" x2="301" y2="772" stroke="#3d4a63" stroke-width="1" marker-end="url(#f1)"/><line x1="227" y1="794" x2="523" y2="772" stroke="#3d4a63" stroke-width="1" marker-end="url(#f1)"/><line x1="227" y1="794" x2="375" y2="772" stroke="#3d4a63" stroke-width="1" marker-end="url(#f1)"/><line x1="227" y1="794" x2="745" y2="772" stroke="#3d4a63" stroke-width="1" marker-end="url(#f1)"/><line x1="227" y1="794" x2="449" y2="772" stroke="#3d4a63" stroke-width="1" marker-end="url(#f1)"/><line x1="227" y1="794" x2="597" y2="772" stroke="#3d4a63" stroke-width="1" marker-end="url(#f1)"/><line x1="227" y1="794" x2="671" y2="772" stroke="#3d4a63" stroke-width="1" marker-end="url(#f1)"/><line x1="301" y1="794" x2="412" y2="714" stroke="#3d4a63" stroke-width="1" marker-end="url(#f1)"/><line x1="449" y1="794" x2="412" y2="714" stroke="#3d4a63" stroke-width="1" marker-end="url(#f1)"/><line x1="449" y1="794" x2="597" y2="830" stroke="#3d4a63" stroke-width="1" marker-end="url(#f1)"/><line x1="523" y1="794" x2="412" y2="714" stroke="#3d4a63" stroke-width="1" marker-end="url(#f1)"/><line x1="523" y1="794" x2="597" y2="830" stroke="#3d4a63" stroke-width="1" marker-end="url(#f1)"/><line x1="597" y1="794" x2="412" y2="714" stroke="#3d4a63" stroke-width="1" marker-end="url(#f1)"/><line x1="597" y1="794" x2="560" y2="714" stroke="#3d4a63" stroke-width="1" marker-end="url(#f1)"/><line x1="597" y1="794" x2="486" y2="714" stroke="#3d4a63" stroke-width="1" marker-end="url(#f1)"/><line x1="671" y1="794" x2="412" y2="714" stroke="#3d4a63" stroke-width="1" marker-end="url(#f1)"/><line x1="671" y1="794" x2="449" y2="830" stroke="#3d4a63" stroke-width="1" marker-end="url(#f1)"/><line x1="671" y1="794" x2="523" y2="830" stroke="#3d4a63" stroke-width="1" marker-end="url(#f1)"/><line x1="745" y1="794" x2="375" y2="830" stroke="#3d4a63" stroke-width="1" marker-end="url(#f1)"/><line x1="375" y1="852" x2="190" y2="888" stroke="#3d4a63" stroke-width="1" marker-end="url(#f1)"/><line x1="375" y1="852" x2="116" y2="888" stroke="#3d4a63" stroke-width="1" marker-end="url(#f1)"/><line x1="375" y1="852" x2="856" y2="888" stroke="#3d4a63" stroke-width="1" marker-end="url(#f1)"/><line x1="375" y1="852" x2="338" y2="888" stroke="#3d4a63" stroke-width="1" marker-end="url(#f1)"/><line x1="375" y1="852" x2="412" y2="888" stroke="#3d4a63" stroke-width="1" marker-end="url(#f1)"/><line x1="375" y1="852" x2="264" y2="888" stroke="#3d4a63" stroke-width="1" marker-end="url(#f1)"/><line x1="375" y1="852" x2="301" y2="772" stroke="#3d4a63" stroke-width="1" marker-end="url(#f1)"/><line x1="375" y1="852" x2="634" y2="888" stroke="#3d4a63" stroke-width="1" marker-end="url(#f1)"/><line x1="375" y1="852" x2="782" y2="888" stroke="#3d4a63" stroke-width="1" marker-end="url(#f1)"/><line x1="375" y1="852" x2="560" y2="888" stroke="#3d4a63" stroke-width="1" marker-end="url(#f1)"/><line x1="375" y1="852" x2="523" y2="772" stroke="#3d4a63" stroke-width="1" marker-end="url(#f1)"/><line x1="375" y1="852" x2="42" y2="888" stroke="#3d4a63" stroke-width="1" marker-end="url(#f1)"/><line x1="375" y1="852" x2="486" y2="888" stroke="#3d4a63" stroke-width="1" marker-end="url(#f1)"/><line x1="375" y1="852" x2="708" y2="888" stroke="#3d4a63" stroke-width="1" marker-end="url(#f1)"/><line x1="449" y1="852" x2="671" y2="772" stroke="#3d4a63" stroke-width="1" marker-end="url(#f1)"/><line x1="449" y1="852" x2="930" y2="888" stroke="#3d4a63" stroke-width="1" marker-end="url(#f1)"/><line x1="523" y1="852" x2="671" y2="772" stroke="#3d4a63" stroke-width="1" marker-end="url(#f1)"/><line x1="597" y1="852" x2="449" y2="772" stroke="#3d4a63" stroke-width="1" marker-end="url(#f1)"/><line x1="42" y1="910" x2="375" y2="946" stroke="#3d4a63" stroke-width="1" marker-end="url(#f1)"/><line x1="116" y1="910" x2="856" y2="888" stroke="#3d4a63" stroke-width="1" marker-end="url(#f1)"/><line x1="116" y1="910" x2="338" y2="888" stroke="#3d4a63" stroke-width="1" marker-end="url(#f1)"/><line x1="116" y1="910" x2="412" y2="888" stroke="#3d4a63" stroke-width="1" marker-end="url(#f1)"/><line x1="116" y1="910" x2="264" y2="888" stroke="#3d4a63" stroke-width="1" marker-end="url(#f1)"/><line x1="116" y1="910" x2="301" y2="772" stroke="#3d4a63" stroke-width="1" marker-end="url(#f1)"/><line x1="116" y1="910" x2="634" y2="888" stroke="#3d4a63" stroke-width="1" marker-end="url(#f1)"/><line x1="116" y1="910" x2="782" y2="888" stroke="#3d4a63" stroke-width="1" marker-end="url(#f1)"/><line x1="116" y1="910" x2="560" y2="888" stroke="#3d4a63" stroke-width="1" marker-end="url(#f1)"/><line x1="116" y1="910" x2="523" y2="772" stroke="#3d4a63" stroke-width="1" marker-end="url(#f1)"/><line x1="116" y1="910" x2="42" y2="888" stroke="#3d4a63" stroke-width="1" marker-end="url(#f1)"/><line x1="116" y1="910" x2="486" y2="888" stroke="#3d4a63" stroke-width="1" marker-end="url(#f1)"/><line x1="116" y1="910" x2="708" y2="888" stroke="#3d4a63" stroke-width="1" marker-end="url(#f1)"/><line x1="190" y1="910" x2="42" y2="888" stroke="#3d4a63" stroke-width="1" marker-end="url(#f1)"/><line x1="486" y1="910" x2="412" y2="714" stroke="#3d4a63" stroke-width="1" marker-end="url(#f1)"/><line x1="486" y1="910" x2="560" y2="714" stroke="#3d4a63" stroke-width="1" marker-end="url(#f1)"/><line x1="486" y1="910" x2="486" y2="714" stroke="#3d4a63" stroke-width="1" marker-end="url(#f1)"/><line x1="560" y1="910" x2="375" y2="830" stroke="#3d4a63" stroke-width="1" marker-end="url(#f1)"/><line x1="634" y1="910" x2="597" y2="946" stroke="#3d4a63" stroke-width="1" marker-end="url(#f1)"/><line x1="634" y1="910" x2="375" y2="830" stroke="#3d4a63" stroke-width="1" marker-end="url(#f1)"/><line x1="708" y1="910" x2="597" y2="946" stroke="#3d4a63" stroke-width="1" marker-end="url(#f1)"/><line x1="708" y1="910" x2="375" y2="830" stroke="#3d4a63" stroke-width="1" marker-end="url(#f1)"/><line x1="782" y1="910" x2="375" y2="830" stroke="#3d4a63" stroke-width="1" marker-end="url(#f1)"/><line x1="856" y1="910" x2="375" y2="830" stroke="#3d4a63" stroke-width="1" marker-end="url(#f1)"/><line x1="930" y1="910" x2="449" y2="946" stroke="#3d4a63" stroke-width="1" marker-end="url(#f1)"/><line x1="930" y1="910" x2="523" y2="946" stroke="#3d4a63" stroke-width="1" marker-end="url(#f1)"/><line x1="375" y1="968" x2="449" y2="1004" stroke="#3d4a63" stroke-width="1" marker-end="url(#f1)"/><line x1="449" y1="968" x2="523" y2="946" stroke="#3d4a63" stroke-width="1" marker-end="url(#f1)"/><line x1="523" y1="968" x2="523" y2="1004" stroke="#3d4a63" stroke-width="1" marker-end="url(#f1)"/><line x1="597" y1="968" x2="375" y2="830" stroke="#3d4a63" stroke-width="1" marker-end="url(#f1)"/><line x1="449" y1="1026" x2="412" y2="714" stroke="#3d4a63" stroke-width="1" marker-end="url(#f1)"/><line x1="449" y1="1026" x2="560" y2="714" stroke="#3d4a63" stroke-width="1" marker-end="url(#f1)"/><line x1="449" y1="1026" x2="486" y2="714" stroke="#3d4a63" stroke-width="1" marker-end="url(#f1)"/><line x1="523" y1="1026" x2="486" y2="1062" stroke="#3d4a63" stroke-width="1" marker-end="url(#f1)"/><line x1="486" y1="1084" x2="449" y2="1120" stroke="#3d4a63" stroke-width="1" marker-end="url(#f1)"/><line x1="486" y1="1084" x2="523" y2="1120" stroke="#3d4a63" stroke-width="1" marker-end="url(#f1)"/><line x1="523" y1="1142" x2="486" y2="1178" stroke="#3d4a63" stroke-width="1" marker-end="url(#f1)"/><line x1="486" y1="1200" x2="523" y2="1236" stroke="#3d4a63" stroke-width="1" marker-end="url(#f1)"/><line x1="486" y1="1200" x2="449" y2="1236" stroke="#3d4a63" stroke-width="1" marker-end="url(#f1)"/><line x1="449" y1="1258" x2="486" y2="1294" stroke="#3d4a63" stroke-width="1" marker-end="url(#f1)"/><line x1="523" y1="1258" x2="449" y2="1236" stroke="#3d4a63" stroke-width="1" marker-end="url(#f1)"/><line x1="486" y1="1316" x2="486" y2="1352" stroke="#3d4a63" stroke-width="1" marker-end="url(#f1)"/><line x1="486" y1="1374" x2="486" y2="1410" stroke="#3d4a63" stroke-width="1" marker-end="url(#f1)"/><line x1="486" y1="1432" x2="449" y2="1120" stroke="#3d4a63" stroke-width="1" marker-end="url(#f1)"/><line x1="486" y1="1432" x2="486" y2="1468" stroke="#3d4a63" stroke-width="1" marker-end="url(#f1)"/><line x1="486" y1="1490" x2="486" y2="1526" stroke="#3d4a63" stroke-width="1" marker-end="url(#f1)"/><line x1="486" y1="1548" x2="486" y2="1584" stroke="#3d4a63" stroke-width="1" marker-end="url(#f1)"/><line x1="486" y1="1606" x2="486" y2="1642" stroke="#3d4a63" stroke-width="1" marker-end="url(#f1)"/><line x1="486" y1="1664" x2="486" y2="1700" stroke="#3d4a63" stroke-width="1" marker-end="url(#f1)"/><line x1="486" y1="1722" x2="486" y2="1758" stroke="#3d4a63" stroke-width="1" marker-end="url(#f1)"/><line x1="486" y1="1780" x2="486" y2="1816" stroke="#3d4a63" stroke-width="1" marker-end="url(#f1)"/><line x1="486" y1="1838" x2="486" y2="1874" stroke="#3d4a63" stroke-width="1" marker-end="url(#f1)"/><line x1="486" y1="1896" x2="486" y2="1932" stroke="#3d4a63" stroke-width="1" marker-end="url(#f1)"/><line x1="486" y1="1954" x2="486" y2="1990" stroke="#3d4a63" stroke-width="1" marker-end="url(#f1)"/><line x1="486" y1="2012" x2="486" y2="2048" stroke="#3d4a63" stroke-width="1" marker-end="url(#f1)"/><line x1="486" y1="2070" x2="486" y2="2106" stroke="#3d4a63" stroke-width="1" marker-end="url(#f1)"/><line x1="486" y1="2128" x2="486" y2="2164" stroke="#3d4a63" stroke-width="1" marker-end="url(#f1)"/><line x1="486" y1="2186" x2="486" y2="2222" stroke="#3d4a63" stroke-width="1" marker-end="url(#f1)"/><line x1="486" y1="2244" x2="449" y2="1120" stroke="#3d4a63" stroke-width="1" marker-end="url(#f1)"/><line x1="486" y1="2244" x2="486" y2="2280" stroke="#3d4a63" stroke-width="1" marker-end="url(#f1)"/><line x1="486" y1="2302" x2="486" y2="2338" stroke="#3d4a63" stroke-width="1" marker-end="url(#f1)"/><line x1="486" y1="2360" x2="486" y2="2396" stroke="#3d4a63" stroke-width="1" marker-end="url(#f1)"/><line x1="486" y1="2418" x2="486" y2="2454" stroke="#3d4a63" stroke-width="1" marker-end="url(#f1)"/><line x1="486" y1="2476" x2="486" y2="192" stroke="#3d4a63" stroke-width="1" marker-end="url(#f1)"/><line x1="486" y1="2534" x2="486" y2="1758" stroke="#3d4a63" stroke-width="1" marker-end="url(#f1)"/><a href="#d1-0D00"><rect x="454" y="18" width="64" height="22" rx="3" fill="#b7791f"/><text x="486" y="33" fill="#fff" text-anchor="middle">0D00</text></a><a href="#d1-0D24"><rect x="454" y="76" width="64" height="22" rx="3" fill="#4a5568"/><text x="486" y="91" fill="#fff" text-anchor="middle">0D24</text></a><a href="#d1-0D52"><rect x="454" y="134" width="64" height="22" rx="3" fill="#2b6cb0"/><text x="486" y="149" fill="#fff" text-anchor="middle">0D52</text></a><a href="#d1-0D66"><rect x="454" y="192" width="64" height="22" rx="3" fill="#4a5568"/><text x="486" y="207" fill="#fff" text-anchor="middle">0D66</text></a><a href="#d1-0D9C"><rect x="417" y="250" width="64" height="22" rx="3" fill="#4a5568"/><text x="449" y="265" fill="#fff" text-anchor="middle">0D9C</text></a><a href="#d1-0DB0"><rect x="491" y="250" width="64" height="22" rx="3" fill="#4a5568"/><text x="523" y="265" fill="#fff" text-anchor="middle">0DB0</text></a><a href="#d1-0E0E"><rect x="417" y="308" width="64" height="22" rx="3" fill="#2b6cb0"/><text x="449" y="323" fill="#fff" text-anchor="middle">0E0E</text></a><a href="#d1-0E98"><rect x="491" y="308" width="64" height="22" rx="3" fill="#4a5568"/><text x="523" y="323" fill="#fff" text-anchor="middle">0E98</text></a><a href="#d1-0EB0"><rect x="454" y="366" width="64" height="22" rx="3" fill="#2b6cb0"/><text x="486" y="381" fill="#fff" text-anchor="middle">0EB0</text></a><a href="#d1-0F0C"><rect x="454" y="424" width="64" height="22" rx="3" fill="#2b6cb0"/><text x="486" y="439" fill="#fff" text-anchor="middle">0F0C</text></a><a href="#d1-0F2C"><rect x="454" y="482" width="64" height="22" rx="3" fill="#2b6cb0"/><text x="486" y="497" fill="#fff" text-anchor="middle">0F2C</text></a><a href="#d1-0044"><rect x="454" y="540" width="64" height="22" rx="3" fill="#4a5568"/><text x="486" y="555" fill="#fff" text-anchor="middle">0044</text></a><a href="#d1-0064"><rect x="454" y="598" width="64" height="22" rx="3" fill="#4a5568"/><text x="486" y="613" fill="#fff" text-anchor="middle">0064</text></a><a href="#d1-09CA"><rect x="454" y="656" width="64" height="22" rx="3" fill="#2b6cb0"/><text x="486" y="671" fill="#fff" text-anchor="middle">09CA</text></a><a href="#d1-01E6"><rect x="380" y="714" width="64" height="22" rx="3" fill="#2b6cb0"/><text x="412" y="729" fill="#fff" text-anchor="middle">01E6</text></a><a href="#d1-0FCA"><rect x="454" y="714" width="64" height="22" rx="3" fill="#2b6cb0"/><text x="486" y="729" fill="#fff" text-anchor="middle">0FCA</text></a><a href="#d1-0FDC"><rect x="528" y="714" width="64" height="22" rx="3" fill="#2b6cb0"/><text x="560" y="729" fill="#fff" text-anchor="middle">0FDC</text></a><a href="#d1-039A"><rect x="195" y="772" width="64" height="22" rx="3" fill="#4a5568"/><text x="227" y="787" fill="#fff" text-anchor="middle">039A</text></a><a href="#d1-0802"><rect x="269" y="772" width="64" height="22" rx="3" fill="#b7791f"/><text x="301" y="787" fill="#fff" text-anchor="middle">0802</text></a><a href="#d1-0856"><rect x="343" y="772" width="64" height="22" rx="3" fill="#2b6cb0"/><text x="375" y="787" fill="#fff" text-anchor="middle">0856</text></a><a href="#d1-0916"><rect x="417" y="772" width="64" height="22" rx="3" fill="#b7791f"/><text x="449" y="787" fill="#fff" text-anchor="middle">0916</text></a><a href="#d1-096A"><rect x="491" y="772" width="64" height="22" rx="3" fill="#4a5568"/><text x="523" y="787" fill="#fff" text-anchor="middle">096A</text></a><a href="#d1-09BC"><rect x="565" y="772" width="64" height="22" rx="3" fill="#b7791f"/><text x="597" y="787" fill="#fff" text-anchor="middle">09BC</text></a><a href="#d1-0A48"><rect x="639" y="772" width="64" height="22" rx="3" fill="#b7791f"/><text x="671" y="787" fill="#fff" text-anchor="middle">0A48</text></a><a href="#d1-0B16"><rect x="713" y="772" width="64" height="22" rx="3" fill="#2b6cb0"/><text x="745" y="787" fill="#fff" text-anchor="middle">0B16</text></a><a href="#d1-0206"><rect x="343" y="830" width="64" height="22" rx="3" fill="#2b6cb0"/><text x="375" y="845" fill="#fff" text-anchor="middle">0206</text></a><a href="#d1-1382"><rect x="417" y="830" width="64" height="22" rx="3" fill="#2b6cb0"/><text x="449" y="845" fill="#fff" text-anchor="middle">1382</text></a><a href="#d1-13D8"><rect x="491" y="830" width="64" height="22" rx="3" fill="#2b6cb0"/><text x="523" y="845" fill="#fff" text-anchor="middle">13D8</text></a><a href="#d1-1B92"><rect x="565" y="830" width="64" height="22" rx="3" fill="#2b6cb0"/><text x="597" y="845" fill="#fff" text-anchor="middle">1B92</text></a><a href="#d1-0000"><rect x="10" y="888" width="64" height="22" rx="3" fill="#4a5568"/><text x="42" y="903" fill="#fff" text-anchor="middle">0000</text></a><a href="#d1-02B4"><rect x="84" y="888" width="64" height="22" rx="3" fill="#4a5568"/><text x="116" y="903" fill="#fff" text-anchor="middle">02B4</text></a><a href="#d1-06EA"><rect x="158" y="888" width="64" height="22" rx="3" fill="#2b6cb0"/><text x="190" y="903" fill="#fff" text-anchor="middle">06EA</text></a><a href="#d1-08B6"><rect x="232" y="888" width="64" height="22" rx="3" fill="#2b6cb0"/><text x="264" y="903" fill="#fff" text-anchor="middle">08B6</text></a><a href="#d1-08F8"><rect x="306" y="888" width="64" height="22" rx="3" fill="#4a5568"/><text x="338" y="903" fill="#fff" text-anchor="middle">08F8</text></a><a href="#d1-0910"><rect x="380" y="888" width="64" height="22" rx="3" fill="#4a5568"/><text x="412" y="903" fill="#fff" text-anchor="middle">0910</text></a><a href="#d1-09C0"><rect x="454" y="888" width="64" height="22" rx="3" fill="#2b6cb0"/><text x="486" y="903" fill="#fff" text-anchor="middle">09C0</text></a><a href="#d1-0B10"><rect x="528" y="888" width="64" height="22" rx="3" fill="#2b6cb0"/><text x="560" y="903" fill="#fff" text-anchor="middle">0B10</text></a><a href="#d1-0BB0"><rect x="602" y="888" width="64" height="22" rx="3" fill="#b7791f"/><text x="634" y="903" fill="#fff" text-anchor="middle">0BB0</text></a><a href="#d1-0BDA"><rect x="676" y="888" width="64" height="22" rx="3" fill="#2b6cb0"/><text x="708" y="903" fill="#fff" text-anchor="middle">0BDA</text></a><a href="#d1-0CA8"><rect x="750" y="888" width="64" height="22" rx="3" fill="#2b6cb0"/><text x="782" y="903" fill="#fff" text-anchor="middle">0CA8</text></a><a href="#d1-0CC8"><rect x="824" y="888" width="64" height="22" rx="3" fill="#4a5568"/><text x="856" y="903" fill="#fff" text-anchor="middle">0CC8</text></a><a href="#d1-1422"><rect x="898" y="888" width="64" height="22" rx="3" fill="#2b6cb0"/><text x="930" y="903" fill="#fff" text-anchor="middle">1422</text></a><a href="#d1-0038"><rect x="343" y="946" width="64" height="22" rx="3" fill="#4a5568"/><text x="375" y="961" fill="#fff" text-anchor="middle">0038</text></a><a href="#d1-14A4"><rect x="417" y="946" width="64" height="22" rx="3" fill="#4a5568"/><text x="449" y="961" fill="#fff" text-anchor="middle">14A4</text></a><a href="#d1-14BC"><rect x="491" y="946" width="64" height="22" rx="3" fill="#2b6cb0"/><text x="523" y="961" fill="#fff" text-anchor="middle">14BC</text></a><a href="#d1-1CBC"><rect x="565" y="946" width="64" height="22" rx="3" fill="#2b6cb0"/><text x="597" y="961" fill="#fff" text-anchor="middle">1CBC</text></a><a href="#d1-0A08"><rect x="417" y="1004" width="64" height="22" rx="3" fill="#2b6cb0"/><text x="449" y="1019" fill="#fff" text-anchor="middle">0A08</text></a><a href="#d1-14E0"><rect x="491" y="1004" width="64" height="22" rx="3" fill="#2b6cb0"/><text x="523" y="1019" fill="#fff" text-anchor="middle">14E0</text></a><a href="#d1-1950"><rect x="454" y="1062" width="64" height="22" rx="3" fill="#2b6cb0"/><text x="486" y="1077" fill="#fff" text-anchor="middle">1950</text></a><a href="#d1-0480"><rect x="417" y="1120" width="64" height="22" rx="3" fill="#2b6cb0"/><text x="449" y="1135" fill="#fff" text-anchor="middle">0480</text></a><a href="#d1-193A"><rect x="491" y="1120" width="64" height="22" rx="3" fill="#4a5568"/><text x="523" y="1135" fill="#fff" text-anchor="middle">193A</text></a><a href="#d1-1684"><rect x="454" y="1178" width="64" height="22" rx="3" fill="#2b6cb0"/><text x="486" y="1193" fill="#fff" text-anchor="middle">1684</text></a><a href="#d1-158E"><rect x="417" y="1236" width="64" height="22" rx="3" fill="#b7791f"/><text x="449" y="1251" fill="#fff" text-anchor="middle">158E</text></a><a href="#d1-16C8"><rect x="491" y="1236" width="64" height="22" rx="3" fill="#2b6cb0"/><text x="523" y="1251" fill="#fff" text-anchor="middle">16C8</text></a><a href="#d1-1624"><rect x="454" y="1294" width="64" height="22" rx="3" fill="#2b6cb0"/><text x="486" y="1309" fill="#fff" text-anchor="middle">1624</text></a><a href="#d1-170E"><rect x="454" y="1352" width="64" height="22" rx="3" fill="#2b6cb0"/><text x="486" y="1367" fill="#fff" text-anchor="middle">170E</text></a><a href="#d1-1A20"><rect x="454" y="1410" width="64" height="22" rx="3" fill="#4a5568"/><text x="486" y="1425" fill="#fff" text-anchor="middle">1A20</text></a><a href="#d1-18F4"><rect x="454" y="1468" width="64" height="22" rx="3" fill="#2b6cb0"/><text x="486" y="1483" fill="#fff" text-anchor="middle">18F4</text></a><a href="#d1-17A2"><rect x="454" y="1526" width="64" height="22" rx="3" fill="#2b6cb0"/><text x="486" y="1541" fill="#fff" text-anchor="middle">17A2</text></a><a href="#d1-00CC"><rect x="454" y="1584" width="64" height="22" rx="3" fill="#4a5568"/><text x="486" y="1599" fill="#fff" text-anchor="middle">00CC</text></a><a href="#d1-00EC"><rect x="454" y="1642" width="64" height="22" rx="3" fill="#4a5568"/><text x="486" y="1657" fill="#fff" text-anchor="middle">00EC</text></a><a href="#d1-0AFE"><rect x="454" y="1700" width="64" height="22" rx="3" fill="#4a5568"/><text x="486" y="1715" fill="#fff" text-anchor="middle">0AFE</text></a><a href="#d1-1A72"><rect x="454" y="1758" width="64" height="22" rx="3" fill="#4a5568"/><text x="486" y="1773" fill="#fff" text-anchor="middle">1A72</text></a><a href="#d1-1AA6"><rect x="454" y="1816" width="64" height="22" rx="3" fill="#2b6cb0"/><text x="486" y="1831" fill="#fff" text-anchor="middle">1AA6</text></a><a href="#d1-1AE0"><rect x="454" y="1874" width="64" height="22" rx="3" fill="#b7791f"/><text x="486" y="1889" fill="#fff" text-anchor="middle">1AE0</text></a><a href="#d1-1B52"><rect x="454" y="1932" width="64" height="22" rx="3" fill="#2b6cb0"/><text x="486" y="1947" fill="#fff" text-anchor="middle">1B52</text></a><a href="#d1-124C"><rect x="454" y="1990" width="64" height="22" rx="3" fill="#b7791f"/><text x="486" y="2005" fill="#fff" text-anchor="middle">124C</text></a><a href="#d1-12AA"><rect x="454" y="2048" width="64" height="22" rx="3" fill="#2b6cb0"/><text x="486" y="2063" fill="#fff" text-anchor="middle">12AA</text></a><a href="#d1-12D2"><rect x="454" y="2106" width="64" height="22" rx="3" fill="#2b6cb0"/><text x="486" y="2121" fill="#fff" text-anchor="middle">12D2</text></a><a href="#d1-1322"><rect x="454" y="2164" width="64" height="22" rx="3" fill="#2b6cb0"/><text x="486" y="2179" fill="#fff" text-anchor="middle">1322</text></a><a href="#d1-11F8"><rect x="454" y="2222" width="64" height="22" rx="3" fill="#4a5568"/><text x="486" y="2237" fill="#fff" text-anchor="middle">11F8</text></a><a href="#d1-1338"><rect x="454" y="2280" width="64" height="22" rx="3" fill="#b7791f"/><text x="486" y="2295" fill="#fff" text-anchor="middle">1338</text></a><a href="#d1-00A0"><rect x="454" y="2338" width="64" height="22" rx="3" fill="#4a5568"/><text x="486" y="2353" fill="#fff" text-anchor="middle">00A0</text></a><a href="#d1-00C0"><rect x="454" y="2396" width="64" height="22" rx="3" fill="#4a5568"/><text x="486" y="2411" fill="#fff" text-anchor="middle">00C0</text></a><a href="#d1-0D5A"><rect x="454" y="2454" width="64" height="22" rx="3" fill="#4a5568"/><text x="486" y="2469" fill="#fff" text-anchor="middle">0D5A</text></a><a href="#d1-0A98"><rect x="454" y="2512" width="64" height="22" rx="3" fill="#b7791f"/><text x="486" y="2527" fill="#fff" text-anchor="middle">0A98</text></a></svg>

<h3 id="d1-0D00">Disco 1, escena 0D00</h3>

Lleva a:

- [Disco 1, escena 0D24](#d1-0D24)

<h3 id="d1-0D24">Disco 1, escena 0D24</h3>

Lleva a:

- [Disco 1, escena 0D52](#d1-0D52)

<h3 id="d1-0D52">Disco 1, escena 0D52</h3>

<img src="../imagenes/dibujos/d1_020D.png" alt="Disco 1, escena 0D52" width="352" loading="lazy">

Lleva a:

- [Disco 1, escena 0D66](#d1-0D66)

<h3 id="d1-0D66">Disco 1, escena 0D66</h3>

Lleva a:

- [Disco 1, escena 0D9C](#d1-0D9C): 最初から始める (empezar desde el principio)
- [Disco 1, escena 0DB0](#d1-0DB0): セ−ブＡ (grabar A) / セ−ブＢ (grabar B) / セ−ブＣ (grabar C)

<h3 id="d1-0D9C">Disco 1, escena 0D9C</h3>

Lleva a:

- [Disco 1, escena 0E0E](#d1-0E0E): 名前を登録する &gt; 登録しない (registrar un nombre &gt; no registrarse)
- [Disco 1, escena 0E98](#d1-0E98): 名前を登録する (registrar un nombre)

<h3 id="d1-0DB0">Disco 1, escena 0DB0</h3>

Pide el disco: 1, 2, 3.

Lleva a:

- [Disco 1, escena 0D66](#d1-0D66)

<h3 id="d1-0E0E">Disco 1, escena 0E0E</h3>

<img src="../imagenes/dibujos/d1_0213.png" alt="Disco 1, escena 0E0E" width="352" loading="lazy">

Lleva a:

- [Disco 1, escena 0EB0](#d1-0EB0)

<h3 id="d1-0E98">Disco 1, escena 0E98</h3>

> 「・・・・ＴＨＸ＿１１０５、『[ギリアン]・シ－ド』・・・・
>
> *«...THX_1105, &#x27;Gillian Seed&#x27;...*

Lleva a:

- [Disco 1, escena 0D9C](#d1-0D9C): 再登録する (volver a registrarse)
- [Disco 1, escena 0E0E](#d1-0E0E): 始める (empezar)

<h3 id="d1-0EB0">Disco 1, escena 0EB0</h3>

<img src="../imagenes/dibujos/d1_021F.png" alt="Disco 1, escena 0EB0" width="352" loading="lazy">

Lleva a:

- [Disco 1, escena 0F0C](#d1-0F0C)

<h3 id="d1-0F0C">Disco 1, escena 0F0C</h3>

<img src="../imagenes/dibujos/d1_022A.png" alt="Disco 1, escena 0F0C" width="352" loading="lazy">

Lleva a:

- [Disco 1, escena 0F2C](#d1-0F2C)

<h3 id="d1-0F2C">Disco 1, escena 0F2C</h3>

<img src="../imagenes/dibujos/d1_0237.png" alt="Disco 1, escena 0F2C" width="352" loading="lazy">

Pide el disco: 2.

Lleva a:

- [Disco 1, escena 0044](#d1-0044)

<h3 id="d1-0044">Disco 1, escena 0044</h3>

Lleva a:

- [Disco 1, escena 0064](#d1-0064)

<h3 id="d1-0064">Disco 1, escena 0064</h3>

Lleva a:

- [Disco 1, escena 09CA](#d1-09CA)

<h3 id="d1-09CA">Disco 1, escena 09CA</h3>

<img src="../imagenes/dibujos/d1_029C.png" alt="Disco 1, escena 09CA" width="352" loading="lazy">

> **Metal Gear**: イワン・ロドリゲスの家付近です
>
> *Cerca de la casa de Iván Rodríguez*

Lleva a:

- [Disco 1, escena 01E6](#d1-01E6): 車に乗る (subir al coche)
- [Disco 1, escena 0FCA](#d1-0FCA): ３０１号室に行く (ir a la 301)
- [Disco 1, escena 0FDC](#d1-0FDC): ３０１号室に行く (ir a la 301)

<h3 id="d1-01E6">Disco 1, escena 01E6</h3>

<img src="../imagenes/dibujos/d1_0002.png" alt="Disco 1, escena 01E6" width="352" loading="lazy">

> **Metal Gear**: 『トライサイクル』に乗りました。何処へ向いますか？
>
> *Estamos en el &#x27;Tricycle&#x27;. ¿Adónde vamos?*

Lleva a:

- [Disco 1, escena 039A](#d1-039A): アウタ−・ヘブン (Outer Heaven) / アルタミラ前 (delante del Altamira) / イワンの家 (casa de Iván) / ギブスン家 (casa de Gibson) / ギリアンの家 (casa de Gillian) / フレディの家 (casa de Freddy) / ＪＵＮＫＥＲ本部 (cuartel de JUNKER) / Ｊ＿ディビジョン (J_Division)
- [Disco 1, escena 0802](#d1-0802): 車を降りる (bajar del coche)
- [Disco 1, escena 0856](#d1-0856): 車を降りる (bajar del coche)
- [Disco 1, escena 0916](#d1-0916): 車を降りる (bajar del coche)
- [Disco 1, escena 096A](#d1-096A): 車を降りる (bajar del coche)
- [Disco 1, escena 09BC](#d1-09BC): 車を降りる (bajar del coche)
- [Disco 1, escena 0A48](#d1-0A48): 車を降りる (bajar del coche)
- [Disco 1, escena 0B16](#d1-0B16): 車を降りる (bajar del coche)

<h3 id="d1-0FCA">Disco 1, escena 0FCA</h3>

<img src="../imagenes/dibujos/d1_02A0.png" alt="Disco 1, escena 0FCA" width="352" loading="lazy">

> **Metal Gear**: ３０１号室前にきました
>
> *Estamos delante de la 301*

Lleva a:

- [Disco 1, escena 09BC](#d1-09BC): 外に出る (salir)

<h3 id="d1-0FDC">Disco 1, escena 0FDC</h3>

<img src="../imagenes/dibujos/d1_02A0.png" alt="Disco 1, escena 0FDC" width="352" loading="lazy">

> **Metal Gear**: ３０１号室前にきました
>
> *Estamos delante de la 301*

Lleva a:

- [Disco 1, escena 09BC](#d1-09BC): 外に出る (salir)

<h3 id="d1-039A">Disco 1, escena 039A</h3>

> **Metal Gear**: ＪＵＮＫＥＲ本部に着きました。どうします？
>
> *Hemos llegado al cuartel de JUNKER. ¿Qué hacemos?*

Lleva a:

- [Disco 1, escena 0802](#d1-0802): 車を降りる (bajar del coche)
- [Disco 1, escena 0856](#d1-0856): 車を降りる (bajar del coche)
- [Disco 1, escena 0916](#d1-0916): 車を降りる (bajar del coche)
- [Disco 1, escena 096A](#d1-096A): 車を降りる (bajar del coche)
- [Disco 1, escena 09BC](#d1-09BC): 車を降りる (bajar del coche)
- [Disco 1, escena 0A48](#d1-0A48): 車を降りる (bajar del coche)
- [Disco 1, escena 0B16](#d1-0B16): 車を降りる (bajar del coche)

<h3 id="d1-0802">Disco 1, escena 0802</h3>

<img src="../imagenes/dibujos/d1_0246.png" alt="Disco 1, escena 0802" width="352" loading="lazy">

> **Metal Gear**: 『アルタミラ』前です
>
> *Delante del &#x27;Altamira&#x27;*

Lleva a:

- [Disco 1, escena 01E6](#d1-01E6): 車に乗る (subir al coche)

<h3 id="d1-0856">Disco 1, escena 0856</h3>

<img src="../imagenes/dibujos/d1_025E.png" alt="Disco 1, escena 0856" width="352" loading="lazy">

> **Metal Gear**: 約束の時間からずいぶんと経っています。ナポレオンは帰ってしまったんじゃないですか？
>
> *Ha pasado mucho de la hora acordada. ¿No se habrá ido Napoleón?*

<h3 id="d1-0916">Disco 1, escena 0916</h3>

<img src="../imagenes/dibujos/d1_0269.png" alt="Disco 1, escena 0916" width="352" loading="lazy">

> **Metal Gear**: 『ジョイ・ディビジョン』前です
>
> *Delante de la &#x27;Joy Division&#x27;*

Lleva a:

- [Disco 1, escena 01E6](#d1-01E6): 車に乗る (subir al coche)
- [Disco 1, escena 1B92](#d1-1B92): 店内に入る (entrar en la tienda)

<h3 id="d1-096A">Disco 1, escena 096A</h3>

> **?**: こらっ、邪魔だ！道の真中につっ立ってんじゃないよ！
>
> *¡Eh, quita de en medio! ¡No te plantes en mitad de la calle!*

Lleva a:

- [Disco 1, escena 01E6](#d1-01E6): 車に乗る (subir al coche)
- [Disco 1, escena 1B92](#d1-1B92): 店内に入る (entrar en la tienda)

<h3 id="d1-09BC">Disco 1, escena 09BC</h3>

<img src="../imagenes/dibujos/d1_029C.png" alt="Disco 1, escena 09BC" width="352" loading="lazy">

> **Metal Gear**: イワン・ロドリゲスの家付近です
>
> *Cerca de la casa de Iván Rodríguez*

Lleva a:

- [Disco 1, escena 01E6](#d1-01E6): 車に乗る (subir al coche)
- [Disco 1, escena 0FCA](#d1-0FCA): ３０１号室に行く (ir a la 301)
- [Disco 1, escena 0FDC](#d1-0FDC): ３０１号室に行く (ir a la 301)

<h3 id="d1-0A48">Disco 1, escena 0A48</h3>

<img src="../imagenes/dibujos/d1_0300.png" alt="Disco 1, escena 0A48" width="352" loading="lazy">

> **Metal Gear**: フレディ・ニ－ルセンのマンションです。あの２階の、２０２号室がそうです
>
> *Es el bloque de pisos de Freddy Nielsen. El 202, en la segunda planta de ahí arriba*

Lleva a:

- [Disco 1, escena 01E6](#d1-01E6): 車に乗る (subir al coche)
- [Disco 1, escena 1382](#d1-1382)
- [Disco 1, escena 13D8](#d1-13D8)

<h3 id="d1-0B16">Disco 1, escena 0B16</h3>

<img src="../imagenes/dibujos/d1_0246.png" alt="Disco 1, escena 0B16" width="352" loading="lazy">

> **Metal Gear**: 『アルタミラ』前です
>
> *Delante del &#x27;Altamira&#x27;*

Lleva a:

- [Disco 1, escena 0206](#d1-0206): 車に乗る (subir al coche)

<h3 id="d1-0206">Disco 1, escena 0206</h3>

<img src="../imagenes/dibujos/d1_0002.png" alt="Disco 1, escena 0206" width="352" loading="lazy">

> **Metal Gear**: 『トライサイクル』に乗りました。何処へ向いますか？
>
> *Estamos en el &#x27;Tricycle&#x27;. ¿Adónde vamos?*

Lleva a:

- [Disco 1, escena 0000](#d1-0000): 車を降りる (bajar del coche)
- [Disco 1, escena 02B4](#d1-02B4): アウタ−・ヘブン (Outer Heaven) / アルタミラ前 (delante del Altamira) / オウリン病院 (hospital Ourin) / ギブスン家 (casa de Gibson) / ギリアンの家 (casa de Gillian) / クィ−ン病院 (hospital Queen) / ＪＵＮＫＥＲ本部 (cuartel de JUNKER)
- [Disco 1, escena 06EA](#d1-06EA)
- [Disco 1, escena 0802](#d1-0802): 車を降りる (bajar del coche)
- [Disco 1, escena 08B6](#d1-08B6): 車を降りる (bajar del coche)
- [Disco 1, escena 08F8](#d1-08F8): 車を降りる (bajar del coche)
- [Disco 1, escena 0910](#d1-0910): 車を降りる (bajar del coche)
- [Disco 1, escena 096A](#d1-096A): 車を降りる (bajar del coche)
- [Disco 1, escena 09C0](#d1-09C0): 車を降りる (bajar del coche)
- [Disco 1, escena 0B10](#d1-0B10): 車を降りる (bajar del coche)
- [Disco 1, escena 0BB0](#d1-0BB0): 車を降りる (bajar del coche)
- [Disco 1, escena 0BDA](#d1-0BDA): 車を降りる (bajar del coche)
- [Disco 1, escena 0CA8](#d1-0CA8): 車を降りる (bajar del coche)
- [Disco 1, escena 0CC8](#d1-0CC8): 車を降りる (bajar del coche)

<h3 id="d1-1382">Disco 1, escena 1382</h3>

<img src="../imagenes/dibujos/d1_0317.png" alt="Disco 1, escena 1382" width="352" loading="lazy">

> **Metal Gear**: ２０２号室・・・・ここです
>
> *La 202... es aquí*

Lleva a:

- [Disco 1, escena 0A48](#d1-0A48): 表に出る (salir a la calle)
- [Disco 1, escena 1422](#d1-1422): 緊張 (tensión)

<h3 id="d1-13D8">Disco 1, escena 13D8</h3>

<img src="../imagenes/dibujos/d1_0317.png" alt="Disco 1, escena 13D8" width="352" loading="lazy">

> **Metal Gear**: ２０２号室・・・・ここです
>
> *La 202... es aquí*

Lleva a:

- [Disco 1, escena 0A48](#d1-0A48): 表に出る (salir a la calle)

<h3 id="d1-1B92">Disco 1, escena 1B92</h3>

<img src="../imagenes/dibujos/d1_026D.png" alt="Disco 1, escena 1B92" width="352" loading="lazy">

> **Metal Gear**: 『ジョイ・ディビジョン』の店内です
>
> *Dentro de la &#x27;Joy Division&#x27;*

Lleva a:

- [Disco 1, escena 0916](#d1-0916): 外に出る (salir)

<h3 id="d1-0000">Disco 1, escena 0000</h3>

Lleva a:

- [Disco 1, escena 0038](#d1-0038)

<h3 id="d1-02B4">Disco 1, escena 02B4</h3>

> **Metal Gear**: ＪＵＮＫＥＲ本部に着きました。どうします？
>
> *Hemos llegado al cuartel de JUNKER. ¿Qué hacemos?*

Lleva a:

- [Disco 1, escena 0000](#d1-0000): 車を降りる (bajar del coche)
- [Disco 1, escena 0802](#d1-0802): 車を降りる (bajar del coche)
- [Disco 1, escena 08B6](#d1-08B6): 車を降りる (bajar del coche)
- [Disco 1, escena 08F8](#d1-08F8): 車を降りる (bajar del coche)
- [Disco 1, escena 0910](#d1-0910): 車を降りる (bajar del coche)
- [Disco 1, escena 096A](#d1-096A): 車を降りる (bajar del coche)
- [Disco 1, escena 09C0](#d1-09C0): 車を降りる (bajar del coche)
- [Disco 1, escena 0B10](#d1-0B10): 車を降りる (bajar del coche)
- [Disco 1, escena 0BB0](#d1-0BB0): 車を降りる (bajar del coche)
- [Disco 1, escena 0BDA](#d1-0BDA): 車を降りる (bajar del coche)
- [Disco 1, escena 0CA8](#d1-0CA8): 車を降りる (bajar del coche)
- [Disco 1, escena 0CC8](#d1-0CC8): 車を降りる (bajar del coche)

<h3 id="d1-06EA">Disco 1, escena 06EA</h3>

<img src="../imagenes/dibujos/d1_0169.png" alt="Disco 1, escena 06EA" width="352" loading="lazy">

Lleva a:

- [Disco 1, escena 0000](#d1-0000)

<h3 id="d1-08B6">Disco 1, escena 08B6</h3>

<img src="../imagenes/dibujos/d1_0246.png" alt="Disco 1, escena 08B6" width="352" loading="lazy">

> **Napoleón**: よぉ、あんたが新しいＪＵＮＫＥＲか・・・
>
> *Así que tú eres el nuevo JUNKER...*

<h3 id="d1-08F8">Disco 1, escena 08F8</h3>

> **Metal Gear**: ナポレオンに逢うにはビデオフォンでコンタクトしないとダメですよ
>
> *Para ver a Napoleón hay que contactar con él por videoteléfono*

<h3 id="d1-0910">Disco 1, escena 0910</h3>

<h3 id="d1-09C0">Disco 1, escena 09C0</h3>

<img src="../imagenes/dibujos/d1_029C.png" alt="Disco 1, escena 09C0" width="352" loading="lazy">

> **Metal Gear**: イワン・ロドリゲスの家付近です
>
> *Cerca de la casa de Iván Rodríguez*

Lleva a:

- [Disco 1, escena 01E6](#d1-01E6): 車に乗る (subir al coche)
- [Disco 1, escena 0FCA](#d1-0FCA): ３０１号室に行く (ir a la 301)
- [Disco 1, escena 0FDC](#d1-0FDC): ３０１号室に行く (ir a la 301)

<h3 id="d1-0B10">Disco 1, escena 0B10</h3>

<img src="../imagenes/dibujos/d1_0246.png" alt="Disco 1, escena 0B10" width="352" loading="lazy">

> **Metal Gear**: 『アルタミラ』前です
>
> *Delante del &#x27;Altamira&#x27;*

Lleva a:

- [Disco 1, escena 0206](#d1-0206): 車に乗る (subir al coche)

<h3 id="d1-0BB0">Disco 1, escena 0BB0</h3>

<img src="../imagenes/dibujos/d1_0446.png" alt="Disco 1, escena 0BB0" width="352" loading="lazy">

> **Metal Gear**: 『アルタミラ』前です
>
> *Delante del &#x27;Altamira&#x27;*

Lleva a:

- [Disco 1, escena 0206](#d1-0206): 車に乗る (subir al coche)
- [Disco 1, escena 1CBC](#d1-1CBC)

<h3 id="d1-0BDA">Disco 1, escena 0BDA</h3>

<img src="../imagenes/dibujos/d1_0463.png" alt="Disco 1, escena 0BDA" width="352" loading="lazy">

> **Metal Gear**: 『アルタミラ』前です
>
> *Delante del &#x27;Altamira&#x27;*

Lleva a:

- [Disco 1, escena 0206](#d1-0206): 車に乗る (subir al coche)
- [Disco 1, escena 1CBC](#d1-1CBC)

<h3 id="d1-0CA8">Disco 1, escena 0CA8</h3>

<img src="../imagenes/dibujos/d1_0246.png" alt="Disco 1, escena 0CA8" width="352" loading="lazy">

> **Metal Gear**: 『アルタミラ』前です
>
> *Delante del &#x27;Altamira&#x27;*

Lleva a:

- [Disco 1, escena 0206](#d1-0206): 車に乗る (subir al coche)

<h3 id="d1-0CC8">Disco 1, escena 0CC8</h3>

> **Metal Gear**: 『アルタミラ』前です
>
> *Delante del &#x27;Altamira&#x27;*

Lleva a:

- [Disco 1, escena 0206](#d1-0206): 車に乗る (subir al coche)

<h3 id="d1-1422">Disco 1, escena 1422</h3>

<img src="../imagenes/dibujos/d1_034A.png" alt="Disco 1, escena 1422" width="352" loading="lazy">

> **Metal Gear**: フレディの居間です
>
> *El salón de Freddy*

Lleva a:

- [Disco 1, escena 14A4](#d1-14A4)
- [Disco 1, escena 14BC](#d1-14BC)

<h3 id="d1-0038">Disco 1, escena 0038</h3>

Lleva a:

- [Disco 1, escena 0A08](#d1-0A08)

<h3 id="d1-14A4">Disco 1, escena 14A4</h3>

> **Gillian**: う－ん・・・これだけでは『フレディ・ニ－ルセン』がスナッチャ－であるとは確証できんな
>
> *Mmm... con esto solo no se puede asegurar que &#x27;Freddy Nielsen&#x27; sea un Snatcher*

Lleva a:

- [Disco 1, escena 14BC](#d1-14BC)

<h3 id="d1-14BC">Disco 1, escena 14BC</h3>

<img src="../imagenes/dibujos/d1_0385.png" alt="Disco 1, escena 14BC" width="352" loading="lazy">

> **Metal Gear**: フレディの浴室です
>
> *El baño de Freddy*

Lleva a:

- [Disco 1, escena 14E0](#d1-14E0)

<h3 id="d1-1CBC">Disco 1, escena 1CBC</h3>

<img src="../imagenes/dibujos/d1_0246.png" alt="Disco 1, escena 1CBC" width="352" loading="lazy">

> **Metal Gear**: ナポレオンが帰ってしまいました・・・
>
> *Napoleón se ha ido...*

Lleva a:

- [Disco 1, escena 0206](#d1-0206): 車に乗る (subir al coche)

<h3 id="d1-0A08">Disco 1, escena 0A08</h3>

<img src="../imagenes/dibujos/d1_029C.png" alt="Disco 1, escena 0A08" width="352" loading="lazy">

> **Metal Gear**: イワン・ロドリゲスの家付近です
>
> *Cerca de la casa de Iván Rodríguez*

Lleva a:

- [Disco 1, escena 01E6](#d1-01E6): 車に乗る (subir al coche)
- [Disco 1, escena 0FCA](#d1-0FCA): ３０１号室に行く (ir a la 301)
- [Disco 1, escena 0FDC](#d1-0FDC): ３０１号室に行く (ir a la 301)

<h3 id="d1-14E0">Disco 1, escena 14E0</h3>

<img src="../imagenes/dibujos/d1_03AE.png" alt="Disco 1, escena 14E0" width="352" loading="lazy">

Lleva a:

- [Disco 1, escena 1950](#d1-1950)

<h3 id="d1-1950">Disco 1, escena 1950</h3>

<img src="../imagenes/dibujos/d1_03F0.png" alt="Disco 1, escena 1950" width="352" loading="lazy">

> **Gillian**: うっ！
>
> *¡Uf!*

Lleva a:

- [Disco 1, escena 0480](#d1-0480)
- [Disco 1, escena 193A](#d1-193A)

<h3 id="d1-0480">Disco 1, escena 0480</h3>

<img src="../imagenes/dibujos/d1_01A7.png" alt="Disco 1, escena 0480" width="352" loading="lazy">

> **Metal Gear**: 報告します・・・。
>
> *Informo...*

<h3 id="d1-193A">Disco 1, escena 193A</h3>

Lleva a:

- [Disco 1, escena 1684](#d1-1684)

<h3 id="d1-1684">Disco 1, escena 1684</h3>

<img src="../imagenes/dibujos/d1_03F9.png" alt="Disco 1, escena 1684" width="352" loading="lazy">

> **Gillian**: ・・・これがスナッチャ－か
>
> *...así que esto es un Snatcher*

Lleva a:

- [Disco 1, escena 158E](#d1-158E)
- [Disco 1, escena 16C8](#d1-16C8)

<h3 id="d1-158E">Disco 1, escena 158E</h3>

<img src="../imagenes/dibujos/d1_0331.png" alt="Disco 1, escena 158E" width="352" loading="lazy">

> **Metal Gear**: 動体反応あり！何かが動いています
>
> *¡Movimiento detectado! Algo se mueve*

Lleva a:

- [Disco 1, escena 1624](#d1-1624): 緊張 (tensión)

<h3 id="d1-16C8">Disco 1, escena 16C8</h3>

<img src="../imagenes/dibujos/d1_0309.png" alt="Disco 1, escena 16C8" width="352" loading="lazy">

Lleva a:

- [Disco 1, escena 158E](#d1-158E)

<h3 id="d1-1624">Disco 1, escena 1624</h3>

<img src="../imagenes/dibujos/d1_03F9.png" alt="Disco 1, escena 1624" width="352" loading="lazy">

> **Metal Gear**: フレディの居間です
>
> *El salón de Freddy*

Lleva a:

- [Disco 1, escena 170E](#d1-170E): 浴室へ行く (ir al baño)

<h3 id="d1-170E">Disco 1, escena 170E</h3>

<img src="../imagenes/dibujos/d1_039C.png" alt="Disco 1, escena 170E" width="352" loading="lazy">

> **Metal Gear**: フレディの浴室です
>
> *El baño de Freddy*

Lleva a:

- [Disco 1, escena 1A20](#d1-1A20)

<h3 id="d1-1A20">Disco 1, escena 1A20</h3>

Lleva a:

- [Disco 1, escena 0480](#d1-0480)
- [Disco 1, escena 18F4](#d1-18F4)

<h3 id="d1-18F4">Disco 1, escena 18F4</h3>

<img src="../imagenes/dibujos/d1_0418.png" alt="Disco 1, escena 18F4" width="352" loading="lazy">

Lleva a:

- [Disco 1, escena 17A2](#d1-17A2)

<h3 id="d1-17A2">Disco 1, escena 17A2</h3>

<img src="../imagenes/dibujos/d1_0421.png" alt="Disco 1, escena 17A2" width="352" loading="lazy">

Pide el disco: 2.

Lleva a:

- [Disco 1, escena 00CC](#d1-00CC)

<h3 id="d1-00CC">Disco 1, escena 00CC</h3>

Lleva a:

- [Disco 1, escena 00EC](#d1-00EC)

<h3 id="d1-00EC">Disco 1, escena 00EC</h3>

Lleva a:

- [Disco 1, escena 0AFE](#d1-0AFE)

<h3 id="d1-0AFE">Disco 1, escena 0AFE</h3>

> **Gillian**: その前にここからどうやって脱出するかだ
>
> *Antes, hay que ver cómo salimos de aquí*

Lleva a:

- [Disco 1, escena 1A72](#d1-1A72): ライトつける (encender la luz)

<h3 id="d1-1A72">Disco 1, escena 1A72</h3>

Lleva a:

- [Disco 1, escena 1AA6](#d1-1AA6)

<h3 id="d1-1AA6">Disco 1, escena 1AA6</h3>

<img src="../imagenes/dibujos/d1_046E.png" alt="Disco 1, escena 1AA6" width="352" loading="lazy">

> **Gillian**: どこまで続いてるんだ？
>
> *¿Hasta dónde llega esto?*

Lleva a:

- [Disco 1, escena 1AE0](#d1-1AE0): 前方 (delante)

<h3 id="d1-1AE0">Disco 1, escena 1AE0</h3>

<img src="../imagenes/dibujos/d1_0472.png" alt="Disco 1, escena 1AE0" width="352" loading="lazy">

> **Gillian**: そうか！ギブスンが殺された工場跡で人影がこつ然と消えたのもこの地下道を使ったんだ
>
> *¡Claro! La figura que desapareció de golpe en la fábrica abandonada donde mataron a Gibson también usó este túnel*

Lleva a:

- [Disco 1, escena 1B52](#d1-1B52)

<h3 id="d1-1B52">Disco 1, escena 1B52</h3>

<img src="../imagenes/dibujos/d1_047B.png" alt="Disco 1, escena 1B52" width="352" loading="lazy">

> **Gillian**: 見ろっ！・・・光だ！！
>
> *¡Mira! ... ¡¡Luz!!*

Lleva a:

- [Disco 1, escena 124C](#d1-124C)

<h3 id="d1-124C">Disco 1, escena 124C</h3>

<img src="../imagenes/dibujos/d1_049D.png" alt="Disco 1, escena 124C" width="352" loading="lazy">

> **Metal Gear**: あれ？変な所に出てきました。あぁ！ここは！！
>
> *¿Eh? Hemos salido a un sitio raro. ¡Ah! ¡Esto es...!*

Lleva a:

- [Disco 1, escena 12AA](#d1-12AA): 居間へ行く (ir al salón)

<h3 id="d1-12AA">Disco 1, escena 12AA</h3>

<img src="../imagenes/dibujos/d1_0363.png" alt="Disco 1, escena 12AA" width="352" loading="lazy">

> **Metal Gear**: フレディの居間です
>
> *El salón de Freddy*

Lleva a:

- [Disco 1, escena 12D2](#d1-12D2): 外に出る (salir)

<h3 id="d1-12D2">Disco 1, escena 12D2</h3>

<img src="../imagenes/dibujos/d1_04A6.png" alt="Disco 1, escena 12D2" width="352" loading="lazy">

> **Metal Gear**: フレディ・ニ－ルセン家前にでました
>
> *Hemos salido delante de la casa de Freddy Nielsen*

Lleva a:

- [Disco 1, escena 1322](#d1-1322): タクシ−に乗る (coger un taxi)

<h3 id="d1-1322">Disco 1, escena 1322</h3>

<img src="../imagenes/dibujos/d1_04B4.png" alt="Disco 1, escena 1322" width="352" loading="lazy">

> **Metal Gear**: タクシ－に乗りました
>
> *Hemos subido a un taxi*

Lleva a:

- [Disco 1, escena 11F8](#d1-11F8): 呼び込み (el que capta clientes)

<h3 id="d1-11F8">Disco 1, escena 11F8</h3>

> **Gillian**: うっ！
>
> *¡Uf!*

Lleva a:

- [Disco 1, escena 0480](#d1-0480)
- [Disco 1, escena 1338](#d1-1338)

<h3 id="d1-1338">Disco 1, escena 1338</h3>

<img src="../imagenes/dibujos/d1_04CA.png" alt="Disco 1, escena 1338" width="352" loading="lazy">

Pide el disco: 2.

Lleva a:

- [Disco 1, escena 00A0](#d1-00A0)

<h3 id="d1-00A0">Disco 1, escena 00A0</h3>

Lleva a:

- [Disco 1, escena 00C0](#d1-00C0)

<h3 id="d1-00C0">Disco 1, escena 00C0</h3>

Lleva a:

- [Disco 1, escena 0D5A](#d1-0D5A)

<h3 id="d1-0D5A">Disco 1, escena 0D5A</h3>

Lleva a:

- [Disco 1, escena 0D66](#d1-0D66)

<h3 id="d1-0A98">Disco 1, escena 0A98</h3>

<img src="../imagenes/dibujos/d1_046A.png" alt="Disco 1, escena 0A98" width="352" loading="lazy">

> **Metal Gear**: ・・・ナ、なんとか、台乗無、・・・いえ大丈夫のようです。少し言語回路の調子が悪いみたいですが・・・
>
> *...B-bueno, de algu-na manera... no, parece que estoy bien. Aunque el circuito del lenguaje me falla un poco...*

Lleva a:

- [Disco 1, escena 1A72](#d1-1A72): ライトつける (encender la luz)

## Disco 2: 114 escenas

El juego empieza de verdad aqu&iacute;: la escena 09CA es la primera de la cabecera, y la 0DAE, la recepci&oacute;n del cuartel de JUNKER, es la primera que espera una orden del jugador.

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 2008 2008" style="width:100%;max-width:2008px;height:auto;background:#10141c;border-radius:6px" font-family="monospace" font-size="10"><defs><marker id="f2" markerWidth="6" markerHeight="6" refX="5" refY="3" orient="auto"><path d="M0,0 L6,3 L0,6 z" fill="#6c7a96"/></marker></defs><line x1="1004" y1="40" x2="1004" y2="76" stroke="#3d4a63" stroke-width="1" marker-end="url(#f2)"/><line x1="1004" y1="98" x2="1004" y2="134" stroke="#3d4a63" stroke-width="1" marker-end="url(#f2)"/><line x1="1004" y1="156" x2="1004" y2="192" stroke="#3d4a63" stroke-width="1" marker-end="url(#f2)"/><line x1="1004" y1="214" x2="1004" y2="250" stroke="#3d4a63" stroke-width="1" marker-end="url(#f2)"/><line x1="1004" y1="272" x2="1004" y2="308" stroke="#3d4a63" stroke-width="1" marker-end="url(#f2)"/><line x1="1004" y1="330" x2="1041" y2="366" stroke="#3d4a63" stroke-width="1" marker-end="url(#f2)"/><line x1="1004" y1="330" x2="745" y2="366" stroke="#3d4a63" stroke-width="1" marker-end="url(#f2)"/><line x1="1004" y1="330" x2="819" y2="366" stroke="#3d4a63" stroke-width="1" marker-end="url(#f2)"/><line x1="1004" y1="330" x2="671" y2="366" stroke="#3d4a63" stroke-width="1" marker-end="url(#f2)"/><line x1="1004" y1="330" x2="967" y2="366" stroke="#3d4a63" stroke-width="1" marker-end="url(#f2)"/><line x1="1004" y1="330" x2="893" y2="366" stroke="#3d4a63" stroke-width="1" marker-end="url(#f2)"/><line x1="1004" y1="330" x2="1189" y2="366" stroke="#3d4a63" stroke-width="1" marker-end="url(#f2)"/><line x1="1004" y1="330" x2="1115" y2="366" stroke="#3d4a63" stroke-width="1" marker-end="url(#f2)"/><line x1="1004" y1="330" x2="1337" y2="366" stroke="#3d4a63" stroke-width="1" marker-end="url(#f2)"/><line x1="1004" y1="330" x2="1263" y2="366" stroke="#3d4a63" stroke-width="1" marker-end="url(#f2)"/><line x1="671" y1="388" x2="1004" y2="308" stroke="#3d4a63" stroke-width="1" marker-end="url(#f2)"/><line x1="745" y1="388" x2="1263" y2="424" stroke="#3d4a63" stroke-width="1" marker-end="url(#f2)"/><line x1="745" y1="388" x2="1337" y2="424" stroke="#3d4a63" stroke-width="1" marker-end="url(#f2)"/><line x1="819" y1="388" x2="1004" y2="308" stroke="#3d4a63" stroke-width="1" marker-end="url(#f2)"/><line x1="893" y1="388" x2="1004" y2="308" stroke="#3d4a63" stroke-width="1" marker-end="url(#f2)"/><line x1="967" y1="388" x2="1004" y2="308" stroke="#3d4a63" stroke-width="1" marker-end="url(#f2)"/><line x1="1041" y1="388" x2="1004" y2="308" stroke="#3d4a63" stroke-width="1" marker-end="url(#f2)"/><line x1="1115" y1="388" x2="1004" y2="308" stroke="#3d4a63" stroke-width="1" marker-end="url(#f2)"/><line x1="1189" y1="388" x2="1004" y2="308" stroke="#3d4a63" stroke-width="1" marker-end="url(#f2)"/><line x1="1263" y1="388" x2="1004" y2="308" stroke="#3d4a63" stroke-width="1" marker-end="url(#f2)"/><line x1="1337" y1="388" x2="1004" y2="308" stroke="#3d4a63" stroke-width="1" marker-end="url(#f2)"/><line x1="1337" y1="388" x2="671" y2="424" stroke="#3d4a63" stroke-width="1" marker-end="url(#f2)"/><line x1="1337" y1="388" x2="745" y2="424" stroke="#3d4a63" stroke-width="1" marker-end="url(#f2)"/><line x1="1337" y1="388" x2="967" y2="424" stroke="#3d4a63" stroke-width="1" marker-end="url(#f2)"/><line x1="1337" y1="388" x2="819" y2="424" stroke="#3d4a63" stroke-width="1" marker-end="url(#f2)"/><line x1="1337" y1="388" x2="1189" y2="424" stroke="#3d4a63" stroke-width="1" marker-end="url(#f2)"/><line x1="1337" y1="388" x2="893" y2="424" stroke="#3d4a63" stroke-width="1" marker-end="url(#f2)"/><line x1="1337" y1="388" x2="1041" y2="424" stroke="#3d4a63" stroke-width="1" marker-end="url(#f2)"/><line x1="1337" y1="388" x2="1115" y2="424" stroke="#3d4a63" stroke-width="1" marker-end="url(#f2)"/><line x1="671" y1="446" x2="745" y2="424" stroke="#3d4a63" stroke-width="1" marker-end="url(#f2)"/><line x1="671" y1="446" x2="967" y2="424" stroke="#3d4a63" stroke-width="1" marker-end="url(#f2)"/><line x1="671" y1="446" x2="819" y2="424" stroke="#3d4a63" stroke-width="1" marker-end="url(#f2)"/><line x1="671" y1="446" x2="1189" y2="424" stroke="#3d4a63" stroke-width="1" marker-end="url(#f2)"/><line x1="671" y1="446" x2="893" y2="424" stroke="#3d4a63" stroke-width="1" marker-end="url(#f2)"/><line x1="671" y1="446" x2="1041" y2="424" stroke="#3d4a63" stroke-width="1" marker-end="url(#f2)"/><line x1="671" y1="446" x2="1115" y2="424" stroke="#3d4a63" stroke-width="1" marker-end="url(#f2)"/><line x1="745" y1="446" x2="42" y2="482" stroke="#3d4a63" stroke-width="1" marker-end="url(#f2)"/><line x1="745" y1="446" x2="1226" y2="482" stroke="#3d4a63" stroke-width="1" marker-end="url(#f2)"/><line x1="745" y1="446" x2="634" y2="482" stroke="#3d4a63" stroke-width="1" marker-end="url(#f2)"/><line x1="745" y1="446" x2="708" y2="482" stroke="#3d4a63" stroke-width="1" marker-end="url(#f2)"/><line x1="745" y1="446" x2="560" y2="482" stroke="#3d4a63" stroke-width="1" marker-end="url(#f2)"/><line x1="745" y1="446" x2="1744" y2="482" stroke="#3d4a63" stroke-width="1" marker-end="url(#f2)"/><line x1="745" y1="446" x2="1078" y2="482" stroke="#3d4a63" stroke-width="1" marker-end="url(#f2)"/><line x1="745" y1="446" x2="1670" y2="482" stroke="#3d4a63" stroke-width="1" marker-end="url(#f2)"/><line x1="819" y1="446" x2="42" y2="482" stroke="#3d4a63" stroke-width="1" marker-end="url(#f2)"/><line x1="819" y1="446" x2="1226" y2="482" stroke="#3d4a63" stroke-width="1" marker-end="url(#f2)"/><line x1="819" y1="446" x2="634" y2="482" stroke="#3d4a63" stroke-width="1" marker-end="url(#f2)"/><line x1="819" y1="446" x2="708" y2="482" stroke="#3d4a63" stroke-width="1" marker-end="url(#f2)"/><line x1="819" y1="446" x2="560" y2="482" stroke="#3d4a63" stroke-width="1" marker-end="url(#f2)"/><line x1="819" y1="446" x2="1744" y2="482" stroke="#3d4a63" stroke-width="1" marker-end="url(#f2)"/><line x1="819" y1="446" x2="1078" y2="482" stroke="#3d4a63" stroke-width="1" marker-end="url(#f2)"/><line x1="819" y1="446" x2="1670" y2="482" stroke="#3d4a63" stroke-width="1" marker-end="url(#f2)"/><line x1="893" y1="446" x2="116" y2="482" stroke="#3d4a63" stroke-width="1" marker-end="url(#f2)"/><line x1="893" y1="446" x2="1374" y2="482" stroke="#3d4a63" stroke-width="1" marker-end="url(#f2)"/><line x1="893" y1="446" x2="1448" y2="482" stroke="#3d4a63" stroke-width="1" marker-end="url(#f2)"/><line x1="893" y1="446" x2="1300" y2="482" stroke="#3d4a63" stroke-width="1" marker-end="url(#f2)"/><line x1="893" y1="446" x2="930" y2="482" stroke="#3d4a63" stroke-width="1" marker-end="url(#f2)"/><line x1="893" y1="446" x2="1004" y2="482" stroke="#3d4a63" stroke-width="1" marker-end="url(#f2)"/><line x1="893" y1="446" x2="782" y2="482" stroke="#3d4a63" stroke-width="1" marker-end="url(#f2)"/><line x1="893" y1="446" x2="1596" y2="482" stroke="#3d4a63" stroke-width="1" marker-end="url(#f2)"/><line x1="893" y1="446" x2="1522" y2="482" stroke="#3d4a63" stroke-width="1" marker-end="url(#f2)"/><line x1="893" y1="446" x2="1152" y2="482" stroke="#3d4a63" stroke-width="1" marker-end="url(#f2)"/><line x1="893" y1="446" x2="856" y2="482" stroke="#3d4a63" stroke-width="1" marker-end="url(#f2)"/><line x1="893" y1="446" x2="1818" y2="482" stroke="#3d4a63" stroke-width="1" marker-end="url(#f2)"/><line x1="967" y1="446" x2="116" y2="482" stroke="#3d4a63" stroke-width="1" marker-end="url(#f2)"/><line x1="967" y1="446" x2="1892" y2="482" stroke="#3d4a63" stroke-width="1" marker-end="url(#f2)"/><line x1="1115" y1="446" x2="338" y2="482" stroke="#3d4a63" stroke-width="1" marker-end="url(#f2)"/><line x1="1115" y1="446" x2="745" y2="424" stroke="#3d4a63" stroke-width="1" marker-end="url(#f2)"/><line x1="1115" y1="446" x2="190" y2="482" stroke="#3d4a63" stroke-width="1" marker-end="url(#f2)"/><line x1="1115" y1="446" x2="634" y2="482" stroke="#3d4a63" stroke-width="1" marker-end="url(#f2)"/><line x1="1115" y1="446" x2="708" y2="482" stroke="#3d4a63" stroke-width="1" marker-end="url(#f2)"/><line x1="1115" y1="446" x2="560" y2="482" stroke="#3d4a63" stroke-width="1" marker-end="url(#f2)"/><line x1="1115" y1="446" x2="1744" y2="482" stroke="#3d4a63" stroke-width="1" marker-end="url(#f2)"/><line x1="1115" y1="446" x2="1078" y2="482" stroke="#3d4a63" stroke-width="1" marker-end="url(#f2)"/><line x1="1115" y1="446" x2="1670" y2="482" stroke="#3d4a63" stroke-width="1" marker-end="url(#f2)"/><line x1="1189" y1="446" x2="412" y2="482" stroke="#3d4a63" stroke-width="1" marker-end="url(#f2)"/><line x1="1189" y1="446" x2="486" y2="482" stroke="#3d4a63" stroke-width="1" marker-end="url(#f2)"/><line x1="1189" y1="446" x2="264" y2="482" stroke="#3d4a63" stroke-width="1" marker-end="url(#f2)"/><line x1="1189" y1="446" x2="930" y2="482" stroke="#3d4a63" stroke-width="1" marker-end="url(#f2)"/><line x1="1189" y1="446" x2="782" y2="482" stroke="#3d4a63" stroke-width="1" marker-end="url(#f2)"/><line x1="1189" y1="446" x2="1596" y2="482" stroke="#3d4a63" stroke-width="1" marker-end="url(#f2)"/><line x1="1189" y1="446" x2="1522" y2="482" stroke="#3d4a63" stroke-width="1" marker-end="url(#f2)"/><line x1="1189" y1="446" x2="1152" y2="482" stroke="#3d4a63" stroke-width="1" marker-end="url(#f2)"/><line x1="1189" y1="446" x2="856" y2="482" stroke="#3d4a63" stroke-width="1" marker-end="url(#f2)"/><line x1="1189" y1="446" x2="1818" y2="482" stroke="#3d4a63" stroke-width="1" marker-end="url(#f2)"/><line x1="1263" y1="446" x2="1337" y2="424" stroke="#3d4a63" stroke-width="1" marker-end="url(#f2)"/><line x1="1337" y1="446" x2="1966" y2="482" stroke="#3d4a63" stroke-width="1" marker-end="url(#f2)"/><line x1="42" y1="504" x2="671" y2="424" stroke="#3d4a63" stroke-width="1" marker-end="url(#f2)"/><line x1="42" y1="504" x2="745" y2="424" stroke="#3d4a63" stroke-width="1" marker-end="url(#f2)"/><line x1="42" y1="504" x2="967" y2="424" stroke="#3d4a63" stroke-width="1" marker-end="url(#f2)"/><line x1="42" y1="504" x2="819" y2="424" stroke="#3d4a63" stroke-width="1" marker-end="url(#f2)"/><line x1="42" y1="504" x2="1189" y2="424" stroke="#3d4a63" stroke-width="1" marker-end="url(#f2)"/><line x1="42" y1="504" x2="893" y2="424" stroke="#3d4a63" stroke-width="1" marker-end="url(#f2)"/><line x1="42" y1="504" x2="1041" y2="424" stroke="#3d4a63" stroke-width="1" marker-end="url(#f2)"/><line x1="42" y1="504" x2="1115" y2="424" stroke="#3d4a63" stroke-width="1" marker-end="url(#f2)"/><line x1="116" y1="504" x2="671" y2="540" stroke="#3d4a63" stroke-width="1" marker-end="url(#f2)"/><line x1="116" y1="504" x2="597" y2="540" stroke="#3d4a63" stroke-width="1" marker-end="url(#f2)"/><line x1="116" y1="504" x2="486" y2="482" stroke="#3d4a63" stroke-width="1" marker-end="url(#f2)"/><line x1="116" y1="504" x2="264" y2="482" stroke="#3d4a63" stroke-width="1" marker-end="url(#f2)"/><line x1="116" y1="504" x2="819" y2="540" stroke="#3d4a63" stroke-width="1" marker-end="url(#f2)"/><line x1="116" y1="504" x2="745" y2="540" stroke="#3d4a63" stroke-width="1" marker-end="url(#f2)"/><line x1="116" y1="504" x2="745" y2="424" stroke="#3d4a63" stroke-width="1" marker-end="url(#f2)"/><line x1="116" y1="504" x2="1041" y2="540" stroke="#3d4a63" stroke-width="1" marker-end="url(#f2)"/><line x1="116" y1="504" x2="1189" y2="540" stroke="#3d4a63" stroke-width="1" marker-end="url(#f2)"/><line x1="116" y1="504" x2="967" y2="540" stroke="#3d4a63" stroke-width="1" marker-end="url(#f2)"/><line x1="116" y1="504" x2="967" y2="424" stroke="#3d4a63" stroke-width="1" marker-end="url(#f2)"/><line x1="116" y1="504" x2="1337" y2="540" stroke="#3d4a63" stroke-width="1" marker-end="url(#f2)"/><line x1="116" y1="504" x2="893" y2="540" stroke="#3d4a63" stroke-width="1" marker-end="url(#f2)"/><line x1="116" y1="504" x2="1115" y2="540" stroke="#3d4a63" stroke-width="1" marker-end="url(#f2)"/><line x1="190" y1="504" x2="42" y2="482" stroke="#3d4a63" stroke-width="1" marker-end="url(#f2)"/><line x1="190" y1="504" x2="1226" y2="482" stroke="#3d4a63" stroke-width="1" marker-end="url(#f2)"/><line x1="190" y1="504" x2="634" y2="482" stroke="#3d4a63" stroke-width="1" marker-end="url(#f2)"/><line x1="190" y1="504" x2="708" y2="482" stroke="#3d4a63" stroke-width="1" marker-end="url(#f2)"/><line x1="190" y1="504" x2="560" y2="482" stroke="#3d4a63" stroke-width="1" marker-end="url(#f2)"/><line x1="190" y1="504" x2="1744" y2="482" stroke="#3d4a63" stroke-width="1" marker-end="url(#f2)"/><line x1="190" y1="504" x2="1078" y2="482" stroke="#3d4a63" stroke-width="1" marker-end="url(#f2)"/><line x1="190" y1="504" x2="1670" y2="482" stroke="#3d4a63" stroke-width="1" marker-end="url(#f2)"/><line x1="264" y1="504" x2="116" y2="482" stroke="#3d4a63" stroke-width="1" marker-end="url(#f2)"/><line x1="264" y1="504" x2="1374" y2="482" stroke="#3d4a63" stroke-width="1" marker-end="url(#f2)"/><line x1="264" y1="504" x2="1448" y2="482" stroke="#3d4a63" stroke-width="1" marker-end="url(#f2)"/><line x1="264" y1="504" x2="1300" y2="482" stroke="#3d4a63" stroke-width="1" marker-end="url(#f2)"/><line x1="264" y1="504" x2="930" y2="482" stroke="#3d4a63" stroke-width="1" marker-end="url(#f2)"/><line x1="264" y1="504" x2="1004" y2="482" stroke="#3d4a63" stroke-width="1" marker-end="url(#f2)"/><line x1="264" y1="504" x2="782" y2="482" stroke="#3d4a63" stroke-width="1" marker-end="url(#f2)"/><line x1="264" y1="504" x2="1596" y2="482" stroke="#3d4a63" stroke-width="1" marker-end="url(#f2)"/><line x1="264" y1="504" x2="1522" y2="482" stroke="#3d4a63" stroke-width="1" marker-end="url(#f2)"/><line x1="264" y1="504" x2="1152" y2="482" stroke="#3d4a63" stroke-width="1" marker-end="url(#f2)"/><line x1="264" y1="504" x2="856" y2="482" stroke="#3d4a63" stroke-width="1" marker-end="url(#f2)"/><line x1="264" y1="504" x2="1818" y2="482" stroke="#3d4a63" stroke-width="1" marker-end="url(#f2)"/><line x1="338" y1="504" x2="745" y2="424" stroke="#3d4a63" stroke-width="1" marker-end="url(#f2)"/><line x1="338" y1="504" x2="190" y2="482" stroke="#3d4a63" stroke-width="1" marker-end="url(#f2)"/><line x1="338" y1="504" x2="634" y2="482" stroke="#3d4a63" stroke-width="1" marker-end="url(#f2)"/><line x1="338" y1="504" x2="708" y2="482" stroke="#3d4a63" stroke-width="1" marker-end="url(#f2)"/><line x1="338" y1="504" x2="560" y2="482" stroke="#3d4a63" stroke-width="1" marker-end="url(#f2)"/><line x1="338" y1="504" x2="1744" y2="482" stroke="#3d4a63" stroke-width="1" marker-end="url(#f2)"/><line x1="338" y1="504" x2="1078" y2="482" stroke="#3d4a63" stroke-width="1" marker-end="url(#f2)"/><line x1="338" y1="504" x2="1670" y2="482" stroke="#3d4a63" stroke-width="1" marker-end="url(#f2)"/><line x1="412" y1="504" x2="486" y2="482" stroke="#3d4a63" stroke-width="1" marker-end="url(#f2)"/><line x1="412" y1="504" x2="264" y2="482" stroke="#3d4a63" stroke-width="1" marker-end="url(#f2)"/><line x1="412" y1="504" x2="930" y2="482" stroke="#3d4a63" stroke-width="1" marker-end="url(#f2)"/><line x1="412" y1="504" x2="782" y2="482" stroke="#3d4a63" stroke-width="1" marker-end="url(#f2)"/><line x1="412" y1="504" x2="1596" y2="482" stroke="#3d4a63" stroke-width="1" marker-end="url(#f2)"/><line x1="412" y1="504" x2="1522" y2="482" stroke="#3d4a63" stroke-width="1" marker-end="url(#f2)"/><line x1="412" y1="504" x2="1152" y2="482" stroke="#3d4a63" stroke-width="1" marker-end="url(#f2)"/><line x1="412" y1="504" x2="856" y2="482" stroke="#3d4a63" stroke-width="1" marker-end="url(#f2)"/><line x1="412" y1="504" x2="1818" y2="482" stroke="#3d4a63" stroke-width="1" marker-end="url(#f2)"/><line x1="486" y1="504" x2="116" y2="482" stroke="#3d4a63" stroke-width="1" marker-end="url(#f2)"/><line x1="486" y1="504" x2="1374" y2="482" stroke="#3d4a63" stroke-width="1" marker-end="url(#f2)"/><line x1="486" y1="504" x2="1448" y2="482" stroke="#3d4a63" stroke-width="1" marker-end="url(#f2)"/><line x1="486" y1="504" x2="1300" y2="482" stroke="#3d4a63" stroke-width="1" marker-end="url(#f2)"/><line x1="486" y1="504" x2="930" y2="482" stroke="#3d4a63" stroke-width="1" marker-end="url(#f2)"/><line x1="486" y1="504" x2="1004" y2="482" stroke="#3d4a63" stroke-width="1" marker-end="url(#f2)"/><line x1="486" y1="504" x2="782" y2="482" stroke="#3d4a63" stroke-width="1" marker-end="url(#f2)"/><line x1="486" y1="504" x2="1596" y2="482" stroke="#3d4a63" stroke-width="1" marker-end="url(#f2)"/><line x1="486" y1="504" x2="1522" y2="482" stroke="#3d4a63" stroke-width="1" marker-end="url(#f2)"/><line x1="486" y1="504" x2="1152" y2="482" stroke="#3d4a63" stroke-width="1" marker-end="url(#f2)"/><line x1="486" y1="504" x2="856" y2="482" stroke="#3d4a63" stroke-width="1" marker-end="url(#f2)"/><line x1="486" y1="504" x2="1818" y2="482" stroke="#3d4a63" stroke-width="1" marker-end="url(#f2)"/><line x1="560" y1="504" x2="1226" y2="482" stroke="#3d4a63" stroke-width="1" marker-end="url(#f2)"/><line x1="560" y1="504" x2="1078" y2="482" stroke="#3d4a63" stroke-width="1" marker-end="url(#f2)"/><line x1="560" y1="504" x2="1744" y2="482" stroke="#3d4a63" stroke-width="1" marker-end="url(#f2)"/><line x1="560" y1="504" x2="745" y2="424" stroke="#3d4a63" stroke-width="1" marker-end="url(#f2)"/><line x1="560" y1="504" x2="190" y2="482" stroke="#3d4a63" stroke-width="1" marker-end="url(#f2)"/><line x1="560" y1="504" x2="1670" y2="482" stroke="#3d4a63" stroke-width="1" marker-end="url(#f2)"/><line x1="634" y1="504" x2="1226" y2="482" stroke="#3d4a63" stroke-width="1" marker-end="url(#f2)"/><line x1="634" y1="504" x2="1078" y2="482" stroke="#3d4a63" stroke-width="1" marker-end="url(#f2)"/><line x1="634" y1="504" x2="1744" y2="482" stroke="#3d4a63" stroke-width="1" marker-end="url(#f2)"/><line x1="634" y1="504" x2="745" y2="424" stroke="#3d4a63" stroke-width="1" marker-end="url(#f2)"/><line x1="634" y1="504" x2="190" y2="482" stroke="#3d4a63" stroke-width="1" marker-end="url(#f2)"/><line x1="634" y1="504" x2="1670" y2="482" stroke="#3d4a63" stroke-width="1" marker-end="url(#f2)"/><line x1="708" y1="504" x2="1226" y2="482" stroke="#3d4a63" stroke-width="1" marker-end="url(#f2)"/><line x1="708" y1="504" x2="1078" y2="482" stroke="#3d4a63" stroke-width="1" marker-end="url(#f2)"/><line x1="708" y1="504" x2="1744" y2="482" stroke="#3d4a63" stroke-width="1" marker-end="url(#f2)"/><line x1="708" y1="504" x2="745" y2="424" stroke="#3d4a63" stroke-width="1" marker-end="url(#f2)"/><line x1="708" y1="504" x2="190" y2="482" stroke="#3d4a63" stroke-width="1" marker-end="url(#f2)"/><line x1="708" y1="504" x2="1670" y2="482" stroke="#3d4a63" stroke-width="1" marker-end="url(#f2)"/><line x1="782" y1="504" x2="1374" y2="482" stroke="#3d4a63" stroke-width="1" marker-end="url(#f2)"/><line x1="782" y1="504" x2="1300" y2="482" stroke="#3d4a63" stroke-width="1" marker-end="url(#f2)"/><line x1="782" y1="504" x2="486" y2="482" stroke="#3d4a63" stroke-width="1" marker-end="url(#f2)"/><line x1="782" y1="504" x2="264" y2="482" stroke="#3d4a63" stroke-width="1" marker-end="url(#f2)"/><line x1="782" y1="504" x2="1596" y2="482" stroke="#3d4a63" stroke-width="1" marker-end="url(#f2)"/><line x1="782" y1="504" x2="1522" y2="482" stroke="#3d4a63" stroke-width="1" marker-end="url(#f2)"/><line x1="782" y1="504" x2="1152" y2="482" stroke="#3d4a63" stroke-width="1" marker-end="url(#f2)"/><line x1="782" y1="504" x2="856" y2="482" stroke="#3d4a63" stroke-width="1" marker-end="url(#f2)"/><line x1="782" y1="504" x2="1818" y2="482" stroke="#3d4a63" stroke-width="1" marker-end="url(#f2)"/><line x1="856" y1="504" x2="1374" y2="482" stroke="#3d4a63" stroke-width="1" marker-end="url(#f2)"/><line x1="856" y1="504" x2="1448" y2="482" stroke="#3d4a63" stroke-width="1" marker-end="url(#f2)"/><line x1="856" y1="504" x2="1300" y2="482" stroke="#3d4a63" stroke-width="1" marker-end="url(#f2)"/><line x1="856" y1="504" x2="486" y2="482" stroke="#3d4a63" stroke-width="1" marker-end="url(#f2)"/><line x1="856" y1="504" x2="1263" y2="540" stroke="#3d4a63" stroke-width="1" marker-end="url(#f2)"/><line x1="856" y1="504" x2="264" y2="482" stroke="#3d4a63" stroke-width="1" marker-end="url(#f2)"/><line x1="856" y1="504" x2="930" y2="482" stroke="#3d4a63" stroke-width="1" marker-end="url(#f2)"/><line x1="856" y1="504" x2="1004" y2="482" stroke="#3d4a63" stroke-width="1" marker-end="url(#f2)"/><line x1="856" y1="504" x2="782" y2="482" stroke="#3d4a63" stroke-width="1" marker-end="url(#f2)"/><line x1="856" y1="504" x2="1818" y2="482" stroke="#3d4a63" stroke-width="1" marker-end="url(#f2)"/><line x1="856" y1="504" x2="1596" y2="482" stroke="#3d4a63" stroke-width="1" marker-end="url(#f2)"/><line x1="856" y1="504" x2="1522" y2="482" stroke="#3d4a63" stroke-width="1" marker-end="url(#f2)"/><line x1="930" y1="504" x2="1374" y2="482" stroke="#3d4a63" stroke-width="1" marker-end="url(#f2)"/><line x1="930" y1="504" x2="1300" y2="482" stroke="#3d4a63" stroke-width="1" marker-end="url(#f2)"/><line x1="930" y1="504" x2="486" y2="482" stroke="#3d4a63" stroke-width="1" marker-end="url(#f2)"/><line x1="930" y1="504" x2="264" y2="482" stroke="#3d4a63" stroke-width="1" marker-end="url(#f2)"/><line x1="930" y1="504" x2="1596" y2="482" stroke="#3d4a63" stroke-width="1" marker-end="url(#f2)"/><line x1="930" y1="504" x2="1522" y2="482" stroke="#3d4a63" stroke-width="1" marker-end="url(#f2)"/><line x1="930" y1="504" x2="1152" y2="482" stroke="#3d4a63" stroke-width="1" marker-end="url(#f2)"/><line x1="930" y1="504" x2="856" y2="482" stroke="#3d4a63" stroke-width="1" marker-end="url(#f2)"/><line x1="930" y1="504" x2="1818" y2="482" stroke="#3d4a63" stroke-width="1" marker-end="url(#f2)"/><line x1="1004" y1="504" x2="1448" y2="482" stroke="#3d4a63" stroke-width="1" marker-end="url(#f2)"/><line x1="1004" y1="504" x2="1263" y2="540" stroke="#3d4a63" stroke-width="1" marker-end="url(#f2)"/><line x1="1004" y1="504" x2="1522" y2="482" stroke="#3d4a63" stroke-width="1" marker-end="url(#f2)"/><line x1="1004" y1="504" x2="856" y2="482" stroke="#3d4a63" stroke-width="1" marker-end="url(#f2)"/><line x1="1004" y1="504" x2="1818" y2="482" stroke="#3d4a63" stroke-width="1" marker-end="url(#f2)"/><line x1="1078" y1="504" x2="1226" y2="482" stroke="#3d4a63" stroke-width="1" marker-end="url(#f2)"/><line x1="1078" y1="504" x2="634" y2="482" stroke="#3d4a63" stroke-width="1" marker-end="url(#f2)"/><line x1="1078" y1="504" x2="708" y2="482" stroke="#3d4a63" stroke-width="1" marker-end="url(#f2)"/><line x1="1078" y1="504" x2="560" y2="482" stroke="#3d4a63" stroke-width="1" marker-end="url(#f2)"/><line x1="1078" y1="504" x2="1744" y2="482" stroke="#3d4a63" stroke-width="1" marker-end="url(#f2)"/><line x1="1078" y1="504" x2="745" y2="424" stroke="#3d4a63" stroke-width="1" marker-end="url(#f2)"/><line x1="1078" y1="504" x2="190" y2="482" stroke="#3d4a63" stroke-width="1" marker-end="url(#f2)"/><line x1="1078" y1="504" x2="1670" y2="482" stroke="#3d4a63" stroke-width="1" marker-end="url(#f2)"/><line x1="1152" y1="504" x2="1374" y2="482" stroke="#3d4a63" stroke-width="1" marker-end="url(#f2)"/><line x1="1152" y1="504" x2="486" y2="482" stroke="#3d4a63" stroke-width="1" marker-end="url(#f2)"/><line x1="1152" y1="504" x2="930" y2="482" stroke="#3d4a63" stroke-width="1" marker-end="url(#f2)"/><line x1="1152" y1="504" x2="1818" y2="482" stroke="#3d4a63" stroke-width="1" marker-end="url(#f2)"/><line x1="1152" y1="504" x2="1596" y2="482" stroke="#3d4a63" stroke-width="1" marker-end="url(#f2)"/><line x1="1226" y1="504" x2="745" y2="424" stroke="#3d4a63" stroke-width="1" marker-end="url(#f2)"/><line x1="1226" y1="504" x2="190" y2="482" stroke="#3d4a63" stroke-width="1" marker-end="url(#f2)"/><line x1="1226" y1="504" x2="634" y2="482" stroke="#3d4a63" stroke-width="1" marker-end="url(#f2)"/><line x1="1226" y1="504" x2="708" y2="482" stroke="#3d4a63" stroke-width="1" marker-end="url(#f2)"/><line x1="1226" y1="504" x2="560" y2="482" stroke="#3d4a63" stroke-width="1" marker-end="url(#f2)"/><line x1="1226" y1="504" x2="1744" y2="482" stroke="#3d4a63" stroke-width="1" marker-end="url(#f2)"/><line x1="1226" y1="504" x2="1078" y2="482" stroke="#3d4a63" stroke-width="1" marker-end="url(#f2)"/><line x1="1226" y1="504" x2="1670" y2="482" stroke="#3d4a63" stroke-width="1" marker-end="url(#f2)"/><line x1="1300" y1="504" x2="486" y2="482" stroke="#3d4a63" stroke-width="1" marker-end="url(#f2)"/><line x1="1300" y1="504" x2="264" y2="482" stroke="#3d4a63" stroke-width="1" marker-end="url(#f2)"/><line x1="1300" y1="504" x2="930" y2="482" stroke="#3d4a63" stroke-width="1" marker-end="url(#f2)"/><line x1="1300" y1="504" x2="782" y2="482" stroke="#3d4a63" stroke-width="1" marker-end="url(#f2)"/><line x1="1300" y1="504" x2="1596" y2="482" stroke="#3d4a63" stroke-width="1" marker-end="url(#f2)"/><line x1="1300" y1="504" x2="1522" y2="482" stroke="#3d4a63" stroke-width="1" marker-end="url(#f2)"/><line x1="1300" y1="504" x2="1152" y2="482" stroke="#3d4a63" stroke-width="1" marker-end="url(#f2)"/><line x1="1300" y1="504" x2="856" y2="482" stroke="#3d4a63" stroke-width="1" marker-end="url(#f2)"/><line x1="1300" y1="504" x2="1818" y2="482" stroke="#3d4a63" stroke-width="1" marker-end="url(#f2)"/><line x1="1374" y1="504" x2="486" y2="482" stroke="#3d4a63" stroke-width="1" marker-end="url(#f2)"/><line x1="1374" y1="504" x2="264" y2="482" stroke="#3d4a63" stroke-width="1" marker-end="url(#f2)"/><line x1="1374" y1="504" x2="930" y2="482" stroke="#3d4a63" stroke-width="1" marker-end="url(#f2)"/><line x1="1374" y1="504" x2="782" y2="482" stroke="#3d4a63" stroke-width="1" marker-end="url(#f2)"/><line x1="1374" y1="504" x2="1596" y2="482" stroke="#3d4a63" stroke-width="1" marker-end="url(#f2)"/><line x1="1374" y1="504" x2="1522" y2="482" stroke="#3d4a63" stroke-width="1" marker-end="url(#f2)"/><line x1="1374" y1="504" x2="1152" y2="482" stroke="#3d4a63" stroke-width="1" marker-end="url(#f2)"/><line x1="1374" y1="504" x2="856" y2="482" stroke="#3d4a63" stroke-width="1" marker-end="url(#f2)"/><line x1="1374" y1="504" x2="1818" y2="482" stroke="#3d4a63" stroke-width="1" marker-end="url(#f2)"/><line x1="1448" y1="504" x2="1263" y2="540" stroke="#3d4a63" stroke-width="1" marker-end="url(#f2)"/><line x1="1448" y1="504" x2="1004" y2="482" stroke="#3d4a63" stroke-width="1" marker-end="url(#f2)"/><line x1="1448" y1="504" x2="1522" y2="482" stroke="#3d4a63" stroke-width="1" marker-end="url(#f2)"/><line x1="1448" y1="504" x2="856" y2="482" stroke="#3d4a63" stroke-width="1" marker-end="url(#f2)"/><line x1="1448" y1="504" x2="1818" y2="482" stroke="#3d4a63" stroke-width="1" marker-end="url(#f2)"/><line x1="1522" y1="504" x2="1374" y2="482" stroke="#3d4a63" stroke-width="1" marker-end="url(#f2)"/><line x1="1522" y1="504" x2="1448" y2="482" stroke="#3d4a63" stroke-width="1" marker-end="url(#f2)"/><line x1="1522" y1="504" x2="1300" y2="482" stroke="#3d4a63" stroke-width="1" marker-end="url(#f2)"/><line x1="1522" y1="504" x2="486" y2="482" stroke="#3d4a63" stroke-width="1" marker-end="url(#f2)"/><line x1="1522" y1="504" x2="1263" y2="540" stroke="#3d4a63" stroke-width="1" marker-end="url(#f2)"/><line x1="1522" y1="504" x2="264" y2="482" stroke="#3d4a63" stroke-width="1" marker-end="url(#f2)"/><line x1="1522" y1="504" x2="930" y2="482" stroke="#3d4a63" stroke-width="1" marker-end="url(#f2)"/><line x1="1522" y1="504" x2="1004" y2="482" stroke="#3d4a63" stroke-width="1" marker-end="url(#f2)"/><line x1="1522" y1="504" x2="782" y2="482" stroke="#3d4a63" stroke-width="1" marker-end="url(#f2)"/><line x1="1522" y1="504" x2="1152" y2="482" stroke="#3d4a63" stroke-width="1" marker-end="url(#f2)"/><line x1="1522" y1="504" x2="856" y2="482" stroke="#3d4a63" stroke-width="1" marker-end="url(#f2)"/><line x1="1522" y1="504" x2="1818" y2="482" stroke="#3d4a63" stroke-width="1" marker-end="url(#f2)"/><line x1="1596" y1="504" x2="1374" y2="482" stroke="#3d4a63" stroke-width="1" marker-end="url(#f2)"/><line x1="1596" y1="504" x2="1448" y2="482" stroke="#3d4a63" stroke-width="1" marker-end="url(#f2)"/><line x1="1596" y1="504" x2="1300" y2="482" stroke="#3d4a63" stroke-width="1" marker-end="url(#f2)"/><line x1="1596" y1="504" x2="486" y2="482" stroke="#3d4a63" stroke-width="1" marker-end="url(#f2)"/><line x1="1596" y1="504" x2="1263" y2="540" stroke="#3d4a63" stroke-width="1" marker-end="url(#f2)"/><line x1="1596" y1="504" x2="264" y2="482" stroke="#3d4a63" stroke-width="1" marker-end="url(#f2)"/><line x1="1596" y1="504" x2="930" y2="482" stroke="#3d4a63" stroke-width="1" marker-end="url(#f2)"/><line x1="1596" y1="504" x2="1004" y2="482" stroke="#3d4a63" stroke-width="1" marker-end="url(#f2)"/><line x1="1596" y1="504" x2="782" y2="482" stroke="#3d4a63" stroke-width="1" marker-end="url(#f2)"/><line x1="1596" y1="504" x2="1152" y2="482" stroke="#3d4a63" stroke-width="1" marker-end="url(#f2)"/><line x1="1596" y1="504" x2="856" y2="482" stroke="#3d4a63" stroke-width="1" marker-end="url(#f2)"/><line x1="1596" y1="504" x2="1818" y2="482" stroke="#3d4a63" stroke-width="1" marker-end="url(#f2)"/><line x1="1670" y1="504" x2="1226" y2="482" stroke="#3d4a63" stroke-width="1" marker-end="url(#f2)"/><line x1="1670" y1="504" x2="1078" y2="482" stroke="#3d4a63" stroke-width="1" marker-end="url(#f2)"/><line x1="1670" y1="504" x2="634" y2="482" stroke="#3d4a63" stroke-width="1" marker-end="url(#f2)"/><line x1="1670" y1="504" x2="708" y2="482" stroke="#3d4a63" stroke-width="1" marker-end="url(#f2)"/><line x1="1670" y1="504" x2="560" y2="482" stroke="#3d4a63" stroke-width="1" marker-end="url(#f2)"/><line x1="1670" y1="504" x2="745" y2="424" stroke="#3d4a63" stroke-width="1" marker-end="url(#f2)"/><line x1="1670" y1="504" x2="190" y2="482" stroke="#3d4a63" stroke-width="1" marker-end="url(#f2)"/><line x1="1670" y1="504" x2="1744" y2="482" stroke="#3d4a63" stroke-width="1" marker-end="url(#f2)"/><line x1="1744" y1="504" x2="1226" y2="482" stroke="#3d4a63" stroke-width="1" marker-end="url(#f2)"/><line x1="1744" y1="504" x2="1078" y2="482" stroke="#3d4a63" stroke-width="1" marker-end="url(#f2)"/><line x1="1744" y1="504" x2="634" y2="482" stroke="#3d4a63" stroke-width="1" marker-end="url(#f2)"/><line x1="1744" y1="504" x2="708" y2="482" stroke="#3d4a63" stroke-width="1" marker-end="url(#f2)"/><line x1="1744" y1="504" x2="560" y2="482" stroke="#3d4a63" stroke-width="1" marker-end="url(#f2)"/><line x1="1744" y1="504" x2="745" y2="424" stroke="#3d4a63" stroke-width="1" marker-end="url(#f2)"/><line x1="1744" y1="504" x2="190" y2="482" stroke="#3d4a63" stroke-width="1" marker-end="url(#f2)"/><line x1="1744" y1="504" x2="1670" y2="482" stroke="#3d4a63" stroke-width="1" marker-end="url(#f2)"/><line x1="1818" y1="504" x2="1374" y2="482" stroke="#3d4a63" stroke-width="1" marker-end="url(#f2)"/><line x1="1818" y1="504" x2="1448" y2="482" stroke="#3d4a63" stroke-width="1" marker-end="url(#f2)"/><line x1="1818" y1="504" x2="1300" y2="482" stroke="#3d4a63" stroke-width="1" marker-end="url(#f2)"/><line x1="1818" y1="504" x2="486" y2="482" stroke="#3d4a63" stroke-width="1" marker-end="url(#f2)"/><line x1="1818" y1="504" x2="1263" y2="540" stroke="#3d4a63" stroke-width="1" marker-end="url(#f2)"/><line x1="1818" y1="504" x2="264" y2="482" stroke="#3d4a63" stroke-width="1" marker-end="url(#f2)"/><line x1="1818" y1="504" x2="930" y2="482" stroke="#3d4a63" stroke-width="1" marker-end="url(#f2)"/><line x1="1818" y1="504" x2="1004" y2="482" stroke="#3d4a63" stroke-width="1" marker-end="url(#f2)"/><line x1="1818" y1="504" x2="782" y2="482" stroke="#3d4a63" stroke-width="1" marker-end="url(#f2)"/><line x1="1818" y1="504" x2="1152" y2="482" stroke="#3d4a63" stroke-width="1" marker-end="url(#f2)"/><line x1="1818" y1="504" x2="856" y2="482" stroke="#3d4a63" stroke-width="1" marker-end="url(#f2)"/><line x1="1818" y1="504" x2="1596" y2="482" stroke="#3d4a63" stroke-width="1" marker-end="url(#f2)"/><line x1="1818" y1="504" x2="1522" y2="482" stroke="#3d4a63" stroke-width="1" marker-end="url(#f2)"/><line x1="1892" y1="504" x2="116" y2="482" stroke="#3d4a63" stroke-width="1" marker-end="url(#f2)"/><line x1="1966" y1="504" x2="1411" y2="540" stroke="#3d4a63" stroke-width="1" marker-end="url(#f2)"/><line x1="597" y1="562" x2="486" y2="482" stroke="#3d4a63" stroke-width="1" marker-end="url(#f2)"/><line x1="597" y1="562" x2="264" y2="482" stroke="#3d4a63" stroke-width="1" marker-end="url(#f2)"/><line x1="597" y1="562" x2="819" y2="540" stroke="#3d4a63" stroke-width="1" marker-end="url(#f2)"/><line x1="597" y1="562" x2="745" y2="540" stroke="#3d4a63" stroke-width="1" marker-end="url(#f2)"/><line x1="597" y1="562" x2="745" y2="424" stroke="#3d4a63" stroke-width="1" marker-end="url(#f2)"/><line x1="597" y1="562" x2="1041" y2="540" stroke="#3d4a63" stroke-width="1" marker-end="url(#f2)"/><line x1="597" y1="562" x2="1189" y2="540" stroke="#3d4a63" stroke-width="1" marker-end="url(#f2)"/><line x1="597" y1="562" x2="967" y2="540" stroke="#3d4a63" stroke-width="1" marker-end="url(#f2)"/><line x1="597" y1="562" x2="967" y2="424" stroke="#3d4a63" stroke-width="1" marker-end="url(#f2)"/><line x1="597" y1="562" x2="1337" y2="540" stroke="#3d4a63" stroke-width="1" marker-end="url(#f2)"/><line x1="597" y1="562" x2="893" y2="540" stroke="#3d4a63" stroke-width="1" marker-end="url(#f2)"/><line x1="597" y1="562" x2="1115" y2="540" stroke="#3d4a63" stroke-width="1" marker-end="url(#f2)"/><line x1="671" y1="562" x2="1337" y2="540" stroke="#3d4a63" stroke-width="1" marker-end="url(#f2)"/><line x1="745" y1="562" x2="42" y2="482" stroke="#3d4a63" stroke-width="1" marker-end="url(#f2)"/><line x1="745" y1="562" x2="1226" y2="482" stroke="#3d4a63" stroke-width="1" marker-end="url(#f2)"/><line x1="745" y1="562" x2="634" y2="482" stroke="#3d4a63" stroke-width="1" marker-end="url(#f2)"/><line x1="745" y1="562" x2="708" y2="482" stroke="#3d4a63" stroke-width="1" marker-end="url(#f2)"/><line x1="745" y1="562" x2="560" y2="482" stroke="#3d4a63" stroke-width="1" marker-end="url(#f2)"/><line x1="745" y1="562" x2="1744" y2="482" stroke="#3d4a63" stroke-width="1" marker-end="url(#f2)"/><line x1="745" y1="562" x2="1078" y2="482" stroke="#3d4a63" stroke-width="1" marker-end="url(#f2)"/><line x1="745" y1="562" x2="1670" y2="482" stroke="#3d4a63" stroke-width="1" marker-end="url(#f2)"/><line x1="819" y1="562" x2="116" y2="482" stroke="#3d4a63" stroke-width="1" marker-end="url(#f2)"/><line x1="819" y1="562" x2="1374" y2="482" stroke="#3d4a63" stroke-width="1" marker-end="url(#f2)"/><line x1="819" y1="562" x2="1448" y2="482" stroke="#3d4a63" stroke-width="1" marker-end="url(#f2)"/><line x1="819" y1="562" x2="1300" y2="482" stroke="#3d4a63" stroke-width="1" marker-end="url(#f2)"/><line x1="819" y1="562" x2="930" y2="482" stroke="#3d4a63" stroke-width="1" marker-end="url(#f2)"/><line x1="819" y1="562" x2="1004" y2="482" stroke="#3d4a63" stroke-width="1" marker-end="url(#f2)"/><line x1="819" y1="562" x2="782" y2="482" stroke="#3d4a63" stroke-width="1" marker-end="url(#f2)"/><line x1="819" y1="562" x2="1596" y2="482" stroke="#3d4a63" stroke-width="1" marker-end="url(#f2)"/><line x1="819" y1="562" x2="1522" y2="482" stroke="#3d4a63" stroke-width="1" marker-end="url(#f2)"/><line x1="819" y1="562" x2="1152" y2="482" stroke="#3d4a63" stroke-width="1" marker-end="url(#f2)"/><line x1="819" y1="562" x2="856" y2="482" stroke="#3d4a63" stroke-width="1" marker-end="url(#f2)"/><line x1="819" y1="562" x2="1818" y2="482" stroke="#3d4a63" stroke-width="1" marker-end="url(#f2)"/><line x1="967" y1="562" x2="412" y2="482" stroke="#3d4a63" stroke-width="1" marker-end="url(#f2)"/><line x1="967" y1="562" x2="486" y2="482" stroke="#3d4a63" stroke-width="1" marker-end="url(#f2)"/><line x1="967" y1="562" x2="264" y2="482" stroke="#3d4a63" stroke-width="1" marker-end="url(#f2)"/><line x1="967" y1="562" x2="930" y2="482" stroke="#3d4a63" stroke-width="1" marker-end="url(#f2)"/><line x1="967" y1="562" x2="782" y2="482" stroke="#3d4a63" stroke-width="1" marker-end="url(#f2)"/><line x1="967" y1="562" x2="1596" y2="482" stroke="#3d4a63" stroke-width="1" marker-end="url(#f2)"/><line x1="967" y1="562" x2="1522" y2="482" stroke="#3d4a63" stroke-width="1" marker-end="url(#f2)"/><line x1="967" y1="562" x2="1152" y2="482" stroke="#3d4a63" stroke-width="1" marker-end="url(#f2)"/><line x1="967" y1="562" x2="856" y2="482" stroke="#3d4a63" stroke-width="1" marker-end="url(#f2)"/><line x1="967" y1="562" x2="1818" y2="482" stroke="#3d4a63" stroke-width="1" marker-end="url(#f2)"/><line x1="1041" y1="562" x2="412" y2="482" stroke="#3d4a63" stroke-width="1" marker-end="url(#f2)"/><line x1="1041" y1="562" x2="486" y2="482" stroke="#3d4a63" stroke-width="1" marker-end="url(#f2)"/><line x1="1041" y1="562" x2="264" y2="482" stroke="#3d4a63" stroke-width="1" marker-end="url(#f2)"/><line x1="1041" y1="562" x2="930" y2="482" stroke="#3d4a63" stroke-width="1" marker-end="url(#f2)"/><line x1="1041" y1="562" x2="782" y2="482" stroke="#3d4a63" stroke-width="1" marker-end="url(#f2)"/><line x1="1041" y1="562" x2="1596" y2="482" stroke="#3d4a63" stroke-width="1" marker-end="url(#f2)"/><line x1="1041" y1="562" x2="1522" y2="482" stroke="#3d4a63" stroke-width="1" marker-end="url(#f2)"/><line x1="1041" y1="562" x2="1152" y2="482" stroke="#3d4a63" stroke-width="1" marker-end="url(#f2)"/><line x1="1041" y1="562" x2="856" y2="482" stroke="#3d4a63" stroke-width="1" marker-end="url(#f2)"/><line x1="1041" y1="562" x2="1818" y2="482" stroke="#3d4a63" stroke-width="1" marker-end="url(#f2)"/><line x1="1115" y1="562" x2="412" y2="482" stroke="#3d4a63" stroke-width="1" marker-end="url(#f2)"/><line x1="1115" y1="562" x2="486" y2="482" stroke="#3d4a63" stroke-width="1" marker-end="url(#f2)"/><line x1="1115" y1="562" x2="264" y2="482" stroke="#3d4a63" stroke-width="1" marker-end="url(#f2)"/><line x1="1115" y1="562" x2="930" y2="482" stroke="#3d4a63" stroke-width="1" marker-end="url(#f2)"/><line x1="1115" y1="562" x2="782" y2="482" stroke="#3d4a63" stroke-width="1" marker-end="url(#f2)"/><line x1="1115" y1="562" x2="1596" y2="482" stroke="#3d4a63" stroke-width="1" marker-end="url(#f2)"/><line x1="1115" y1="562" x2="1522" y2="482" stroke="#3d4a63" stroke-width="1" marker-end="url(#f2)"/><line x1="1115" y1="562" x2="1152" y2="482" stroke="#3d4a63" stroke-width="1" marker-end="url(#f2)"/><line x1="1115" y1="562" x2="856" y2="482" stroke="#3d4a63" stroke-width="1" marker-end="url(#f2)"/><line x1="1115" y1="562" x2="1818" y2="482" stroke="#3d4a63" stroke-width="1" marker-end="url(#f2)"/><line x1="1189" y1="562" x2="486" y2="482" stroke="#3d4a63" stroke-width="1" marker-end="url(#f2)"/><line x1="1189" y1="562" x2="264" y2="482" stroke="#3d4a63" stroke-width="1" marker-end="url(#f2)"/><line x1="1189" y1="562" x2="930" y2="482" stroke="#3d4a63" stroke-width="1" marker-end="url(#f2)"/><line x1="1189" y1="562" x2="782" y2="482" stroke="#3d4a63" stroke-width="1" marker-end="url(#f2)"/><line x1="1189" y1="562" x2="1596" y2="482" stroke="#3d4a63" stroke-width="1" marker-end="url(#f2)"/><line x1="1189" y1="562" x2="1522" y2="482" stroke="#3d4a63" stroke-width="1" marker-end="url(#f2)"/><line x1="1189" y1="562" x2="1152" y2="482" stroke="#3d4a63" stroke-width="1" marker-end="url(#f2)"/><line x1="1189" y1="562" x2="856" y2="482" stroke="#3d4a63" stroke-width="1" marker-end="url(#f2)"/><line x1="1189" y1="562" x2="1818" y2="482" stroke="#3d4a63" stroke-width="1" marker-end="url(#f2)"/><line x1="1263" y1="562" x2="116" y2="482" stroke="#3d4a63" stroke-width="1" marker-end="url(#f2)"/><line x1="1263" y1="562" x2="1374" y2="482" stroke="#3d4a63" stroke-width="1" marker-end="url(#f2)"/><line x1="1263" y1="562" x2="1448" y2="482" stroke="#3d4a63" stroke-width="1" marker-end="url(#f2)"/><line x1="1263" y1="562" x2="1300" y2="482" stroke="#3d4a63" stroke-width="1" marker-end="url(#f2)"/><line x1="1263" y1="562" x2="930" y2="482" stroke="#3d4a63" stroke-width="1" marker-end="url(#f2)"/><line x1="1263" y1="562" x2="1004" y2="482" stroke="#3d4a63" stroke-width="1" marker-end="url(#f2)"/><line x1="1263" y1="562" x2="782" y2="482" stroke="#3d4a63" stroke-width="1" marker-end="url(#f2)"/><line x1="1263" y1="562" x2="1596" y2="482" stroke="#3d4a63" stroke-width="1" marker-end="url(#f2)"/><line x1="1263" y1="562" x2="1522" y2="482" stroke="#3d4a63" stroke-width="1" marker-end="url(#f2)"/><line x1="1263" y1="562" x2="1152" y2="482" stroke="#3d4a63" stroke-width="1" marker-end="url(#f2)"/><line x1="1263" y1="562" x2="856" y2="482" stroke="#3d4a63" stroke-width="1" marker-end="url(#f2)"/><line x1="1263" y1="562" x2="1818" y2="482" stroke="#3d4a63" stroke-width="1" marker-end="url(#f2)"/><line x1="1337" y1="562" x2="967" y2="598" stroke="#3d4a63" stroke-width="1" marker-end="url(#f2)"/><line x1="1411" y1="562" x2="1041" y2="598" stroke="#3d4a63" stroke-width="1" marker-end="url(#f2)"/><line x1="967" y1="620" x2="967" y2="656" stroke="#3d4a63" stroke-width="1" marker-end="url(#f2)"/><line x1="1041" y1="620" x2="1041" y2="656" stroke="#3d4a63" stroke-width="1" marker-end="url(#f2)"/><line x1="967" y1="678" x2="856" y2="714" stroke="#3d4a63" stroke-width="1" marker-end="url(#f2)"/><line x1="1041" y1="678" x2="1152" y2="714" stroke="#3d4a63" stroke-width="1" marker-end="url(#f2)"/><line x1="1041" y1="678" x2="1078" y2="714" stroke="#3d4a63" stroke-width="1" marker-end="url(#f2)"/><line x1="1041" y1="678" x2="1004" y2="714" stroke="#3d4a63" stroke-width="1" marker-end="url(#f2)"/><line x1="1041" y1="678" x2="930" y2="714" stroke="#3d4a63" stroke-width="1" marker-end="url(#f2)"/><line x1="856" y1="736" x2="338" y2="482" stroke="#3d4a63" stroke-width="1" marker-end="url(#f2)"/><line x1="856" y1="736" x2="745" y2="424" stroke="#3d4a63" stroke-width="1" marker-end="url(#f2)"/><line x1="856" y1="736" x2="190" y2="482" stroke="#3d4a63" stroke-width="1" marker-end="url(#f2)"/><line x1="856" y1="736" x2="634" y2="482" stroke="#3d4a63" stroke-width="1" marker-end="url(#f2)"/><line x1="856" y1="736" x2="708" y2="482" stroke="#3d4a63" stroke-width="1" marker-end="url(#f2)"/><line x1="856" y1="736" x2="560" y2="482" stroke="#3d4a63" stroke-width="1" marker-end="url(#f2)"/><line x1="856" y1="736" x2="1744" y2="482" stroke="#3d4a63" stroke-width="1" marker-end="url(#f2)"/><line x1="856" y1="736" x2="1078" y2="482" stroke="#3d4a63" stroke-width="1" marker-end="url(#f2)"/><line x1="856" y1="736" x2="1670" y2="482" stroke="#3d4a63" stroke-width="1" marker-end="url(#f2)"/><line x1="930" y1="736" x2="1041" y2="772" stroke="#3d4a63" stroke-width="1" marker-end="url(#f2)"/><line x1="930" y1="736" x2="1041" y2="656" stroke="#3d4a63" stroke-width="1" marker-end="url(#f2)"/><line x1="930" y1="736" x2="967" y2="772" stroke="#3d4a63" stroke-width="1" marker-end="url(#f2)"/><line x1="930" y1="736" x2="893" y2="772" stroke="#3d4a63" stroke-width="1" marker-end="url(#f2)"/><line x1="1004" y1="736" x2="1189" y2="772" stroke="#3d4a63" stroke-width="1" marker-end="url(#f2)"/><line x1="1004" y1="736" x2="1041" y2="772" stroke="#3d4a63" stroke-width="1" marker-end="url(#f2)"/><line x1="1004" y1="736" x2="1115" y2="772" stroke="#3d4a63" stroke-width="1" marker-end="url(#f2)"/><line x1="1004" y1="736" x2="967" y2="772" stroke="#3d4a63" stroke-width="1" marker-end="url(#f2)"/><line x1="1004" y1="736" x2="1078" y2="714" stroke="#3d4a63" stroke-width="1" marker-end="url(#f2)"/><line x1="1078" y1="736" x2="1189" y2="772" stroke="#3d4a63" stroke-width="1" marker-end="url(#f2)"/><line x1="1078" y1="736" x2="1041" y2="772" stroke="#3d4a63" stroke-width="1" marker-end="url(#f2)"/><line x1="1078" y1="736" x2="1115" y2="772" stroke="#3d4a63" stroke-width="1" marker-end="url(#f2)"/><line x1="1078" y1="736" x2="967" y2="772" stroke="#3d4a63" stroke-width="1" marker-end="url(#f2)"/><line x1="1152" y1="736" x2="819" y2="772" stroke="#3d4a63" stroke-width="1" marker-end="url(#f2)"/><line x1="819" y1="794" x2="338" y2="482" stroke="#3d4a63" stroke-width="1" marker-end="url(#f2)"/><line x1="819" y1="794" x2="745" y2="424" stroke="#3d4a63" stroke-width="1" marker-end="url(#f2)"/><line x1="819" y1="794" x2="190" y2="482" stroke="#3d4a63" stroke-width="1" marker-end="url(#f2)"/><line x1="819" y1="794" x2="634" y2="482" stroke="#3d4a63" stroke-width="1" marker-end="url(#f2)"/><line x1="819" y1="794" x2="708" y2="482" stroke="#3d4a63" stroke-width="1" marker-end="url(#f2)"/><line x1="819" y1="794" x2="560" y2="482" stroke="#3d4a63" stroke-width="1" marker-end="url(#f2)"/><line x1="819" y1="794" x2="1744" y2="482" stroke="#3d4a63" stroke-width="1" marker-end="url(#f2)"/><line x1="819" y1="794" x2="1078" y2="482" stroke="#3d4a63" stroke-width="1" marker-end="url(#f2)"/><line x1="819" y1="794" x2="1670" y2="482" stroke="#3d4a63" stroke-width="1" marker-end="url(#f2)"/><line x1="893" y1="794" x2="1078" y2="714" stroke="#3d4a63" stroke-width="1" marker-end="url(#f2)"/><line x1="893" y1="794" x2="1004" y2="714" stroke="#3d4a63" stroke-width="1" marker-end="url(#f2)"/><line x1="893" y1="794" x2="930" y2="714" stroke="#3d4a63" stroke-width="1" marker-end="url(#f2)"/><line x1="893" y1="794" x2="1041" y2="830" stroke="#3d4a63" stroke-width="1" marker-end="url(#f2)"/><line x1="893" y1="794" x2="967" y2="830" stroke="#3d4a63" stroke-width="1" marker-end="url(#f2)"/><line x1="893" y1="794" x2="893" y2="830" stroke="#3d4a63" stroke-width="1" marker-end="url(#f2)"/><line x1="967" y1="794" x2="1078" y2="714" stroke="#3d4a63" stroke-width="1" marker-end="url(#f2)"/><line x1="967" y1="794" x2="1004" y2="714" stroke="#3d4a63" stroke-width="1" marker-end="url(#f2)"/><line x1="967" y1="794" x2="930" y2="714" stroke="#3d4a63" stroke-width="1" marker-end="url(#f2)"/><line x1="967" y1="794" x2="1041" y2="830" stroke="#3d4a63" stroke-width="1" marker-end="url(#f2)"/><line x1="967" y1="794" x2="967" y2="830" stroke="#3d4a63" stroke-width="1" marker-end="url(#f2)"/><line x1="967" y1="794" x2="893" y2="830" stroke="#3d4a63" stroke-width="1" marker-end="url(#f2)"/><line x1="1041" y1="794" x2="1152" y2="714" stroke="#3d4a63" stroke-width="1" marker-end="url(#f2)"/><line x1="1041" y1="794" x2="1078" y2="714" stroke="#3d4a63" stroke-width="1" marker-end="url(#f2)"/><line x1="1041" y1="794" x2="1004" y2="714" stroke="#3d4a63" stroke-width="1" marker-end="url(#f2)"/><line x1="1041" y1="794" x2="930" y2="714" stroke="#3d4a63" stroke-width="1" marker-end="url(#f2)"/><line x1="1115" y1="794" x2="1078" y2="714" stroke="#3d4a63" stroke-width="1" marker-end="url(#f2)"/><line x1="1115" y1="794" x2="1004" y2="714" stroke="#3d4a63" stroke-width="1" marker-end="url(#f2)"/><line x1="1115" y1="794" x2="930" y2="714" stroke="#3d4a63" stroke-width="1" marker-end="url(#f2)"/><line x1="1115" y1="794" x2="1041" y2="830" stroke="#3d4a63" stroke-width="1" marker-end="url(#f2)"/><line x1="1115" y1="794" x2="967" y2="830" stroke="#3d4a63" stroke-width="1" marker-end="url(#f2)"/><line x1="1115" y1="794" x2="893" y2="830" stroke="#3d4a63" stroke-width="1" marker-end="url(#f2)"/><line x1="1189" y1="794" x2="1115" y2="830" stroke="#3d4a63" stroke-width="1" marker-end="url(#f2)"/><line x1="1189" y1="794" x2="1152" y2="714" stroke="#3d4a63" stroke-width="1" marker-end="url(#f2)"/><line x1="1189" y1="794" x2="1078" y2="714" stroke="#3d4a63" stroke-width="1" marker-end="url(#f2)"/><line x1="1189" y1="794" x2="1004" y2="714" stroke="#3d4a63" stroke-width="1" marker-end="url(#f2)"/><line x1="1189" y1="794" x2="930" y2="714" stroke="#3d4a63" stroke-width="1" marker-end="url(#f2)"/><line x1="893" y1="852" x2="1115" y2="772" stroke="#3d4a63" stroke-width="1" marker-end="url(#f2)"/><line x1="893" y1="852" x2="967" y2="772" stroke="#3d4a63" stroke-width="1" marker-end="url(#f2)"/><line x1="893" y1="852" x2="893" y2="772" stroke="#3d4a63" stroke-width="1" marker-end="url(#f2)"/><line x1="893" y1="852" x2="1115" y2="888" stroke="#3d4a63" stroke-width="1" marker-end="url(#f2)"/><line x1="893" y1="852" x2="1041" y2="888" stroke="#3d4a63" stroke-width="1" marker-end="url(#f2)"/><line x1="893" y1="852" x2="967" y2="888" stroke="#3d4a63" stroke-width="1" marker-end="url(#f2)"/><line x1="967" y1="852" x2="1115" y2="772" stroke="#3d4a63" stroke-width="1" marker-end="url(#f2)"/><line x1="967" y1="852" x2="967" y2="772" stroke="#3d4a63" stroke-width="1" marker-end="url(#f2)"/><line x1="967" y1="852" x2="893" y2="772" stroke="#3d4a63" stroke-width="1" marker-end="url(#f2)"/><line x1="967" y1="852" x2="1115" y2="888" stroke="#3d4a63" stroke-width="1" marker-end="url(#f2)"/><line x1="967" y1="852" x2="1041" y2="888" stroke="#3d4a63" stroke-width="1" marker-end="url(#f2)"/><line x1="967" y1="852" x2="967" y2="888" stroke="#3d4a63" stroke-width="1" marker-end="url(#f2)"/><line x1="1041" y1="852" x2="1115" y2="772" stroke="#3d4a63" stroke-width="1" marker-end="url(#f2)"/><line x1="1041" y1="852" x2="967" y2="772" stroke="#3d4a63" stroke-width="1" marker-end="url(#f2)"/><line x1="1041" y1="852" x2="893" y2="772" stroke="#3d4a63" stroke-width="1" marker-end="url(#f2)"/><line x1="1041" y1="852" x2="1115" y2="888" stroke="#3d4a63" stroke-width="1" marker-end="url(#f2)"/><line x1="1041" y1="852" x2="1041" y2="888" stroke="#3d4a63" stroke-width="1" marker-end="url(#f2)"/><line x1="1041" y1="852" x2="967" y2="888" stroke="#3d4a63" stroke-width="1" marker-end="url(#f2)"/><line x1="1115" y1="852" x2="893" y2="888" stroke="#3d4a63" stroke-width="1" marker-end="url(#f2)"/><line x1="1115" y1="852" x2="1189" y2="772" stroke="#3d4a63" stroke-width="1" marker-end="url(#f2)"/><line x1="967" y1="910" x2="1041" y2="830" stroke="#3d4a63" stroke-width="1" marker-end="url(#f2)"/><line x1="967" y1="910" x2="967" y2="830" stroke="#3d4a63" stroke-width="1" marker-end="url(#f2)"/><line x1="967" y1="910" x2="893" y2="830" stroke="#3d4a63" stroke-width="1" marker-end="url(#f2)"/><line x1="1041" y1="910" x2="1041" y2="830" stroke="#3d4a63" stroke-width="1" marker-end="url(#f2)"/><line x1="1041" y1="910" x2="967" y2="830" stroke="#3d4a63" stroke-width="1" marker-end="url(#f2)"/><line x1="1041" y1="910" x2="893" y2="830" stroke="#3d4a63" stroke-width="1" marker-end="url(#f2)"/><line x1="1115" y1="910" x2="1041" y2="830" stroke="#3d4a63" stroke-width="1" marker-end="url(#f2)"/><line x1="1115" y1="910" x2="967" y2="830" stroke="#3d4a63" stroke-width="1" marker-end="url(#f2)"/><line x1="1115" y1="910" x2="893" y2="830" stroke="#3d4a63" stroke-width="1" marker-end="url(#f2)"/><line x1="1004" y1="968" x2="1004" y2="1004" stroke="#3d4a63" stroke-width="1" marker-end="url(#f2)"/><line x1="1004" y1="1026" x2="893" y2="888" stroke="#3d4a63" stroke-width="1" marker-end="url(#f2)"/><line x1="1004" y1="1026" x2="1004" y2="1062" stroke="#3d4a63" stroke-width="1" marker-end="url(#f2)"/><line x1="1004" y1="1084" x2="1004" y2="1004" stroke="#3d4a63" stroke-width="1" marker-end="url(#f2)"/><line x1="1004" y1="1142" x2="1004" y2="1178" stroke="#3d4a63" stroke-width="1" marker-end="url(#f2)"/><line x1="1004" y1="1142" x2="1189" y2="366" stroke="#3d4a63" stroke-width="1" marker-end="url(#f2)"/><line x1="1004" y1="1258" x2="412" y2="482" stroke="#3d4a63" stroke-width="1" marker-end="url(#f2)"/><line x1="1004" y1="1258" x2="486" y2="482" stroke="#3d4a63" stroke-width="1" marker-end="url(#f2)"/><line x1="1004" y1="1258" x2="264" y2="482" stroke="#3d4a63" stroke-width="1" marker-end="url(#f2)"/><line x1="1004" y1="1258" x2="930" y2="482" stroke="#3d4a63" stroke-width="1" marker-end="url(#f2)"/><line x1="1004" y1="1258" x2="782" y2="482" stroke="#3d4a63" stroke-width="1" marker-end="url(#f2)"/><line x1="1004" y1="1258" x2="1596" y2="482" stroke="#3d4a63" stroke-width="1" marker-end="url(#f2)"/><line x1="1004" y1="1258" x2="1522" y2="482" stroke="#3d4a63" stroke-width="1" marker-end="url(#f2)"/><line x1="1004" y1="1258" x2="1152" y2="482" stroke="#3d4a63" stroke-width="1" marker-end="url(#f2)"/><line x1="1004" y1="1258" x2="856" y2="482" stroke="#3d4a63" stroke-width="1" marker-end="url(#f2)"/><line x1="1004" y1="1258" x2="1818" y2="482" stroke="#3d4a63" stroke-width="1" marker-end="url(#f2)"/><line x1="1004" y1="1316" x2="1004" y2="1352" stroke="#3d4a63" stroke-width="1" marker-end="url(#f2)"/><line x1="1004" y1="1374" x2="1004" y2="1410" stroke="#3d4a63" stroke-width="1" marker-end="url(#f2)"/><line x1="1004" y1="1432" x2="1004" y2="1468" stroke="#3d4a63" stroke-width="1" marker-end="url(#f2)"/><line x1="1004" y1="1490" x2="1004" y2="1526" stroke="#3d4a63" stroke-width="1" marker-end="url(#f2)"/><line x1="1004" y1="1548" x2="1004" y2="1584" stroke="#3d4a63" stroke-width="1" marker-end="url(#f2)"/><line x1="1004" y1="1548" x2="856" y2="1584" stroke="#3d4a63" stroke-width="1" marker-end="url(#f2)"/><line x1="1004" y1="1548" x2="930" y2="1584" stroke="#3d4a63" stroke-width="1" marker-end="url(#f2)"/><line x1="1004" y1="1548" x2="1152" y2="1584" stroke="#3d4a63" stroke-width="1" marker-end="url(#f2)"/><line x1="1004" y1="1548" x2="1078" y2="1584" stroke="#3d4a63" stroke-width="1" marker-end="url(#f2)"/><line x1="856" y1="1606" x2="1004" y2="1584" stroke="#3d4a63" stroke-width="1" marker-end="url(#f2)"/><line x1="856" y1="1606" x2="930" y2="1642" stroke="#3d4a63" stroke-width="1" marker-end="url(#f2)"/><line x1="856" y1="1606" x2="1004" y2="1642" stroke="#3d4a63" stroke-width="1" marker-end="url(#f2)"/><line x1="856" y1="1606" x2="1078" y2="1584" stroke="#3d4a63" stroke-width="1" marker-end="url(#f2)"/><line x1="856" y1="1606" x2="930" y2="1584" stroke="#3d4a63" stroke-width="1" marker-end="url(#f2)"/><line x1="856" y1="1606" x2="1152" y2="1584" stroke="#3d4a63" stroke-width="1" marker-end="url(#f2)"/><line x1="856" y1="1606" x2="1078" y2="1642" stroke="#3d4a63" stroke-width="1" marker-end="url(#f2)"/><line x1="930" y1="1606" x2="1004" y2="1584" stroke="#3d4a63" stroke-width="1" marker-end="url(#f2)"/><line x1="930" y1="1606" x2="930" y2="1642" stroke="#3d4a63" stroke-width="1" marker-end="url(#f2)"/><line x1="930" y1="1606" x2="1004" y2="1642" stroke="#3d4a63" stroke-width="1" marker-end="url(#f2)"/><line x1="930" y1="1606" x2="1078" y2="1584" stroke="#3d4a63" stroke-width="1" marker-end="url(#f2)"/><line x1="930" y1="1606" x2="856" y2="1584" stroke="#3d4a63" stroke-width="1" marker-end="url(#f2)"/><line x1="930" y1="1606" x2="1152" y2="1584" stroke="#3d4a63" stroke-width="1" marker-end="url(#f2)"/><line x1="930" y1="1606" x2="1078" y2="1642" stroke="#3d4a63" stroke-width="1" marker-end="url(#f2)"/><line x1="1004" y1="1606" x2="856" y2="1584" stroke="#3d4a63" stroke-width="1" marker-end="url(#f2)"/><line x1="1004" y1="1606" x2="1078" y2="1584" stroke="#3d4a63" stroke-width="1" marker-end="url(#f2)"/><line x1="1004" y1="1606" x2="930" y2="1584" stroke="#3d4a63" stroke-width="1" marker-end="url(#f2)"/><line x1="1004" y1="1606" x2="1152" y2="1584" stroke="#3d4a63" stroke-width="1" marker-end="url(#f2)"/><line x1="1004" y1="1606" x2="1078" y2="1642" stroke="#3d4a63" stroke-width="1" marker-end="url(#f2)"/><line x1="1078" y1="1606" x2="1004" y2="1584" stroke="#3d4a63" stroke-width="1" marker-end="url(#f2)"/><line x1="1078" y1="1606" x2="930" y2="1642" stroke="#3d4a63" stroke-width="1" marker-end="url(#f2)"/><line x1="1078" y1="1606" x2="1004" y2="1642" stroke="#3d4a63" stroke-width="1" marker-end="url(#f2)"/><line x1="1078" y1="1606" x2="1152" y2="1584" stroke="#3d4a63" stroke-width="1" marker-end="url(#f2)"/><line x1="1078" y1="1606" x2="856" y2="1584" stroke="#3d4a63" stroke-width="1" marker-end="url(#f2)"/><line x1="1078" y1="1606" x2="930" y2="1584" stroke="#3d4a63" stroke-width="1" marker-end="url(#f2)"/><line x1="1078" y1="1606" x2="1078" y2="1642" stroke="#3d4a63" stroke-width="1" marker-end="url(#f2)"/><line x1="1152" y1="1606" x2="1004" y2="1584" stroke="#3d4a63" stroke-width="1" marker-end="url(#f2)"/><line x1="1152" y1="1606" x2="930" y2="1642" stroke="#3d4a63" stroke-width="1" marker-end="url(#f2)"/><line x1="1152" y1="1606" x2="1004" y2="1642" stroke="#3d4a63" stroke-width="1" marker-end="url(#f2)"/><line x1="1152" y1="1606" x2="1078" y2="1584" stroke="#3d4a63" stroke-width="1" marker-end="url(#f2)"/><line x1="1152" y1="1606" x2="856" y2="1584" stroke="#3d4a63" stroke-width="1" marker-end="url(#f2)"/><line x1="1152" y1="1606" x2="930" y2="1584" stroke="#3d4a63" stroke-width="1" marker-end="url(#f2)"/><line x1="1152" y1="1606" x2="1078" y2="1642" stroke="#3d4a63" stroke-width="1" marker-end="url(#f2)"/><line x1="930" y1="1664" x2="856" y2="1584" stroke="#3d4a63" stroke-width="1" marker-end="url(#f2)"/><line x1="930" y1="1664" x2="1078" y2="1584" stroke="#3d4a63" stroke-width="1" marker-end="url(#f2)"/><line x1="930" y1="1664" x2="930" y2="1584" stroke="#3d4a63" stroke-width="1" marker-end="url(#f2)"/><line x1="930" y1="1664" x2="1152" y2="1584" stroke="#3d4a63" stroke-width="1" marker-end="url(#f2)"/><line x1="930" y1="1664" x2="1078" y2="1642" stroke="#3d4a63" stroke-width="1" marker-end="url(#f2)"/><line x1="930" y1="1664" x2="1041" y2="1700" stroke="#3d4a63" stroke-width="1" marker-end="url(#f2)"/><line x1="1004" y1="1664" x2="856" y2="1584" stroke="#3d4a63" stroke-width="1" marker-end="url(#f2)"/><line x1="1004" y1="1664" x2="1078" y2="1584" stroke="#3d4a63" stroke-width="1" marker-end="url(#f2)"/><line x1="1004" y1="1664" x2="930" y2="1584" stroke="#3d4a63" stroke-width="1" marker-end="url(#f2)"/><line x1="1004" y1="1664" x2="1152" y2="1584" stroke="#3d4a63" stroke-width="1" marker-end="url(#f2)"/><line x1="1004" y1="1664" x2="1078" y2="1642" stroke="#3d4a63" stroke-width="1" marker-end="url(#f2)"/><line x1="1078" y1="1664" x2="1004" y2="1584" stroke="#3d4a63" stroke-width="1" marker-end="url(#f2)"/><line x1="1078" y1="1664" x2="930" y2="1642" stroke="#3d4a63" stroke-width="1" marker-end="url(#f2)"/><line x1="1078" y1="1664" x2="1004" y2="1642" stroke="#3d4a63" stroke-width="1" marker-end="url(#f2)"/><line x1="1078" y1="1664" x2="856" y2="1584" stroke="#3d4a63" stroke-width="1" marker-end="url(#f2)"/><line x1="1078" y1="1664" x2="930" y2="1584" stroke="#3d4a63" stroke-width="1" marker-end="url(#f2)"/><line x1="1078" y1="1664" x2="1152" y2="1584" stroke="#3d4a63" stroke-width="1" marker-end="url(#f2)"/><line x1="1078" y1="1664" x2="1078" y2="1584" stroke="#3d4a63" stroke-width="1" marker-end="url(#f2)"/><line x1="1078" y1="1664" x2="967" y2="1700" stroke="#3d4a63" stroke-width="1" marker-end="url(#f2)"/><line x1="967" y1="1722" x2="967" y2="1758" stroke="#3d4a63" stroke-width="1" marker-end="url(#f2)"/><line x1="1041" y1="1722" x2="893" y2="888" stroke="#3d4a63" stroke-width="1" marker-end="url(#f2)"/><line x1="1041" y1="1722" x2="1041" y2="1758" stroke="#3d4a63" stroke-width="1" marker-end="url(#f2)"/><line x1="967" y1="1780" x2="893" y2="888" stroke="#3d4a63" stroke-width="1" marker-end="url(#f2)"/><line x1="967" y1="1780" x2="1004" y2="1816" stroke="#3d4a63" stroke-width="1" marker-end="url(#f2)"/><line x1="1041" y1="1780" x2="856" y2="1584" stroke="#3d4a63" stroke-width="1" marker-end="url(#f2)"/><line x1="1041" y1="1780" x2="1078" y2="1584" stroke="#3d4a63" stroke-width="1" marker-end="url(#f2)"/><line x1="1041" y1="1780" x2="930" y2="1584" stroke="#3d4a63" stroke-width="1" marker-end="url(#f2)"/><line x1="1041" y1="1780" x2="1152" y2="1584" stroke="#3d4a63" stroke-width="1" marker-end="url(#f2)"/><line x1="1041" y1="1780" x2="1078" y2="1642" stroke="#3d4a63" stroke-width="1" marker-end="url(#f2)"/><line x1="1004" y1="1838" x2="1004" y2="1874" stroke="#3d4a63" stroke-width="1" marker-end="url(#f2)"/><line x1="1004" y1="1896" x2="1004" y2="1932" stroke="#3d4a63" stroke-width="1" marker-end="url(#f2)"/><a href="#d2-09CA"><rect x="972" y="18" width="64" height="22" rx="3" fill="#b7791f"/><text x="1004" y="33" fill="#fff" text-anchor="middle">09CA</text></a><a href="#d2-0DAE"><rect x="972" y="76" width="64" height="22" rx="3" fill="#2b6cb0"/><text x="1004" y="91" fill="#fff" text-anchor="middle">0DAE</text></a><a href="#d2-0D90"><rect x="972" y="134" width="64" height="22" rx="3" fill="#2b6cb0"/><text x="1004" y="149" fill="#fff" text-anchor="middle">0D90</text></a><a href="#d2-213C"><rect x="972" y="192" width="64" height="22" rx="3" fill="#2b6cb0"/><text x="1004" y="207" fill="#fff" text-anchor="middle">213C</text></a><a href="#d2-17A2"><rect x="972" y="250" width="64" height="22" rx="3" fill="#2b6cb0"/><text x="1004" y="265" fill="#fff" text-anchor="middle">17A2</text></a><a href="#d2-2176"><rect x="972" y="308" width="64" height="22" rx="3" fill="#2b6cb0"/><text x="1004" y="323" fill="#fff" text-anchor="middle">2176</text></a><a href="#d2-11E8"><rect x="639" y="366" width="64" height="22" rx="3" fill="#2b6cb0"/><text x="671" y="381" fill="#fff" text-anchor="middle">11E8</text></a><a href="#d2-1226"><rect x="713" y="366" width="64" height="22" rx="3" fill="#b7791f"/><text x="745" y="381" fill="#fff" text-anchor="middle">1226</text></a><a href="#d2-1300"><rect x="787" y="366" width="64" height="22" rx="3" fill="#2b6cb0"/><text x="819" y="381" fill="#fff" text-anchor="middle">1300</text></a><a href="#d2-1676"><rect x="861" y="366" width="64" height="22" rx="3" fill="#2b6cb0"/><text x="893" y="381" fill="#fff" text-anchor="middle">1676</text></a><a href="#d2-169E"><rect x="935" y="366" width="64" height="22" rx="3" fill="#2b6cb0"/><text x="967" y="381" fill="#fff" text-anchor="middle">169E</text></a><a href="#d2-1800"><rect x="1009" y="366" width="64" height="22" rx="3" fill="#2b6cb0"/><text x="1041" y="381" fill="#fff" text-anchor="middle">1800</text></a><a href="#d2-1B2A"><rect x="1083" y="366" width="64" height="22" rx="3" fill="#2b6cb0"/><text x="1115" y="381" fill="#fff" text-anchor="middle">1B2A</text></a><a href="#d2-1B6A"><rect x="1157" y="366" width="64" height="22" rx="3" fill="#2b6cb0"/><text x="1189" y="381" fill="#fff" text-anchor="middle">1B6A</text></a><a href="#d2-1D62"><rect x="1231" y="366" width="64" height="22" rx="3" fill="#2b6cb0"/><text x="1263" y="381" fill="#fff" text-anchor="middle">1D62</text></a><a href="#d2-1D8A"><rect x="1305" y="366" width="64" height="22" rx="3" fill="#2b6cb0"/><text x="1337" y="381" fill="#fff" text-anchor="middle">1D8A</text></a><a href="#d2-039A"><rect x="639" y="424" width="64" height="22" rx="3" fill="#4a5568"/><text x="671" y="439" fill="#fff" text-anchor="middle">039A</text></a><a href="#d2-0802"><rect x="713" y="424" width="64" height="22" rx="3" fill="#2b6cb0"/><text x="745" y="439" fill="#fff" text-anchor="middle">0802</text></a><a href="#d2-0856"><rect x="787" y="424" width="64" height="22" rx="3" fill="#4a5568"/><text x="819" y="439" fill="#fff" text-anchor="middle">0856</text></a><a href="#d2-0916"><rect x="861" y="424" width="64" height="22" rx="3" fill="#2b6cb0"/><text x="893" y="439" fill="#fff" text-anchor="middle">0916</text></a><a href="#d2-096A"><rect x="935" y="424" width="64" height="22" rx="3" fill="#b7791f"/><text x="967" y="439" fill="#fff" text-anchor="middle">096A</text></a><a href="#d2-09BC"><rect x="1009" y="424" width="64" height="22" rx="3" fill="#4a5568"/><text x="1041" y="439" fill="#fff" text-anchor="middle">09BC</text></a><a href="#d2-0A48"><rect x="1083" y="424" width="64" height="22" rx="3" fill="#2b6cb0"/><text x="1115" y="439" fill="#fff" text-anchor="middle">0A48</text></a><a href="#d2-0B16"><rect x="1157" y="424" width="64" height="22" rx="3" fill="#2b6cb0"/><text x="1189" y="439" fill="#fff" text-anchor="middle">0B16</text></a><a href="#d2-126E"><rect x="1231" y="424" width="64" height="22" rx="3" fill="#2b6cb0"/><text x="1263" y="439" fill="#fff" text-anchor="middle">126E</text></a><a href="#d2-21A2"><rect x="1305" y="424" width="64" height="22" rx="3" fill="#2b6cb0"/><text x="1337" y="439" fill="#fff" text-anchor="middle">21A2</text></a><a href="#d2-01E6"><rect x="10" y="482" width="64" height="22" rx="3" fill="#2b6cb0"/><text x="42" y="497" fill="#fff" text-anchor="middle">01E6</text></a><a href="#d2-0206"><rect x="84" y="482" width="64" height="22" rx="3" fill="#2b6cb0"/><text x="116" y="497" fill="#fff" text-anchor="middle">0206</text></a><a href="#d2-087C"><rect x="158" y="482" width="64" height="22" rx="3" fill="#2b6cb0"/><text x="190" y="497" fill="#fff" text-anchor="middle">087C</text></a><a href="#d2-08F8"><rect x="232" y="482" width="64" height="22" rx="3" fill="#2b6cb0"/><text x="264" y="497" fill="#fff" text-anchor="middle">08F8</text></a><a href="#d2-0A6E"><rect x="306" y="482" width="64" height="22" rx="3" fill="#2b6cb0"/><text x="338" y="497" fill="#fff" text-anchor="middle">0A6E</text></a><a href="#d2-0C78"><rect x="380" y="482" width="64" height="22" rx="3" fill="#2b6cb0"/><text x="412" y="497" fill="#fff" text-anchor="middle">0C78</text></a><a href="#d2-0CC8"><rect x="454" y="482" width="64" height="22" rx="3" fill="#2b6cb0"/><text x="486" y="497" fill="#fff" text-anchor="middle">0CC8</text></a><a href="#d2-133A"><rect x="528" y="482" width="64" height="22" rx="3" fill="#2b6cb0"/><text x="560" y="497" fill="#fff" text-anchor="middle">133A</text></a><a href="#d2-1378"><rect x="602" y="482" width="64" height="22" rx="3" fill="#2b6cb0"/><text x="634" y="497" fill="#fff" text-anchor="middle">1378</text></a><a href="#d2-1464"><rect x="676" y="482" width="64" height="22" rx="3" fill="#2b6cb0"/><text x="708" y="497" fill="#fff" text-anchor="middle">1464</text></a><a href="#d2-14CE"><rect x="750" y="482" width="64" height="22" rx="3" fill="#2b6cb0"/><text x="782" y="497" fill="#fff" text-anchor="middle">14CE</text></a><a href="#d2-1572"><rect x="824" y="482" width="64" height="22" rx="3" fill="#2b6cb0"/><text x="856" y="497" fill="#fff" text-anchor="middle">1572</text></a><a href="#d2-1596"><rect x="898" y="482" width="64" height="22" rx="3" fill="#2b6cb0"/><text x="930" y="497" fill="#fff" text-anchor="middle">1596</text></a><a href="#d2-15EC"><rect x="972" y="482" width="64" height="22" rx="3" fill="#2b6cb0"/><text x="1004" y="497" fill="#fff" text-anchor="middle">15EC</text></a><a href="#d2-16D6"><rect x="1046" y="482" width="64" height="22" rx="3" fill="#2b6cb0"/><text x="1078" y="497" fill="#fff" text-anchor="middle">16D6</text></a><a href="#d2-1716"><rect x="1120" y="482" width="64" height="22" rx="3" fill="#2b6cb0"/><text x="1152" y="497" fill="#fff" text-anchor="middle">1716</text></a><a href="#d2-187A"><rect x="1194" y="482" width="64" height="22" rx="3" fill="#2b6cb0"/><text x="1226" y="497" fill="#fff" text-anchor="middle">187A</text></a><a href="#d2-190A"><rect x="1268" y="482" width="64" height="22" rx="3" fill="#2b6cb0"/><text x="1300" y="497" fill="#fff" text-anchor="middle">190A</text></a><a href="#d2-1956"><rect x="1342" y="482" width="64" height="22" rx="3" fill="#2b6cb0"/><text x="1374" y="497" fill="#fff" text-anchor="middle">1956</text></a><a href="#d2-19B0"><rect x="1416" y="482" width="64" height="22" rx="3" fill="#2b6cb0"/><text x="1448" y="497" fill="#fff" text-anchor="middle">19B0</text></a><a href="#d2-1C7A"><rect x="1490" y="482" width="64" height="22" rx="3" fill="#2b6cb0"/><text x="1522" y="497" fill="#fff" text-anchor="middle">1C7A</text></a><a href="#d2-1CAC"><rect x="1564" y="482" width="64" height="22" rx="3" fill="#2b6cb0"/><text x="1596" y="497" fill="#fff" text-anchor="middle">1CAC</text></a><a href="#d2-1DD2"><rect x="1638" y="482" width="64" height="22" rx="3" fill="#2b6cb0"/><text x="1670" y="497" fill="#fff" text-anchor="middle">1DD2</text></a><a href="#d2-1DF6"><rect x="1712" y="482" width="64" height="22" rx="3" fill="#2b6cb0"/><text x="1744" y="497" fill="#fff" text-anchor="middle">1DF6</text></a><a href="#d2-20C6"><rect x="1786" y="482" width="64" height="22" rx="3" fill="#2b6cb0"/><text x="1818" y="497" fill="#fff" text-anchor="middle">20C6</text></a><a href="#d2-2DBC"><rect x="1860" y="482" width="64" height="22" rx="3" fill="#2b6cb0"/><text x="1892" y="497" fill="#fff" text-anchor="middle">2DBC</text></a><a href="#d2-2E46"><rect x="1934" y="482" width="64" height="22" rx="3" fill="#2b6cb0"/><text x="1966" y="497" fill="#fff" text-anchor="middle">2E46</text></a><a href="#d2-02B4"><rect x="565" y="540" width="64" height="22" rx="3" fill="#4a5568"/><text x="597" y="555" fill="#fff" text-anchor="middle">02B4</text></a><a href="#d2-06EA"><rect x="639" y="540" width="64" height="22" rx="3" fill="#2b6cb0"/><text x="671" y="555" fill="#fff" text-anchor="middle">06EA</text></a><a href="#d2-08B6"><rect x="713" y="540" width="64" height="22" rx="3" fill="#2b6cb0"/><text x="745" y="555" fill="#fff" text-anchor="middle">08B6</text></a><a href="#d2-0910"><rect x="787" y="540" width="64" height="22" rx="3" fill="#2b6cb0"/><text x="819" y="555" fill="#fff" text-anchor="middle">0910</text></a><a href="#d2-09C0"><rect x="861" y="540" width="64" height="22" rx="3" fill="#4a5568"/><text x="893" y="555" fill="#fff" text-anchor="middle">09C0</text></a><a href="#d2-0B10"><rect x="935" y="540" width="64" height="22" rx="3" fill="#2b6cb0"/><text x="967" y="555" fill="#fff" text-anchor="middle">0B10</text></a><a href="#d2-0BB0"><rect x="1009" y="540" width="64" height="22" rx="3" fill="#2b6cb0"/><text x="1041" y="555" fill="#fff" text-anchor="middle">0BB0</text></a><a href="#d2-0BDA"><rect x="1083" y="540" width="64" height="22" rx="3" fill="#2b6cb0"/><text x="1115" y="555" fill="#fff" text-anchor="middle">0BDA</text></a><a href="#d2-0CA8"><rect x="1157" y="540" width="64" height="22" rx="3" fill="#4a5568"/><text x="1189" y="555" fill="#fff" text-anchor="middle">0CA8</text></a><a href="#d2-0DEA"><rect x="1231" y="540" width="64" height="22" rx="3" fill="#2b6cb0"/><text x="1263" y="555" fill="#fff" text-anchor="middle">0DEA</text></a><a href="#d2-2E2A"><rect x="1305" y="540" width="64" height="22" rx="3" fill="#2b6cb0"/><text x="1337" y="555" fill="#fff" text-anchor="middle">2E2A</text></a><a href="#d2-2E80"><rect x="1379" y="540" width="64" height="22" rx="3" fill="#2b6cb0"/><text x="1411" y="555" fill="#fff" text-anchor="middle">2E80</text></a><a href="#d2-00F8"><rect x="935" y="598" width="64" height="22" rx="3" fill="#4a5568"/><text x="967" y="613" fill="#fff" text-anchor="middle">00F8</text></a><a href="#d2-0A8C"><rect x="1009" y="598" width="64" height="22" rx="3" fill="#b7791f"/><text x="1041" y="613" fill="#fff" text-anchor="middle">0A8C</text></a><a href="#d2-0118"><rect x="935" y="656" width="64" height="22" rx="3" fill="#4a5568"/><text x="967" y="671" fill="#fff" text-anchor="middle">0118</text></a><a href="#d2-25A8"><rect x="1009" y="656" width="64" height="22" rx="3" fill="#2b6cb0"/><text x="1041" y="671" fill="#fff" text-anchor="middle">25A8</text></a><a href="#d2-0A22"><rect x="824" y="714" width="64" height="22" rx="3" fill="#2b6cb0"/><text x="856" y="729" fill="#fff" text-anchor="middle">0A22</text></a><a href="#d2-25EE"><rect x="898" y="714" width="64" height="22" rx="3" fill="#2b6cb0"/><text x="930" y="729" fill="#fff" text-anchor="middle">25EE</text></a><a href="#d2-290E"><rect x="972" y="714" width="64" height="22" rx="3" fill="#2b6cb0"/><text x="1004" y="729" fill="#fff" text-anchor="middle">290E</text></a><a href="#d2-2BA4"><rect x="1046" y="714" width="64" height="22" rx="3" fill="#2b6cb0"/><text x="1078" y="729" fill="#fff" text-anchor="middle">2BA4</text></a><a href="#d2-2CA4"><rect x="1120" y="714" width="64" height="22" rx="3" fill="#2b6cb0"/><text x="1152" y="729" fill="#fff" text-anchor="middle">2CA4</text></a><a href="#d2-0A08"><rect x="787" y="772" width="64" height="22" rx="3" fill="#b7791f"/><text x="819" y="787" fill="#fff" text-anchor="middle">0A08</text></a><a href="#d2-2646"><rect x="861" y="772" width="64" height="22" rx="3" fill="#2b6cb0"/><text x="893" y="787" fill="#fff" text-anchor="middle">2646</text></a><a href="#d2-2894"><rect x="935" y="772" width="64" height="22" rx="3" fill="#2b6cb0"/><text x="967" y="787" fill="#fff" text-anchor="middle">2894</text></a><a href="#d2-29EA"><rect x="1009" y="772" width="64" height="22" rx="3" fill="#2b6cb0"/><text x="1041" y="787" fill="#fff" text-anchor="middle">29EA</text></a><a href="#d2-2A8C"><rect x="1083" y="772" width="64" height="22" rx="3" fill="#2b6cb0"/><text x="1115" y="787" fill="#fff" text-anchor="middle">2A8C</text></a><a href="#d2-2C06"><rect x="1157" y="772" width="64" height="22" rx="3" fill="#2b6cb0"/><text x="1189" y="787" fill="#fff" text-anchor="middle">2C06</text></a><a href="#d2-266C"><rect x="861" y="830" width="64" height="22" rx="3" fill="#2b6cb0"/><text x="893" y="845" fill="#fff" text-anchor="middle">266C</text></a><a href="#d2-2816"><rect x="935" y="830" width="64" height="22" rx="3" fill="#2b6cb0"/><text x="967" y="845" fill="#fff" text-anchor="middle">2816</text></a><a href="#d2-2AEA"><rect x="1009" y="830" width="64" height="22" rx="3" fill="#2b6cb0"/><text x="1041" y="845" fill="#fff" text-anchor="middle">2AEA</text></a><a href="#d2-2CD0"><rect x="1083" y="830" width="64" height="22" rx="3" fill="#4a5568"/><text x="1115" y="845" fill="#fff" text-anchor="middle">2CD0</text></a><a href="#d2-0480"><rect x="861" y="888" width="64" height="22" rx="3" fill="#2b6cb0"/><text x="893" y="903" fill="#fff" text-anchor="middle">0480</text></a><a href="#d2-274E"><rect x="935" y="888" width="64" height="22" rx="3" fill="#2b6cb0"/><text x="967" y="903" fill="#fff" text-anchor="middle">274E</text></a><a href="#d2-2776"><rect x="1009" y="888" width="64" height="22" rx="3" fill="#2b6cb0"/><text x="1041" y="903" fill="#fff" text-anchor="middle">2776</text></a><a href="#d2-2B4A"><rect x="1083" y="888" width="64" height="22" rx="3" fill="#2b6cb0"/><text x="1115" y="903" fill="#fff" text-anchor="middle">2B4A</text></a><a href="#d2-1E38"><rect x="972" y="946" width="64" height="22" rx="3" fill="#b7791f"/><text x="1004" y="961" fill="#fff" text-anchor="middle">1E38</text></a><a href="#d2-1E6C"><rect x="972" y="1004" width="64" height="22" rx="3" fill="#4a5568"/><text x="1004" y="1019" fill="#fff" text-anchor="middle">1E6C</text></a><a href="#d2-200E"><rect x="972" y="1062" width="64" height="22" rx="3" fill="#4a5568"/><text x="1004" y="1077" fill="#fff" text-anchor="middle">200E</text></a><a href="#d2-1BB6"><rect x="972" y="1120" width="64" height="22" rx="3" fill="#b7791f"/><text x="1004" y="1135" fill="#fff" text-anchor="middle">1BB6</text></a><a href="#d2-1BDE"><rect x="972" y="1178" width="64" height="22" rx="3" fill="#4a5568"/><text x="1004" y="1193" fill="#fff" text-anchor="middle">1BDE</text></a><a href="#d2-0AFE"><rect x="972" y="1236" width="64" height="22" rx="3" fill="#b7791f"/><text x="1004" y="1251" fill="#fff" text-anchor="middle">0AFE</text></a><a href="#d2-0D5A"><rect x="972" y="1294" width="64" height="22" rx="3" fill="#b7791f"/><text x="1004" y="1309" fill="#fff" text-anchor="middle">0D5A</text></a><a href="#d2-0E7E"><rect x="972" y="1352" width="64" height="22" rx="3" fill="#2b6cb0"/><text x="1004" y="1367" fill="#fff" text-anchor="middle">0E7E</text></a><a href="#d2-0EC4"><rect x="972" y="1410" width="64" height="22" rx="3" fill="#2b6cb0"/><text x="1004" y="1425" fill="#fff" text-anchor="middle">0EC4</text></a><a href="#d2-21C8"><rect x="972" y="1468" width="64" height="22" rx="3" fill="#2b6cb0"/><text x="1004" y="1483" fill="#fff" text-anchor="middle">21C8</text></a><a href="#d2-21F8"><rect x="972" y="1526" width="64" height="22" rx="3" fill="#2b6cb0"/><text x="1004" y="1541" fill="#fff" text-anchor="middle">21F8</text></a><a href="#d2-1622"><rect x="824" y="1584" width="64" height="22" rx="3" fill="#2b6cb0"/><text x="856" y="1599" fill="#fff" text-anchor="middle">1622</text></a><a href="#d2-174C"><rect x="898" y="1584" width="64" height="22" rx="3" fill="#2b6cb0"/><text x="930" y="1599" fill="#fff" text-anchor="middle">174C</text></a><a href="#d2-19F8"><rect x="972" y="1584" width="64" height="22" rx="3" fill="#2b6cb0"/><text x="1004" y="1599" fill="#fff" text-anchor="middle">19F8</text></a><a href="#d2-1CF4"><rect x="1046" y="1584" width="64" height="22" rx="3" fill="#2b6cb0"/><text x="1078" y="1599" fill="#fff" text-anchor="middle">1CF4</text></a><a href="#d2-20EA"><rect x="1120" y="1584" width="64" height="22" rx="3" fill="#2b6cb0"/><text x="1152" y="1599" fill="#fff" text-anchor="middle">20EA</text></a><a href="#d2-1A2A"><rect x="898" y="1642" width="64" height="22" rx="3" fill="#2b6cb0"/><text x="930" y="1657" fill="#fff" text-anchor="middle">1A2A</text></a><a href="#d2-1AFE"><rect x="972" y="1642" width="64" height="22" rx="3" fill="#2b6cb0"/><text x="1004" y="1657" fill="#fff" text-anchor="middle">1AFE</text></a><a href="#d2-238C"><rect x="1046" y="1642" width="64" height="22" rx="3" fill="#2b6cb0"/><text x="1078" y="1657" fill="#fff" text-anchor="middle">238C</text></a><a href="#d2-0FA6"><rect x="935" y="1700" width="64" height="22" rx="3" fill="#2b6cb0"/><text x="967" y="1715" fill="#fff" text-anchor="middle">0FA6</text></a><a href="#d2-23DA"><rect x="1009" y="1700" width="64" height="22" rx="3" fill="#4a5568"/><text x="1041" y="1715" fill="#fff" text-anchor="middle">23DA</text></a><a href="#d2-1136"><rect x="935" y="1758" width="64" height="22" rx="3" fill="#4a5568"/><text x="967" y="1773" fill="#fff" text-anchor="middle">1136</text></a><a href="#d2-1A8A"><rect x="1009" y="1758" width="64" height="22" rx="3" fill="#2b6cb0"/><text x="1041" y="1773" fill="#fff" text-anchor="middle">1A8A</text></a><a href="#d2-1074"><rect x="972" y="1816" width="64" height="22" rx="3" fill="#b7791f"/><text x="1004" y="1831" fill="#fff" text-anchor="middle">1074</text></a><a href="#d2-2442"><rect x="972" y="1874" width="64" height="22" rx="3" fill="#b7791f"/><text x="1004" y="1889" fill="#fff" text-anchor="middle">2442</text></a><a href="#d2-2554"><rect x="972" y="1932" width="64" height="22" rx="3" fill="#4a5568"/><text x="1004" y="1947" fill="#fff" text-anchor="middle">2554</text></a></svg>

<h3 id="d2-09CA">Disco 2, escena 09CA</h3>

<img src="../imagenes/dibujos/d2_02D6.png" alt="Disco 2, escena 09CA" width="352" loading="lazy">

Lleva a:

- [Disco 2, escena 0DAE](#d2-0DAE)

<h3 id="d2-0DAE">Disco 2, escena 0DAE</h3>

<img src="../imagenes/dibujos/d2_02AE.png" alt="Disco 2, escena 0DAE" width="352" loading="lazy">

> **Recepcionista**: ＪＵＮＫＥＲ本部です。何の御用でしょう？
>
> *Cuartel de JUNKER. ¿En qué puedo ayudarle?*

Lleva a:

- [Disco 2, escena 0D90](#d2-0D90): あたり &gt; あたり &gt; 話す (alrededor &gt; alrededor &gt; hablar)

<h3 id="d2-0D90">Disco 2, escena 0D90</h3>

<img src="../imagenes/dibujos/d2_030F.png" alt="Disco 2, escena 0D90" width="352" loading="lazy">

> **Mika**: [ギリアン]・シ－ドさん？どうも失礼しました・・・。
>
> *¿El señor Gillian Seed? Disculpe usted...*

Lleva a:

- [Disco 2, escena 213C](#d2-213C)

<h3 id="d2-213C">Disco 2, escena 213C</h3>

<img src="../imagenes/dibujos/d2_0326.png" alt="Disco 2, escena 213C" width="352" loading="lazy">

> **Mika**: どこから案内しましょうか？
>
> *¿Por dónde empezamos la visita?*

Lleva a:

- [Disco 2, escena 17A2](#d2-17A2): コンピュ−タ−室 (sala de ordenadores) / デカ部屋 (sala de detectives) / メカニック室 (taller) / 射撃室 (sala de tiro) / 局長室 (despacho del jefe)

<h3 id="d2-17A2">Disco 2, escena 17A2</h3>

<img src="../imagenes/dibujos/d2_032F.png" alt="Disco 2, escena 17A2" width="352" loading="lazy">

> **Gillian**: そうです。３年前、軍に保護される以前の記憶はまったく・・・
>
> *Así es. De antes de que el ejército me recogiera hace tres años no recuerdo absolutamente nada...*

Lleva a:

- [Disco 2, escena 2176](#d2-2176): 外に出る (salir)

<h3 id="d2-2176">Disco 2, escena 2176</h3>

<img src="../imagenes/dibujos/d2_0326.png" alt="Disco 2, escena 2176" width="352" loading="lazy">

> **Mika**: 次はどこを案内しましょうか？
>
> *¿Qué te enseño ahora?*

Lleva a:

- [Disco 2, escena 11E8](#d2-11E8): メカニック室 (taller)
- [Disco 2, escena 1226](#d2-1226): メカニック室 (taller)
- [Disco 2, escena 1300](#d2-1300): メカニック室 (taller)
- [Disco 2, escena 1676](#d2-1676): デカ部屋 (sala de detectives)
- [Disco 2, escena 169E](#d2-169E): デカ部屋 (sala de detectives)
- [Disco 2, escena 1800](#d2-1800): 局長室 (despacho del jefe)
- [Disco 2, escena 1B2A](#d2-1B2A): コンピュ−タ−室 (sala de ordenadores)
- [Disco 2, escena 1B6A](#d2-1B6A): コンピュ−タ−室 (sala de ordenadores)
- [Disco 2, escena 1D62](#d2-1D62): 射撃室 (sala de tiro)
- [Disco 2, escena 1D8A](#d2-1D8A): 射撃室 (sala de tiro)

<h3 id="d2-11E8">Disco 2, escena 11E8</h3>

<img src="../imagenes/dibujos/d2_035F.png" alt="Disco 2, escena 11E8" width="352" loading="lazy">

> **Mika**: ここがメカニック・ル－ムです。ＪＵＮＫＥＲ（ランナ－）が使用する装備、兵器は全てここでつくられます。あらっ？ハリ－は今いないみたいですね・・・・
>
> *Este es el taller. Todo el equipo y las armas que usan los JUNKER (runners) se hacen aquí. ¿Vaya? Parece que Harry no está ahora...*

Lleva a:

- [Disco 2, escena 2176](#d2-2176): 外に出る (salir)

<h3 id="d2-1226">Disco 2, escena 1226</h3>

<img src="../imagenes/dibujos/d2_036E.png" alt="Disco 2, escena 1226" width="352" loading="lazy">

> **Mika**: あらっ。ハリ－がもどっているわ・・・[ギリアン]。彼がＪＵＮＫＥＲメカニックマン、『ハリ－・ベンソン』よ
>
> *Vaya, Harry ha vuelto... Gillian, este es el mecánico de JUNKER, &#x27;Harry Benson&#x27;*

Lleva a:

- [Disco 2, escena 126E](#d2-126E)
- [Disco 2, escena 21A2](#d2-21A2)

<h3 id="d2-1300">Disco 2, escena 1300</h3>

<img src="../imagenes/dibujos/d2_035F.png" alt="Disco 2, escena 1300" width="352" loading="lazy">

> **Mika**: メカニック・ル－ムです。あらっ？まだハリ－は帰っていないみたい・・・またどこかでお酒を飲んでいるんだわ。きっと？
>
> *El taller. ¿Vaya? Harry aún no ha vuelto... estará otra vez bebiendo por ahí. ¿Seguro?*

Lleva a:

- [Disco 2, escena 2176](#d2-2176): 外に出る (salir)

<h3 id="d2-1676">Disco 2, escena 1676</h3>

<img src="../imagenes/dibujos/d2_0348.png" alt="Disco 2, escena 1676" width="352" loading="lazy">

> **Mika**: ここが、ＪＵＮＫＥＲ捜査員（ランナ－）のデカ部屋。
>
> *Esta es la sala de detectives de los investigadores de JUNKER (runners).*

Lleva a:

- [Disco 2, escena 2176](#d2-2176): 外に出る (salir)

<h3 id="d2-169E">Disco 2, escena 169E</h3>

<img src="../imagenes/dibujos/d2_0348.png" alt="Disco 2, escena 169E" width="352" loading="lazy">

> **Mika**: デカ部屋です。どうなさいます？
>
> *La sala de detectives. ¿Qué hacemos?*

Lleva a:

- [Disco 2, escena 2176](#d2-2176): 外に出る (salir)

<h3 id="d2-1800">Disco 2, escena 1800</h3>

<img src="../imagenes/dibujos/d2_032F.png" alt="Disco 2, escena 1800" width="352" loading="lazy">

> **Mika**: 局長室です
>
> *El despacho del jefe*

Lleva a:

- [Disco 2, escena 2176](#d2-2176): 外に出る (salir)

<h3 id="d2-1B2A">Disco 2, escena 1B2A</h3>

<img src="../imagenes/dibujos/d2_0351.png" alt="Disco 2, escena 1B2A" width="352" loading="lazy">

> **Mika**: ここがＪＵＮＫＥＲ本部のコンピュ－タ・ル－ムです。全国のデ－タ・ベ－スとネットされていますのでどんな情報でも自由に引き出せます
>
> *Esta es la sala de ordenadores del cuartel de JUNKER. Está conectada con todas las bases de datos del país, así que se puede sacar cualquier información*

Lleva a:

- [Disco 2, escena 2176](#d2-2176): 外に出る (salir)

<h3 id="d2-1B6A">Disco 2, escena 1B6A</h3>

<img src="../imagenes/dibujos/d2_0351.png" alt="Disco 2, escena 1B6A" width="352" loading="lazy">

> **Mika**: コンピュ－タ・ル－ムです。どうなさいます？
>
> *La sala de ordenadores. ¿Qué hacemos?*

Lleva a:

- [Disco 2, escena 2176](#d2-2176): 外に出る (salir)

<h3 id="d2-1D62">Disco 2, escena 1D62</h3>

<img src="../imagenes/dibujos/d2_039C.png" alt="Disco 2, escena 1D62" width="352" loading="lazy">

> **Mika**: ここが射撃ル－ムです。ＪＵＮＫＥＲはここで射撃の訓練を行い、射撃の腕を高めます
>
> *Esta es la sala de tiro. Los JUNKER practican aquí y afinan la puntería*

Lleva a:

- [Disco 2, escena 2176](#d2-2176): 外に出る (salir)

<h3 id="d2-1D8A">Disco 2, escena 1D8A</h3>

<img src="../imagenes/dibujos/d2_039C.png" alt="Disco 2, escena 1D8A" width="352" loading="lazy">

> **Mika**: 射撃ル－ムです。どうなさいます？
>
> *La sala de tiro. ¿Qué hacemos?*

Lleva a:

- [Disco 2, escena 039A](#d2-039A): アウタ−・ヘブン (Outer Heaven) / アルタミラ前 (delante del Altamira) / イワンの家 (casa de Iván) / ギブスン家 (casa de Gibson) / ギリアンの家 (casa de Gillian) / フレディの家 (casa de Freddy) / ＪＵＮＫＥＲ本部 (cuartel de JUNKER) / Ｊ＿ディビジョン (J_Division)
- [Disco 2, escena 0802](#d2-0802): 車を降りる (bajar del coche)
- [Disco 2, escena 0856](#d2-0856): 車を降りる (bajar del coche)
- [Disco 2, escena 0916](#d2-0916): 車を降りる (bajar del coche)
- [Disco 2, escena 096A](#d2-096A): 車を降りる (bajar del coche)
- [Disco 2, escena 09BC](#d2-09BC): 車を降りる (bajar del coche)
- [Disco 2, escena 0A48](#d2-0A48): 車を降りる (bajar del coche)
- [Disco 2, escena 0B16](#d2-0B16): 車を降りる (bajar del coche)
- [Disco 2, escena 2176](#d2-2176): 外に出る (salir)

<h3 id="d2-039A">Disco 2, escena 039A</h3>

> **Metal Gear**: ＪＵＮＫＥＲ本部に着きました。どうします？
>
> *Hemos llegado al cuartel de JUNKER. ¿Qué hacemos?*

Lleva a:

- [Disco 2, escena 0802](#d2-0802): 車を降りる (bajar del coche)
- [Disco 2, escena 0856](#d2-0856): 車を降りる (bajar del coche)
- [Disco 2, escena 0916](#d2-0916): 車を降りる (bajar del coche)
- [Disco 2, escena 096A](#d2-096A): 車を降りる (bajar del coche)
- [Disco 2, escena 09BC](#d2-09BC): 車を降りる (bajar del coche)
- [Disco 2, escena 0A48](#d2-0A48): 車を降りる (bajar del coche)
- [Disco 2, escena 0B16](#d2-0B16): 車を降りる (bajar del coche)

<h3 id="d2-0802">Disco 2, escena 0802</h3>

<img src="../imagenes/dibujos/d2_02AE.png" alt="Disco 2, escena 0802" width="352" loading="lazy">

> **Metal Gear**: フロントです
>
> *La recepción*

Lleva a:

- [Disco 2, escena 01E6](#d2-01E6): 車に乗る (subir al coche)
- [Disco 2, escena 133A](#d2-133A): メカニック室 (taller)
- [Disco 2, escena 1378](#d2-1378): メカニック室 (taller)
- [Disco 2, escena 1464](#d2-1464): メカニック室 (taller)
- [Disco 2, escena 16D6](#d2-16D6): デカ部屋 (sala de detectives)
- [Disco 2, escena 187A](#d2-187A): 局長室 (despacho del jefe)
- [Disco 2, escena 1DD2](#d2-1DD2): 射撃室 (sala de tiro)
- [Disco 2, escena 1DF6](#d2-1DF6): コンピュ−タ室 (sala de ordenadores)

<h3 id="d2-0856">Disco 2, escena 0856</h3>

> **Mika**: 御帰りなさい、[ギリアン]。どう？捜査は進んでいるかしら？
>
> *Bienvenido, Gillian. ¿Qué tal? ¿Avanza la investigación?*

Lleva a:

- [Disco 2, escena 01E6](#d2-01E6): 車に乗る (subir al coche)
- [Disco 2, escena 133A](#d2-133A): メカニック室 (taller)
- [Disco 2, escena 1378](#d2-1378): メカニック室 (taller)
- [Disco 2, escena 1464](#d2-1464): メカニック室 (taller)
- [Disco 2, escena 16D6](#d2-16D6): デカ部屋 (sala de detectives)
- [Disco 2, escena 187A](#d2-187A): 局長室 (despacho del jefe)
- [Disco 2, escena 1DD2](#d2-1DD2): 射撃室 (sala de tiro)
- [Disco 2, escena 1DF6](#d2-1DF6): コンピュ−タ室 (sala de ordenadores)

<h3 id="d2-0916">Disco 2, escena 0916</h3>

<img src="../imagenes/dibujos/d2_02AE.png" alt="Disco 2, escena 0916" width="352" loading="lazy">

> **Mika**: 御帰りなさい、[ギリアン]。どう？捜査は進んでいるかしら？
>
> *Bienvenido, Gillian. ¿Qué tal? ¿Avanza la investigación?*

Lleva a:

- [Disco 2, escena 0206](#d2-0206): 車に乗る (subir al coche)
- [Disco 2, escena 14CE](#d2-14CE): メカニック室 (taller)
- [Disco 2, escena 1572](#d2-1572): デカ部屋 (sala de detectives)
- [Disco 2, escena 1596](#d2-1596): メカニック室 (taller)
- [Disco 2, escena 15EC](#d2-15EC): メカニック室 (taller)
- [Disco 2, escena 1716](#d2-1716): デカ部屋 (sala de detectives)
- [Disco 2, escena 190A](#d2-190A): 局長室 (despacho del jefe)
- [Disco 2, escena 1956](#d2-1956): 局長室 (despacho del jefe)
- [Disco 2, escena 19B0](#d2-19B0): 局長室 (despacho del jefe)
- [Disco 2, escena 1C7A](#d2-1C7A): コンピュ−タ室 (sala de ordenadores)
- [Disco 2, escena 1CAC](#d2-1CAC): コンピュ−タ室 (sala de ordenadores)
- [Disco 2, escena 20C6](#d2-20C6): 射撃室 (sala de tiro)

<h3 id="d2-096A">Disco 2, escena 096A</h3>

<img src="../imagenes/dibujos/d2_055C.png" alt="Disco 2, escena 096A" width="352" loading="lazy">

> **Metal Gear**: オウリン病院です
>
> *Es el hospital Ourin*

Lleva a:

- [Disco 2, escena 0206](#d2-0206): 車に乗る (subir al coche)
- [Disco 2, escena 2DBC](#d2-2DBC)

<h3 id="d2-09BC">Disco 2, escena 09BC</h3>

> **Metal Gear**: 果してこの病院がギブスンの言う、『スナッチャ－のメンテナンス病院』なのでしょうか？
>
> *¿Será este de verdad el hospital del que hablaba Gibson, &#x27;el hospital de mantenimiento de los Snatchers&#x27;?*

<h3 id="d2-0A48">Disco 2, escena 0A48</h3>

<img src="../imagenes/dibujos/d2_0318.png" alt="Disco 2, escena 0A48" width="352" loading="lazy">

> **Metal Gear**: 局長室です
>
> *El despacho del jefe*

Lleva a:

- [Disco 2, escena 0802](#d2-0802): フロント (recepción)
- [Disco 2, escena 087C](#d2-087C): フロント (recepción)
- [Disco 2, escena 0A6E](#d2-0A6E)
- [Disco 2, escena 133A](#d2-133A): メカニック室 (taller)
- [Disco 2, escena 1378](#d2-1378): メカニック室 (taller)
- [Disco 2, escena 1464](#d2-1464): メカニック室 (taller)
- [Disco 2, escena 16D6](#d2-16D6): デカ部屋 (sala de detectives)
- [Disco 2, escena 1DD2](#d2-1DD2): 射撃室 (sala de tiro)
- [Disco 2, escena 1DF6](#d2-1DF6): コンピュ−タ室 (sala de ordenadores)

<h3 id="d2-0B16">Disco 2, escena 0B16</h3>

<img src="../imagenes/dibujos/d2_02D6.png" alt="Disco 2, escena 0B16" width="352" loading="lazy">

> **El jefe**: それでは、君の報告を復習してみようか・・
>
> *Bien, repasemos tu informe...*

Lleva a:

- [Disco 2, escena 08F8](#d2-08F8): フロント (recepción)
- [Disco 2, escena 0C78](#d2-0C78)
- [Disco 2, escena 0CC8](#d2-0CC8): フロント (recepción)
- [Disco 2, escena 14CE](#d2-14CE): メカニック室 (taller)
- [Disco 2, escena 1572](#d2-1572): デカ部屋 (sala de detectives)
- [Disco 2, escena 1596](#d2-1596): メカニック室 (taller)
- [Disco 2, escena 1716](#d2-1716): デカ部屋 (sala de detectives)
- [Disco 2, escena 1C7A](#d2-1C7A): コンピュ−タ室 (sala de ordenadores)
- [Disco 2, escena 1CAC](#d2-1CAC): コンピュ−タ室 (sala de ordenadores)
- [Disco 2, escena 20C6](#d2-20C6): 射撃室 (sala de tiro)

<h3 id="d2-126E">Disco 2, escena 126E</h3>

<img src="../imagenes/dibujos/d2_03B9.png" alt="Disco 2, escena 126E" width="352" loading="lazy">

Lleva a:

- [Disco 2, escena 21A2](#d2-21A2)

<h3 id="d2-21A2">Disco 2, escena 21A2</h3>

<img src="../imagenes/dibujos/d2_03DD.png" alt="Disco 2, escena 21A2" width="352" loading="lazy">

> **Metal Gear**: これがＪＵＮＫＥＲ専用の乗物、『トライサイクル』です。三輪地上走行、ホバ－走行、高速飛行が可能です。基本はＶＴＯＬですので狭いところでも垂直上昇ができます
>
> *Este es el vehículo propio de JUNKER, el &#x27;Tricycle&#x27;. Rueda sobre tres ruedas, va en colchón de aire y vuela a gran velocidad. En el fondo es un VTOL, así que puede subir en vertical incluso en sitios estrechos*

Lleva a:

- [Disco 2, escena 2E46](#d2-2E46): 車に乗る (subir al coche)

<h3 id="d2-01E6">Disco 2, escena 01E6</h3>

<img src="../imagenes/dibujos/d2_0002.png" alt="Disco 2, escena 01E6" width="352" loading="lazy">

> **Metal Gear**: 『トライサイクル』に乗りました。何処へ向いますか？
>
> *Estamos en el &#x27;Tricycle&#x27;. ¿Adónde vamos?*

Lleva a:

- [Disco 2, escena 039A](#d2-039A): アウタ−・ヘブン (Outer Heaven) / アルタミラ前 (delante del Altamira) / イワンの家 (casa de Iván) / ギブスン家 (casa de Gibson) / ギリアンの家 (casa de Gillian) / フレディの家 (casa de Freddy) / ＪＵＮＫＥＲ本部 (cuartel de JUNKER) / Ｊ＿ディビジョン (J_Division)
- [Disco 2, escena 0802](#d2-0802): 車を降りる (bajar del coche)
- [Disco 2, escena 0856](#d2-0856): 車を降りる (bajar del coche)
- [Disco 2, escena 0916](#d2-0916): 車を降りる (bajar del coche)
- [Disco 2, escena 096A](#d2-096A): 車を降りる (bajar del coche)
- [Disco 2, escena 09BC](#d2-09BC): 車を降りる (bajar del coche)
- [Disco 2, escena 0A48](#d2-0A48): 車を降りる (bajar del coche)
- [Disco 2, escena 0B16](#d2-0B16): 車を降りる (bajar del coche)

<h3 id="d2-0206">Disco 2, escena 0206</h3>

<img src="../imagenes/dibujos/d2_0002.png" alt="Disco 2, escena 0206" width="352" loading="lazy">

> **Metal Gear**: 『トライサイクル』に乗りました。何処へ向いますか？
>
> *Estamos en el &#x27;Tricycle&#x27;. ¿Adónde vamos?*

Lleva a:

- [Disco 2, escena 02B4](#d2-02B4): アウタ−・ヘブン (Outer Heaven) / アルタミラ前 (delante del Altamira) / オウリン病院 (hospital Ourin) / ギブスン家 (casa de Gibson) / ギリアンの家 (casa de Gillian) / クィ−ン病院 (hospital Queen) / ＪＵＮＫＥＲ本部 (cuartel de JUNKER)
- [Disco 2, escena 06EA](#d2-06EA)
- [Disco 2, escena 0802](#d2-0802): 車を降りる (bajar del coche)
- [Disco 2, escena 08B6](#d2-08B6): 車を降りる (bajar del coche)
- [Disco 2, escena 08F8](#d2-08F8): 車を降りる (bajar del coche)
- [Disco 2, escena 0910](#d2-0910): 車を降りる (bajar del coche)
- [Disco 2, escena 096A](#d2-096A): 車を降りる (bajar del coche)
- [Disco 2, escena 09C0](#d2-09C0): 車を降りる (bajar del coche)
- [Disco 2, escena 0B10](#d2-0B10): 車を降りる (bajar del coche)
- [Disco 2, escena 0BB0](#d2-0BB0): 車を降りる (bajar del coche)
- [Disco 2, escena 0BDA](#d2-0BDA): 車を降りる (bajar del coche)
- [Disco 2, escena 0CA8](#d2-0CA8): 車を降りる (bajar del coche)
- [Disco 2, escena 0CC8](#d2-0CC8): 車を降りる (bajar del coche)
- [Disco 2, escena 2E2A](#d2-2E2A): 車を降りる (bajar del coche)

<h3 id="d2-087C">Disco 2, escena 087C</h3>

<img src="../imagenes/dibujos/d2_02AE.png" alt="Disco 2, escena 087C" width="352" loading="lazy">

> **Metal Gear**: フロントです
>
> *La recepción*

Lleva a:

- [Disco 2, escena 01E6](#d2-01E6): 車に乗る (subir al coche)
- [Disco 2, escena 133A](#d2-133A): メカニック室 (taller)
- [Disco 2, escena 1378](#d2-1378): メカニック室 (taller)
- [Disco 2, escena 1464](#d2-1464): メカニック室 (taller)
- [Disco 2, escena 16D6](#d2-16D6): デカ部屋 (sala de detectives)
- [Disco 2, escena 187A](#d2-187A): 局長室 (despacho del jefe)
- [Disco 2, escena 1DD2](#d2-1DD2): 射撃室 (sala de tiro)
- [Disco 2, escena 1DF6](#d2-1DF6): コンピュ−タ室 (sala de ordenadores)

<h3 id="d2-08F8">Disco 2, escena 08F8</h3>

<img src="../imagenes/dibujos/d2_02AE.png" alt="Disco 2, escena 08F8" width="352" loading="lazy">

> **Mika**: 御帰りなさい、[ギリアン]。どう？捜査は進んでいるかしら？
>
> *Bienvenido, Gillian. ¿Qué tal? ¿Avanza la investigación?*

Lleva a:

- [Disco 2, escena 0206](#d2-0206): 車に乗る (subir al coche)
- [Disco 2, escena 14CE](#d2-14CE): メカニック室 (taller)
- [Disco 2, escena 1572](#d2-1572): デカ部屋 (sala de detectives)
- [Disco 2, escena 1596](#d2-1596): メカニック室 (taller)
- [Disco 2, escena 15EC](#d2-15EC): メカニック室 (taller)
- [Disco 2, escena 1716](#d2-1716): デカ部屋 (sala de detectives)
- [Disco 2, escena 190A](#d2-190A): 局長室 (despacho del jefe)
- [Disco 2, escena 1956](#d2-1956): 局長室 (despacho del jefe)
- [Disco 2, escena 19B0](#d2-19B0): 局長室 (despacho del jefe)
- [Disco 2, escena 1C7A](#d2-1C7A): コンピュ−タ室 (sala de ordenadores)
- [Disco 2, escena 1CAC](#d2-1CAC): コンピュ−タ室 (sala de ordenadores)
- [Disco 2, escena 20C6](#d2-20C6): 射撃室 (sala de tiro)

<h3 id="d2-0A6E">Disco 2, escena 0A6E</h3>

<img src="../imagenes/dibujos/d2_032F.png" alt="Disco 2, escena 0A6E" width="352" loading="lazy">

> **Metal Gear**: 局長室です
>
> *El despacho del jefe*

Lleva a:

- [Disco 2, escena 0802](#d2-0802): フロント (recepción)
- [Disco 2, escena 087C](#d2-087C): フロント (recepción)
- [Disco 2, escena 133A](#d2-133A): メカニック室 (taller)
- [Disco 2, escena 1378](#d2-1378): メカニック室 (taller)
- [Disco 2, escena 1464](#d2-1464): メカニック室 (taller)
- [Disco 2, escena 16D6](#d2-16D6): デカ部屋 (sala de detectives)
- [Disco 2, escena 1DD2](#d2-1DD2): 射撃室 (sala de tiro)
- [Disco 2, escena 1DF6](#d2-1DF6): コンピュ−タ室 (sala de ordenadores)

<h3 id="d2-0C78">Disco 2, escena 0C78</h3>

<img src="../imagenes/dibujos/d2_04D7.png" alt="Disco 2, escena 0C78" width="352" loading="lazy">

> **Gillian**: 手がかりは、リトル・ジョンの『メモリ－』・・・？
>
> *¿La pista es la &#x27;memoria&#x27; de Little John...?*

Lleva a:

- [Disco 2, escena 08F8](#d2-08F8): フロント (recepción)
- [Disco 2, escena 0CC8](#d2-0CC8): フロント (recepción)
- [Disco 2, escena 14CE](#d2-14CE): メカニック室 (taller)
- [Disco 2, escena 1572](#d2-1572): デカ部屋 (sala de detectives)
- [Disco 2, escena 1596](#d2-1596): メカニック室 (taller)
- [Disco 2, escena 1716](#d2-1716): デカ部屋 (sala de detectives)
- [Disco 2, escena 1C7A](#d2-1C7A): コンピュ−タ室 (sala de ordenadores)
- [Disco 2, escena 1CAC](#d2-1CAC): コンピュ−タ室 (sala de ordenadores)
- [Disco 2, escena 20C6](#d2-20C6): 射撃室 (sala de tiro)

<h3 id="d2-0CC8">Disco 2, escena 0CC8</h3>

<img src="../imagenes/dibujos/d2_02AE.png" alt="Disco 2, escena 0CC8" width="352" loading="lazy">

> **Mika**: [ギリアン]！カトリ－ヌは見つかったの？
>
> *¡Gillian! ¿Has encontrado a Katrina?*

Lleva a:

- [Disco 2, escena 0206](#d2-0206): 車に乗る (subir al coche)
- [Disco 2, escena 14CE](#d2-14CE): メカニック室 (taller)
- [Disco 2, escena 1572](#d2-1572): デカ部屋 (sala de detectives)
- [Disco 2, escena 1596](#d2-1596): メカニック室 (taller)
- [Disco 2, escena 15EC](#d2-15EC): メカニック室 (taller)
- [Disco 2, escena 1716](#d2-1716): デカ部屋 (sala de detectives)
- [Disco 2, escena 190A](#d2-190A): 局長室 (despacho del jefe)
- [Disco 2, escena 1956](#d2-1956): 局長室 (despacho del jefe)
- [Disco 2, escena 19B0](#d2-19B0): 局長室 (despacho del jefe)
- [Disco 2, escena 1C7A](#d2-1C7A): コンピュ−タ室 (sala de ordenadores)
- [Disco 2, escena 1CAC](#d2-1CAC): コンピュ−タ室 (sala de ordenadores)
- [Disco 2, escena 20C6](#d2-20C6): 射撃室 (sala de tiro)

<h3 id="d2-133A">Disco 2, escena 133A</h3>

<img src="../imagenes/dibujos/d2_04A4.png" alt="Disco 2, escena 133A" width="352" loading="lazy">

> **Metal Gear**: メカニック・ル－ムです
>
> *El taller*

Lleva a:

- [Disco 2, escena 0802](#d2-0802): フロント (recepción)
- [Disco 2, escena 087C](#d2-087C): フロント (recepción)
- [Disco 2, escena 16D6](#d2-16D6): デカ部屋 (sala de detectives)
- [Disco 2, escena 187A](#d2-187A): 局長室 (despacho del jefe)
- [Disco 2, escena 1DD2](#d2-1DD2): 射撃室 (sala de tiro)
- [Disco 2, escena 1DF6](#d2-1DF6): コンピュ−タ室 (sala de ordenadores)

<h3 id="d2-1378">Disco 2, escena 1378</h3>

<img src="../imagenes/dibujos/d2_0461.png" alt="Disco 2, escena 1378" width="352" loading="lazy">

> **Metal Gear**: メカニック・ル－ムです
>
> *El taller*

Lleva a:

- [Disco 2, escena 0802](#d2-0802): フロント (recepción)
- [Disco 2, escena 087C](#d2-087C): フロント (recepción)
- [Disco 2, escena 16D6](#d2-16D6): デカ部屋 (sala de detectives)
- [Disco 2, escena 187A](#d2-187A): 局長室 (despacho del jefe)
- [Disco 2, escena 1DD2](#d2-1DD2): 射撃室 (sala de tiro)
- [Disco 2, escena 1DF6](#d2-1DF6): コンピュ−タ室 (sala de ordenadores)

<h3 id="d2-1464">Disco 2, escena 1464</h3>

<img src="../imagenes/dibujos/d2_0475.png" alt="Disco 2, escena 1464" width="352" loading="lazy">

> **Metal Gear**: メカニック・ル－ムです
>
> *El taller*

Lleva a:

- [Disco 2, escena 0802](#d2-0802): フロント (recepción)
- [Disco 2, escena 087C](#d2-087C): フロント (recepción)
- [Disco 2, escena 16D6](#d2-16D6): デカ部屋 (sala de detectives)
- [Disco 2, escena 187A](#d2-187A): 局長室 (despacho del jefe)
- [Disco 2, escena 1DD2](#d2-1DD2): 射撃室 (sala de tiro)
- [Disco 2, escena 1DF6](#d2-1DF6): コンピュ−タ室 (sala de ordenadores)

<h3 id="d2-14CE">Disco 2, escena 14CE</h3>

<img src="../imagenes/dibujos/d2_04A4.png" alt="Disco 2, escena 14CE" width="352" loading="lazy">

> **Harry**: おう、[ギリアン]。どうした？がんばっとるな
>
> *Hombre, Gillian. ¿Qué tal? Dándolo todo, ¿eh?*

Lleva a:

- [Disco 2, escena 08F8](#d2-08F8): フロント (recepción)
- [Disco 2, escena 0CC8](#d2-0CC8): フロント (recepción)
- [Disco 2, escena 1572](#d2-1572): デカ部屋 (sala de detectives)
- [Disco 2, escena 1716](#d2-1716): デカ部屋 (sala de detectives)
- [Disco 2, escena 190A](#d2-190A): 局長室 (despacho del jefe)
- [Disco 2, escena 1956](#d2-1956): 局長室 (despacho del jefe)
- [Disco 2, escena 1C7A](#d2-1C7A): コンピュ−タ室 (sala de ordenadores)
- [Disco 2, escena 1CAC](#d2-1CAC): コンピュ−タ室 (sala de ordenadores)
- [Disco 2, escena 20C6](#d2-20C6): 射撃室 (sala de tiro)

<h3 id="d2-1572">Disco 2, escena 1572</h3>

<img src="../imagenes/dibujos/d2_0489.png" alt="Disco 2, escena 1572" width="352" loading="lazy">

> **Metal Gear**: デカ部屋です
>
> *La sala de detectives*

Lleva a:

- [Disco 2, escena 08F8](#d2-08F8): フロント (recepción)
- [Disco 2, escena 0CC8](#d2-0CC8): フロント (recepción)
- [Disco 2, escena 0DEA](#d2-0DEA): フロント (recepción)
- [Disco 2, escena 14CE](#d2-14CE): メカニック室 (taller)
- [Disco 2, escena 1596](#d2-1596): メカニック室 (taller)
- [Disco 2, escena 15EC](#d2-15EC): メカニック室 (taller)
- [Disco 2, escena 190A](#d2-190A): 局長室 (despacho del jefe)
- [Disco 2, escena 1956](#d2-1956): 局長室 (despacho del jefe)
- [Disco 2, escena 19B0](#d2-19B0): 局長室 (despacho del jefe)
- [Disco 2, escena 1C7A](#d2-1C7A): コンピュ−タ室 (sala de ordenadores)
- [Disco 2, escena 1CAC](#d2-1CAC): コンピュ−タ室 (sala de ordenadores)
- [Disco 2, escena 20C6](#d2-20C6): 射撃室 (sala de tiro)

<h3 id="d2-1596">Disco 2, escena 1596</h3>

<img src="../imagenes/dibujos/d2_04A4.png" alt="Disco 2, escena 1596" width="352" loading="lazy">

> **Harry**: おう、[ギリアン]。どうした？がんばっとるな
>
> *Hombre, Gillian. ¿Qué tal? Dándolo todo, ¿eh?*

Lleva a:

- [Disco 2, escena 08F8](#d2-08F8): フロント (recepción)
- [Disco 2, escena 0CC8](#d2-0CC8): フロント (recepción)
- [Disco 2, escena 1572](#d2-1572): デカ部屋 (sala de detectives)
- [Disco 2, escena 1716](#d2-1716): デカ部屋 (sala de detectives)
- [Disco 2, escena 190A](#d2-190A): 局長室 (despacho del jefe)
- [Disco 2, escena 1956](#d2-1956): 局長室 (despacho del jefe)
- [Disco 2, escena 1C7A](#d2-1C7A): コンピュ−タ室 (sala de ordenadores)
- [Disco 2, escena 1CAC](#d2-1CAC): コンピュ−タ室 (sala de ordenadores)
- [Disco 2, escena 20C6](#d2-20C6): 射撃室 (sala de tiro)

<h3 id="d2-15EC">Disco 2, escena 15EC</h3>

<img src="../imagenes/dibujos/d2_0587.png" alt="Disco 2, escena 15EC" width="352" loading="lazy">

> **Metal Gear**: メカニック・ル－ムです。・・・おやじさんは留守のようです
>
> *El taller... parece que el viejo no está*

Lleva a:

- [Disco 2, escena 0DEA](#d2-0DEA): フロント (recepción)
- [Disco 2, escena 1572](#d2-1572): デカ部屋 (sala de detectives)
- [Disco 2, escena 19B0](#d2-19B0): 局長室 (despacho del jefe)
- [Disco 2, escena 1C7A](#d2-1C7A): コンピュ−タ室 (sala de ordenadores)
- [Disco 2, escena 20C6](#d2-20C6): 射撃室 (sala de tiro)

<h3 id="d2-16D6">Disco 2, escena 16D6</h3>

<img src="../imagenes/dibujos/d2_0489.png" alt="Disco 2, escena 16D6" width="352" loading="lazy">

> **Metal Gear**: デカ部屋です
>
> *La sala de detectives*

Lleva a:

- [Disco 2, escena 0802](#d2-0802): フロント (recepción)
- [Disco 2, escena 087C](#d2-087C): フロント (recepción)
- [Disco 2, escena 133A](#d2-133A): メカニック室 (taller)
- [Disco 2, escena 1378](#d2-1378): メカニック室 (taller)
- [Disco 2, escena 1464](#d2-1464): メカニック室 (taller)
- [Disco 2, escena 187A](#d2-187A): 局長室 (despacho del jefe)
- [Disco 2, escena 1DD2](#d2-1DD2): 射撃室 (sala de tiro)
- [Disco 2, escena 1DF6](#d2-1DF6): コンピュ−タ室 (sala de ordenadores)

<h3 id="d2-1716">Disco 2, escena 1716</h3>

<img src="../imagenes/dibujos/d2_0489.png" alt="Disco 2, escena 1716" width="352" loading="lazy">

> **Metal Gear**: デカ部屋です
>
> *La sala de detectives*

Lleva a:

- [Disco 2, escena 0CC8](#d2-0CC8): フロント (recepción)
- [Disco 2, escena 1596](#d2-1596): メカニック室 (taller)
- [Disco 2, escena 1956](#d2-1956): 局長室 (despacho del jefe)
- [Disco 2, escena 1CAC](#d2-1CAC): コンピュ−タ室 (sala de ordenadores)
- [Disco 2, escena 20C6](#d2-20C6): 射撃室 (sala de tiro)

<h3 id="d2-187A">Disco 2, escena 187A</h3>

<img src="../imagenes/dibujos/d2_032F.png" alt="Disco 2, escena 187A" width="352" loading="lazy">

> **Metal Gear**: 局長室です
>
> *El despacho del jefe*

Lleva a:

- [Disco 2, escena 0802](#d2-0802): フロント (recepción)
- [Disco 2, escena 087C](#d2-087C): フロント (recepción)
- [Disco 2, escena 133A](#d2-133A): メカニック室 (taller)
- [Disco 2, escena 1378](#d2-1378): メカニック室 (taller)
- [Disco 2, escena 1464](#d2-1464): メカニック室 (taller)
- [Disco 2, escena 16D6](#d2-16D6): デカ部屋 (sala de detectives)
- [Disco 2, escena 1DD2](#d2-1DD2): 射撃室 (sala de tiro)
- [Disco 2, escena 1DF6](#d2-1DF6): コンピュ−タ室 (sala de ordenadores)

<h3 id="d2-190A">Disco 2, escena 190A</h3>

<img src="../imagenes/dibujos/d2_04EC.png" alt="Disco 2, escena 190A" width="352" loading="lazy">

> **Metal Gear**: 局長室です
>
> *El despacho del jefe*

Lleva a:

- [Disco 2, escena 08F8](#d2-08F8): フロント (recepción)
- [Disco 2, escena 0CC8](#d2-0CC8): フロント (recepción)
- [Disco 2, escena 14CE](#d2-14CE): メカニック室 (taller)
- [Disco 2, escena 1572](#d2-1572): デカ部屋 (sala de detectives)
- [Disco 2, escena 1596](#d2-1596): メカニック室 (taller)
- [Disco 2, escena 1716](#d2-1716): デカ部屋 (sala de detectives)
- [Disco 2, escena 1C7A](#d2-1C7A): コンピュ−タ室 (sala de ordenadores)
- [Disco 2, escena 1CAC](#d2-1CAC): コンピュ−タ室 (sala de ordenadores)
- [Disco 2, escena 20C6](#d2-20C6): 射撃室 (sala de tiro)

<h3 id="d2-1956">Disco 2, escena 1956</h3>

<img src="../imagenes/dibujos/d2_04EC.png" alt="Disco 2, escena 1956" width="352" loading="lazy">

> **El jefe**: なんとしても、カトリ－ヌを発見するのだ。手遅れになる前に
>
> *Encuentra a Katrina, cueste lo que cueste. Antes de que sea demasiado tarde*

Lleva a:

- [Disco 2, escena 08F8](#d2-08F8): フロント (recepción)
- [Disco 2, escena 0CC8](#d2-0CC8): フロント (recepción)
- [Disco 2, escena 14CE](#d2-14CE): メカニック室 (taller)
- [Disco 2, escena 1572](#d2-1572): デカ部屋 (sala de detectives)
- [Disco 2, escena 1596](#d2-1596): メカニック室 (taller)
- [Disco 2, escena 1716](#d2-1716): デカ部屋 (sala de detectives)
- [Disco 2, escena 1C7A](#d2-1C7A): コンピュ−タ室 (sala de ordenadores)
- [Disco 2, escena 1CAC](#d2-1CAC): コンピュ−タ室 (sala de ordenadores)
- [Disco 2, escena 20C6](#d2-20C6): 射撃室 (sala de tiro)

<h3 id="d2-19B0">Disco 2, escena 19B0</h3>

<img src="../imagenes/dibujos/d2_057E.png" alt="Disco 2, escena 19B0" width="352" loading="lazy">

> **Metal Gear**: 局長室です。・・・局長は留守のようです
>
> *El despacho del jefe... parece que el jefe no está*

Lleva a:

- [Disco 2, escena 0DEA](#d2-0DEA): フロント (recepción)
- [Disco 2, escena 1572](#d2-1572): デカ部屋 (sala de detectives)
- [Disco 2, escena 15EC](#d2-15EC): メカニック室 (taller)
- [Disco 2, escena 1C7A](#d2-1C7A): コンピュ−タ室 (sala de ordenadores)
- [Disco 2, escena 20C6](#d2-20C6): 射撃室 (sala de tiro)

<h3 id="d2-1C7A">Disco 2, escena 1C7A</h3>

<img src="../imagenes/dibujos/d2_0492.png" alt="Disco 2, escena 1C7A" width="352" loading="lazy">

> **Metal Gear**: コンピュ－タ・ル－ムです
>
> *La sala de ordenadores*

Lleva a:

- [Disco 2, escena 08F8](#d2-08F8): フロント (recepción)
- [Disco 2, escena 0CC8](#d2-0CC8): フロント (recepción)
- [Disco 2, escena 0DEA](#d2-0DEA): フロント (recepción)
- [Disco 2, escena 14CE](#d2-14CE): メカニック室 (taller)
- [Disco 2, escena 1572](#d2-1572): デカ部屋 (sala de detectives)
- [Disco 2, escena 1596](#d2-1596): メカニック室 (taller)
- [Disco 2, escena 15EC](#d2-15EC): メカニック室 (taller)
- [Disco 2, escena 1716](#d2-1716): デカ部屋 (sala de detectives)
- [Disco 2, escena 190A](#d2-190A): 局長室 (despacho del jefe)
- [Disco 2, escena 1956](#d2-1956): 局長室 (despacho del jefe)
- [Disco 2, escena 19B0](#d2-19B0): 局長室 (despacho del jefe)
- [Disco 2, escena 20C6](#d2-20C6): 射撃室 (sala de tiro)

<h3 id="d2-1CAC">Disco 2, escena 1CAC</h3>

<img src="../imagenes/dibujos/d2_0492.png" alt="Disco 2, escena 1CAC" width="352" loading="lazy">

> **Metal Gear**: コンピュ－タ・ル－ムです
>
> *La sala de ordenadores*

Lleva a:

- [Disco 2, escena 08F8](#d2-08F8): フロント (recepción)
- [Disco 2, escena 0CC8](#d2-0CC8): フロント (recepción)
- [Disco 2, escena 0DEA](#d2-0DEA): フロント (recepción)
- [Disco 2, escena 14CE](#d2-14CE): メカニック室 (taller)
- [Disco 2, escena 1572](#d2-1572): デカ部屋 (sala de detectives)
- [Disco 2, escena 1596](#d2-1596): メカニック室 (taller)
- [Disco 2, escena 15EC](#d2-15EC): メカニック室 (taller)
- [Disco 2, escena 1716](#d2-1716): デカ部屋 (sala de detectives)
- [Disco 2, escena 190A](#d2-190A): 局長室 (despacho del jefe)
- [Disco 2, escena 1956](#d2-1956): 局長室 (despacho del jefe)
- [Disco 2, escena 19B0](#d2-19B0): 局長室 (despacho del jefe)
- [Disco 2, escena 20C6](#d2-20C6): 射撃室 (sala de tiro)

<h3 id="d2-1DD2">Disco 2, escena 1DD2</h3>

<img src="../imagenes/dibujos/d2_049B.png" alt="Disco 2, escena 1DD2" width="352" loading="lazy">

> **Metal Gear**: 射撃ル－ムです
>
> *La sala de tiro*

Lleva a:

- [Disco 2, escena 0802](#d2-0802): フロント (recepción)
- [Disco 2, escena 087C](#d2-087C): フロント (recepción)
- [Disco 2, escena 133A](#d2-133A): メカニック室 (taller)
- [Disco 2, escena 1378](#d2-1378): メカニック室 (taller)
- [Disco 2, escena 1464](#d2-1464): メカニック室 (taller)
- [Disco 2, escena 16D6](#d2-16D6): デカ部屋 (sala de detectives)
- [Disco 2, escena 187A](#d2-187A): 局長室 (despacho del jefe)
- [Disco 2, escena 1DF6](#d2-1DF6): コンピュ−タ室 (sala de ordenadores)

<h3 id="d2-1DF6">Disco 2, escena 1DF6</h3>

<img src="../imagenes/dibujos/d2_0492.png" alt="Disco 2, escena 1DF6" width="352" loading="lazy">

> **Metal Gear**: コンピュ－タ・ル－ムです
>
> *La sala de ordenadores*

Lleva a:

- [Disco 2, escena 0802](#d2-0802): フロント (recepción)
- [Disco 2, escena 087C](#d2-087C): フロント (recepción)
- [Disco 2, escena 133A](#d2-133A): メカニック室 (taller)
- [Disco 2, escena 1378](#d2-1378): メカニック室 (taller)
- [Disco 2, escena 1464](#d2-1464): メカニック室 (taller)
- [Disco 2, escena 16D6](#d2-16D6): デカ部屋 (sala de detectives)
- [Disco 2, escena 187A](#d2-187A): 局長室 (despacho del jefe)
- [Disco 2, escena 1DD2](#d2-1DD2): 射撃室 (sala de tiro)

<h3 id="d2-20C6">Disco 2, escena 20C6</h3>

<img src="../imagenes/dibujos/d2_049B.png" alt="Disco 2, escena 20C6" width="352" loading="lazy">

> **Metal Gear**: 射撃ル－ムです
>
> *La sala de tiro*

Lleva a:

- [Disco 2, escena 08F8](#d2-08F8): フロント (recepción)
- [Disco 2, escena 0CC8](#d2-0CC8): フロント (recepción)
- [Disco 2, escena 0DEA](#d2-0DEA): フロント (recepción)
- [Disco 2, escena 14CE](#d2-14CE): メカニック室 (taller)
- [Disco 2, escena 1572](#d2-1572): デカ部屋 (sala de detectives)
- [Disco 2, escena 1596](#d2-1596): メカニック室 (taller)
- [Disco 2, escena 15EC](#d2-15EC): メカニック室 (taller)
- [Disco 2, escena 1716](#d2-1716): デカ部屋 (sala de detectives)
- [Disco 2, escena 190A](#d2-190A): 局長室 (despacho del jefe)
- [Disco 2, escena 1956](#d2-1956): 局長室 (despacho del jefe)
- [Disco 2, escena 19B0](#d2-19B0): 局長室 (despacho del jefe)
- [Disco 2, escena 1C7A](#d2-1C7A): コンピュ−タ室 (sala de ordenadores)
- [Disco 2, escena 1CAC](#d2-1CAC): コンピュ−タ室 (sala de ordenadores)

<h3 id="d2-2DBC">Disco 2, escena 2DBC</h3>

<img src="../imagenes/dibujos/d2_055C.png" alt="Disco 2, escena 2DBC" width="352" loading="lazy">

> **Metal Gear**: 病院内に入りました。・・・受付のようです
>
> *Estamos dentro del hospital... esto parece la recepción*

Lleva a:

- [Disco 2, escena 0206](#d2-0206)

<h3 id="d2-2E46">Disco 2, escena 2E46</h3>

<img src="../imagenes/dibujos/d2_0002.png" alt="Disco 2, escena 2E46" width="352" loading="lazy">

> **Metal Gear**: トライサイクル内です。操作はコンピュ－タが行ないます。
>
> *Dentro del Tricycle. Conduce el ordenador.*

Lleva a:

- [Disco 2, escena 2E80](#d2-2E80)

<h3 id="d2-02B4">Disco 2, escena 02B4</h3>

> **Metal Gear**: ＪＵＮＫＥＲ本部に着きました。どうします？
>
> *Hemos llegado al cuartel de JUNKER. ¿Qué hacemos?*

Lleva a:

- [Disco 2, escena 0802](#d2-0802): 車を降りる (bajar del coche)
- [Disco 2, escena 08B6](#d2-08B6): 車を降りる (bajar del coche)
- [Disco 2, escena 08F8](#d2-08F8): 車を降りる (bajar del coche)
- [Disco 2, escena 0910](#d2-0910): 車を降りる (bajar del coche)
- [Disco 2, escena 096A](#d2-096A): 車を降りる (bajar del coche)
- [Disco 2, escena 09C0](#d2-09C0): 車を降りる (bajar del coche)
- [Disco 2, escena 0B10](#d2-0B10): 車を降りる (bajar del coche)
- [Disco 2, escena 0BB0](#d2-0BB0): 車を降りる (bajar del coche)
- [Disco 2, escena 0BDA](#d2-0BDA): 車を降りる (bajar del coche)
- [Disco 2, escena 0CA8](#d2-0CA8): 車を降りる (bajar del coche)
- [Disco 2, escena 0CC8](#d2-0CC8): 車を降りる (bajar del coche)
- [Disco 2, escena 2E2A](#d2-2E2A): 車を降りる (bajar del coche)

<h3 id="d2-06EA">Disco 2, escena 06EA</h3>

<img src="../imagenes/dibujos/d2_0169.png" alt="Disco 2, escena 06EA" width="352" loading="lazy">

Lleva a:

- [Disco 2, escena 2E2A](#d2-2E2A)

<h3 id="d2-08B6">Disco 2, escena 08B6</h3>

<img src="../imagenes/dibujos/d2_0318.png" alt="Disco 2, escena 08B6" width="352" loading="lazy">

> **Metal Gear**: フロントです
>
> *La recepción*

Lleva a:

- [Disco 2, escena 01E6](#d2-01E6): 車に乗る (subir al coche)
- [Disco 2, escena 133A](#d2-133A): メカニック室 (taller)
- [Disco 2, escena 1378](#d2-1378): メカニック室 (taller)
- [Disco 2, escena 1464](#d2-1464): メカニック室 (taller)
- [Disco 2, escena 16D6](#d2-16D6): デカ部屋 (sala de detectives)
- [Disco 2, escena 187A](#d2-187A): 局長室 (despacho del jefe)
- [Disco 2, escena 1DD2](#d2-1DD2): 射撃室 (sala de tiro)
- [Disco 2, escena 1DF6](#d2-1DF6): コンピュ−タ室 (sala de ordenadores)

<h3 id="d2-0910">Disco 2, escena 0910</h3>

<img src="../imagenes/dibujos/d2_02AE.png" alt="Disco 2, escena 0910" width="352" loading="lazy">

> **Mika**: 御帰りなさい、[ギリアン]。どう？捜査は進んでいるかしら？
>
> *Bienvenido, Gillian. ¿Qué tal? ¿Avanza la investigación?*

Lleva a:

- [Disco 2, escena 0206](#d2-0206): 車に乗る (subir al coche)
- [Disco 2, escena 14CE](#d2-14CE): メカニック室 (taller)
- [Disco 2, escena 1572](#d2-1572): デカ部屋 (sala de detectives)
- [Disco 2, escena 1596](#d2-1596): メカニック室 (taller)
- [Disco 2, escena 15EC](#d2-15EC): メカニック室 (taller)
- [Disco 2, escena 1716](#d2-1716): デカ部屋 (sala de detectives)
- [Disco 2, escena 190A](#d2-190A): 局長室 (despacho del jefe)
- [Disco 2, escena 1956](#d2-1956): 局長室 (despacho del jefe)
- [Disco 2, escena 19B0](#d2-19B0): 局長室 (despacho del jefe)
- [Disco 2, escena 1C7A](#d2-1C7A): コンピュ−タ室 (sala de ordenadores)
- [Disco 2, escena 1CAC](#d2-1CAC): コンピュ−タ室 (sala de ordenadores)
- [Disco 2, escena 20C6](#d2-20C6): 射撃室 (sala de tiro)

<h3 id="d2-09C0">Disco 2, escena 09C0</h3>

> **Metal Gear**: 果してこの病院がギブスンの言う、『スナッチャ－のメンテナンス病院』なのでしょうか？
>
> *¿Será este de verdad el hospital del que hablaba Gibson, &#x27;el hospital de mantenimiento de los Snatchers&#x27;?*

<h3 id="d2-0B10">Disco 2, escena 0B10</h3>

<img src="../imagenes/dibujos/d2_02D6.png" alt="Disco 2, escena 0B10" width="352" loading="lazy">

> **El jefe**: それでは、君の報告を復習してみようか・・
>
> *Bien, repasemos tu informe...*

Lleva a:

- [Disco 2, escena 08F8](#d2-08F8): フロント (recepción)
- [Disco 2, escena 0C78](#d2-0C78)
- [Disco 2, escena 0CC8](#d2-0CC8): フロント (recepción)
- [Disco 2, escena 14CE](#d2-14CE): メカニック室 (taller)
- [Disco 2, escena 1572](#d2-1572): デカ部屋 (sala de detectives)
- [Disco 2, escena 1596](#d2-1596): メカニック室 (taller)
- [Disco 2, escena 1716](#d2-1716): デカ部屋 (sala de detectives)
- [Disco 2, escena 1C7A](#d2-1C7A): コンピュ−タ室 (sala de ordenadores)
- [Disco 2, escena 1CAC](#d2-1CAC): コンピュ−タ室 (sala de ordenadores)
- [Disco 2, escena 20C6](#d2-20C6): 射撃室 (sala de tiro)

<h3 id="d2-0BB0">Disco 2, escena 0BB0</h3>

<img src="../imagenes/dibujos/d2_04D7.png" alt="Disco 2, escena 0BB0" width="352" loading="lazy">

> **El jefe**: 一方、ギブスンの調査内容を記録した『フロッピ－・ディスク』より、スナッチャ－の重大な弱点がわかった。ギブスンは、それを知った為に・・・・・逆にスナッチャ－に殺されたらしい
>
> *Mientras tanto, el &#x27;disquete&#x27; con la investigación de Gibson desveló un punto débil fundamental de los Snatchers. Parece que por saberlo... los Snatchers acabaron con Gibson*

Lleva a:

- [Disco 2, escena 08F8](#d2-08F8): フロント (recepción)
- [Disco 2, escena 0C78](#d2-0C78)
- [Disco 2, escena 0CC8](#d2-0CC8): フロント (recepción)
- [Disco 2, escena 14CE](#d2-14CE): メカニック室 (taller)
- [Disco 2, escena 1572](#d2-1572): デカ部屋 (sala de detectives)
- [Disco 2, escena 1596](#d2-1596): メカニック室 (taller)
- [Disco 2, escena 1716](#d2-1716): デカ部屋 (sala de detectives)
- [Disco 2, escena 1C7A](#d2-1C7A): コンピュ−タ室 (sala de ordenadores)
- [Disco 2, escena 1CAC](#d2-1CAC): コンピュ−タ室 (sala de ordenadores)
- [Disco 2, escena 20C6](#d2-20C6): 射撃室 (sala de tiro)

<h3 id="d2-0BDA">Disco 2, escena 0BDA</h3>

<img src="../imagenes/dibujos/d2_04D7.png" alt="Disco 2, escena 0BDA" width="352" loading="lazy">

> **Gillian**: 手がかりは、リトル・ジョンの『メモリ－』・・・？
>
> *¿La pista es la &#x27;memoria&#x27; de Little John...?*

Lleva a:

- [Disco 2, escena 08F8](#d2-08F8): フロント (recepción)
- [Disco 2, escena 0C78](#d2-0C78)
- [Disco 2, escena 0CC8](#d2-0CC8): フロント (recepción)
- [Disco 2, escena 14CE](#d2-14CE): メカニック室 (taller)
- [Disco 2, escena 1572](#d2-1572): デカ部屋 (sala de detectives)
- [Disco 2, escena 1596](#d2-1596): メカニック室 (taller)
- [Disco 2, escena 1716](#d2-1716): デカ部屋 (sala de detectives)
- [Disco 2, escena 1C7A](#d2-1C7A): コンピュ−タ室 (sala de ordenadores)
- [Disco 2, escena 1CAC](#d2-1CAC): コンピュ−タ室 (sala de ordenadores)
- [Disco 2, escena 20C6](#d2-20C6): 射撃室 (sala de tiro)

<h3 id="d2-0CA8">Disco 2, escena 0CA8</h3>

> **El jefe**: [ギリアン]！早く、おやじさんの所へ行け！
>
> *¡Gillian! ¡Rápido, ve con el viejo!*

Lleva a:

- [Disco 2, escena 08F8](#d2-08F8): フロント (recepción)
- [Disco 2, escena 0CC8](#d2-0CC8): フロント (recepción)
- [Disco 2, escena 14CE](#d2-14CE): メカニック室 (taller)
- [Disco 2, escena 1572](#d2-1572): デカ部屋 (sala de detectives)
- [Disco 2, escena 1596](#d2-1596): メカニック室 (taller)
- [Disco 2, escena 1716](#d2-1716): デカ部屋 (sala de detectives)
- [Disco 2, escena 1C7A](#d2-1C7A): コンピュ−タ室 (sala de ordenadores)
- [Disco 2, escena 1CAC](#d2-1CAC): コンピュ−タ室 (sala de ordenadores)
- [Disco 2, escena 20C6](#d2-20C6): 射撃室 (sala de tiro)

<h3 id="d2-0DEA">Disco 2, escena 0DEA</h3>

<img src="../imagenes/dibujos/d2_02AE.png" alt="Disco 2, escena 0DEA" width="352" loading="lazy">

> **Mika**: 御帰り、[ギリアン]。またあなたの無事な姿を見れて嬉しいわ
>
> *Bienvenido, Gillian. Me alegra verte sano y salvo otra vez*

Lleva a:

- [Disco 2, escena 0206](#d2-0206): 車に乗る (subir al coche)
- [Disco 2, escena 14CE](#d2-14CE): メカニック室 (taller)
- [Disco 2, escena 1572](#d2-1572): デカ部屋 (sala de detectives)
- [Disco 2, escena 1596](#d2-1596): メカニック室 (taller)
- [Disco 2, escena 15EC](#d2-15EC): メカニック室 (taller)
- [Disco 2, escena 1716](#d2-1716): デカ部屋 (sala de detectives)
- [Disco 2, escena 190A](#d2-190A): 局長室 (despacho del jefe)
- [Disco 2, escena 1956](#d2-1956): 局長室 (despacho del jefe)
- [Disco 2, escena 19B0](#d2-19B0): 局長室 (despacho del jefe)
- [Disco 2, escena 1C7A](#d2-1C7A): コンピュ−タ室 (sala de ordenadores)
- [Disco 2, escena 1CAC](#d2-1CAC): コンピュ−タ室 (sala de ordenadores)
- [Disco 2, escena 20C6](#d2-20C6): 射撃室 (sala de tiro)

<h3 id="d2-2E2A">Disco 2, escena 2E2A</h3>

<img src="../imagenes/dibujos/d2_0002.png" alt="Disco 2, escena 2E2A" width="352" loading="lazy">

> **Metal Gear**: 『トライサイクル』に乗りました。何処へ向いますか？
>
> *Estamos en el &#x27;Tricycle&#x27;. ¿Adónde vamos?*

Lleva a:

- [Disco 2, escena 00F8](#d2-00F8): クィ−ン病院 (hospital Queen)

<h3 id="d2-2E80">Disco 2, escena 2E80</h3>

<img src="../imagenes/dibujos/d2_0002.png" alt="Disco 2, escena 2E80" width="352" loading="lazy">

> **Metal Gear**: 工場跡につきました。どうしますか？
>
> *Hemos llegado a la fábrica abandonada. ¿Qué hacemos?*

Lleva a:

- [Disco 2, escena 0A8C](#d2-0A8C): 車を降りる (bajar del coche)

<h3 id="d2-00F8">Disco 2, escena 00F8</h3>

Lleva a:

- [Disco 2, escena 0118](#d2-0118)

<h3 id="d2-0A8C">Disco 2, escena 0A8C</h3>

<img src="../imagenes/dibujos/d2_03E6.png" alt="Disco 2, escena 0A8C" width="352" loading="lazy">

> **Metal Gear**: 工場跡に着きました
>
> *Hemos llegado a la fábrica abandonada*

Lleva a:

- [Disco 2, escena 25A8](#d2-25A8): 中に入る (entrar)

<h3 id="d2-0118">Disco 2, escena 0118</h3>

Lleva a:

- [Disco 2, escena 0A22](#d2-0A22)

<h3 id="d2-25A8">Disco 2, escena 25A8</h3>

<img src="../imagenes/dibujos/d2_03EA.png" alt="Disco 2, escena 25A8" width="352" loading="lazy">

> **Metal Gear**: 工場内に入りました
>
> *Estamos dentro de la fábrica*

Lleva a:

- [Disco 2, escena 25EE](#d2-25EE): 前進する (avanzar)
- [Disco 2, escena 290E](#d2-290E): 前進する (avanzar)
- [Disco 2, escena 2BA4](#d2-2BA4): 前進する (avanzar)
- [Disco 2, escena 2CA4](#d2-2CA4): 外に出る (salir)

<h3 id="d2-0A22">Disco 2, escena 0A22</h3>

<img src="../imagenes/dibujos/d2_0318.png" alt="Disco 2, escena 0A22" width="352" loading="lazy">

> **Metal Gear**: 局長室です
>
> *El despacho del jefe*

Lleva a:

- [Disco 2, escena 0802](#d2-0802): フロント (recepción)
- [Disco 2, escena 087C](#d2-087C): フロント (recepción)
- [Disco 2, escena 0A6E](#d2-0A6E)
- [Disco 2, escena 133A](#d2-133A): メカニック室 (taller)
- [Disco 2, escena 1378](#d2-1378): メカニック室 (taller)
- [Disco 2, escena 1464](#d2-1464): メカニック室 (taller)
- [Disco 2, escena 16D6](#d2-16D6): デカ部屋 (sala de detectives)
- [Disco 2, escena 1DD2](#d2-1DD2): 射撃室 (sala de tiro)
- [Disco 2, escena 1DF6](#d2-1DF6): コンピュ−タ室 (sala de ordenadores)

<h3 id="d2-25EE">Disco 2, escena 25EE</h3>

<img src="../imagenes/dibujos/d2_040E.png" alt="Disco 2, escena 25EE" width="352" loading="lazy">

> **Gillian**: ！
>
> *¡!*

Lleva a:

- [Disco 2, escena 25A8](#d2-25A8): 後退する (retroceder)
- [Disco 2, escena 2646](#d2-2646): 前進する (avanzar)
- [Disco 2, escena 2894](#d2-2894): 前進する (avanzar)
- [Disco 2, escena 29EA](#d2-29EA): 後退する (retroceder)

<h3 id="d2-290E">Disco 2, escena 290E</h3>

<img src="../imagenes/dibujos/d2_040E.png" alt="Disco 2, escena 290E" width="352" loading="lazy">

> **Metal Gear**: ・・・ほら、何か聴こえます
>
> *...escucha, se oye algo*

Lleva a:

- [Disco 2, escena 2894](#d2-2894): 前進する (avanzar)
- [Disco 2, escena 29EA](#d2-29EA): 後退する (retroceder)
- [Disco 2, escena 2A8C](#d2-2A8C): 前進する (avanzar)
- [Disco 2, escena 2BA4](#d2-2BA4)
- [Disco 2, escena 2C06](#d2-2C06): 後退する (retroceder)

<h3 id="d2-2BA4">Disco 2, escena 2BA4</h3>

<img src="../imagenes/dibujos/d2_0400.png" alt="Disco 2, escena 2BA4" width="352" loading="lazy">

> **Metal Gear**: 時間がありません。早くここからでましょう！
>
> *¡No hay tiempo! ¡Salgamos de aquí, rápido!*

Lleva a:

- [Disco 2, escena 2894](#d2-2894): 前進する (avanzar)
- [Disco 2, escena 29EA](#d2-29EA): 後退する (retroceder)
- [Disco 2, escena 2A8C](#d2-2A8C): 前進する (avanzar)
- [Disco 2, escena 2C06](#d2-2C06): 後退する (retroceder)

<h3 id="d2-2CA4">Disco 2, escena 2CA4</h3>

<img src="../imagenes/dibujos/d2_045D.png" alt="Disco 2, escena 2CA4" width="352" loading="lazy">

Lleva a:

- [Disco 2, escena 0A08](#d2-0A08)

<h3 id="d2-0A08">Disco 2, escena 0A08</h3>

<img src="../imagenes/dibujos/d2_02D6.png" alt="Disco 2, escena 0A08" width="352" loading="lazy">

> **Metal Gear**: 局長室です
>
> *El despacho del jefe*

Lleva a:

- [Disco 2, escena 0802](#d2-0802): フロント (recepción)
- [Disco 2, escena 087C](#d2-087C): フロント (recepción)
- [Disco 2, escena 0A6E](#d2-0A6E)
- [Disco 2, escena 133A](#d2-133A): メカニック室 (taller)
- [Disco 2, escena 1378](#d2-1378): メカニック室 (taller)
- [Disco 2, escena 1464](#d2-1464): メカニック室 (taller)
- [Disco 2, escena 16D6](#d2-16D6): デカ部屋 (sala de detectives)
- [Disco 2, escena 1DD2](#d2-1DD2): 射撃室 (sala de tiro)
- [Disco 2, escena 1DF6](#d2-1DF6): コンピュ−タ室 (sala de ordenadores)

<h3 id="d2-2646">Disco 2, escena 2646</h3>

<img src="../imagenes/dibujos/d2_041C.png" alt="Disco 2, escena 2646" width="352" loading="lazy">

Lleva a:

- [Disco 2, escena 25EE](#d2-25EE): 後退する (retroceder)
- [Disco 2, escena 266C](#d2-266C): 前進する (avanzar)
- [Disco 2, escena 2816](#d2-2816): 前進する (avanzar)
- [Disco 2, escena 290E](#d2-290E): 後退する (retroceder)
- [Disco 2, escena 2AEA](#d2-2AEA): 前進する (avanzar)
- [Disco 2, escena 2BA4](#d2-2BA4): 後退する (retroceder)

<h3 id="d2-2894">Disco 2, escena 2894</h3>

<img src="../imagenes/dibujos/d2_041C.png" alt="Disco 2, escena 2894" width="352" loading="lazy">

> **Metal Gear**: タイマ－音のようなものが聞こえます。ボリュ－ムを最大にしてください
>
> *Se oye algo como un temporizador. Sube el volumen al máximo*

Lleva a:

- [Disco 2, escena 25EE](#d2-25EE): 後退する (retroceder)
- [Disco 2, escena 266C](#d2-266C): 前進する (avanzar)
- [Disco 2, escena 2816](#d2-2816): 前進する (avanzar)
- [Disco 2, escena 290E](#d2-290E): 後退する (retroceder)
- [Disco 2, escena 2AEA](#d2-2AEA): 前進する (avanzar)
- [Disco 2, escena 2BA4](#d2-2BA4): 後退する (retroceder)

<h3 id="d2-29EA">Disco 2, escena 29EA</h3>

<img src="../imagenes/dibujos/d2_03EA.png" alt="Disco 2, escena 29EA" width="352" loading="lazy">

> **Metal Gear**: タイマ－音のようなものが聞こえます。ボリュ－ムを最大にしてください
>
> *Se oye algo como un temporizador. Sube el volumen al máximo*

Lleva a:

- [Disco 2, escena 25EE](#d2-25EE): 前進する (avanzar)
- [Disco 2, escena 290E](#d2-290E): 前進する (avanzar)
- [Disco 2, escena 2BA4](#d2-2BA4): 前進する (avanzar)
- [Disco 2, escena 2CA4](#d2-2CA4): 外に出る (salir)

<h3 id="d2-2A8C">Disco 2, escena 2A8C</h3>

<img src="../imagenes/dibujos/d2_041C.png" alt="Disco 2, escena 2A8C" width="352" loading="lazy">

> **Metal Gear**: 時間がありません。早くここからでましょう！
>
> *¡No hay tiempo! ¡Salgamos de aquí, rápido!*

Lleva a:

- [Disco 2, escena 25EE](#d2-25EE): 後退する (retroceder)
- [Disco 2, escena 266C](#d2-266C): 前進する (avanzar)
- [Disco 2, escena 2816](#d2-2816): 前進する (avanzar)
- [Disco 2, escena 290E](#d2-290E): 後退する (retroceder)
- [Disco 2, escena 2AEA](#d2-2AEA): 前進する (avanzar)
- [Disco 2, escena 2BA4](#d2-2BA4): 後退する (retroceder)

<h3 id="d2-2C06">Disco 2, escena 2C06</h3>

<img src="../imagenes/dibujos/d2_03EA.png" alt="Disco 2, escena 2C06" width="352" loading="lazy">

> **Metal Gear**: 時間がありません。早くここからでましょう！
>
> *¡No hay tiempo! ¡Salgamos de aquí, rápido!*

Lleva a:

- [Disco 2, escena 25EE](#d2-25EE): 前進する (avanzar)
- [Disco 2, escena 290E](#d2-290E): 前進する (avanzar)
- [Disco 2, escena 2BA4](#d2-2BA4): 前進する (avanzar)
- [Disco 2, escena 2CA4](#d2-2CA4): 外に出る (salir)
- [Disco 2, escena 2CD0](#d2-2CD0)

<h3 id="d2-266C">Disco 2, escena 266C</h3>

<img src="../imagenes/dibujos/d2_0420.png" alt="Disco 2, escena 266C" width="352" loading="lazy">

> **Metal Gear**: あっ！人が倒れています
>
> *¡Ah! Hay alguien tirado en el suelo*

Lleva a:

- [Disco 2, escena 2646](#d2-2646): 後退する (retroceder)
- [Disco 2, escena 274E](#d2-274E): 前進する (avanzar)
- [Disco 2, escena 2776](#d2-2776): 前進する (avanzar)
- [Disco 2, escena 2894](#d2-2894): 後退する (retroceder)
- [Disco 2, escena 2A8C](#d2-2A8C): 後退する (retroceder)
- [Disco 2, escena 2B4A](#d2-2B4A): 前進する (avanzar)

<h3 id="d2-2816">Disco 2, escena 2816</h3>

<img src="../imagenes/dibujos/d2_0420.png" alt="Disco 2, escena 2816" width="352" loading="lazy">

> **Metal Gear**: タイマ－音のようなものが聞こえます。ボリュ－ムを最大にしてください
>
> *Se oye algo como un temporizador. Sube el volumen al máximo*

Lleva a:

- [Disco 2, escena 2646](#d2-2646): 後退する (retroceder)
- [Disco 2, escena 274E](#d2-274E): 前進する (avanzar)
- [Disco 2, escena 2776](#d2-2776): 前進する (avanzar)
- [Disco 2, escena 2894](#d2-2894): 後退する (retroceder)
- [Disco 2, escena 2A8C](#d2-2A8C): 後退する (retroceder)
- [Disco 2, escena 2B4A](#d2-2B4A): 前進する (avanzar)

<h3 id="d2-2AEA">Disco 2, escena 2AEA</h3>

<img src="../imagenes/dibujos/d2_0420.png" alt="Disco 2, escena 2AEA" width="352" loading="lazy">

> **Metal Gear**: 時間がありません。早くここからでましょう！
>
> *¡No hay tiempo! ¡Salgamos de aquí, rápido!*

Lleva a:

- [Disco 2, escena 2646](#d2-2646): 後退する (retroceder)
- [Disco 2, escena 274E](#d2-274E): 前進する (avanzar)
- [Disco 2, escena 2776](#d2-2776): 前進する (avanzar)
- [Disco 2, escena 2894](#d2-2894): 後退する (retroceder)
- [Disco 2, escena 2A8C](#d2-2A8C): 後退する (retroceder)
- [Disco 2, escena 2B4A](#d2-2B4A): 前進する (avanzar)

<h3 id="d2-2CD0">Disco 2, escena 2CD0</h3>

> **Gillian**: うっ！
>
> *¡Uf!*

Lleva a:

- [Disco 2, escena 0480](#d2-0480)
- [Disco 2, escena 2C06](#d2-2C06)

<h3 id="d2-0480">Disco 2, escena 0480</h3>

<img src="../imagenes/dibujos/d2_01A7.png" alt="Disco 2, escena 0480" width="352" loading="lazy">

> **Metal Gear**: 報告します・・・。
>
> *Informo...*

<h3 id="d2-274E">Disco 2, escena 274E</h3>

<img src="../imagenes/dibujos/d2_0459.png" alt="Disco 2, escena 274E" width="352" loading="lazy">

> **Metal Gear**: 行き止まりです
>
> *Sin salida*

Lleva a:

- [Disco 2, escena 266C](#d2-266C): 後退する (retroceder)
- [Disco 2, escena 2816](#d2-2816): 後退する (retroceder)
- [Disco 2, escena 2AEA](#d2-2AEA): 後退する (retroceder)

<h3 id="d2-2776">Disco 2, escena 2776</h3>

<img src="../imagenes/dibujos/d2_0459.png" alt="Disco 2, escena 2776" width="352" loading="lazy">

> **Metal Gear**: 行き止まりです
>
> *Sin salida*

Lleva a:

- [Disco 2, escena 266C](#d2-266C): 後退する (retroceder)
- [Disco 2, escena 2816](#d2-2816): 後退する (retroceder)
- [Disco 2, escena 2AEA](#d2-2AEA): 後退する (retroceder)

<h3 id="d2-2B4A">Disco 2, escena 2B4A</h3>

<img src="../imagenes/dibujos/d2_0459.png" alt="Disco 2, escena 2B4A" width="352" loading="lazy">

> **Metal Gear**: 時間がありません。早くここからでましょう！
>
> *¡No hay tiempo! ¡Salgamos de aquí, rápido!*

Lleva a:

- [Disco 2, escena 266C](#d2-266C): 後退する (retroceder)
- [Disco 2, escena 2816](#d2-2816): 後退する (retroceder)
- [Disco 2, escena 2AEA](#d2-2AEA): 後退する (retroceder)

<h3 id="d2-1E38">Disco 2, escena 1E38</h3>

<img src="../imagenes/dibujos/d2_02CD.png" alt="Disco 2, escena 1E38" width="352" loading="lazy">

> [?]《ＪＵＮＫＥＲ射撃訓練システム、『ジャンカ－ズ・アイ』です》
>
> *《Sistema de tiro de JUNKER, «Junker&#x27;s Eye»》*

Lleva a:

- [Disco 2, escena 1E6C](#d2-1E6C): レベル１ (nivel 1) / レベル２ (nivel 2) / レベル３ (nivel 3) / レベル４ (nivel 4)

<h3 id="d2-1E6C">Disco 2, escena 1E6C</h3>

> **Metal Gear**: パ－フェクトです！次は中級レベルに挑戦して下さい。
>
> *¡Perfecto! Ahora prueba el nivel intermedio.*

Lleva a:

- [Disco 2, escena 0480](#d2-0480)
- [Disco 2, escena 200E](#d2-200E)

<h3 id="d2-200E">Disco 2, escena 200E</h3>

> [?]もっとも、ブラスタ－を撃つにはブラスタ－を構えなければなりません。撃つときには、ＳＨＩＦＴキ－でブラスタ－を構えてください。いいですね」
>
> *Eso sí, para disparar el bláster hay que empuñarlo antes. Para disparar, empuña el bláster con la tecla SHIFT. ¿De acuerdo?*

Lleva a:

- [Disco 2, escena 1E6C](#d2-1E6C): レベル１ (nivel 1) / レベル２ (nivel 2) / レベル３ (nivel 3) / レベル４ (nivel 4)

<h3 id="d2-1BB6">Disco 2, escena 1BB6</h3>

> [?]

Lleva a:

- [Disco 2, escena 1B6A](#d2-1B6A): ガウディ使わない (no usar la Gaudi)
- [Disco 2, escena 1BDE](#d2-1BDE)

<h3 id="d2-1BDE">Disco 2, escena 1BDE</h3>

> [?]

<h3 id="d2-0AFE">Disco 2, escena 0AFE</h3>

<img src="../imagenes/dibujos/d2_02D6.png" alt="Disco 2, escena 0AFE" width="352" loading="lazy">

> **El jefe**: それでは、君の報告を復習してみようか・・
>
> *Bien, repasemos tu informe...*

Lleva a:

- [Disco 2, escena 08F8](#d2-08F8): フロント (recepción)
- [Disco 2, escena 0C78](#d2-0C78)
- [Disco 2, escena 0CC8](#d2-0CC8): フロント (recepción)
- [Disco 2, escena 14CE](#d2-14CE): メカニック室 (taller)
- [Disco 2, escena 1572](#d2-1572): デカ部屋 (sala de detectives)
- [Disco 2, escena 1596](#d2-1596): メカニック室 (taller)
- [Disco 2, escena 1716](#d2-1716): デカ部屋 (sala de detectives)
- [Disco 2, escena 1C7A](#d2-1C7A): コンピュ−タ室 (sala de ordenadores)
- [Disco 2, escena 1CAC](#d2-1CAC): コンピュ−タ室 (sala de ordenadores)
- [Disco 2, escena 20C6](#d2-20C6): 射撃室 (sala de tiro)

<h3 id="d2-0D5A">Disco 2, escena 0D5A</h3>

<img src="../imagenes/dibujos/d2_02DD.png" alt="Disco 2, escena 0D5A" width="352" loading="lazy">

Lleva a:

- [Disco 2, escena 0E7E](#d2-0E7E)

<h3 id="d2-0E7E">Disco 2, escena 0E7E</h3>

<img src="../imagenes/dibujos/d2_059A.png" alt="Disco 2, escena 0E7E" width="352" loading="lazy">

Lleva a:

- [Disco 2, escena 0EC4](#d2-0EC4): ブ−ス &gt; ブ−ス &gt; シャッタ−開ける (cabina &gt; cabina &gt; abrir la persiana)

<h3 id="d2-0EC4">Disco 2, escena 0EC4</h3>

<img src="../imagenes/dibujos/d2_05A8.png" alt="Disco 2, escena 0EC4" width="352" loading="lazy">

> **Mika**: ・・・う、うん・・・
>
> *...uf, mm...*

Lleva a:

- [Disco 2, escena 21C8](#d2-21C8)

<h3 id="d2-21C8">Disco 2, escena 21C8</h3>

<img src="../imagenes/dibujos/d2_05B6.png" alt="Disco 2, escena 21C8" width="352" loading="lazy">

Lleva a:

- [Disco 2, escena 21F8](#d2-21F8): 窓 &gt; 近づく (ventana &gt; acercarse)

<h3 id="d2-21F8">Disco 2, escena 21F8</h3>

<img src="../imagenes/dibujos/d2_05BA.png" alt="Disco 2, escena 21F8" width="352" loading="lazy">

> **Harry**: おう、・・・[ギリアン]か。わしも歳をとってしまった・・・うっ！、このざまだ
>
> *Ah... eres tú, Gillian. Me he hecho viejo... ¡uf! Mírame cómo estoy*

Lleva a:

- [Disco 2, escena 1622](#d2-1622): メカニック室 (taller)
- [Disco 2, escena 174C](#d2-174C): デカ部屋 (sala de detectives)
- [Disco 2, escena 19F8](#d2-19F8): 局長室 (despacho del jefe)
- [Disco 2, escena 1CF4](#d2-1CF4): コンピュ−タ室 (sala de ordenadores)
- [Disco 2, escena 20EA](#d2-20EA): 射撃室 (sala de tiro)

<h3 id="d2-1622">Disco 2, escena 1622</h3>

<img src="../imagenes/dibujos/d2_0587.png" alt="Disco 2, escena 1622" width="352" loading="lazy">

> **Metal Gear**: メカニック・ル－ムです
>
> *El taller*

Lleva a:

- [Disco 2, escena 174C](#d2-174C): デカ部屋 (sala de detectives)
- [Disco 2, escena 19F8](#d2-19F8): 局長室 (despacho del jefe)
- [Disco 2, escena 1A2A](#d2-1A2A): 局長室 (despacho del jefe)
- [Disco 2, escena 1AFE](#d2-1AFE): 局長室 (despacho del jefe)
- [Disco 2, escena 1CF4](#d2-1CF4): コンピュ−タ室 (sala de ordenadores)
- [Disco 2, escena 20EA](#d2-20EA): 射撃室 (sala de tiro)
- [Disco 2, escena 238C](#d2-238C): 廊下 (pasillo)

<h3 id="d2-174C">Disco 2, escena 174C</h3>

<img src="../imagenes/dibujos/d2_0489.png" alt="Disco 2, escena 174C" width="352" loading="lazy">

> **Metal Gear**: デカ部屋です
>
> *La sala de detectives*

Lleva a:

- [Disco 2, escena 1622](#d2-1622): メカニック室 (taller)
- [Disco 2, escena 19F8](#d2-19F8): 局長室 (despacho del jefe)
- [Disco 2, escena 1A2A](#d2-1A2A): 局長室 (despacho del jefe)
- [Disco 2, escena 1AFE](#d2-1AFE): 局長室 (despacho del jefe)
- [Disco 2, escena 1CF4](#d2-1CF4): コンピュ−タ室 (sala de ordenadores)
- [Disco 2, escena 20EA](#d2-20EA): 射撃室 (sala de tiro)
- [Disco 2, escena 238C](#d2-238C): 廊下 (pasillo)

<h3 id="d2-19F8">Disco 2, escena 19F8</h3>

<img src="../imagenes/dibujos/d2_057E.png" alt="Disco 2, escena 19F8" width="352" loading="lazy">

> **Metal Gear**: 局長室です
>
> *El despacho del jefe*

Lleva a:

- [Disco 2, escena 1622](#d2-1622): メカニック室 (taller)
- [Disco 2, escena 174C](#d2-174C): デカ部屋 (sala de detectives)
- [Disco 2, escena 1CF4](#d2-1CF4): コンピュ−タ室 (sala de ordenadores)
- [Disco 2, escena 20EA](#d2-20EA): 射撃室 (sala de tiro)
- [Disco 2, escena 238C](#d2-238C): 廊下 (pasillo)

<h3 id="d2-1CF4">Disco 2, escena 1CF4</h3>

<img src="../imagenes/dibujos/d2_0492.png" alt="Disco 2, escena 1CF4" width="352" loading="lazy">

> **Metal Gear**: コンピュ－タ・ル－ムです
>
> *La sala de ordenadores*

Lleva a:

- [Disco 2, escena 1622](#d2-1622): メカニック室 (taller)
- [Disco 2, escena 174C](#d2-174C): デカ部屋 (sala de detectives)
- [Disco 2, escena 19F8](#d2-19F8): 局長室 (despacho del jefe)
- [Disco 2, escena 1A2A](#d2-1A2A): 局長室 (despacho del jefe)
- [Disco 2, escena 1AFE](#d2-1AFE): 局長室 (despacho del jefe)
- [Disco 2, escena 20EA](#d2-20EA): 射撃室 (sala de tiro)
- [Disco 2, escena 238C](#d2-238C): 廊下 (pasillo)

<h3 id="d2-20EA">Disco 2, escena 20EA</h3>

<img src="../imagenes/dibujos/d2_049B.png" alt="Disco 2, escena 20EA" width="352" loading="lazy">

> **Metal Gear**: 射撃ル－ムです
>
> *La sala de tiro*

Lleva a:

- [Disco 2, escena 1622](#d2-1622): メカニック室 (taller)
- [Disco 2, escena 174C](#d2-174C): デカ部屋 (sala de detectives)
- [Disco 2, escena 19F8](#d2-19F8): 局長室 (despacho del jefe)
- [Disco 2, escena 1A2A](#d2-1A2A): 局長室 (despacho del jefe)
- [Disco 2, escena 1AFE](#d2-1AFE): 局長室 (despacho del jefe)
- [Disco 2, escena 1CF4](#d2-1CF4): コンピュ−タ室 (sala de ordenadores)
- [Disco 2, escena 238C](#d2-238C): 廊下 (pasillo)

<h3 id="d2-1A2A">Disco 2, escena 1A2A</h3>

<img src="../imagenes/dibujos/d2_05CD.png" alt="Disco 2, escena 1A2A" width="352" loading="lazy">

> **Metal Gear**: 局長室です。・・・おやっ？机の上になにかついています
>
> *El despacho del jefe... ¿eh? Hay algo en la mesa*

Lleva a:

- [Disco 2, escena 1622](#d2-1622): メカニック室 (taller)
- [Disco 2, escena 174C](#d2-174C): デカ部屋 (sala de detectives)
- [Disco 2, escena 1CF4](#d2-1CF4): コンピュ−タ室 (sala de ordenadores)
- [Disco 2, escena 20EA](#d2-20EA): 射撃室 (sala de tiro)
- [Disco 2, escena 238C](#d2-238C): 廊下 (pasillo)
- [Disco 2, escena 23DA](#d2-23DA): 廊下 &gt; 机の上のシミ &gt; 机の上のシミ (pasillo &gt; la mancha de la mesa &gt; la mancha de la mesa)

<h3 id="d2-1AFE">Disco 2, escena 1AFE</h3>

<img src="../imagenes/dibujos/d2_05ED.png" alt="Disco 2, escena 1AFE" width="352" loading="lazy">

> **Metal Gear**: 局長室です
>
> *El despacho del jefe*

Lleva a:

- [Disco 2, escena 1622](#d2-1622): メカニック室 (taller)
- [Disco 2, escena 174C](#d2-174C): デカ部屋 (sala de detectives)
- [Disco 2, escena 1CF4](#d2-1CF4): コンピュ−タ室 (sala de ordenadores)
- [Disco 2, escena 20EA](#d2-20EA): 射撃室 (sala de tiro)
- [Disco 2, escena 238C](#d2-238C): 廊下 (pasillo)

<h3 id="d2-238C">Disco 2, escena 238C</h3>

<img src="../imagenes/dibujos/d2_05B6.png" alt="Disco 2, escena 238C" width="352" loading="lazy">

> **Metal Gear**: 本部の廊下です
>
> *El pasillo del cuartel*

Lleva a:

- [Disco 2, escena 0FA6](#d2-0FA6): フロント (recepción)
- [Disco 2, escena 1622](#d2-1622): メカニック室 (taller)
- [Disco 2, escena 174C](#d2-174C): デカ部屋 (sala de detectives)
- [Disco 2, escena 19F8](#d2-19F8): 局長室 (despacho del jefe)
- [Disco 2, escena 1A2A](#d2-1A2A): 局長室 (despacho del jefe)
- [Disco 2, escena 1AFE](#d2-1AFE): 局長室 (despacho del jefe)
- [Disco 2, escena 1CF4](#d2-1CF4): コンピュ−タ室 (sala de ordenadores)
- [Disco 2, escena 20EA](#d2-20EA): 射撃室 (sala de tiro)

<h3 id="d2-0FA6">Disco 2, escena 0FA6</h3>

<img src="../imagenes/dibujos/d2_05F7.png" alt="Disco 2, escena 0FA6" width="352" loading="lazy">

> **?**: 動くな！[ギリアン]・シ－ド
>
> *¡Quieto! Gillian Seed*

Lleva a:

- [Disco 2, escena 1136](#d2-1136)

<h3 id="d2-23DA">Disco 2, escena 23DA</h3>

> **Gillian**: うっ！
>
> *¡Uf!*

Lleva a:

- [Disco 2, escena 0480](#d2-0480)
- [Disco 2, escena 1A8A](#d2-1A8A)

<h3 id="d2-1136">Disco 2, escena 1136</h3>

> **Gillian**: うっ！
>
> *¡Uf!*

Lleva a:

- [Disco 2, escena 0480](#d2-0480)
- [Disco 2, escena 1074](#d2-1074)

<h3 id="d2-1A8A">Disco 2, escena 1A8A</h3>

<img src="../imagenes/dibujos/d2_05ED.png" alt="Disco 2, escena 1A8A" width="352" loading="lazy">

> **Metal Gear**: 動体反応、消えました・・・
>
> *La señal de movimiento ha desaparecido...*

Lleva a:

- [Disco 2, escena 1622](#d2-1622): メカニック室 (taller)
- [Disco 2, escena 174C](#d2-174C): デカ部屋 (sala de detectives)
- [Disco 2, escena 1CF4](#d2-1CF4): コンピュ−タ室 (sala de ordenadores)
- [Disco 2, escena 20EA](#d2-20EA): 射撃室 (sala de tiro)
- [Disco 2, escena 238C](#d2-238C): 廊下 (pasillo)

<h3 id="d2-1074">Disco 2, escena 1074</h3>

<img src="../imagenes/dibujos/d2_0617.png" alt="Disco 2, escena 1074" width="352" loading="lazy">

> **Gillian**: ミカ、大丈夫か？
>
> *Mika, ¿estás bien?*

Lleva a:

- [Disco 2, escena 2442](#d2-2442)

<h3 id="d2-2442">Disco 2, escena 2442</h3>

<img src="../imagenes/dibujos/d2_02D6.png" alt="Disco 2, escena 2442" width="352" loading="lazy">

Lleva a:

- [Disco 2, escena 2554](#d2-2554)

<h3 id="d2-2554">Disco 2, escena 2554</h3>

## Disco 3: 61 escenas

El tercero; su escena 1C18 vuelve a pedir el disco 1.

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 1342 790" style="width:100%;max-width:1342px;height:auto;background:#10141c;border-radius:6px" font-family="monospace" font-size="10"><defs><marker id="f3" markerWidth="6" markerHeight="6" refX="5" refY="3" orient="auto"><path d="M0,0 L6,3 L0,6 z" fill="#6c7a96"/></marker></defs><line x1="671" y1="40" x2="634" y2="76" stroke="#3d4a63" stroke-width="1" marker-end="url(#f3)"/><line x1="671" y1="40" x2="708" y2="76" stroke="#3d4a63" stroke-width="1" marker-end="url(#f3)"/><line x1="634" y1="98" x2="412" y2="134" stroke="#3d4a63" stroke-width="1" marker-end="url(#f3)"/><line x1="634" y1="98" x2="486" y2="134" stroke="#3d4a63" stroke-width="1" marker-end="url(#f3)"/><line x1="634" y1="98" x2="671" y2="18" stroke="#3d4a63" stroke-width="1" marker-end="url(#f3)"/><line x1="634" y1="98" x2="560" y2="134" stroke="#3d4a63" stroke-width="1" marker-end="url(#f3)"/><line x1="634" y1="98" x2="856" y2="134" stroke="#3d4a63" stroke-width="1" marker-end="url(#f3)"/><line x1="634" y1="98" x2="634" y2="134" stroke="#3d4a63" stroke-width="1" marker-end="url(#f3)"/><line x1="634" y1="98" x2="708" y2="134" stroke="#3d4a63" stroke-width="1" marker-end="url(#f3)"/><line x1="634" y1="98" x2="782" y2="134" stroke="#3d4a63" stroke-width="1" marker-end="url(#f3)"/><line x1="708" y1="98" x2="671" y2="18" stroke="#3d4a63" stroke-width="1" marker-end="url(#f3)"/><line x1="708" y1="98" x2="930" y2="134" stroke="#3d4a63" stroke-width="1" marker-end="url(#f3)"/><line x1="412" y1="156" x2="486" y2="134" stroke="#3d4a63" stroke-width="1" marker-end="url(#f3)"/><line x1="412" y1="156" x2="671" y2="18" stroke="#3d4a63" stroke-width="1" marker-end="url(#f3)"/><line x1="412" y1="156" x2="560" y2="134" stroke="#3d4a63" stroke-width="1" marker-end="url(#f3)"/><line x1="412" y1="156" x2="856" y2="134" stroke="#3d4a63" stroke-width="1" marker-end="url(#f3)"/><line x1="412" y1="156" x2="634" y2="134" stroke="#3d4a63" stroke-width="1" marker-end="url(#f3)"/><line x1="412" y1="156" x2="708" y2="134" stroke="#3d4a63" stroke-width="1" marker-end="url(#f3)"/><line x1="412" y1="156" x2="782" y2="134" stroke="#3d4a63" stroke-width="1" marker-end="url(#f3)"/><line x1="486" y1="156" x2="560" y2="192" stroke="#3d4a63" stroke-width="1" marker-end="url(#f3)"/><line x1="560" y1="156" x2="634" y2="76" stroke="#3d4a63" stroke-width="1" marker-end="url(#f3)"/><line x1="560" y1="156" x2="634" y2="192" stroke="#3d4a63" stroke-width="1" marker-end="url(#f3)"/><line x1="634" y1="156" x2="486" y2="192" stroke="#3d4a63" stroke-width="1" marker-end="url(#f3)"/><line x1="634" y1="156" x2="708" y2="192" stroke="#3d4a63" stroke-width="1" marker-end="url(#f3)"/><line x1="782" y1="156" x2="782" y2="192" stroke="#3d4a63" stroke-width="1" marker-end="url(#f3)"/><line x1="856" y1="156" x2="634" y2="76" stroke="#3d4a63" stroke-width="1" marker-end="url(#f3)"/><line x1="856" y1="156" x2="856" y2="192" stroke="#3d4a63" stroke-width="1" marker-end="url(#f3)"/><line x1="930" y1="156" x2="708" y2="76" stroke="#3d4a63" stroke-width="1" marker-end="url(#f3)"/><line x1="486" y1="214" x2="190" y2="250" stroke="#3d4a63" stroke-width="1" marker-end="url(#f3)"/><line x1="486" y1="214" x2="116" y2="250" stroke="#3d4a63" stroke-width="1" marker-end="url(#f3)"/><line x1="486" y1="214" x2="930" y2="250" stroke="#3d4a63" stroke-width="1" marker-end="url(#f3)"/><line x1="486" y1="214" x2="338" y2="250" stroke="#3d4a63" stroke-width="1" marker-end="url(#f3)"/><line x1="486" y1="214" x2="412" y2="250" stroke="#3d4a63" stroke-width="1" marker-end="url(#f3)"/><line x1="486" y1="214" x2="264" y2="250" stroke="#3d4a63" stroke-width="1" marker-end="url(#f3)"/><line x1="486" y1="214" x2="486" y2="134" stroke="#3d4a63" stroke-width="1" marker-end="url(#f3)"/><line x1="486" y1="214" x2="634" y2="250" stroke="#3d4a63" stroke-width="1" marker-end="url(#f3)"/><line x1="486" y1="214" x2="782" y2="250" stroke="#3d4a63" stroke-width="1" marker-end="url(#f3)"/><line x1="486" y1="214" x2="560" y2="250" stroke="#3d4a63" stroke-width="1" marker-end="url(#f3)"/><line x1="486" y1="214" x2="671" y2="18" stroke="#3d4a63" stroke-width="1" marker-end="url(#f3)"/><line x1="486" y1="214" x2="42" y2="250" stroke="#3d4a63" stroke-width="1" marker-end="url(#f3)"/><line x1="486" y1="214" x2="486" y2="250" stroke="#3d4a63" stroke-width="1" marker-end="url(#f3)"/><line x1="486" y1="214" x2="708" y2="250" stroke="#3d4a63" stroke-width="1" marker-end="url(#f3)"/><line x1="560" y1="214" x2="486" y2="134" stroke="#3d4a63" stroke-width="1" marker-end="url(#f3)"/><line x1="560" y1="214" x2="856" y2="250" stroke="#3d4a63" stroke-width="1" marker-end="url(#f3)"/><line x1="634" y1="214" x2="560" y2="134" stroke="#3d4a63" stroke-width="1" marker-end="url(#f3)"/><line x1="634" y1="214" x2="1004" y2="250" stroke="#3d4a63" stroke-width="1" marker-end="url(#f3)"/><line x1="708" y1="214" x2="1078" y2="250" stroke="#3d4a63" stroke-width="1" marker-end="url(#f3)"/><line x1="782" y1="214" x2="1152" y2="250" stroke="#3d4a63" stroke-width="1" marker-end="url(#f3)"/><line x1="856" y1="214" x2="1300" y2="250" stroke="#3d4a63" stroke-width="1" marker-end="url(#f3)"/><line x1="856" y1="214" x2="1226" y2="250" stroke="#3d4a63" stroke-width="1" marker-end="url(#f3)"/><line x1="42" y1="272" x2="227" y2="308" stroke="#3d4a63" stroke-width="1" marker-end="url(#f3)"/><line x1="116" y1="272" x2="930" y2="250" stroke="#3d4a63" stroke-width="1" marker-end="url(#f3)"/><line x1="116" y1="272" x2="338" y2="250" stroke="#3d4a63" stroke-width="1" marker-end="url(#f3)"/><line x1="116" y1="272" x2="412" y2="250" stroke="#3d4a63" stroke-width="1" marker-end="url(#f3)"/><line x1="116" y1="272" x2="264" y2="250" stroke="#3d4a63" stroke-width="1" marker-end="url(#f3)"/><line x1="116" y1="272" x2="486" y2="134" stroke="#3d4a63" stroke-width="1" marker-end="url(#f3)"/><line x1="116" y1="272" x2="634" y2="250" stroke="#3d4a63" stroke-width="1" marker-end="url(#f3)"/><line x1="116" y1="272" x2="782" y2="250" stroke="#3d4a63" stroke-width="1" marker-end="url(#f3)"/><line x1="116" y1="272" x2="560" y2="250" stroke="#3d4a63" stroke-width="1" marker-end="url(#f3)"/><line x1="116" y1="272" x2="671" y2="18" stroke="#3d4a63" stroke-width="1" marker-end="url(#f3)"/><line x1="116" y1="272" x2="42" y2="250" stroke="#3d4a63" stroke-width="1" marker-end="url(#f3)"/><line x1="116" y1="272" x2="486" y2="250" stroke="#3d4a63" stroke-width="1" marker-end="url(#f3)"/><line x1="116" y1="272" x2="708" y2="250" stroke="#3d4a63" stroke-width="1" marker-end="url(#f3)"/><line x1="190" y1="272" x2="42" y2="250" stroke="#3d4a63" stroke-width="1" marker-end="url(#f3)"/><line x1="264" y1="272" x2="486" y2="192" stroke="#3d4a63" stroke-width="1" marker-end="url(#f3)"/><line x1="264" y1="272" x2="671" y2="308" stroke="#3d4a63" stroke-width="1" marker-end="url(#f3)"/><line x1="338" y1="272" x2="486" y2="192" stroke="#3d4a63" stroke-width="1" marker-end="url(#f3)"/><line x1="338" y1="272" x2="671" y2="308" stroke="#3d4a63" stroke-width="1" marker-end="url(#f3)"/><line x1="412" y1="272" x2="486" y2="192" stroke="#3d4a63" stroke-width="1" marker-end="url(#f3)"/><line x1="412" y1="272" x2="708" y2="192" stroke="#3d4a63" stroke-width="1" marker-end="url(#f3)"/><line x1="486" y1="272" x2="486" y2="192" stroke="#3d4a63" stroke-width="1" marker-end="url(#f3)"/><line x1="486" y1="272" x2="819" y2="308" stroke="#3d4a63" stroke-width="1" marker-end="url(#f3)"/><line x1="708" y1="272" x2="1115" y2="308" stroke="#3d4a63" stroke-width="1" marker-end="url(#f3)"/><line x1="782" y1="272" x2="486" y2="134" stroke="#3d4a63" stroke-width="1" marker-end="url(#f3)"/><line x1="782" y1="272" x2="856" y2="250" stroke="#3d4a63" stroke-width="1" marker-end="url(#f3)"/><line x1="856" y1="272" x2="486" y2="192" stroke="#3d4a63" stroke-width="1" marker-end="url(#f3)"/><line x1="856" y1="272" x2="560" y2="192" stroke="#3d4a63" stroke-width="1" marker-end="url(#f3)"/><line x1="856" y1="272" x2="301" y2="308" stroke="#3d4a63" stroke-width="1" marker-end="url(#f3)"/><line x1="930" y1="272" x2="486" y2="192" stroke="#3d4a63" stroke-width="1" marker-end="url(#f3)"/><line x1="930" y1="272" x2="560" y2="192" stroke="#3d4a63" stroke-width="1" marker-end="url(#f3)"/><line x1="930" y1="272" x2="301" y2="308" stroke="#3d4a63" stroke-width="1" marker-end="url(#f3)"/><line x1="1004" y1="272" x2="375" y2="308" stroke="#3d4a63" stroke-width="1" marker-end="url(#f3)"/><line x1="1004" y1="272" x2="523" y2="308" stroke="#3d4a63" stroke-width="1" marker-end="url(#f3)"/><line x1="1004" y1="272" x2="634" y2="192" stroke="#3d4a63" stroke-width="1" marker-end="url(#f3)"/><line x1="1004" y1="272" x2="449" y2="308" stroke="#3d4a63" stroke-width="1" marker-end="url(#f3)"/><line x1="1004" y1="272" x2="597" y2="308" stroke="#3d4a63" stroke-width="1" marker-end="url(#f3)"/><line x1="1078" y1="272" x2="745" y2="308" stroke="#3d4a63" stroke-width="1" marker-end="url(#f3)"/><line x1="1152" y1="272" x2="893" y2="308" stroke="#3d4a63" stroke-width="1" marker-end="url(#f3)"/><line x1="1152" y1="272" x2="967" y2="308" stroke="#3d4a63" stroke-width="1" marker-end="url(#f3)"/><line x1="1152" y1="272" x2="1041" y2="308" stroke="#3d4a63" stroke-width="1" marker-end="url(#f3)"/><line x1="1226" y1="272" x2="634" y2="76" stroke="#3d4a63" stroke-width="1" marker-end="url(#f3)"/><line x1="1300" y1="272" x2="634" y2="76" stroke="#3d4a63" stroke-width="1" marker-end="url(#f3)"/><line x1="1300" y1="272" x2="856" y2="192" stroke="#3d4a63" stroke-width="1" marker-end="url(#f3)"/><line x1="227" y1="330" x2="449" y2="366" stroke="#3d4a63" stroke-width="1" marker-end="url(#f3)"/><line x1="301" y1="330" x2="856" y2="250" stroke="#3d4a63" stroke-width="1" marker-end="url(#f3)"/><line x1="375" y1="330" x2="523" y2="308" stroke="#3d4a63" stroke-width="1" marker-end="url(#f3)"/><line x1="449" y1="330" x2="1004" y2="250" stroke="#3d4a63" stroke-width="1" marker-end="url(#f3)"/><line x1="523" y1="330" x2="523" y2="366" stroke="#3d4a63" stroke-width="1" marker-end="url(#f3)"/><line x1="597" y1="330" x2="1004" y2="250" stroke="#3d4a63" stroke-width="1" marker-end="url(#f3)"/><line x1="671" y1="330" x2="264" y2="250" stroke="#3d4a63" stroke-width="1" marker-end="url(#f3)"/><line x1="671" y1="330" x2="597" y2="366" stroke="#3d4a63" stroke-width="1" marker-end="url(#f3)"/><line x1="745" y1="330" x2="486" y2="192" stroke="#3d4a63" stroke-width="1" marker-end="url(#f3)"/><line x1="819" y1="330" x2="486" y2="250" stroke="#3d4a63" stroke-width="1" marker-end="url(#f3)"/><line x1="819" y1="330" x2="671" y2="366" stroke="#3d4a63" stroke-width="1" marker-end="url(#f3)"/><line x1="819" y1="330" x2="745" y2="366" stroke="#3d4a63" stroke-width="1" marker-end="url(#f3)"/><line x1="819" y1="330" x2="819" y2="366" stroke="#3d4a63" stroke-width="1" marker-end="url(#f3)"/><line x1="893" y1="330" x2="1152" y2="250" stroke="#3d4a63" stroke-width="1" marker-end="url(#f3)"/><line x1="967" y1="330" x2="1152" y2="250" stroke="#3d4a63" stroke-width="1" marker-end="url(#f3)"/><line x1="1041" y1="330" x2="1152" y2="250" stroke="#3d4a63" stroke-width="1" marker-end="url(#f3)"/><line x1="1041" y1="330" x2="893" y2="366" stroke="#3d4a63" stroke-width="1" marker-end="url(#f3)"/><line x1="1115" y1="330" x2="486" y2="192" stroke="#3d4a63" stroke-width="1" marker-end="url(#f3)"/><line x1="449" y1="388" x2="486" y2="192" stroke="#3d4a63" stroke-width="1" marker-end="url(#f3)"/><line x1="449" y1="388" x2="819" y2="308" stroke="#3d4a63" stroke-width="1" marker-end="url(#f3)"/><line x1="523" y1="388" x2="634" y2="192" stroke="#3d4a63" stroke-width="1" marker-end="url(#f3)"/><line x1="523" y1="388" x2="449" y2="308" stroke="#3d4a63" stroke-width="1" marker-end="url(#f3)"/><line x1="523" y1="388" x2="523" y2="308" stroke="#3d4a63" stroke-width="1" marker-end="url(#f3)"/><line x1="523" y1="388" x2="597" y2="308" stroke="#3d4a63" stroke-width="1" marker-end="url(#f3)"/><line x1="597" y1="388" x2="671" y2="308" stroke="#3d4a63" stroke-width="1" marker-end="url(#f3)"/><line x1="671" y1="388" x2="819" y2="308" stroke="#3d4a63" stroke-width="1" marker-end="url(#f3)"/><line x1="745" y1="388" x2="819" y2="308" stroke="#3d4a63" stroke-width="1" marker-end="url(#f3)"/><line x1="819" y1="388" x2="819" y2="308" stroke="#3d4a63" stroke-width="1" marker-end="url(#f3)"/><line x1="671" y1="446" x2="671" y2="482" stroke="#3d4a63" stroke-width="1" marker-end="url(#f3)"/><line x1="671" y1="504" x2="671" y2="540" stroke="#3d4a63" stroke-width="1" marker-end="url(#f3)"/><line x1="671" y1="562" x2="671" y2="598" stroke="#3d4a63" stroke-width="1" marker-end="url(#f3)"/><line x1="671" y1="620" x2="671" y2="656" stroke="#3d4a63" stroke-width="1" marker-end="url(#f3)"/><line x1="671" y1="678" x2="782" y2="192" stroke="#3d4a63" stroke-width="1" marker-end="url(#f3)"/><line x1="671" y1="736" x2="782" y2="192" stroke="#3d4a63" stroke-width="1" marker-end="url(#f3)"/><a href="#d3-096A"><rect x="639" y="18" width="64" height="22" rx="3" fill="#b7791f"/><text x="671" y="33" fill="#fff" text-anchor="middle">096A</text></a><a href="#d3-01E6"><rect x="602" y="76" width="64" height="22" rx="3" fill="#2b6cb0"/><text x="634" y="91" fill="#fff" text-anchor="middle">01E6</text></a><a href="#d3-1368"><rect x="676" y="76" width="64" height="22" rx="3" fill="#2b6cb0"/><text x="708" y="91" fill="#fff" text-anchor="middle">1368</text></a><a href="#d3-039A"><rect x="380" y="134" width="64" height="22" rx="3" fill="#4a5568"/><text x="412" y="149" fill="#fff" text-anchor="middle">039A</text></a><a href="#d3-0802"><rect x="454" y="134" width="64" height="22" rx="3" fill="#b7791f"/><text x="486" y="149" fill="#fff" text-anchor="middle">0802</text></a><a href="#d3-0856"><rect x="528" y="134" width="64" height="22" rx="3" fill="#b7791f"/><text x="560" y="149" fill="#fff" text-anchor="middle">0856</text></a><a href="#d3-0916"><rect x="602" y="134" width="64" height="22" rx="3" fill="#2b6cb0"/><text x="634" y="149" fill="#fff" text-anchor="middle">0916</text></a><a href="#d3-09BC"><rect x="676" y="134" width="64" height="22" rx="3" fill="#4a5568"/><text x="708" y="149" fill="#fff" text-anchor="middle">09BC</text></a><a href="#d3-0A48"><rect x="750" y="134" width="64" height="22" rx="3" fill="#2b6cb0"/><text x="782" y="149" fill="#fff" text-anchor="middle">0A48</text></a><a href="#d3-0B16"><rect x="824" y="134" width="64" height="22" rx="3" fill="#b7791f"/><text x="856" y="149" fill="#fff" text-anchor="middle">0B16</text></a><a href="#d3-1402"><rect x="898" y="134" width="64" height="22" rx="3" fill="#2b6cb0"/><text x="930" y="149" fill="#fff" text-anchor="middle">1402</text></a><a href="#d3-0206"><rect x="454" y="192" width="64" height="22" rx="3" fill="#2b6cb0"/><text x="486" y="207" fill="#fff" text-anchor="middle">0206</text></a><a href="#d3-0C56"><rect x="528" y="192" width="64" height="22" rx="3" fill="#2b6cb0"/><text x="560" y="207" fill="#fff" text-anchor="middle">0C56</text></a><a href="#d3-0DE6"><rect x="602" y="192" width="64" height="22" rx="3" fill="#2b6cb0"/><text x="634" y="207" fill="#fff" text-anchor="middle">0DE6</text></a><a href="#d3-127A"><rect x="676" y="192" width="64" height="22" rx="3" fill="#4a5568"/><text x="708" y="207" fill="#fff" text-anchor="middle">127A</text></a><a href="#d3-153A"><rect x="750" y="192" width="64" height="22" rx="3" fill="#b7791f"/><text x="782" y="207" fill="#fff" text-anchor="middle">153A</text></a><a href="#d3-1F86"><rect x="824" y="192" width="64" height="22" rx="3" fill="#2b6cb0"/><text x="856" y="207" fill="#fff" text-anchor="middle">1F86</text></a><a href="#d3-0000"><rect x="10" y="250" width="64" height="22" rx="3" fill="#4a5568"/><text x="42" y="265" fill="#fff" text-anchor="middle">0000</text></a><a href="#d3-02B4"><rect x="84" y="250" width="64" height="22" rx="3" fill="#4a5568"/><text x="116" y="265" fill="#fff" text-anchor="middle">02B4</text></a><a href="#d3-06EA"><rect x="158" y="250" width="64" height="22" rx="3" fill="#2b6cb0"/><text x="190" y="265" fill="#fff" text-anchor="middle">06EA</text></a><a href="#d3-08B6"><rect x="232" y="250" width="64" height="22" rx="3" fill="#b7791f"/><text x="264" y="265" fill="#fff" text-anchor="middle">08B6</text></a><a href="#d3-08F8"><rect x="306" y="250" width="64" height="22" rx="3" fill="#4a5568"/><text x="338" y="265" fill="#fff" text-anchor="middle">08F8</text></a><a href="#d3-0910"><rect x="380" y="250" width="64" height="22" rx="3" fill="#2b6cb0"/><text x="412" y="265" fill="#fff" text-anchor="middle">0910</text></a><a href="#d3-09C0"><rect x="454" y="250" width="64" height="22" rx="3" fill="#b7791f"/><text x="486" y="265" fill="#fff" text-anchor="middle">09C0</text></a><a href="#d3-0B10"><rect x="528" y="250" width="64" height="22" rx="3" fill="#4a5568"/><text x="560" y="265" fill="#fff" text-anchor="middle">0B10</text></a><a href="#d3-0BB0"><rect x="602" y="250" width="64" height="22" rx="3" fill="#4a5568"/><text x="634" y="265" fill="#fff" text-anchor="middle">0BB0</text></a><a href="#d3-0BDA"><rect x="676" y="250" width="64" height="22" rx="3" fill="#b7791f"/><text x="708" y="265" fill="#fff" text-anchor="middle">0BDA</text></a><a href="#d3-0CA8"><rect x="750" y="250" width="64" height="22" rx="3" fill="#4a5568"/><text x="782" y="265" fill="#fff" text-anchor="middle">0CA8</text></a><a href="#d3-0CB0"><rect x="824" y="250" width="64" height="22" rx="3" fill="#2b6cb0"/><text x="856" y="265" fill="#fff" text-anchor="middle">0CB0</text></a><a href="#d3-0CC8"><rect x="898" y="250" width="64" height="22" rx="3" fill="#2b6cb0"/><text x="930" y="265" fill="#fff" text-anchor="middle">0CC8</text></a><a href="#d3-0EEC"><rect x="972" y="250" width="64" height="22" rx="3" fill="#2b6cb0"/><text x="1004" y="265" fill="#fff" text-anchor="middle">0EEC</text></a><a href="#d3-12EA"><rect x="1046" y="250" width="64" height="22" rx="3" fill="#2b6cb0"/><text x="1078" y="265" fill="#fff" text-anchor="middle">12EA</text></a><a href="#d3-1590"><rect x="1120" y="250" width="64" height="22" rx="3" fill="#2b6cb0"/><text x="1152" y="265" fill="#fff" text-anchor="middle">1590</text></a><a href="#d3-2008"><rect x="1194" y="250" width="64" height="22" rx="3" fill="#2b6cb0"/><text x="1226" y="265" fill="#fff" text-anchor="middle">2008</text></a><a href="#d3-2064"><rect x="1268" y="250" width="64" height="22" rx="3" fill="#2b6cb0"/><text x="1300" y="265" fill="#fff" text-anchor="middle">2064</text></a><a href="#d3-0038"><rect x="195" y="308" width="64" height="22" rx="3" fill="#4a5568"/><text x="227" y="323" fill="#fff" text-anchor="middle">0038</text></a><a href="#d3-0D9E"><rect x="269" y="308" width="64" height="22" rx="3" fill="#2b6cb0"/><text x="301" y="323" fill="#fff" text-anchor="middle">0D9E</text></a><a href="#d3-0F86"><rect x="343" y="308" width="64" height="22" rx="3" fill="#4a5568"/><text x="375" y="323" fill="#fff" text-anchor="middle">0F86</text></a><a href="#d3-0FE4"><rect x="417" y="308" width="64" height="22" rx="3" fill="#2b6cb0"/><text x="449" y="323" fill="#fff" text-anchor="middle">0FE4</text></a><a href="#d3-101C"><rect x="491" y="308" width="64" height="22" rx="3" fill="#2b6cb0"/><text x="523" y="323" fill="#fff" text-anchor="middle">101C</text></a><a href="#d3-1168"><rect x="565" y="308" width="64" height="22" rx="3" fill="#2b6cb0"/><text x="597" y="323" fill="#fff" text-anchor="middle">1168</text></a><a href="#d3-11B8"><rect x="639" y="308" width="64" height="22" rx="3" fill="#2b6cb0"/><text x="671" y="323" fill="#fff" text-anchor="middle">11B8</text></a><a href="#d3-1300"><rect x="713" y="308" width="64" height="22" rx="3" fill="#2b6cb0"/><text x="745" y="323" fill="#fff" text-anchor="middle">1300</text></a><a href="#d3-142C"><rect x="787" y="308" width="64" height="22" rx="3" fill="#2b6cb0"/><text x="819" y="323" fill="#fff" text-anchor="middle">142C</text></a><a href="#d3-1626"><rect x="861" y="308" width="64" height="22" rx="3" fill="#2b6cb0"/><text x="893" y="323" fill="#fff" text-anchor="middle">1626</text></a><a href="#d3-164C"><rect x="935" y="308" width="64" height="22" rx="3" fill="#2b6cb0"/><text x="967" y="323" fill="#fff" text-anchor="middle">164C</text></a><a href="#d3-1676"><rect x="1009" y="308" width="64" height="22" rx="3" fill="#2b6cb0"/><text x="1041" y="323" fill="#fff" text-anchor="middle">1676</text></a><a href="#d3-20CC"><rect x="1083" y="308" width="64" height="22" rx="3" fill="#2b6cb0"/><text x="1115" y="323" fill="#fff" text-anchor="middle">20CC</text></a><a href="#d3-0A08"><rect x="417" y="366" width="64" height="22" rx="3" fill="#4a5568"/><text x="449" y="381" fill="#fff" text-anchor="middle">0A08</text></a><a href="#d3-108E"><rect x="491" y="366" width="64" height="22" rx="3" fill="#2b6cb0"/><text x="523" y="381" fill="#fff" text-anchor="middle">108E</text></a><a href="#d3-1254"><rect x="565" y="366" width="64" height="22" rx="3" fill="#2b6cb0"/><text x="597" y="381" fill="#fff" text-anchor="middle">1254</text></a><a href="#d3-14B2"><rect x="639" y="366" width="64" height="22" rx="3" fill="#2b6cb0"/><text x="671" y="381" fill="#fff" text-anchor="middle">14B2</text></a><a href="#d3-14D8"><rect x="713" y="366" width="64" height="22" rx="3" fill="#2b6cb0"/><text x="745" y="381" fill="#fff" text-anchor="middle">14D8</text></a><a href="#d3-14FE"><rect x="787" y="366" width="64" height="22" rx="3" fill="#2b6cb0"/><text x="819" y="381" fill="#fff" text-anchor="middle">14FE</text></a><a href="#d3-16C4"><rect x="861" y="366" width="64" height="22" rx="3" fill="#b7791f"/><text x="893" y="381" fill="#fff" text-anchor="middle">16C4</text></a><a href="#d3-1AB0"><rect x="639" y="424" width="64" height="22" rx="3" fill="#b7791f"/><text x="671" y="439" fill="#fff" text-anchor="middle">1AB0</text></a><a href="#d3-1C18"><rect x="639" y="482" width="64" height="22" rx="3" fill="#2b6cb0"/><text x="671" y="497" fill="#fff" text-anchor="middle">1C18</text></a><a href="#d3-0070"><rect x="639" y="540" width="64" height="22" rx="3" fill="#4a5568"/><text x="671" y="555" fill="#fff" text-anchor="middle">0070</text></a><a href="#d3-0090"><rect x="639" y="598" width="64" height="22" rx="3" fill="#4a5568"/><text x="671" y="613" fill="#fff" text-anchor="middle">0090</text></a><a href="#d3-0A98"><rect x="639" y="656" width="64" height="22" rx="3" fill="#2b6cb0"/><text x="671" y="671" fill="#fff" text-anchor="middle">0A98</text></a><a href="#d3-0A22"><rect x="639" y="714" width="64" height="22" rx="3" fill="#b7791f"/><text x="671" y="729" fill="#fff" text-anchor="middle">0A22</text></a></svg>

<h3 id="d3-096A">Disco 3, escena 096A</h3>

<img src="../imagenes/dibujos/d3_033D.png" alt="Disco 3, escena 096A" width="352" loading="lazy">

> **Metal Gear**: [ギリアン]、あなたのマンション前です
>
> *Gillian, estamos delante de tu piso*

Lleva a:

- [Disco 3, escena 01E6](#d3-01E6): 車に乗る (subir al coche)
- [Disco 3, escena 1368](#d3-1368): 中に入る (entrar)

<h3 id="d3-01E6">Disco 3, escena 01E6</h3>

<img src="../imagenes/dibujos/d3_0002.png" alt="Disco 3, escena 01E6" width="352" loading="lazy">

> **Metal Gear**: 『トライサイクル』に乗りました。何処へ向いますか？
>
> *Estamos en el &#x27;Tricycle&#x27;. ¿Adónde vamos?*

Lleva a:

- [Disco 3, escena 039A](#d3-039A): アウタ−・ヘブン (Outer Heaven) / アルタミラ前 (delante del Altamira) / イワンの家 (casa de Iván) / ギブスン家 (casa de Gibson) / ギリアンの家 (casa de Gillian) / フレディの家 (casa de Freddy) / ＪＵＮＫＥＲ本部 (cuartel de JUNKER) / Ｊ＿ディビジョン (J_Division)
- [Disco 3, escena 0802](#d3-0802): 車を降りる (bajar del coche)
- [Disco 3, escena 0856](#d3-0856): 車を降りる (bajar del coche)
- [Disco 3, escena 0916](#d3-0916): 車を降りる (bajar del coche)
- [Disco 3, escena 096A](#d3-096A): 車を降りる (bajar del coche)
- [Disco 3, escena 09BC](#d3-09BC): 車を降りる (bajar del coche)
- [Disco 3, escena 0A48](#d3-0A48): 車を降りる (bajar del coche)
- [Disco 3, escena 0B16](#d3-0B16): 車を降りる (bajar del coche)

<h3 id="d3-1368">Disco 3, escena 1368</h3>

<img src="../imagenes/dibujos/d3_0356.png" alt="Disco 3, escena 1368" width="352" loading="lazy">

> **Metal Gear**: [ギリアン]の居間です
>
> *Es el salón de Gillian*

Lleva a:

- [Disco 3, escena 096A](#d3-096A): 外に出る (salir)
- [Disco 3, escena 1402](#d3-1402): 浴室に入る (entrar en el baño)

<h3 id="d3-039A">Disco 3, escena 039A</h3>

> **Metal Gear**: ＪＵＮＫＥＲ本部に着きました。どうします？
>
> *Hemos llegado al cuartel de JUNKER. ¿Qué hacemos?*

Lleva a:

- [Disco 3, escena 0802](#d3-0802): 車を降りる (bajar del coche)
- [Disco 3, escena 0856](#d3-0856): 車を降りる (bajar del coche)
- [Disco 3, escena 0916](#d3-0916): 車を降りる (bajar del coche)
- [Disco 3, escena 096A](#d3-096A): 車を降りる (bajar del coche)
- [Disco 3, escena 09BC](#d3-09BC): 車を降りる (bajar del coche)
- [Disco 3, escena 0A48](#d3-0A48): 車を降りる (bajar del coche)
- [Disco 3, escena 0B16](#d3-0B16): 車を降りる (bajar del coche)

<h3 id="d3-0802">Disco 3, escena 0802</h3>

<img src="../imagenes/dibujos/d3_0281.png" alt="Disco 3, escena 0802" width="352" loading="lazy">

> **Metal Gear**: ジャン・ジャック・ギブスンの家に着きました。どうします？
>
> *Hemos llegado a la casa de Jean-Jack Gibson. ¿Qué hacemos?*

Lleva a:

- [Disco 3, escena 0C56](#d3-0C56)

<h3 id="d3-0856">Disco 3, escena 0856</h3>

<img src="../imagenes/dibujos/d3_0267.png" alt="Disco 3, escena 0856" width="352" loading="lazy">

> **Metal Gear**: ギブスン家前です
>
> *Delante de la casa de Gibson*

Lleva a:

- [Disco 3, escena 01E6](#d3-01E6): 車に乗る (subir al coche)
- [Disco 3, escena 0DE6](#d3-0DE6): あたり (alrededor)

<h3 id="d3-0916">Disco 3, escena 0916</h3>

<img src="../imagenes/dibujos/d3_0378.png" alt="Disco 3, escena 0916" width="352" loading="lazy">

> **Metal Gear**: [ギリアン]、あなたのマンション前です
>
> *Gillian, estamos delante de tu piso*

Lleva a:

- [Disco 3, escena 0206](#d3-0206): 車に乗る (subir al coche)
- [Disco 3, escena 127A](#d3-127A)

<h3 id="d3-09BC">Disco 3, escena 09BC</h3>

<h3 id="d3-0A48">Disco 3, escena 0A48</h3>

<img src="../imagenes/dibujos/d3_04FD.png" alt="Disco 3, escena 0A48" width="352" loading="lazy">

> **Metal Gear**: おかしいです！！トライサイクルが暴走しています！！
>
> *¡¡Algo va mal!! ¡¡El Tricycle se ha desbocado!!*

Lleva a:

- [Disco 3, escena 153A](#d3-153A)

<h3 id="d3-0B16">Disco 3, escena 0B16</h3>

<img src="../imagenes/dibujos/d3_02F9.png" alt="Disco 3, escena 0B16" width="352" loading="lazy">

> **Metal Gear**: 『アウタ－・ヘブン』前です
>
> *Delante del &#x27;Outer Heaven&#x27;*

Lleva a:

- [Disco 3, escena 01E6](#d3-01E6): 車に乗る (subir al coche)
- [Disco 3, escena 1F86](#d3-1F86): 中に入る (entrar)

<h3 id="d3-1402">Disco 3, escena 1402</h3>

<img src="../imagenes/dibujos/d3_036F.png" alt="Disco 3, escena 1402" width="352" loading="lazy">

> **Metal Gear**: [ギリアン]の浴室です
>
> *Es el baño de Gillian*

Lleva a:

- [Disco 3, escena 1368](#d3-1368): 外に出る (salir)

<h3 id="d3-0206">Disco 3, escena 0206</h3>

<img src="../imagenes/dibujos/d3_0002.png" alt="Disco 3, escena 0206" width="352" loading="lazy">

> **Metal Gear**: 『トライサイクル』に乗りました。何処へ向いますか？
>
> *Estamos en el &#x27;Tricycle&#x27;. ¿Adónde vamos?*

Lleva a:

- [Disco 3, escena 0000](#d3-0000): 車を降りる (bajar del coche)
- [Disco 3, escena 02B4](#d3-02B4): アウタ−・ヘブン (Outer Heaven) / アルタミラ前 (delante del Altamira) / オウリン病院 (hospital Ourin) / ギブスン家 (casa de Gibson) / ギリアンの家 (casa de Gillian) / クィ−ン病院 (hospital Queen) / ＪＵＮＫＥＲ本部 (cuartel de JUNKER)
- [Disco 3, escena 06EA](#d3-06EA)
- [Disco 3, escena 0802](#d3-0802): 車を降りる (bajar del coche)
- [Disco 3, escena 08B6](#d3-08B6): 車を降りる (bajar del coche)
- [Disco 3, escena 08F8](#d3-08F8): 車を降りる (bajar del coche)
- [Disco 3, escena 0910](#d3-0910): 車を降りる (bajar del coche)
- [Disco 3, escena 096A](#d3-096A): 車を降りる (bajar del coche)
- [Disco 3, escena 09C0](#d3-09C0): 車を降りる (bajar del coche)
- [Disco 3, escena 0B10](#d3-0B10): 車を降りる (bajar del coche)
- [Disco 3, escena 0BB0](#d3-0BB0): 車を降りる (bajar del coche)
- [Disco 3, escena 0BDA](#d3-0BDA): 車を降りる (bajar del coche)
- [Disco 3, escena 0CA8](#d3-0CA8): 車を降りる (bajar del coche)
- [Disco 3, escena 0CC8](#d3-0CC8): 車を降りる (bajar del coche)

<h3 id="d3-0C56">Disco 3, escena 0C56</h3>

<img src="../imagenes/dibujos/d3_0421.png" alt="Disco 3, escena 0C56" width="352" loading="lazy">

> **Metal Gear**: ギブスンの居間です
>
> *El salón de Gibson*

Lleva a:

- [Disco 3, escena 0802](#d3-0802): 外に出る (salir)
- [Disco 3, escena 0CB0](#d3-0CB0): 書斎へ行く (ir al estudio)

<h3 id="d3-0DE6">Disco 3, escena 0DE6</h3>

<img src="../imagenes/dibujos/d3_0295.png" alt="Disco 3, escena 0DE6" width="352" loading="lazy">

> **Katrina**: ・・・失礼しました。私・・・ギブスンの娘のカトリ－ヌです・・・
>
> *...Disculpe. Soy... Katrina, la hija de Gibson...*

Lleva a:

- [Disco 3, escena 0856](#d3-0856): 外に出る (salir)
- [Disco 3, escena 0EEC](#d3-0EEC): 書斎へ行く (ir al estudio)

<h3 id="d3-127A">Disco 3, escena 127A</h3>

> **Metal Gear**: [ギリアン]の居間です
>
> *Es el salón de Gillian*

Lleva a:

- [Disco 3, escena 12EA](#d3-12EA): 浴室へ行く (ir al baño)

<h3 id="d3-153A">Disco 3, escena 153A</h3>

<img src="../imagenes/dibujos/d3_046A.png" alt="Disco 3, escena 153A" width="352" loading="lazy">

> **Metal Gear**: 『ＱＵＥＥＮ』病院に着きました
>
> *Hemos llegado al hospital &#x27;QUEEN&#x27;*

Lleva a:

- [Disco 3, escena 1590](#d3-1590)

<h3 id="d3-1F86">Disco 3, escena 1F86</h3>

<img src="../imagenes/dibujos/d3_02FD.png" alt="Disco 3, escena 1F86" width="352" loading="lazy">

> **Metal Gear**: 『アウタ－・ヘブン』の店内です
>
> *Dentro del &#x27;Outer Heaven&#x27;*

Lleva a:

- [Disco 3, escena 2008](#d3-2008): お面ライダ－ (Omen Rider) / お面ライダ－ &gt; おかねさん &gt; 酒 &gt; お面ライダ－ (Omen Rider &gt; Okane-san &gt; licor &gt; Omen Rider)
- [Disco 3, escena 2064](#d3-2064): 外に出る (salir)

<h3 id="d3-0000">Disco 3, escena 0000</h3>

Lleva a:

- [Disco 3, escena 0038](#d3-0038)

<h3 id="d3-02B4">Disco 3, escena 02B4</h3>

> **Metal Gear**: ＪＵＮＫＥＲ本部に着きました。どうします？
>
> *Hemos llegado al cuartel de JUNKER. ¿Qué hacemos?*

Lleva a:

- [Disco 3, escena 0000](#d3-0000): 車を降りる (bajar del coche)
- [Disco 3, escena 0802](#d3-0802): 車を降りる (bajar del coche)
- [Disco 3, escena 08B6](#d3-08B6): 車を降りる (bajar del coche)
- [Disco 3, escena 08F8](#d3-08F8): 車を降りる (bajar del coche)
- [Disco 3, escena 0910](#d3-0910): 車を降りる (bajar del coche)
- [Disco 3, escena 096A](#d3-096A): 車を降りる (bajar del coche)
- [Disco 3, escena 09C0](#d3-09C0): 車を降りる (bajar del coche)
- [Disco 3, escena 0B10](#d3-0B10): 車を降りる (bajar del coche)
- [Disco 3, escena 0BB0](#d3-0BB0): 車を降りる (bajar del coche)
- [Disco 3, escena 0BDA](#d3-0BDA): 車を降りる (bajar del coche)
- [Disco 3, escena 0CA8](#d3-0CA8): 車を降りる (bajar del coche)
- [Disco 3, escena 0CC8](#d3-0CC8): 車を降りる (bajar del coche)

<h3 id="d3-06EA">Disco 3, escena 06EA</h3>

<img src="../imagenes/dibujos/d3_0169.png" alt="Disco 3, escena 06EA" width="352" loading="lazy">

Lleva a:

- [Disco 3, escena 0000](#d3-0000)

<h3 id="d3-08B6">Disco 3, escena 08B6</h3>

<img src="../imagenes/dibujos/d3_033D.png" alt="Disco 3, escena 08B6" width="352" loading="lazy">

> **Metal Gear**: [ギリアン]、あなたのマンション前です
>
> *Gillian, estamos delante de tu piso*

Lleva a:

- [Disco 3, escena 0206](#d3-0206): 車に乗る (subir al coche)
- [Disco 3, escena 11B8](#d3-11B8): 中に入る (entrar)

<h3 id="d3-08F8">Disco 3, escena 08F8</h3>

> **Gillian**: おぉぉ！俺にも帰る家があったのか？
>
> *¡Ohhh! ¿Así que yo también tenía una casa a la que volver?*

Lleva a:

- [Disco 3, escena 0206](#d3-0206): 車に乗る (subir al coche)
- [Disco 3, escena 11B8](#d3-11B8): 中に入る (entrar)

<h3 id="d3-0910">Disco 3, escena 0910</h3>

<img src="../imagenes/dibujos/d3_0378.png" alt="Disco 3, escena 0910" width="352" loading="lazy">

> **Metal Gear**: [ギリアン]、あなたのマンション前です
>
> *Gillian, estamos delante de tu piso*

Lleva a:

- [Disco 3, escena 0206](#d3-0206): 車に乗る (subir al coche)
- [Disco 3, escena 127A](#d3-127A)

<h3 id="d3-09C0">Disco 3, escena 09C0</h3>

<img src="../imagenes/dibujos/d3_046A.png" alt="Disco 3, escena 09C0" width="352" loading="lazy">

> **Metal Gear**: 『ＱＵＥＥＮ』病院です
>
> *Hospital &#x27;QUEEN&#x27;, dígame.*

Lleva a:

- [Disco 3, escena 0206](#d3-0206): 車に乗る (subir al coche)
- [Disco 3, escena 142C](#d3-142C)

<h3 id="d3-0B10">Disco 3, escena 0B10</h3>

<h3 id="d3-0BB0">Disco 3, escena 0BB0</h3>

> **El que capta clientes**: ハ、ハ、・・・ハックション！・・・・失礼
>
> *Ah, ah... ¡aaachís! ... Perdón*

<h3 id="d3-0BDA">Disco 3, escena 0BDA</h3>

<img src="../imagenes/dibujos/d3_02F9.png" alt="Disco 3, escena 0BDA" width="352" loading="lazy">

> **Metal Gear**: 『アウタ－・ヘブン』前です
>
> *Delante del &#x27;Outer Heaven&#x27;*

Lleva a:

- [Disco 3, escena 20CC](#d3-20CC): クシャミ (estornudar)

<h3 id="d3-0CA8">Disco 3, escena 0CA8</h3>

Lleva a:

- [Disco 3, escena 0802](#d3-0802): 外に出る (salir)
- [Disco 3, escena 0CB0](#d3-0CB0): 書斎へ行く (ir al estudio)

<h3 id="d3-0CB0">Disco 3, escena 0CB0</h3>

<img src="../imagenes/dibujos/d3_042B.png" alt="Disco 3, escena 0CB0" width="352" loading="lazy">

> **Gillian**: あっ！これは・・・
>
> *¡Ah! Esto es...*

Lleva a:

- [Disco 3, escena 0206](#d3-0206)
- [Disco 3, escena 0C56](#d3-0C56): 居間に戻る (volver al salón)
- [Disco 3, escena 0D9E](#d3-0D9E): 裏庭へ行く (ir al patio de atrás)

<h3 id="d3-0CC8">Disco 3, escena 0CC8</h3>

<img src="../imagenes/dibujos/d3_0448.png" alt="Disco 3, escena 0CC8" width="352" loading="lazy">

> **Gillian**: あっ！これは・・・
>
> *¡Ah! Esto es...*

Lleva a:

- [Disco 3, escena 0206](#d3-0206)
- [Disco 3, escena 0C56](#d3-0C56): 居間に戻る (volver al salón)
- [Disco 3, escena 0D9E](#d3-0D9E): 裏庭へ行く (ir al patio de atrás)

<h3 id="d3-0EEC">Disco 3, escena 0EEC</h3>

<img src="../imagenes/dibujos/d3_02C8.png" alt="Disco 3, escena 0EEC" width="352" loading="lazy">

> **Katrina**: 父の書斎です。昨日からなにも触れていません。父がなくなる前の状態です
>
> *El estudio de mi padre. No se ha tocado nada desde ayer. Está como antes de que muriera*

Lleva a:

- [Disco 3, escena 0DE6](#d3-0DE6): 居間に戻る (volver al salón)
- [Disco 3, escena 0F86](#d3-0F86)
- [Disco 3, escena 0FE4](#d3-0FE4): 裏庭へ行く (ir al patio de atrás)
- [Disco 3, escena 101C](#d3-101C): 裏庭へ行く (ir al patio de atrás)
- [Disco 3, escena 1168](#d3-1168): チェス盤 &gt; シ−ル &gt;  &gt; パソコン壊す (tablero de ajedrez &gt; pegatina &gt;  &gt; romper el ordenador)

<h3 id="d3-12EA">Disco 3, escena 12EA</h3>

<img src="../imagenes/dibujos/d3_039A.png" alt="Disco 3, escena 12EA" width="352" loading="lazy">

> **Metal Gear**: [ギリアン]の浴室です
>
> *Es el baño de Gillian*

Lleva a:

- [Disco 3, escena 1300](#d3-1300): シャワ−・ブ−ス &gt; 下着 &gt;  &gt; 下着 (ducha &gt; ropa interior &gt;  &gt; ropa interior)

<h3 id="d3-1590">Disco 3, escena 1590</h3>

<img src="../imagenes/dibujos/d3_048C.png" alt="Disco 3, escena 1590" width="352" loading="lazy">

> **Metal Gear**: 病院の廊下にでました
>
> *Hemos salido al pasillo del hospital*

Lleva a:

- [Disco 3, escena 1626](#d3-1626): 『扉 １』 (&#x27;Puerta 1&#x27;)
- [Disco 3, escena 164C](#d3-164C): 『扉 ２』 (&#x27;Puerta 2&#x27;)
- [Disco 3, escena 1676](#d3-1676): 『扉 ３』 (&#x27;Puerta 3&#x27;)

<h3 id="d3-2008">Disco 3, escena 2008</h3>

<img src="../imagenes/dibujos/d3_02F9.png" alt="Disco 3, escena 2008" width="352" loading="lazy">

> **Metal Gear**: 追い出されてしまいました・・・
>
> *Nos han echado...*

Lleva a:

- [Disco 3, escena 01E6](#d3-01E6): 車に乗る (subir al coche)

<h3 id="d3-2064">Disco 3, escena 2064</h3>

<img src="../imagenes/dibujos/d3_02F9.png" alt="Disco 3, escena 2064" width="352" loading="lazy">

> **Metal Gear**: 『アウタ－・ヘブン』前です
>
> *Delante del &#x27;Outer Heaven&#x27;*

Lleva a:

- [Disco 3, escena 01E6](#d3-01E6): 車に乗る (subir al coche)
- [Disco 3, escena 1F86](#d3-1F86): 中に入る (entrar)

<h3 id="d3-0038">Disco 3, escena 0038</h3>

Lleva a:

- [Disco 3, escena 0A08](#d3-0A08)

<h3 id="d3-0D9E">Disco 3, escena 0D9E</h3>

<img src="../imagenes/dibujos/d3_043F.png" alt="Disco 3, escena 0D9E" width="352" loading="lazy">

> **Metal Gear**: 裏庭です
>
> *El patio de atrás*

Lleva a:

- [Disco 3, escena 0CB0](#d3-0CB0): 書斎に戻る (volver al estudio)

<h3 id="d3-0F86">Disco 3, escena 0F86</h3>

Lleva a:

- [Disco 3, escena 101C](#d3-101C)

<h3 id="d3-0FE4">Disco 3, escena 0FE4</h3>

<img src="../imagenes/dibujos/d3_02EB.png" alt="Disco 3, escena 0FE4" width="352" loading="lazy">

> **Metal Gear**: 裏庭です
>
> *El patio de atrás*

Lleva a:

- [Disco 3, escena 0EEC](#d3-0EEC): 書斎へ戻る (volver al estudio)

<h3 id="d3-101C">Disco 3, escena 101C</h3>

<img src="../imagenes/dibujos/d3_02EB.png" alt="Disco 3, escena 101C" width="352" loading="lazy">

> **Metal Gear**: 裏庭です
>
> *El patio de atrás*

Lleva a:

- [Disco 3, escena 108E](#d3-108E): 書斎へ戻る (volver al estudio)

<h3 id="d3-1168">Disco 3, escena 1168</h3>

<img src="../imagenes/dibujos/d3_01A7.png" alt="Disco 3, escena 1168" width="352" loading="lazy">

> あなたはパソコンを破壊しました。従って、捜査はこの時点で終りました・・・
>
> *Has destruido el ordenador. Así que la investigación termina aquí...*

Lleva a:

- [Disco 3, escena 0EEC](#d3-0EEC)

<h3 id="d3-11B8">Disco 3, escena 11B8</h3>

<img src="../imagenes/dibujos/d3_0356.png" alt="Disco 3, escena 11B8" width="352" loading="lazy">

> **Metal Gear**: [ギリアン]の居間です
>
> *Es el salón de Gillian*

Lleva a:

- [Disco 3, escena 08B6](#d3-08B6): 外に出る (salir)
- [Disco 3, escena 1254](#d3-1254): 浴室に入る (entrar en el baño)

<h3 id="d3-1300">Disco 3, escena 1300</h3>

<img src="../imagenes/dibujos/d3_03D0.png" alt="Disco 3, escena 1300" width="352" loading="lazy">

> **Metal Gear**: ・・・・追い出されてしまいましたね
>
> *...nos han echado*

Lleva a:

- [Disco 3, escena 0206](#d3-0206): うなじ &gt; 室内 (la nuca &gt; la habitación)

<h3 id="d3-142C">Disco 3, escena 142C</h3>

<img src="../imagenes/dibujos/d3_048C.png" alt="Disco 3, escena 142C" width="352" loading="lazy">

> **Metal Gear**: 病院の廊下にでました
>
> *Hemos salido al pasillo del hospital*

Lleva a:

- [Disco 3, escena 09C0](#d3-09C0): 外に出る (salir)
- [Disco 3, escena 14B2](#d3-14B2): 『扉 １』 (&#x27;Puerta 1&#x27;)
- [Disco 3, escena 14D8](#d3-14D8): 『扉 ２』 (&#x27;Puerta 2&#x27;)
- [Disco 3, escena 14FE](#d3-14FE): 『扉 ３』 (&#x27;Puerta 3&#x27;)

<h3 id="d3-1626">Disco 3, escena 1626</h3>

<img src="../imagenes/dibujos/d3_04AA.png" alt="Disco 3, escena 1626" width="352" loading="lazy">

> **Metal Gear**: １号室に入りました
>
> *Hemos entrado en la habitación 1*

Lleva a:

- [Disco 3, escena 1590](#d3-1590): 外に出る (salir)

<h3 id="d3-164C">Disco 3, escena 164C</h3>

<img src="../imagenes/dibujos/d3_04C0.png" alt="Disco 3, escena 164C" width="352" loading="lazy">

> **Metal Gear**: ２号室に入りました
>
> *Hemos entrado en la habitación 2*

Lleva a:

- [Disco 3, escena 1590](#d3-1590): 外に出る (salir)

<h3 id="d3-1676">Disco 3, escena 1676</h3>

<img src="../imagenes/dibujos/d3_04CD.png" alt="Disco 3, escena 1676" width="352" loading="lazy">

> **Gillian**: ん？暗くて何も見えん
>
> *¿Eh? Está tan oscuro que no se ve nada*

Lleva a:

- [Disco 3, escena 1590](#d3-1590): 外に出る (salir)
- [Disco 3, escena 16C4](#d3-16C4)

<h3 id="d3-20CC">Disco 3, escena 20CC</h3>

<img src="../imagenes/dibujos/d3_04E0.png" alt="Disco 3, escena 20CC" width="352" loading="lazy">

> **Napoleón**: まあ座れよ、[ギリアン]。人混みの中の方が安全だ
>
> *Siéntate, Gillian. Entre la gente se está más seguro*

Lleva a:

- [Disco 3, escena 0206](#d3-0206): テ−ブル &gt; テ−ブル &gt; テ−ブル (mesa &gt; mesa &gt; mesa)

<h3 id="d3-0A08">Disco 3, escena 0A08</h3>

> **Metal Gear**: 『ＱＵＥＥＮ』病院です
>
> *Hospital &#x27;QUEEN&#x27;, dígame.*

Lleva a:

- [Disco 3, escena 0206](#d3-0206): 車に乗る (subir al coche)
- [Disco 3, escena 142C](#d3-142C)

<h3 id="d3-108E">Disco 3, escena 108E</h3>

<img src="../imagenes/dibujos/d3_02C8.png" alt="Disco 3, escena 108E" width="352" loading="lazy">

> **Metal Gear**: ギブスンの書斎です
>
> *El estudio de Gibson*

Lleva a:

- [Disco 3, escena 0DE6](#d3-0DE6): 居間に戻る (volver al salón)
- [Disco 3, escena 0FE4](#d3-0FE4): 裏庭へ行く (ir al patio de atrás)
- [Disco 3, escena 101C](#d3-101C): 裏庭へ行く (ir al patio de atrás)
- [Disco 3, escena 1168](#d3-1168): チェス盤 &gt; シ−ル &gt;  &gt; パソコン壊す (tablero de ajedrez &gt; pegatina &gt;  &gt; romper el ordenador)

<h3 id="d3-1254">Disco 3, escena 1254</h3>

<img src="../imagenes/dibujos/d3_036F.png" alt="Disco 3, escena 1254" width="352" loading="lazy">

> **Metal Gear**: [ギリアン]の浴室です
>
> *Es el baño de Gillian*

Lleva a:

- [Disco 3, escena 11B8](#d3-11B8): 外に出る (salir)

<h3 id="d3-14B2">Disco 3, escena 14B2</h3>

<img src="../imagenes/dibujos/d3_04AA.png" alt="Disco 3, escena 14B2" width="352" loading="lazy">

> **Metal Gear**: １号室に入りました
>
> *Hemos entrado en la habitación 1*

Lleva a:

- [Disco 3, escena 142C](#d3-142C): 外に出る (salir)

<h3 id="d3-14D8">Disco 3, escena 14D8</h3>

<img src="../imagenes/dibujos/d3_04C0.png" alt="Disco 3, escena 14D8" width="352" loading="lazy">

> **Metal Gear**: ２号室に入りました
>
> *Hemos entrado en la habitación 2*

Lleva a:

- [Disco 3, escena 142C](#d3-142C): 外に出る (salir)

<h3 id="d3-14FE">Disco 3, escena 14FE</h3>

<img src="../imagenes/dibujos/d3_04CD.png" alt="Disco 3, escena 14FE" width="352" loading="lazy">

> **Gillian**: ん？暗くて何も見えん
>
> *¿Eh? Está tan oscuro que no se ve nada*

Lleva a:

- [Disco 3, escena 142C](#d3-142C): 外に出る (salir)

<h3 id="d3-16C4">Disco 3, escena 16C4</h3>

<img src="../imagenes/dibujos/d3_0521.png" alt="Disco 3, escena 16C4" width="352" loading="lazy">

> **Metal Gear**: 地下へつながっているようです
>
> *Parece que baja al subsuelo*

<h3 id="d3-1AB0">Disco 3, escena 1AB0</h3>

<img src="../imagenes/dibujos/d3_05B8.png" alt="Disco 3, escena 1AB0" width="352" loading="lazy">

Lleva a:

- [Disco 3, escena 1C18](#d3-1C18)

<h3 id="d3-1C18">Disco 3, escena 1C18</h3>

<img src="../imagenes/dibujos/d3_0690.png" alt="Disco 3, escena 1C18" width="352" loading="lazy">

Pide el disco: 1.

Lleva a:

- [Disco 3, escena 0070](#d3-0070)

<h3 id="d3-0070">Disco 3, escena 0070</h3>

Lleva a:

- [Disco 3, escena 0090](#d3-0090)

<h3 id="d3-0090">Disco 3, escena 0090</h3>

Lleva a:

- [Disco 3, escena 0A98](#d3-0A98)

<h3 id="d3-0A98">Disco 3, escena 0A98</h3>

<img src="../imagenes/dibujos/d3_04FD.png" alt="Disco 3, escena 0A98" width="352" loading="lazy">

> **Metal Gear**: もうダメです！終りです！
>
> *¡No hay nada que hacer! ¡Se acabó!*

Lleva a:

- [Disco 3, escena 153A](#d3-153A)

<h3 id="d3-0A22">Disco 3, escena 0A22</h3>

<img src="../imagenes/dibujos/d3_04FD.png" alt="Disco 3, escena 0A22" width="352" loading="lazy">

> **Metal Gear**: おかしいです！！トライサイクルが暴走しています！！
>
> *¡¡Algo va mal!! ¡¡El Tricycle se ha desbocado!!*

Lleva a:

- [Disco 3, escena 153A](#d3-153A)

