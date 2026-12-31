
/home/james/working/zf_new/libCLIO.so:     file format elf32-i386


Disassembly of section .init:

00001dd4 <_init>:
    1dd4:	push   %ebp
    1dd5:	mov    %esp,%ebp
    1dd7:	sub    $0x8,%esp
    1dda:	call   262c <call_gmon_start>
    1ddf:	call   26ac <frame_dummy>
    1de4:	call   9e34 <__do_global_ctors_aux>
    1de9:	leave
    1dea:	ret

Disassembly of section .plt:

00001dec <.plt>:
    1dec:	push   0x4(%ebx)
    1df2:	jmp    *0x8(%ebx)
    1df8:	add    %al,(%eax)
	...

00001dfc <clIsEnabled@plt>:
    1dfc:	jmp    *0xc(%ebx)
    1e02:	push   $0x0
    1e07:	jmp    1dec <.plt>

00001e0c <clio_get_8_bits_big_endian@plt>:
    1e0c:	jmp    *0x10(%ebx)
    1e12:	push   $0x8
    1e17:	jmp    1dec <.plt>

00001e1c <clio_print_mesh@plt>:
    1e1c:	jmp    *0x14(%ebx)
    1e22:	push   $0x10
    1e27:	jmp    1dec <.plt>

00001e2c <clio_fgets@plt>:
    1e2c:	jmp    *0x18(%ebx)
    1e32:	push   $0x18
    1e37:	jmp    1dec <.plt>

00001e3c <fgetc@plt>:
    1e3c:	jmp    *0x1c(%ebx)
    1e42:	push   $0x20
    1e47:	jmp    1dec <.plt>

00001e4c <clCopyColour@plt>:
    1e4c:	jmp    *0x20(%ebx)
    1e52:	push   $0x28
    1e57:	jmp    1dec <.plt>

00001e5c <__strtod_internal@plt>:
    1e5c:	jmp    *0x24(%ebx)
    1e62:	push   $0x30
    1e67:	jmp    1dec <.plt>

00001e6c <clNewPrimitiveSet@plt>:
    1e6c:	jmp    *0x28(%ebx)
    1e72:	push   $0x38
    1e77:	jmp    1dec <.plt>

00001e7c <strchr@plt>:
    1e7c:	jmp    *0x2c(%ebx)
    1e82:	push   $0x40
    1e87:	jmp    1dec <.plt>

00001e8c <jpeg_read_scanlines@plt>:
    1e8c:	jmp    *0x30(%ebx)
    1e92:	push   $0x48
    1e97:	jmp    1dec <.plt>

00001e9c <feof@plt>:
    1e9c:	jmp    *0x34(%ebx)
    1ea2:	push   $0x50
    1ea7:	jmp    1dec <.plt>

00001eac <png_get_rowbytes@plt>:
    1eac:	jmp    *0x38(%ebx)
    1eb2:	push   $0x58
    1eb7:	jmp    1dec <.plt>

00001ebc <decode_raw_packet@plt>:
    1ebc:	jmp    *0x3c(%ebx)
    1ec2:	push   $0x60
    1ec7:	jmp    1dec <.plt>

00001ecc <clContextAddMaterial@plt>:
    1ecc:	jmp    *0x40(%ebx)
    1ed2:	push   $0x68
    1ed7:	jmp    1dec <.plt>

00001edc <clio_new_mesh@plt>:
    1edc:	jmp    *0x44(%ebx)
    1ee2:	push   $0x70
    1ee7:	jmp    1dec <.plt>

00001eec <clioIsEnabled@plt>:
    1eec:	jmp    *0x48(%ebx)
    1ef2:	push   $0x78
    1ef7:	jmp    1dec <.plt>

00001efc <cluSetTextureImage@plt>:
    1efc:	jmp    *0x4c(%ebx)
    1f02:	push   $0x80
    1f07:	jmp    1dec <.plt>

00001f0c <decode_rle_packet@plt>:
    1f0c:	jmp    *0x50(%ebx)
    1f12:	push   $0x88
    1f17:	jmp    1dec <.plt>

00001f1c <cluSetTexCoord@plt>:
    1f1c:	jmp    *0x54(%ebx)
    1f22:	push   $0x90
    1f27:	jmp    1dec <.plt>

00001f2c <png_sig_cmp@plt>:
    1f2c:	jmp    *0x58(%ebx)
    1f32:	push   $0x98
    1f37:	jmp    1dec <.plt>

00001f3c <strcmp@plt>:
    1f3c:	jmp    *0x5c(%ebx)
    1f42:	push   $0xa0
    1f47:	jmp    1dec <.plt>

00001f4c <png_create_read_struct@plt>:
    1f4c:	jmp    *0x60(%ebx)
    1f52:	push   $0xa8
    1f57:	jmp    1dec <.plt>

00001f5c <clDefaultImage@plt>:
    1f5c:	jmp    *0x64(%ebx)
    1f62:	push   $0xb0
    1f67:	jmp    1dec <.plt>

00001f6c <png_set_sig_bytes@plt>:
    1f6c:	jmp    *0x68(%ebx)
    1f72:	push   $0xb8
    1f77:	jmp    1dec <.plt>

00001f7c <read_packet@plt>:
    1f7c:	jmp    *0x6c(%ebx)
    1f82:	push   $0xc0
    1f87:	jmp    1dec <.plt>

00001f8c <clDefaultTexture@plt>:
    1f8c:	jmp    *0x70(%ebx)
    1f92:	push   $0xc8
    1f97:	jmp    1dec <.plt>

00001f9c <clPrintImage@plt>:
    1f9c:	jmp    *0x74(%ebx)
    1fa2:	push   $0xd0
    1fa7:	jmp    1dec <.plt>

00001fac <clDefaultPrimitiveSet@plt>:
    1fac:	jmp    *0x78(%ebx)
    1fb2:	push   $0xd8
    1fb7:	jmp    1dec <.plt>

00001fbc <clNewMaterial@plt>:
    1fbc:	jmp    *0x7c(%ebx)
    1fc2:	push   $0xe0
    1fc7:	jmp    1dec <.plt>

00001fcc <clClearImage@plt>:
    1fcc:	jmp    *0x80(%ebx)
    1fd2:	push   $0xe8
    1fd7:	jmp    1dec <.plt>

00001fdc <clDeletePrimitiveSet@plt>:
    1fdc:	jmp    *0x84(%ebx)
    1fe2:	push   $0xf0
    1fe7:	jmp    1dec <.plt>

00001fec <clio_delete_model@plt>:
    1fec:	jmp    *0x88(%ebx)
    1ff2:	push   $0xf8
    1ff7:	jmp    1dec <.plt>

00001ffc <cluSetVertex@plt>:
    1ffc:	jmp    *0x8c(%ebx)
    2002:	push   $0x100
    2007:	jmp    1dec <.plt>

0000200c <clImageElementSize@plt>:
    200c:	jmp    *0x90(%ebx)
    2012:	push   $0x108
    2017:	jmp    1dec <.plt>

0000201c <cliomodel_add_cliomesh@plt>:
    201c:	jmp    *0x94(%ebx)
    2022:	push   $0x110
    2027:	jmp    1dec <.plt>

0000202c <putchar@plt>:
    202c:	jmp    *0x98(%ebx)
    2032:	push   $0x118
    2037:	jmp    1dec <.plt>

0000203c <clCopyMaterial@plt>:
    203c:	jmp    *0x9c(%ebx)
    2042:	push   $0x120
    2047:	jmp    1dec <.plt>

0000204c <rewind@plt>:
    204c:	jmp    *0xa0(%ebx)
    2052:	push   $0x128
    2057:	jmp    1dec <.plt>

0000205c <jpeg_start_decompress@plt>:
    205c:	jmp    *0xa4(%ebx)
    2062:	push   $0x130
    2067:	jmp    1dec <.plt>

0000206c <clPrintColour@plt>:
    206c:	jmp    *0xa8(%ebx)
    2072:	push   $0x138
    2077:	jmp    1dec <.plt>

0000207c <ftell@plt>:
    207c:	jmp    *0xac(%ebx)
    2082:	push   $0x140
    2087:	jmp    1dec <.plt>

0000208c <clDefaultMesh@plt>:
    208c:	jmp    *0xb0(%ebx)
    2092:	push   $0x148
    2097:	jmp    1dec <.plt>

0000209c <clNewMesh@plt>:
    209c:	jmp    *0xb4(%ebx)
    20a2:	push   $0x150
    20a7:	jmp    1dec <.plt>

000020ac <puts@plt>:
    20ac:	jmp    *0xb8(%ebx)
    20b2:	push   $0x158
    20b7:	jmp    1dec <.plt>

000020bc <clio_print_byte@plt>:
    20bc:	jmp    *0xbc(%ebx)
    20c2:	push   $0x160
    20c7:	jmp    1dec <.plt>

000020cc <malloc@plt>:
    20cc:	jmp    *0xc0(%ebx)
    20d2:	push   $0x168
    20d7:	jmp    1dec <.plt>

000020dc <png_read_png@plt>:
    20dc:	jmp    *0xc4(%ebx)
    20e2:	push   $0x170
    20e7:	jmp    1dec <.plt>

000020ec <clio_build_heightmap@plt>:
    20ec:	jmp    *0xc8(%ebx)
    20f2:	push   $0x178
    20f7:	jmp    1dec <.plt>

000020fc <cliomodel_add_material@plt>:
    20fc:	jmp    *0xcc(%ebx)
    2102:	push   $0x180
    2107:	jmp    1dec <.plt>

0000210c <fread@plt>:
    210c:	jmp    *0xd0(%ebx)
    2112:	push   $0x188
    2117:	jmp    1dec <.plt>

0000211c <clio_translate_model@plt>:
    211c:	jmp    *0xd4(%ebx)
    2122:	push   $0x190
    2127:	jmp    1dec <.plt>

0000212c <clio_load_PNG@plt>:
    212c:	jmp    *0xd8(%ebx)
    2132:	push   $0x198
    2137:	jmp    1dec <.plt>

0000213c <clioLoadImage@plt>:
    213c:	jmp    *0xdc(%ebx)
    2142:	push   $0x1a0
    2147:	jmp    1dec <.plt>

0000214c <clPrintPrimitiveSet@plt>:
    214c:	jmp    *0xe0(%ebx)
    2152:	push   $0x1a8
    2157:	jmp    1dec <.plt>

0000215c <clio_default_model@plt>:
    215c:	jmp    *0xe4(%ebx)
    2162:	push   $0x1b0
    2167:	jmp    1dec <.plt>

0000216c <jpeg_destroy_decompress@plt>:
    216c:	jmp    *0xe8(%ebx)
    2172:	push   $0x1b8
    2177:	jmp    1dec <.plt>

0000217c <jpeg_std_error@plt>:
    217c:	jmp    *0xec(%ebx)
    2182:	push   $0x1c0
    2187:	jmp    1dec <.plt>

0000218c <jpeg_CreateDecompress@plt>:
    218c:	jmp    *0xf0(%ebx)
    2192:	push   $0x1c8
    2197:	jmp    1dec <.plt>

0000219c <clImagePixelSize@plt>:
    219c:	jmp    *0xf4(%ebx)
    21a2:	push   $0x1d0
    21a7:	jmp    1dec <.plt>

000021ac <clDeleteImage@plt>:
    21ac:	jmp    *0xf8(%ebx)
    21b2:	push   $0x1d8
    21b7:	jmp    1dec <.plt>

000021bc <clPrintMaterial@plt>:
    21bc:	jmp    *0xfc(%ebx)
    21c2:	push   $0x1e0
    21c7:	jmp    1dec <.plt>

000021cc <clio_load_TGA@plt>:
    21cc:	jmp    *0x100(%ebx)
    21d2:	push   $0x1e8
    21d7:	jmp    1dec <.plt>

000021dc <clDefaultMaterial@plt>:
    21dc:	jmp    *0x104(%ebx)
    21e2:	push   $0x1f0
    21e7:	jmp    1dec <.plt>

000021ec <png_get_rows@plt>:
    21ec:	jmp    *0x108(%ebx)
    21f2:	push   $0x1f8
    21f7:	jmp    1dec <.plt>

000021fc <cluMeshGenerateNormals@plt>:
    21fc:	jmp    *0x10c(%ebx)
    2202:	push   $0x200
    2207:	jmp    1dec <.plt>

0000220c <fseek@plt>:
    220c:	jmp    *0x110(%ebx)
    2212:	push   $0x208
    2217:	jmp    1dec <.plt>

0000221c <clio_load_OBJ@plt>:
    221c:	jmp    *0x114(%ebx)
    2222:	push   $0x210
    2227:	jmp    1dec <.plt>

0000222c <clNewModel@plt>:
    222c:	jmp    *0x118(%ebx)
    2232:	push   $0x218
    2237:	jmp    1dec <.plt>

0000223c <fgets@plt>:
    223c:	jmp    *0x11c(%ebx)
    2242:	push   $0x220
    2247:	jmp    1dec <.plt>

0000224c <clio_get_32_bits_big_endian@plt>:
    224c:	jmp    *0x120(%ebx)
    2252:	push   $0x228
    2257:	jmp    1dec <.plt>

0000225c <clioTestMesh@plt>:
    225c:	jmp    *0x124(%ebx)
    2262:	push   $0x230
    2267:	jmp    1dec <.plt>

0000226c <clContextAddModel@plt>:
    226c:	jmp    *0x128(%ebx)
    2272:	push   $0x238
    2277:	jmp    1dec <.plt>

0000227c <clPrintVertex@plt>:
    227c:	jmp    *0x12c(%ebx)
    2282:	push   $0x240
    2287:	jmp    1dec <.plt>

0000228c <__strtol_internal@plt>:
    228c:	jmp    *0x130(%ebx)
    2292:	push   $0x248
    2297:	jmp    1dec <.plt>

0000229c <cluSetColour@plt>:
    229c:	jmp    *0x134(%ebx)
    22a2:	push   $0x250
    22a7:	jmp    1dec <.plt>

000022ac <clModelAddMesh@plt>:
    22ac:	jmp    *0x138(%ebx)
    22b2:	push   $0x258
    22b7:	jmp    1dec <.plt>

000022bc <jpeg_read_header@plt>:
    22bc:	jmp    *0x13c(%ebx)
    22c2:	push   $0x260
    22c7:	jmp    1dec <.plt>

000022cc <png_get_IHDR@plt>:
    22cc:	jmp    *0x140(%ebx)
    22d2:	push   $0x268
    22d7:	jmp    1dec <.plt>

000022dc <clio_peek_char@plt>:
    22dc:	jmp    *0x144(%ebx)
    22e2:	push   $0x270
    22e7:	jmp    1dec <.plt>

000022ec <jpeg_finish_decompress@plt>:
    22ec:	jmp    *0x148(%ebx)
    22f2:	push   $0x278
    22f7:	jmp    1dec <.plt>

000022fc <realloc@plt>:
    22fc:	jmp    *0x14c(%ebx)
    2302:	push   $0x280
    2307:	jmp    1dec <.plt>

0000230c <strcat@plt>:
    230c:	jmp    *0x150(%ebx)
    2312:	push   $0x288
    2317:	jmp    1dec <.plt>

0000231c <jpeg_stdio_src@plt>:
    231c:	jmp    *0x154(%ebx)
    2322:	push   $0x290
    2327:	jmp    1dec <.plt>

0000232c <clio_delete_mesh@plt>:
    232c:	jmp    *0x158(%ebx)
    2332:	push   $0x298
    2337:	jmp    1dec <.plt>

0000233c <clDeleteMaterial@plt>:
    233c:	jmp    *0x15c(%ebx)
    2342:	push   $0x2a0
    2347:	jmp    1dec <.plt>

0000234c <printf@plt>:
    234c:	jmp    *0x160(%ebx)
    2352:	push   $0x2a8
    2357:	jmp    1dec <.plt>

0000235c <clio_load_JPEG@plt>:
    235c:	jmp    *0x164(%ebx)
    2362:	push   $0x2b0
    2367:	jmp    1dec <.plt>

0000236c <clio_get_16_bits_little_endian@plt>:
    236c:	jmp    *0x168(%ebx)
    2372:	push   $0x2b8
    2377:	jmp    1dec <.plt>

0000237c <memcpy@plt>:
    237c:	jmp    *0x16c(%ebx)
    2382:	push   $0x2c0
    2387:	jmp    1dec <.plt>

0000238c <clCopyTexCoord@plt>:
    238c:	jmp    *0x170(%ebx)
    2392:	push   $0x2c8
    2397:	jmp    1dec <.plt>

0000239c <clImageNumPixels@plt>:
    239c:	jmp    *0x174(%ebx)
    23a2:	push   $0x2d0
    23a7:	jmp    1dec <.plt>

000023ac <fclose@plt>:
    23ac:	jmp    *0x178(%ebx)
    23b2:	push   $0x2d8
    23b7:	jmp    1dec <.plt>

000023bc <strrchr@plt>:
    23bc:	jmp    *0x17c(%ebx)
    23c2:	push   $0x2e0
    23c7:	jmp    1dec <.plt>

000023cc <clNewTexture@plt>:
    23cc:	jmp    *0x180(%ebx)
    23d2:	push   $0x2e8
    23d7:	jmp    1dec <.plt>

000023dc <__cxa_finalize@plt>:
    23dc:	jmp    *0x184(%ebx)
    23e2:	push   $0x2f0
    23e7:	jmp    1dec <.plt>

000023ec <clio_get_32_bits_little_endian@plt>:
    23ec:	jmp    *0x188(%ebx)
    23f2:	push   $0x2f8
    23f7:	jmp    1dec <.plt>

000023fc <clio_load_3DS@plt>:
    23fc:	jmp    *0x18c(%ebx)
    2402:	push   $0x300
    2407:	jmp    1dec <.plt>

0000240c <clContextAddTexture@plt>:
    240c:	jmp    *0x190(%ebx)
    2412:	push   $0x308
    2417:	jmp    1dec <.plt>

0000241c <get_packet_type@plt>:
    241c:	jmp    *0x194(%ebx)
    2422:	push   $0x310
    2427:	jmp    1dec <.plt>

0000242c <clio_load_PLY@plt>:
    242c:	jmp    *0x198(%ebx)
    2432:	push   $0x318
    2437:	jmp    1dec <.plt>

0000243c <exit@plt>:
    243c:	jmp    *0x19c(%ebx)
    2442:	push   $0x320
    2447:	jmp    1dec <.plt>

0000244c <clPrintTexCoord@plt>:
    244c:	jmp    *0x1a0(%ebx)
    2452:	push   $0x328
    2457:	jmp    1dec <.plt>

0000245c <calloc@plt>:
    245c:	jmp    *0x1a4(%ebx)
    2462:	push   $0x330
    2467:	jmp    1dec <.plt>

0000246c <png_destroy_read_struct@plt>:
    246c:	jmp    *0x1a8(%ebx)
    2472:	push   $0x338
    2477:	jmp    1dec <.plt>

0000247c <clio_default_mesh@plt>:
    247c:	jmp    *0x1ac(%ebx)
    2482:	push   $0x340
    2487:	jmp    1dec <.plt>

0000248c <sscanf@plt>:
    248c:	jmp    *0x1b0(%ebx)
    2492:	push   $0x348
    2497:	jmp    1dec <.plt>

0000249c <clReadContext@plt>:
    249c:	jmp    *0x1b4(%ebx)
    24a2:	push   $0x350
    24a7:	jmp    1dec <.plt>

000024ac <free@plt>:
    24ac:	jmp    *0x1b8(%ebx)
    24b2:	push   $0x358
    24b7:	jmp    1dec <.plt>

000024bc <clio_load_PLY2@plt>:
    24bc:	jmp    *0x1bc(%ebx)
    24c2:	push   $0x360
    24c7:	jmp    1dec <.plt>

000024cc <clio_new_model@plt>:
    24cc:	jmp    *0x1c0(%ebx)
    24d2:	push   $0x368
    24d7:	jmp    1dec <.plt>

000024dc <clMeshAddPrimitiveSet@plt>:
    24dc:	jmp    *0x1c4(%ebx)
    24e2:	push   $0x370
    24e7:	jmp    1dec <.plt>

000024ec <png_create_info_struct@plt>:
    24ec:	jmp    *0x1c8(%ebx)
    24f2:	push   $0x378
    24f7:	jmp    1dec <.plt>

000024fc <strncpy@plt>:
    24fc:	jmp    *0x1cc(%ebx)
    2502:	push   $0x380
    2507:	jmp    1dec <.plt>

0000250c <clNewImage@plt>:
    250c:	jmp    *0x1d0(%ebx)
    2512:	push   $0x388
    2517:	jmp    1dec <.plt>

0000251c <fopen@plt>:
    251c:	jmp    *0x1d4(%ebx)
    2522:	push   $0x390
    2527:	jmp    1dec <.plt>

0000252c <_setjmp@plt>:
    252c:	jmp    *0x1d8(%ebx)
    2532:	push   $0x398
    2537:	jmp    1dec <.plt>

0000253c <clImageDataSize@plt>:
    253c:	jmp    *0x1dc(%ebx)
    2542:	push   $0x3a0
    2547:	jmp    1dec <.plt>

0000254c <clioTestModel@plt>:
    254c:	jmp    *0x1e0(%ebx)
    2552:	push   $0x3a8
    2557:	jmp    1dec <.plt>

0000255c <strtok@plt>:
    255c:	jmp    *0x1e4(%ebx)
    2562:	push   $0x3b0
    2567:	jmp    1dec <.plt>

0000256c <clImageNumElements@plt>:
    256c:	jmp    *0x1e8(%ebx)
    2572:	push   $0x3b8
    2577:	jmp    1dec <.plt>

0000257c <clio_load_ZFX@plt>:
    257c:	jmp    *0x1ec(%ebx)
    2582:	push   $0x3c0
    2587:	jmp    1dec <.plt>

0000258c <clio_string_substring@plt>:
    258c:	jmp    *0x1f0(%ebx)
    2592:	push   $0x3c8
    2597:	jmp    1dec <.plt>

0000259c <cluModelGenerateNormals@plt>:
    259c:	jmp    *0x1f4(%ebx)
    25a2:	push   $0x3d0
    25a7:	jmp    1dec <.plt>

000025ac <clDefaultNormal@plt>:
    25ac:	jmp    *0x1f8(%ebx)
    25b2:	push   $0x3d8
    25b7:	jmp    1dec <.plt>

000025bc <clCopyPrimitiveSet@plt>:
    25bc:	jmp    *0x1fc(%ebx)
    25c2:	push   $0x3e0
    25c7:	jmp    1dec <.plt>

000025cc <clInitTexture@plt>:
    25cc:	jmp    *0x200(%ebx)
    25d2:	push   $0x3e8
    25d7:	jmp    1dec <.plt>

000025dc <clioLoadTexture@plt>:
    25dc:	jmp    *0x204(%ebx)
    25e2:	push   $0x3f0
    25e7:	jmp    1dec <.plt>

000025ec <png_init_io@plt>:
    25ec:	jmp    *0x208(%ebx)
    25f2:	push   $0x3f8
    25f7:	jmp    1dec <.plt>

000025fc <clio_get_file_string@plt>:
    25fc:	jmp    *0x20c(%ebx)
    2602:	push   $0x400
    2607:	jmp    1dec <.plt>

0000260c <clDefaultModel@plt>:
    260c:	jmp    *0x210(%ebx)
    2612:	push   $0x408
    2617:	jmp    1dec <.plt>

0000261c <strcpy@plt>:
    261c:	jmp    *0x214(%ebx)
    2622:	push   $0x410
    2627:	jmp    1dec <.plt>

Disassembly of section .text:

0000262c <call_gmon_start>:
    262c:	push   %ebp
    262d:	mov    %esp,%ebp
    262f:	push   %ebx
    2630:	call   2635 <call_gmon_start+0x9>
    2635:	pop    %ebx
    2636:	add    $0x9aab,%ebx
    263c:	push   %edx
    263d:	mov    -0x4(%ebx),%eax
    2643:	test   %eax,%eax
    2645:	je     2649 <call_gmon_start+0x1d>
    2647:	call   *%eax
    2649:	pop    %eax
    264a:	pop    %ebx
    264b:	leave
    264c:	ret
    264d:	nop
    264e:	nop
    264f:	nop

00002650 <__do_global_dtors_aux>:
    2650:	push   %ebp
    2651:	mov    %esp,%ebp
    2653:	push   %ebx
    2654:	call   2659 <__do_global_dtors_aux+0x9>
    2659:	pop    %ebx
    265a:	add    $0x9a87,%ebx
    2660:	push   %edx
    2661:	cmpb   $0x0,0x220(%ebx)
    2668:	jne    26a6 <__do_global_dtors_aux+0x56>
    266a:	mov    -0xc(%ebx),%eax
    2670:	test   %eax,%eax
    2672:	je     2693 <__do_global_dtors_aux+0x43>
    2674:	sub    $0xc,%esp
    2677:	push   0x218(%ebx)
    267d:	call   23dc <__cxa_finalize@plt>
    2682:	add    $0x10,%esp
    2685:	jmp    2693 <__do_global_dtors_aux+0x43>
    2687:	nop
    2688:	add    $0x4,%eax
    268b:	mov    %eax,0x21c(%ebx)
    2691:	call   *%edx
    2693:	mov    0x21c(%ebx),%eax
    2699:	mov    (%eax),%edx
    269b:	test   %edx,%edx
    269d:	jne    2688 <__do_global_dtors_aux+0x38>
    269f:	movb   $0x1,0x220(%ebx)
    26a6:	mov    -0x4(%ebp),%ebx
    26a9:	leave
    26aa:	ret
    26ab:	nop

000026ac <frame_dummy>:
    26ac:	push   %ebp
    26ad:	mov    %esp,%ebp
    26af:	push   %ebx
    26b0:	call   26b5 <frame_dummy+0x9>
    26b5:	pop    %ebx
    26b6:	add    $0x9a2b,%ebx
    26bc:	push   %eax
    26bd:	mov    -0xd0(%ebx),%ecx
    26c3:	test   %ecx,%ecx
    26c5:	je     26e0 <frame_dummy+0x34>
    26c7:	mov    -0x8(%ebx),%edx
    26cd:	test   %edx,%edx
    26cf:	je     26e0 <frame_dummy+0x34>
    26d1:	sub    $0xc,%esp
    26d4:	lea    -0xd0(%ebx),%eax
    26da:	push   %eax
    26db:	call   *%edx
    26dd:	add    $0x10,%esp
    26e0:	mov    -0x4(%ebp),%ebx
    26e3:	leave
    26e4:	ret
    26e5:	nop
    26e6:	nop
    26e7:	nop

000026e8 <clioEnable>:
    26e8:	push   %ebp
    26e9:	call   26ee <clioEnable+0x6>
    26ee:	pop    %ecx
    26ef:	add    $0x99f2,%ecx
    26f5:	mov    0x224(%ecx),%eax
    26fb:	mov    %esp,%ebp
    26fd:	or     0x8(%ebp),%eax
    2700:	mov    %eax,0x224(%ecx)
    2706:	leave
    2707:	ret

00002708 <clioDisable>:
    2708:	push   %ebp
    2709:	mov    %esp,%ebp
    270b:	mov    0x8(%ebp),%eax
    270e:	call   2713 <clioDisable+0xb>
    2713:	pop    %ecx
    2714:	add    $0x99cd,%ecx
    271a:	not    %eax
    271c:	and    %eax,0x224(%ecx)
    2722:	leave
    2723:	ret

00002724 <clioIsEnabled>:
    2724:	push   %ebp
    2725:	call   272a <clioIsEnabled+0x6>
    272a:	pop    %ecx
    272b:	add    $0x99b6,%ecx
    2731:	mov    %esp,%ebp
    2733:	mov    0x224(%ecx),%edx
    2739:	test   %edx,0x8(%ebp)
    273c:	setne  %al
    273f:	movzbl %al,%eax
    2742:	leave
    2743:	ret

00002744 <clioLoadImage>:
    2744:	push   %ebp
    2745:	mov    %esp,%ebp
    2747:	push   %edi
    2748:	push   %esi
    2749:	push   %ebx
    274a:	sub    $0x2c,%esp
    274d:	call   2752 <clioLoadImage+0xe>
    2752:	pop    %ebx
    2753:	add    $0x998e,%ebx
    2759:	movb   $0x0,-0x25(%ebp)
    275d:	call   250c <clNewImage@plt>
    2762:	mov    %eax,(%esp)
    2765:	call   1f5c <clDefaultImage@plt>
    276a:	sub    $0x8,%esp
    276d:	push   $0x2e
    276f:	push   0x8(%ebp)
    2772:	mov    %eax,-0x10(%ebp)
    2775:	call   23bc <strrchr@plt>
    277a:	lea    0x1(%eax),%edx
    277d:	mov    %edx,-0x24(%ebp)
    2780:	mov    0x1(%eax),%al
    2783:	add    $0x20,%esp
    2786:	cmp    $0x70,%al
    2788:	mov    %al,-0x1d(%ebp)
    278b:	jne    2894 <clioLoadImage+0x150>
    2791:	cmpb   $0x6e,0x1(%edx)
    2795:	jne    2894 <clioLoadImage+0x150>
    279b:	cmpb   $0x67,0x2(%edx)
    279f:	jne    2894 <clioLoadImage+0x150>
    27a5:	cmpb   $0x0,0x3(%edx)
    27a9:	jne    2894 <clioLoadImage+0x150>
    27af:	sub    $0x8,%esp
    27b2:	push   0x8(%ebp)
    27b5:	push   -0x10(%ebp)
    27b8:	movb   $0x1,-0x25(%ebp)
    27bc:	call   212c <clio_load_PNG@plt>
    27c1:	mov    -0x24(%ebp),%ecx
    27c4:	mov    (%ecx),%dl
    27c6:	add    $0x10,%esp
    27c9:	mov    %dl,-0x1d(%ebp)
    27cc:	cmpb   $0x6a,-0x1d(%ebp)
    27d0:	jne    27e8 <clioLoadImage+0xa4>
    27d2:	mov    -0x24(%ebp),%edx
    27d5:	cmpb   $0x70,0x1(%edx)
    27d9:	jne    27e8 <clioLoadImage+0xa4>
    27db:	cmpb   $0x67,0x2(%edx)
    27df:	je     28e0 <clioLoadImage+0x19c>
    27e5:	lea    0x0(%esi),%esi
    27e8:	cmpb   $0x4a,-0x1d(%ebp)
    27ec:	jne    2804 <clioLoadImage+0xc0>
    27ee:	mov    -0x24(%ebp),%edi
    27f1:	cmpb   $0x50,0x1(%edi)
    27f5:	jne    2804 <clioLoadImage+0xc0>
    27f7:	cmpb   $0x47,0x2(%edi)
    27fb:	je     28f0 <clioLoadImage+0x1ac>
    2801:	lea    0x0(%esi),%esi
    2804:	lea    -0x2232(%ebx),%eax
    280a:	cld
    280b:	mov    %eax,-0x14(%ebp)
    280e:	mov    -0x24(%ebp),%esi
    2811:	mov    %eax,%edi
    2813:	mov    $0x5,%ecx
    2818:	repz cmpsb %es:(%edi),%ds:(%esi)
    281a:	je     2830 <clioLoadImage+0xec>
    281c:	lea    -0x222d(%ebx),%edx
    2822:	mov    %edx,%edi
    2824:	mov    -0x24(%ebp),%esi
    2827:	mov    $0x5,%ecx
    282c:	repz cmpsb %es:(%edi),%ds:(%esi)
    282e:	jne    284d <clioLoadImage+0x109>
    2830:	sub    $0x8,%esp
    2833:	push   0x8(%ebp)
    2836:	push   -0x10(%ebp)
    2839:	movb   $0x1,-0x25(%ebp)
    283d:	call   235c <clio_load_JPEG@plt>
    2842:	mov    -0x24(%ebp),%edi
    2845:	mov    (%edi),%al
    2847:	add    $0x10,%esp
    284a:	mov    %al,-0x1d(%ebp)
    284d:	cmpb   $0x74,-0x1d(%ebp)
    2851:	jne    2864 <clioLoadImage+0x120>
    2853:	mov    -0x24(%ebp),%edx
    2856:	cmpb   $0x67,0x1(%edx)
    285a:	jne    2864 <clioLoadImage+0x120>
    285c:	cmpb   $0x61,0x2(%edx)
    2860:	je     28c4 <clioLoadImage+0x180>
    2862:	mov    %esi,%esi
    2864:	cmpb   $0x54,-0x1d(%ebp)
    2868:	jne    2880 <clioLoadImage+0x13c>
    286a:	mov    -0x24(%ebp),%edi
    286d:	cmpb   $0x47,0x1(%edi)
    2871:	jne    2880 <clioLoadImage+0x13c>
    2873:	cmpb   $0x41,0x2(%edi)
    2877:	jne    2880 <clioLoadImage+0x13c>
    2879:	cmpb   $0x0,0x3(%edi)
    287d:	je     28ca <clioLoadImage+0x186>
    287f:	nop
    2880:	cmpb   $0x0,-0x25(%ebp)
    2884:	je     28ff <clioLoadImage+0x1bb>
    2886:	mov    -0x10(%ebp),%eax
    2889:	lea    -0xc(%ebp),%esp
    288c:	pop    %ebx
    288d:	pop    %esi
    288e:	pop    %edi
    288f:	leave
    2890:	ret
    2891:	lea    0x0(%esi),%esi
    2894:	cmpb   $0x50,-0x1d(%ebp)
    2898:	jne    27cc <clioLoadImage+0x88>
    289e:	mov    -0x24(%ebp),%edi
    28a1:	cmpb   $0x4e,0x1(%edi)
    28a5:	jne    27cc <clioLoadImage+0x88>
    28ab:	cmpb   $0x47,0x2(%edi)
    28af:	jne    27cc <clioLoadImage+0x88>
    28b5:	cmpb   $0x0,0x3(%edi)
    28b9:	jne    27cc <clioLoadImage+0x88>
    28bf:	jmp    27af <clioLoadImage+0x6b>
    28c4:	cmpb   $0x0,0x3(%edx)
    28c8:	jne    2864 <clioLoadImage+0x120>
    28ca:	sub    $0x8,%esp
    28cd:	push   0x8(%ebp)
    28d0:	push   -0x10(%ebp)
    28d3:	call   21cc <clio_load_TGA@plt>
    28d8:	add    $0x10,%esp
    28db:	jmp    2886 <clioLoadImage+0x142>
    28dd:	lea    0x0(%esi),%esi
    28e0:	cmpb   $0x0,0x3(%edx)
    28e4:	je     2830 <clioLoadImage+0xec>
    28ea:	jmp    27e8 <clioLoadImage+0xa4>
    28ef:	nop
    28f0:	cmpb   $0x0,0x3(%edi)
    28f4:	je     2830 <clioLoadImage+0xec>
    28fa:	jmp    2804 <clioLoadImage+0xc0>
    28ff:	sub    $0x8,%esp
    2902:	lea    -0x2260(%ebx),%ecx
    2908:	push   %ecx
    2909:	lea    -0x21b8(%ebx),%esi
    290f:	push   %esi
    2910:	call   234c <printf@plt>
    2915:	xor    %eax,%eax
    2917:	jmp    2889 <clioLoadImage+0x145>

0000291c <clioSaveImage>:
    291c:	push   %ebp
    291d:	mov    %esp,%ebp
    291f:	mov    $0x1,%eax
    2924:	leave
    2925:	ret
    2926:	mov    %esi,%esi

00002928 <clioLoadTexture>:
    2928:	push   %ebp
    2929:	mov    %esp,%ebp
    292b:	push   %edi
    292c:	push   %esi
    292d:	push   %ebx
    292e:	sub    $0x18,%esp
    2931:	call   2936 <clioLoadTexture+0xe>
    2936:	pop    %ebx
    2937:	add    $0x97aa,%ebx
    293d:	push   0x8(%ebp)
    2940:	call   213c <clioLoadImage@plt>
    2945:	mov    %eax,%edi
    2947:	add    $0x10,%esp
    294a:	xor    %eax,%eax
    294c:	test   %edi,%edi
    294e:	je     2991 <clioLoadTexture+0x69>
    2950:	sub    $0x10,%esp
    2953:	call   23cc <clNewTexture@plt>
    2958:	mov    %eax,(%esp)
    295b:	call   25cc <clInitTexture@plt>
    2960:	movl   $0x2901,0x1c(%eax)
    2967:	movl   $0x2901,0x20(%eax)
    296e:	movl   $0x2703,0x14(%eax)
    2975:	movl   $0x2601,0x18(%eax)
    297c:	mov    %eax,%esi
    297e:	pop    %eax
    297f:	pop    %edx
    2980:	push   %edi
    2981:	push   %esi
    2982:	call   1efc <cluSetTextureImage@plt>
    2987:	mov    %edi,(%esp)
    298a:	call   21ac <clDeleteImage@plt>
    298f:	mov    %esi,%eax
    2991:	lea    -0xc(%ebp),%esp
    2994:	pop    %ebx
    2995:	pop    %esi
    2996:	pop    %edi
    2997:	leave
    2998:	ret
    2999:	lea    0x0(%esi),%esi

0000299c <clioLoadModel>:
    299c:	push   %ebp
    299d:	mov    %esp,%ebp
    299f:	push   %edi
    29a0:	push   %esi
    29a1:	push   %ebx
    29a2:	sub    $0x34,%esp
    29a5:	push   $0x2e
    29a7:	push   0xc(%ebp)
    29aa:	call   29af <clioLoadModel+0x13>
    29af:	pop    %ebx
    29b0:	add    $0x9731,%ebx
    29b6:	movl   $0x0,-0x10(%ebp)
    29bd:	movb   $0x0,-0x29(%ebp)
    29c1:	movb   $0x0,-0x11(%ebp)
    29c5:	movl   $0x0,-0x18(%ebp)
    29cc:	call   23bc <strrchr@plt>
    29d1:	mov    %eax,%esi
    29d3:	lea    0x1(%eax),%eax
    29d6:	movl   $0x1,(%esp)
    29dd:	mov    %eax,-0x28(%ebp)
    29e0:	call   1eec <clioIsEnabled@plt>
    29e5:	add    $0x10,%esp
    29e8:	test   %al,%al
    29ea:	jne    2d14 <clioLoadModel+0x378>
    29f0:	mov    0x1(%esi),%al
    29f3:	cmp    $0x63,%al
    29f5:	jne    2a0c <clioLoadModel+0x70>
    29f7:	mov    -0x28(%ebp),%edx
    29fa:	cmpb   $0x6c,0x1(%edx)
    29fe:	jne    2a0c <clioLoadModel+0x70>
    2a00:	cmpb   $0x0,0x2(%edx)
    2a04:	je     2c17 <clioLoadModel+0x27b>
    2a0a:	mov    %esi,%esi
    2a0c:	cmp    $0x43,%al
    2a0e:	je     2c00 <clioLoadModel+0x264>
    2a14:	cmp    $0x33,%al
    2a16:	jne    2a2c <clioLoadModel+0x90>
    2a18:	mov    -0x28(%ebp),%edx
    2a1b:	cmpb   $0x64,0x1(%edx)
    2a1f:	jne    2a2c <clioLoadModel+0x90>
    2a21:	cmpb   $0x73,0x2(%edx)
    2a25:	je     2db5 <clioLoadModel+0x419>
    2a2b:	nop
    2a2c:	cmp    $0x33,%al
    2a2e:	jne    2a44 <clioLoadModel+0xa8>
    2a30:	mov    -0x28(%ebp),%edi
    2a33:	cmpb   $0x44,0x1(%edi)
    2a37:	jne    2a44 <clioLoadModel+0xa8>
    2a39:	cmpb   $0x53,0x2(%edi)
    2a3d:	je     2e8a <clioLoadModel+0x4ee>
    2a43:	nop
    2a44:	cmp    $0x6f,%al
    2a46:	jne    2a5c <clioLoadModel+0xc0>
    2a48:	mov    -0x28(%ebp),%edi
    2a4b:	cmpb   $0x62,0x1(%edi)
    2a4f:	jne    2a5c <clioLoadModel+0xc0>
    2a51:	cmpb   $0x6a,0x2(%edi)
    2a55:	je     2e0f <clioLoadModel+0x473>
    2a5b:	nop
    2a5c:	cmp    $0x4f,%al
    2a5e:	jne    2a74 <clioLoadModel+0xd8>
    2a60:	mov    -0x28(%ebp),%edx
    2a63:	cmpb   $0x42,0x1(%edx)
    2a67:	jne    2a74 <clioLoadModel+0xd8>
    2a69:	cmpb   $0x4a,0x2(%edx)
    2a6d:	je     2e7e <clioLoadModel+0x4e2>
    2a73:	nop
    2a74:	cmp    $0x70,%al
    2a76:	jne    2a8c <clioLoadModel+0xf0>
    2a78:	mov    -0x28(%ebp),%edx
    2a7b:	cmpb   $0x6c,0x1(%edx)
    2a7f:	jne    2a8c <clioLoadModel+0xf0>
    2a81:	cmpb   $0x79,0x2(%edx)
    2a85:	je     2de2 <clioLoadModel+0x446>
    2a8b:	nop
    2a8c:	cmp    $0x50,%al
    2a8e:	jne    2aa4 <clioLoadModel+0x108>
    2a90:	mov    -0x28(%ebp),%edi
    2a93:	cmpb   $0x4c,0x1(%edi)
    2a97:	jne    2aa4 <clioLoadModel+0x108>
    2a99:	cmpb   $0x59,0x2(%edi)
    2a9d:	je     2e6f <clioLoadModel+0x4d3>
    2aa3:	nop
    2aa4:	cmp    $0x7a,%al
    2aa6:	jne    2abc <clioLoadModel+0x120>
    2aa8:	mov    -0x28(%ebp),%edi
    2aab:	cmpb   $0x66,0x1(%edi)
    2aaf:	jne    2abc <clioLoadModel+0x120>
    2ab1:	cmpb   $0x78,0x2(%edi)
    2ab5:	je     2e3c <clioLoadModel+0x4a0>
    2abb:	nop
    2abc:	cmp    $0x5a,%al
    2abe:	jne    2ad4 <clioLoadModel+0x138>
    2ac0:	mov    -0x28(%ebp),%eax
    2ac3:	cmpb   $0x46,0x1(%eax)
    2ac7:	jne    2ad4 <clioLoadModel+0x138>
    2ac9:	cmpb   $0x58,0x2(%eax)
    2acd:	je     2e63 <clioLoadModel+0x4c7>
    2ad3:	nop
    2ad4:	lea    -0x2228(%ebx),%eax
    2ada:	cld
    2adb:	mov    %eax,-0x1c(%ebp)
    2ade:	mov    -0x28(%ebp),%esi
    2ae1:	mov    %eax,%edi
    2ae3:	mov    $0x5,%ecx
    2ae8:	repz cmpsb %es:(%edi),%ds:(%esi)
    2aea:	je     2b05 <clioLoadModel+0x169>
    2aec:	lea    -0x2223(%ebx),%edi
    2af2:	mov    %edi,-0x24(%ebp)
    2af5:	mov    -0x28(%ebp),%esi
    2af8:	mov    $0x5,%ecx
    2afd:	repz cmpsb %es:(%edi),%ds:(%esi)
    2aff:	jne    2c89 <clioLoadModel+0x2ed>
    2b05:	sub    $0xc,%esp
    2b08:	push   0xc(%ebp)
    2b0b:	call   24bc <clio_load_PLY2@plt>
    2b10:	mov    %eax,-0x10(%ebp)
    2b13:	add    $0x10,%esp
    2b16:	mov    -0x10(%ebp),%eax
    2b19:	test   %eax,%eax
    2b1b:	je     2ec1 <clioLoadModel+0x525>
    2b21:	sub    $0xc,%esp
    2b24:	push   $0x1
    2b26:	call   1eec <clioIsEnabled@plt>
    2b2b:	add    $0x10,%esp
    2b2e:	test   %al,%al
    2b30:	jne    2d79 <clioLoadModel+0x3dd>
    2b36:	sub    $0x8,%esp
    2b39:	push   -0x10(%ebp)
    2b3c:	push   0x8(%ebp)
    2b3f:	call   211c <clio_translate_model@plt>
    2b44:	add    $0x10,%esp
    2b47:	test   %eax,%eax
    2b49:	mov    %eax,-0x18(%ebp)
    2b4c:	je     2ede <clioLoadModel+0x542>
    2b52:	sub    $0xc,%esp
    2b55:	push   $0x1
    2b57:	call   1eec <clioIsEnabled@plt>
    2b5c:	add    $0x10,%esp
    2b5f:	test   %al,%al
    2b61:	jne    2d97 <clioLoadModel+0x3fb>
    2b67:	sub    $0xc,%esp
    2b6a:	push   -0x10(%ebp)
    2b6d:	call   1fec <clio_delete_model@plt>
    2b72:	add    $0x10,%esp
    2b75:	sub    $0xc,%esp
    2b78:	push   $0x1
    2b7a:	call   1eec <clioIsEnabled@plt>
    2b7f:	add    $0x10,%esp
    2b82:	test   %al,%al
    2b84:	jne    2cb2 <clioLoadModel+0x316>
    2b8a:	sub    $0xc,%esp
    2b8d:	push   -0x18(%ebp)
    2b90:	call   254c <clioTestModel@plt>
    2b95:	add    $0x10,%esp
    2b98:	test   %al,%al
    2b9a:	je     2ce1 <clioLoadModel+0x345>
    2ba0:	mov    -0x18(%ebp),%eax
    2ba3:	mov    0x4(%eax),%esi
    2ba6:	xor    %edx,%edx
    2ba8:	cmp    $0x0,%esi
    2bab:	jbe    2bc3 <clioLoadModel+0x227>
    2bad:	mov    0x8(%eax),%ecx
    2bb0:	mov    (%ecx,%edx,4),%eax
    2bb3:	mov    0x20(%eax),%edi
    2bb6:	test   %edi,%edi
    2bb8:	jne    2eb7 <clioLoadModel+0x51b>
    2bbe:	inc    %edx
    2bbf:	cmp    %edx,%esi
    2bc1:	ja     2bb0 <clioLoadModel+0x214>
    2bc3:	xor    %eax,%eax
    2bc5:	test   %eax,%eax
    2bc7:	je     2d51 <clioLoadModel+0x3b5>
    2bcd:	sub    $0xc,%esp
    2bd0:	push   $0x1
    2bd2:	call   1eec <clioIsEnabled@plt>
    2bd7:	add    $0x10,%esp
    2bda:	test   %al,%al
    2bdc:	jne    2d33 <clioLoadModel+0x397>
    2be2:	sub    $0xc,%esp
    2be5:	push   -0x18(%ebp)
    2be8:	call   254c <clioTestModel@plt>
    2bed:	add    $0x10,%esp
    2bf0:	test   %al,%al
    2bf2:	je     2c5a <clioLoadModel+0x2be>
    2bf4:	mov    -0x18(%ebp),%eax
    2bf7:	lea    -0xc(%ebp),%esp
    2bfa:	pop    %ebx
    2bfb:	pop    %esi
    2bfc:	pop    %edi
    2bfd:	leave
    2bfe:	ret
    2bff:	nop
    2c00:	mov    -0x28(%ebp),%edi
    2c03:	cmpb   $0x4c,0x1(%edi)
    2c07:	jne    2a14 <clioLoadModel+0x78>
    2c0d:	cmpb   $0x0,0x2(%edi)
    2c11:	jne    2a14 <clioLoadModel+0x78>
    2c17:	sub    $0x8,%esp
    2c1a:	lea    -0x1028(%ebx),%ecx
    2c20:	push   %ecx
    2c21:	push   0xc(%ebp)
    2c24:	call   251c <fopen@plt>
    2c29:	mov    %eax,%edi
    2c2b:	pop    %eax
    2c2c:	pop    %edx
    2c2d:	push   %edi
    2c2e:	push   0x8(%ebp)
    2c31:	movb   $0x1,-0x29(%ebp)
    2c35:	call   249c <clReadContext@plt>
    2c3a:	mov    %edi,(%esp)
    2c3d:	call   23ac <fclose@plt>
    2c42:	mov    0x8(%ebp),%edx
    2c45:	mov    0x1c(%edx),%eax
    2c48:	mov    (%eax),%esi
    2c4a:	mov    %esi,-0x18(%ebp)
    2c4d:	mov    -0x28(%ebp),%edi
    2c50:	add    $0x10,%esp
    2c53:	mov    (%edi),%al
    2c55:	jmp    2a14 <clioLoadModel+0x78>
    2c5a:	sub    $0xc,%esp
    2c5d:	push   $0x1
    2c5f:	call   1eec <clioIsEnabled@plt>
    2c64:	add    $0x10,%esp
    2c67:	test   %al,%al
    2c69:	je     2bf4 <clioLoadModel+0x258>
    2c6b:	sub    $0x8,%esp
    2c6e:	lea    -0x2252(%ebx),%esi
    2c74:	push   %esi
    2c75:	lea    -0x2190(%ebx),%eax
    2c7b:	push   %eax
    2c7c:	call   234c <printf@plt>
    2c81:	add    $0x10,%esp
    2c84:	jmp    2bf4 <clioLoadModel+0x258>
    2c89:	cmpb   $0x0,-0x29(%ebp)
    2c8d:	je     2ef0 <clioLoadModel+0x554>
    2c93:	cmpb   $0x0,-0x11(%ebp)
    2c97:	jne    2b16 <clioLoadModel+0x17a>
    2c9d:	sub    $0xc,%esp
    2ca0:	push   $0x1
    2ca2:	call   1eec <clioIsEnabled@plt>
    2ca7:	add    $0x10,%esp
    2caa:	test   %al,%al
    2cac:	je     2b8a <clioLoadModel+0x1ee>
    2cb2:	sub    $0x8,%esp
    2cb5:	lea    -0x2252(%ebx),%ecx
    2cbb:	push   %ecx
    2cbc:	lea    -0x221e(%ebx),%esi
    2cc2:	push   %esi
    2cc3:	call   234c <printf@plt>
    2cc8:	add    $0x10,%esp
    2ccb:	sub    $0xc,%esp
    2cce:	push   -0x18(%ebp)
    2cd1:	call   254c <clioTestModel@plt>
    2cd6:	add    $0x10,%esp
    2cd9:	test   %al,%al
    2cdb:	jne    2ba0 <clioLoadModel+0x204>
    2ce1:	sub    $0xc,%esp
    2ce4:	push   $0x1
    2ce6:	call   1eec <clioIsEnabled@plt>
    2ceb:	add    $0x10,%esp
    2cee:	test   %al,%al
    2cf0:	je     2ba0 <clioLoadModel+0x204>
    2cf6:	sub    $0x8,%esp
    2cf9:	lea    -0x2252(%ebx),%eax
    2cff:	push   %eax
    2d00:	lea    -0x2190(%ebx),%edx
    2d06:	push   %edx
    2d07:	call   234c <printf@plt>
    2d0c:	add    $0x10,%esp
    2d0f:	jmp    2ba0 <clioLoadModel+0x204>
    2d14:	push   %ecx
    2d15:	push   -0x28(%ebp)
    2d18:	lea    -0x2252(%ebx),%ecx
    2d1e:	push   %ecx
    2d1f:	lea    -0x2208(%ebx),%edx
    2d25:	push   %edx
    2d26:	call   234c <printf@plt>
    2d2b:	add    $0x10,%esp
    2d2e:	jmp    29f0 <clioLoadModel+0x54>
    2d33:	sub    $0x8,%esp
    2d36:	lea    -0x2252(%ebx),%edi
    2d3c:	push   %edi
    2d3d:	lea    -0x221e(%ebx),%edx
    2d43:	push   %edx
    2d44:	call   234c <printf@plt>
    2d49:	add    $0x10,%esp
    2d4c:	jmp    2be2 <clioLoadModel+0x246>
    2d51:	sub    $0xc,%esp
    2d54:	push   $0x1
    2d56:	call   1eec <clioIsEnabled@plt>
    2d5b:	add    $0x10,%esp
    2d5e:	test   %al,%al
    2d60:	jne    2e99 <clioLoadModel+0x4fd>
    2d66:	sub    $0xc,%esp
    2d69:	push   -0x18(%ebp)
    2d6c:	call   259c <cluModelGenerateNormals@plt>
    2d71:	add    $0x10,%esp
    2d74:	jmp    2bcd <clioLoadModel+0x231>
    2d79:	sub    $0x8,%esp
    2d7c:	lea    -0x2252(%ebx),%ecx
    2d82:	push   %ecx
    2d83:	lea    -0x2158(%ebx),%esi
    2d89:	push   %esi
    2d8a:	call   234c <printf@plt>
    2d8f:	add    $0x10,%esp
    2d92:	jmp    2b36 <clioLoadModel+0x19a>
    2d97:	sub    $0x8,%esp
    2d9a:	lea    -0x2252(%ebx),%edi
    2da0:	push   %edi
    2da1:	lea    -0x211c(%ebx),%eax
    2da7:	push   %eax
    2da8:	call   234c <printf@plt>
    2dad:	add    $0x10,%esp
    2db0:	jmp    2b67 <clioLoadModel+0x1cb>
    2db5:	cmpb   $0x0,0x3(%edx)
    2db9:	jne    2a2c <clioLoadModel+0x90>
    2dbf:	sub    $0xc,%esp
    2dc2:	push   0xc(%ebp)
    2dc5:	movb   $0x1,-0x29(%ebp)
    2dc9:	movb   $0x1,-0x11(%ebp)
    2dcd:	call   23fc <clio_load_3DS@plt>
    2dd2:	mov    %eax,-0x10(%ebp)
    2dd5:	mov    -0x28(%ebp),%esi
    2dd8:	add    $0x10,%esp
    2ddb:	mov    (%esi),%al
    2ddd:	jmp    2a44 <clioLoadModel+0xa8>
    2de2:	cmpb   $0x0,0x3(%edx)
    2de6:	jne    2a8c <clioLoadModel+0xf0>
    2dec:	sub    $0xc,%esp
    2def:	push   0xc(%ebp)
    2df2:	movb   $0x1,-0x29(%ebp)
    2df6:	movb   $0x1,-0x11(%ebp)
    2dfa:	call   242c <clio_load_PLY@plt>
    2dff:	mov    %eax,-0x10(%ebp)
    2e02:	mov    -0x28(%ebp),%edi
    2e05:	add    $0x10,%esp
    2e08:	mov    (%edi),%al
    2e0a:	jmp    2aa4 <clioLoadModel+0x108>
    2e0f:	cmpb   $0x0,0x3(%edi)
    2e13:	jne    2a5c <clioLoadModel+0xc0>
    2e19:	sub    $0xc,%esp
    2e1c:	push   0xc(%ebp)
    2e1f:	movb   $0x1,-0x29(%ebp)
    2e23:	movb   $0x1,-0x11(%ebp)
    2e27:	call   221c <clio_load_OBJ@plt>
    2e2c:	mov    %eax,-0x10(%ebp)
    2e2f:	mov    -0x28(%ebp),%edx
    2e32:	add    $0x10,%esp
    2e35:	mov    (%edx),%al
    2e37:	jmp    2a74 <clioLoadModel+0xd8>
    2e3c:	cmpb   $0x0,0x3(%edi)
    2e40:	jne    2abc <clioLoadModel+0x120>
    2e46:	sub    $0x8,%esp
    2e49:	push   0xc(%ebp)
    2e4c:	push   0x8(%ebp)
    2e4f:	movb   $0x1,-0x29(%ebp)
    2e53:	call   257c <clio_load_ZFX@plt>
    2e58:	add    $0x10,%esp
    2e5b:	mov    %eax,-0x18(%ebp)
    2e5e:	jmp    2ad4 <clioLoadModel+0x138>
    2e63:	cmpb   $0x0,0x3(%eax)
    2e67:	jne    2ad4 <clioLoadModel+0x138>
    2e6d:	jmp    2e46 <clioLoadModel+0x4aa>
    2e6f:	cmpb   $0x0,0x3(%edi)
    2e73:	jne    2aa4 <clioLoadModel+0x108>
    2e79:	jmp    2dec <clioLoadModel+0x450>
    2e7e:	cmpb   $0x0,0x3(%edx)
    2e82:	jne    2a74 <clioLoadModel+0xd8>
    2e88:	jmp    2e19 <clioLoadModel+0x47d>
    2e8a:	cmpb   $0x0,0x3(%edi)
    2e8e:	jne    2a44 <clioLoadModel+0xa8>
    2e94:	jmp    2dbf <clioLoadModel+0x423>
    2e99:	sub    $0x8,%esp
    2e9c:	lea    -0x2252(%ebx),%ecx
    2ea2:	push   %ecx
    2ea3:	lea    -0x21ee(%ebx),%esi
    2ea9:	push   %esi
    2eaa:	call   234c <printf@plt>
    2eaf:	add    $0x10,%esp
    2eb2:	jmp    2d66 <clioLoadModel+0x3ca>
    2eb7:	mov    $0x1,%eax
    2ebc:	jmp    2bc5 <clioLoadModel+0x229>
    2ec1:	sub    $0x8,%esp
    2ec4:	lea    -0x2252(%ebx),%edi
    2eca:	push   %edi
    2ecb:	lea    -0x20f4(%ebx),%eax
    2ed1:	push   %eax
    2ed2:	call   234c <printf@plt>
    2ed7:	xor    %eax,%eax
    2ed9:	jmp    2bf7 <clioLoadModel+0x25b>
    2ede:	sub    $0x8,%esp
    2ee1:	lea    -0x2252(%ebx),%edx
    2ee7:	push   %edx
    2ee8:	lea    -0x20a0(%ebx),%eax
    2eee:	jmp    2ed1 <clioLoadModel+0x535>
    2ef0:	sub    $0x8,%esp
    2ef3:	lea    -0x2252(%ebx),%edx
    2ef9:	push   %edx
    2efa:	lea    -0x2074(%ebx),%eax
    2f00:	jmp    2ed1 <clioLoadModel+0x535>
    2f02:	mov    %esi,%esi

00002f04 <clioLoadHeightmap>:
    2f04:	push   %ebp
    2f05:	mov    %esp,%ebp
    2f07:	push   %edi
    2f08:	push   %esi
    2f09:	push   %ebx
    2f0a:	call   2f0f <clioLoadHeightmap+0xb>
    2f0f:	pop    %ebx
    2f10:	add    $0x91d1,%ebx
    2f16:	sub    $0x14,%esp
    2f19:	lea    -0x2244(%ebx),%edi
    2f1f:	push   %edi
    2f20:	lea    -0x21d3(%ebx),%eax
    2f26:	push   %eax
    2f27:	call   234c <printf@plt>
    2f2c:	pop    %ecx
    2f2d:	push   0xc(%ebp)
    2f30:	call   213c <clioLoadImage@plt>
    2f35:	add    $0x10,%esp
    2f38:	test   %eax,%eax
    2f3a:	mov    %eax,%esi
    2f3c:	je     2f65 <clioLoadHeightmap+0x61>
    2f3e:	sub    $0x8,%esp
    2f41:	push   %esi
    2f42:	push   0x8(%ebp)
    2f45:	call   20ec <clio_build_heightmap@plt>
    2f4a:	mov    %eax,%esi
    2f4c:	pop    %eax
    2f4d:	pop    %edx
    2f4e:	push   %edi
    2f4f:	lea    -0x21c5(%ebx),%ecx
    2f55:	push   %ecx
    2f56:	call   234c <printf@plt>
    2f5b:	lea    -0xc(%ebp),%esp
    2f5e:	pop    %ebx
    2f5f:	mov    %esi,%eax
    2f61:	pop    %esi
    2f62:	pop    %edi
    2f63:	leave
    2f64:	ret
    2f65:	sub    $0xc,%esp
    2f68:	lea    -0x204c(%ebx),%edx
    2f6e:	push   %edx
    2f6f:	call   20ac <puts@plt>
    2f74:	add    $0x10,%esp
    2f77:	jmp    2f3e <clioLoadHeightmap+0x3a>
    2f79:	nop
    2f7a:	nop
    2f7b:	nop

00002f7c <clio_new_mesh>:
    2f7c:	push   %ebp
    2f7d:	mov    %esp,%ebp
    2f7f:	push   %ebx
    2f80:	sub    $0x10,%esp
    2f83:	call   2f88 <clio_new_mesh+0xc>
    2f88:	pop    %ebx
    2f89:	add    $0x9158,%ebx
    2f8f:	push   $0x28
    2f91:	call   20cc <malloc@plt>
    2f96:	mov    -0x4(%ebp),%ebx
    2f99:	leave
    2f9a:	ret
    2f9b:	nop

00002f9c <clio_default_mesh>:
    2f9c:	push   %ebp
    2f9d:	mov    %esp,%ebp
    2f9f:	push   %esi
    2fa0:	mov    0x8(%ebp),%esi
    2fa3:	push   %ebx
    2fa4:	xor    %eax,%eax
    2fa6:	call   2fab <clio_default_mesh+0xf>
    2fab:	pop    %ebx
    2fac:	add    $0x9135,%ebx
    2fb2:	test   %esi,%esi
    2fb4:	je     3006 <clio_default_mesh+0x6a>
    2fb6:	sub    $0x10,%esp
    2fb9:	movl   $0xffffffff,(%esi)
    2fbf:	movb   $0x0,0x4(%esi)
    2fc3:	movl   $0xffffffff,0x8(%esi)
    2fca:	movl   $0x0,0xc(%esi)
    2fd1:	movl   $0x0,0x10(%esi)
    2fd8:	movl   $0x0,0x14(%esi)
    2fdf:	movl   $0x0,0x18(%esi)
    2fe6:	movl   $0x0,0x1c(%esi)
    2fed:	movl   $0x0,0x20(%esi)
    2ff4:	call   1e6c <clNewPrimitiveSet@plt>
    2ff9:	mov    %eax,(%esp)
    2ffc:	call   1fac <clDefaultPrimitiveSet@plt>
    3001:	mov    %eax,0x24(%esi)
    3004:	mov    %esi,%eax
    3006:	lea    -0x8(%ebp),%esp
    3009:	pop    %ebx
    300a:	pop    %esi
    300b:	leave
    300c:	ret
    300d:	lea    0x0(%esi),%esi

00003010 <clio_print_mesh>:
    3010:	push   %ebp
    3011:	mov    %esp,%ebp
    3013:	push   %edi
    3014:	push   %esi
    3015:	push   %ebx
    3016:	sub    $0x14,%esp
    3019:	call   301e <clio_print_mesh+0xe>
    301e:	pop    %ebx
    301f:	add    $0x90c2,%ebx
    3025:	mov    0x8(%ebp),%ecx
    3028:	push   (%ecx)
    302a:	lea    -0x2027(%ebx),%eax
    3030:	push   %eax
    3031:	call   234c <printf@plt>
    3036:	mov    0x8(%ebp),%edx
    3039:	add    $0x10,%esp
    303c:	cmpb   $0x0,0x4(%edx)
    3040:	je     3169 <clio_print_mesh+0x159>
    3046:	sub    $0xc,%esp
    3049:	lea    -0x200c(%ebx),%eax
    304f:	push   %eax
    3050:	call   20ac <puts@plt>
    3055:	pop    %eax
    3056:	pop    %edx
    3057:	mov    0x8(%ebp),%edi
    305a:	push   0x8(%edi)
    305d:	lea    -0x1ff3(%ebx),%ecx
    3063:	push   %ecx
    3064:	call   234c <printf@plt>
    3069:	pop    %esi
    306a:	pop    %edi
    306b:	mov    0x8(%ebp),%eax
    306e:	push   0xc(%eax)
    3071:	lea    -0x1fd9(%ebx),%esi
    3077:	push   %esi
    3078:	call   234c <printf@plt>
    307d:	mov    0x8(%ebp),%edx
    3080:	mov    0xc(%edx),%edi
    3083:	xor    %esi,%esi
    3085:	add    $0x10,%esp
    3088:	test   %edi,%edi
    308a:	je     30b2 <clio_print_mesh+0xa2>
    308c:	lea    -0x1fc0(%ebx),%edi
    3092:	mov    %esi,%esi
    3094:	mov    0x8(%ebp),%ecx
    3097:	sub    $0x8,%esp
    309a:	mov    0x10(%ecx),%eax
    309d:	push   (%eax,%esi,4)
    30a0:	push   %edi
    30a1:	call   234c <printf@plt>
    30a6:	inc    %esi
    30a7:	mov    0x8(%ebp),%edx
    30aa:	add    $0x10,%esp
    30ad:	cmp    %esi,0xc(%edx)
    30b0:	ja     3094 <clio_print_mesh+0x84>
    30b2:	sub    $0xc,%esp
    30b5:	push   $0xa
    30b7:	call   202c <putchar@plt>
    30bc:	pop    %eax
    30bd:	pop    %edx
    30be:	mov    0x8(%ebp),%eax
    30c1:	push   0x14(%eax)
    30c4:	lea    -0x1fbb(%ebx),%edi
    30ca:	push   %edi
    30cb:	call   234c <printf@plt>
    30d0:	mov    0x8(%ebp),%edx
    30d3:	mov    0x14(%edx),%esi
    30d6:	xor    %edi,%edi
    30d8:	add    $0x10,%esp
    30db:	test   %esi,%esi
    30dd:	je     3104 <clio_print_mesh+0xf4>
    30df:	xor    %esi,%esi
    30e1:	lea    0x0(%esi),%esi
    30e4:	mov    0x8(%ebp),%edx
    30e7:	mov    0x18(%edx),%eax
    30ea:	sub    $0xc,%esp
    30ed:	add    %esi,%eax
    30ef:	push   %eax
    30f0:	call   206c <clPrintColour@plt>
    30f5:	inc    %edi
    30f6:	mov    0x8(%ebp),%ecx
    30f9:	add    $0x10,%esp
    30fc:	add    $0x10,%esi
    30ff:	cmp    %edi,0x14(%ecx)
    3102:	ja     30e4 <clio_print_mesh+0xd4>
    3104:	sub    $0xc,%esp
    3107:	push   $0xa
    3109:	call   202c <putchar@plt>
    310e:	pop    %ecx
    310f:	pop    %esi
    3110:	mov    0x8(%ebp),%eax
    3113:	push   0x1c(%eax)
    3116:	lea    -0x1fa3(%ebx),%esi
    311c:	push   %esi
    311d:	call   234c <printf@plt>
    3122:	mov    0x8(%ebp),%ecx
    3125:	mov    0x1c(%ecx),%edi
    3128:	xor    %esi,%esi
    312a:	add    $0x10,%esp
    312d:	test   %edi,%edi
    312f:	jne    3178 <clio_print_mesh+0x168>
    3131:	sub    $0xc,%esp
    3134:	push   $0xa
    3136:	call   202c <putchar@plt>
    313b:	lea    -0x1f89(%ebx),%edx
    3141:	mov    %edx,(%esp)
    3144:	call   20ac <puts@plt>
    3149:	pop    %eax
    314a:	mov    0x8(%ebp),%esi
    314d:	push   0x24(%esi)
    3150:	call   214c <clPrintPrimitiveSet@plt>
    3155:	movl   $0xa,(%esp)
    315c:	call   202c <putchar@plt>
    3161:	lea    -0xc(%ebp),%esp
    3164:	pop    %ebx
    3165:	pop    %esi
    3166:	pop    %edi
    3167:	leave
    3168:	ret
    3169:	sub    $0xc,%esp
    316c:	lea    -0x1f76(%ebx),%eax
    3172:	jmp    304f <clio_print_mesh+0x3f>
    3177:	nop
    3178:	mov    0x8(%ebp),%eax
    317b:	mov    0x20(%eax),%ecx
    317e:	sub    $0xc,%esp
    3181:	lea    (%ecx,%esi,8),%edi
    3184:	push   %edi
    3185:	call   244c <clPrintTexCoord@plt>
    318a:	inc    %esi
    318b:	mov    0x8(%ebp),%edx
    318e:	add    $0x10,%esp
    3191:	cmp    %esi,0x1c(%edx)
    3194:	jbe    3131 <clio_print_mesh+0x121>
    3196:	mov    0x8(%ebp),%eax
    3199:	mov    0x20(%eax),%ecx
    319c:	sub    $0xc,%esp
    319f:	lea    (%ecx,%esi,8),%edi
    31a2:	push   %edi
    31a3:	call   244c <clPrintTexCoord@plt>
    31a8:	inc    %esi
    31a9:	mov    0x8(%ebp),%edx
    31ac:	add    $0x10,%esp
    31af:	cmp    %esi,0x1c(%edx)
    31b2:	ja     3178 <clio_print_mesh+0x168>
    31b4:	jmp    3131 <clio_print_mesh+0x121>
    31b9:	lea    0x0(%esi),%esi

000031bc <clio_delete_mesh>:
    31bc:	push   %ebp
    31bd:	mov    %esp,%ebp
    31bf:	push   %esi
    31c0:	push   %ebx
    31c1:	mov    0x8(%ebp),%esi
    31c4:	sub    $0xc,%esp
    31c7:	call   31cc <clio_delete_mesh+0x10>
    31cc:	pop    %ebx
    31cd:	add    $0x8f14,%ebx
    31d3:	push   0x10(%esi)
    31d6:	call   24ac <free@plt>
    31db:	pop    %eax
    31dc:	push   0x18(%esi)
    31df:	call   24ac <free@plt>
    31e4:	pop    %eax
    31e5:	push   0x20(%esi)
    31e8:	call   24ac <free@plt>
    31ed:	pop    %ecx
    31ee:	push   0x24(%esi)
    31f1:	call   1fdc <clDeletePrimitiveSet@plt>
    31f6:	mov    %esi,(%esp)
    31f9:	call   24ac <free@plt>
    31fe:	lea    -0x8(%ebp),%esp
    3201:	pop    %ebx
    3202:	pop    %esi
    3203:	leave
    3204:	ret
    3205:	lea    0x0(%esi),%esi

00003208 <clio_new_model>:
    3208:	push   %ebp
    3209:	mov    %esp,%ebp
    320b:	push   %ebx
    320c:	sub    $0x10,%esp
    320f:	call   3214 <clio_new_model+0xc>
    3214:	pop    %ebx
    3215:	add    $0x8ecc,%ebx
    321b:	push   $0x2c
    321d:	call   20cc <malloc@plt>
    3222:	mov    -0x4(%ebp),%ebx
    3225:	leave
    3226:	ret
    3227:	nop

00003228 <clio_default_model>:
    3228:	push   %ebp
    3229:	mov    %esp,%ebp
    322b:	mov    0x8(%ebp),%eax
    322e:	xor    %edx,%edx
    3230:	test   %eax,%eax
    3232:	je     3282 <clio_default_model+0x5a>
    3234:	movl   $0x0,(%eax)
    323a:	movl   $0x0,0x24(%eax)
    3241:	movl   $0x0,0x8(%eax)
    3248:	movl   $0x0,0x1c(%eax)
    324f:	movl   $0x0,0x4(%eax)
    3256:	movl   $0x0,0xc(%eax)
    325d:	movl   $0x0,0x28(%eax)
    3264:	movl   $0x0,0x14(%eax)
    326b:	movl   $0x0,0x10(%eax)
    3272:	movl   $0x0,0x18(%eax)
    3279:	movl   $0x0,0x20(%eax)
    3280:	mov    %eax,%edx
    3282:	mov    %edx,%eax
    3284:	leave
    3285:	ret
    3286:	mov    %esi,%esi

00003288 <clio_print_model>:
    3288:	push   %ebp
    3289:	mov    %esp,%ebp
    328b:	push   %edi
    328c:	push   %esi
    328d:	push   %ebx
    328e:	sub    $0x14,%esp
    3291:	call   3296 <clio_print_model+0xe>
    3296:	pop    %ebx
    3297:	add    $0x8e4a,%ebx
    329d:	mov    0x8(%ebp),%edi
    32a0:	push   (%edi)
    32a2:	lea    -0x1f5c(%ebx),%edx
    32a8:	push   %edx
    32a9:	movl   $0x0,-0x10(%ebp)
    32b0:	call   234c <printf@plt>
    32b5:	pop    %eax
    32b6:	pop    %edx
    32b7:	push   0x24(%edi)
    32ba:	lea    -0x1f42(%ebx),%eax
    32c0:	push   %eax
    32c1:	call   234c <printf@plt>
    32c6:	pop    %ecx
    32c7:	pop    %esi
    32c8:	push   0x8(%edi)
    32cb:	lea    -0x1f2a(%ebx),%esi
    32d1:	push   %esi
    32d2:	call   234c <printf@plt>
    32d7:	pop    %eax
    32d8:	pop    %edx
    32d9:	push   0x1c(%edi)
    32dc:	lea    -0x1f0f(%ebx),%ecx
    32e2:	push   %ecx
    32e3:	call   234c <printf@plt>
    32e8:	lea    -0x1ef5(%ebx),%edx
    32ee:	mov    %edx,(%esp)
    32f1:	call   20ac <puts@plt>
    32f6:	mov    (%edi),%eax
    32f8:	add    $0x10,%esp
    32fb:	test   %eax,%eax
    32fd:	je     3322 <clio_print_model+0x9a>
    32ff:	xor    %esi,%esi
    3301:	lea    0x0(%esi),%esi
    3304:	mov    0x4(%edi),%eax
    3307:	sub    $0xc,%esp
    330a:	add    %esi,%eax
    330c:	push   %eax
    330d:	call   227c <clPrintVertex@plt>
    3312:	incl   -0x10(%ebp)
    3315:	mov    -0x10(%ebp),%ecx
    3318:	add    $0x10,%esp
    331b:	add    $0xc,%esi
    331e:	cmp    %ecx,(%edi)
    3320:	ja     3304 <clio_print_model+0x7c>
    3322:	sub    $0xc,%esp
    3325:	lea    -0x1ee5(%ebx),%esi
    332b:	push   %esi
    332c:	call   20ac <puts@plt>
    3331:	mov    0x8(%edi),%edx
    3334:	xor    %esi,%esi
    3336:	add    $0x10,%esp
    3339:	test   %edx,%edx
    333b:	jne    3418 <clio_print_model+0x190>
    3341:	sub    $0xc,%esp
    3344:	lea    -0x1ed4(%ebx),%edx
    334a:	push   %edx
    334b:	call   20ac <puts@plt>
    3350:	mov    0x24(%edi),%eax
    3353:	xor    %esi,%esi
    3355:	add    $0x10,%esp
    3358:	test   %eax,%eax
    335a:	jne    3450 <clio_print_model+0x1c8>
    3360:	sub    $0xc,%esp
    3363:	lea    -0x1e08(%ebx),%esi
    3369:	push   %esi
    336a:	call   20ac <puts@plt>
    336f:	mov    0x8(%edi),%eax
    3372:	xor    %esi,%esi
    3374:	add    $0x10,%esp
    3377:	test   %eax,%eax
    3379:	je     339e <clio_print_model+0x116>
    337b:	lea    -0x1fc0(%ebx),%edx
    3381:	mov    %edx,-0x18(%ebp)
    3384:	sub    $0x8,%esp
    3387:	mov    0x14(%edi),%ecx
    338a:	push   (%ecx,%esi,4)
    338d:	push   -0x18(%ebp)
    3390:	inc    %esi
    3391:	call   234c <printf@plt>
    3396:	add    $0x10,%esp
    3399:	cmp    %esi,0x8(%edi)
    339c:	ja     3384 <clio_print_model+0xfc>
    339e:	sub    $0xc,%esp
    33a1:	push   $0xa
    33a3:	lea    -0x1ec6(%ebx),%esi
    33a9:	call   202c <putchar@plt>
    33ae:	mov    %esi,(%esp)
    33b1:	call   20ac <puts@plt>
    33b6:	mov    0x8(%edi),%eax
    33b9:	xor    %esi,%esi
    33bb:	add    $0x10,%esp
    33be:	test   %eax,%eax
    33c0:	je     33e6 <clio_print_model+0x15e>
    33c2:	lea    -0x1eb0(%ebx),%edx
    33c8:	mov    %edx,-0x14(%ebp)
    33cb:	nop
    33cc:	sub    $0x8,%esp
    33cf:	mov    0x10(%edi),%ecx
    33d2:	push   (%ecx,%esi,4)
    33d5:	push   -0x14(%ebp)
    33d8:	inc    %esi
    33d9:	call   234c <printf@plt>
    33de:	add    $0x10,%esp
    33e1:	cmp    %esi,0x8(%edi)
    33e4:	ja     33cc <clio_print_model+0x144>
    33e6:	sub    $0xc,%esp
    33e9:	push   $0xa
    33eb:	call   202c <putchar@plt>
    33f0:	pop    %eax
    33f1:	pop    %edx
    33f2:	push   0x18(%edi)
    33f5:	lea    -0x1eab(%ebx),%esi
    33fb:	push   %esi
    33fc:	call   234c <printf@plt>
    3401:	mov    0x1c(%edi),%eax
    3404:	xor    %esi,%esi
    3406:	add    $0x10,%esp
    3409:	test   %eax,%eax
    340b:	jne    3488 <clio_print_model+0x200>
    340d:	lea    -0xc(%ebp),%esp
    3410:	pop    %ebx
    3411:	pop    %esi
    3412:	pop    %edi
    3413:	leave
    3414:	ret
    3415:	lea    0x0(%esi),%esi
    3418:	sub    $0xc,%esp
    341b:	mov    0xc(%edi),%ecx
    341e:	push   (%ecx,%esi,4)
    3421:	inc    %esi
    3422:	call   21bc <clPrintMaterial@plt>
    3427:	add    $0x10,%esp
    342a:	cmp    %esi,0x8(%edi)
    342d:	jbe    3341 <clio_print_model+0xb9>
    3433:	sub    $0xc,%esp
    3436:	mov    0xc(%edi),%ecx
    3439:	push   (%ecx,%esi,4)
    343c:	inc    %esi
    343d:	call   21bc <clPrintMaterial@plt>
    3442:	add    $0x10,%esp
    3445:	cmp    %esi,0x8(%edi)
    3448:	ja     3418 <clio_print_model+0x190>
    344a:	jmp    3341 <clio_print_model+0xb9>
    344f:	nop
    3450:	sub    $0xc,%esp
    3453:	mov    0x28(%edi),%ecx
    3456:	push   (%ecx,%esi,4)
    3459:	inc    %esi
    345a:	call   1e1c <clio_print_mesh@plt>
    345f:	add    $0x10,%esp
    3462:	cmp    %esi,0x24(%edi)
    3465:	jbe    3360 <clio_print_model+0xd8>
    346b:	sub    $0xc,%esp
    346e:	mov    0x28(%edi),%ecx
    3471:	push   (%ecx,%esi,4)
    3474:	inc    %esi
    3475:	call   1e1c <clio_print_mesh@plt>
    347a:	add    $0x10,%esp
    347d:	cmp    %esi,0x24(%edi)
    3480:	ja     3450 <clio_print_model+0x1c8>
    3482:	jmp    3360 <clio_print_model+0xd8>
    3487:	nop
    3488:	sub    $0xc,%esp
    348b:	mov    0x20(%edi),%edx
    348e:	push   (%edx,%esi,4)
    3491:	inc    %esi
    3492:	call   20ac <puts@plt>
    3497:	add    $0x10,%esp
    349a:	cmp    %esi,0x1c(%edi)
    349d:	jbe    340d <clio_print_model+0x185>
    34a3:	sub    $0xc,%esp
    34a6:	mov    0x20(%edi),%edx
    34a9:	push   (%edx,%esi,4)
    34ac:	inc    %esi
    34ad:	call   20ac <puts@plt>
    34b2:	add    $0x10,%esp
    34b5:	cmp    %esi,0x1c(%edi)
    34b8:	ja     3488 <clio_print_model+0x200>
    34ba:	jmp    340d <clio_print_model+0x185>
    34bf:	nop

000034c0 <clio_delete_model>:
    34c0:	push   %ebp
    34c1:	mov    %esp,%ebp
    34c3:	push   %edi
    34c4:	push   %esi
    34c5:	push   %ebx
    34c6:	sub    $0x18,%esp
    34c9:	mov    0x8(%ebp),%edi
    34cc:	call   34d1 <clio_delete_model+0x11>
    34d1:	pop    %ebx
    34d2:	add    $0x8c0f,%ebx
    34d8:	push   0x4(%edi)
    34db:	call   24ac <free@plt>
    34e0:	mov    0x8(%edi),%eax
    34e3:	xor    %esi,%esi
    34e5:	add    $0x10,%esp
    34e8:	test   %eax,%eax
    34ea:	jne    3570 <clio_delete_model+0xb0>
    34f0:	sub    $0xc,%esp
    34f3:	push   0xc(%edi)
    34f6:	call   24ac <free@plt>
    34fb:	mov    0x24(%edi),%ecx
    34fe:	xor    %esi,%esi
    3500:	add    $0x10,%esp
    3503:	test   %ecx,%ecx
    3505:	jne    35a8 <clio_delete_model+0xe8>
    350b:	sub    $0xc,%esp
    350e:	push   0x28(%edi)
    3511:	call   24ac <free@plt>
    3516:	pop    %eax
    3517:	push   0x14(%edi)
    351a:	call   24ac <free@plt>
    351f:	mov    0x8(%edi),%edx
    3522:	xor    %esi,%esi
    3524:	add    $0x10,%esp
    3527:	test   %edx,%edx
    3529:	jne    35e0 <clio_delete_model+0x120>
    352f:	sub    $0xc,%esp
    3532:	push   0x10(%edi)
    3535:	call   24ac <free@plt>
    353a:	pop    %esi
    353b:	push   0x18(%edi)
    353e:	call   24ac <free@plt>
    3543:	mov    0x1c(%edi),%eax
    3546:	xor    %esi,%esi
    3548:	add    $0x10,%esp
    354b:	test   %eax,%eax
    354d:	jne    3618 <clio_delete_model+0x158>
    3553:	sub    $0xc,%esp
    3556:	push   0x20(%edi)
    3559:	call   24ac <free@plt>
    355e:	mov    %edi,(%esp)
    3561:	call   24ac <free@plt>
    3566:	lea    -0xc(%ebp),%esp
    3569:	pop    %ebx
    356a:	pop    %esi
    356b:	pop    %edi
    356c:	leave
    356d:	ret
    356e:	mov    %esi,%esi
    3570:	sub    $0xc,%esp
    3573:	mov    0xc(%edi),%edx
    3576:	push   (%edx,%esi,4)
    3579:	inc    %esi
    357a:	call   233c <clDeleteMaterial@plt>
    357f:	add    $0x10,%esp
    3582:	cmp    %esi,0x8(%edi)
    3585:	jbe    34f0 <clio_delete_model+0x30>
    358b:	sub    $0xc,%esp
    358e:	mov    0xc(%edi),%edx
    3591:	push   (%edx,%esi,4)
    3594:	inc    %esi
    3595:	call   233c <clDeleteMaterial@plt>
    359a:	add    $0x10,%esp
    359d:	cmp    %esi,0x8(%edi)
    35a0:	ja     3570 <clio_delete_model+0xb0>
    35a2:	jmp    34f0 <clio_delete_model+0x30>
    35a7:	nop
    35a8:	sub    $0xc,%esp
    35ab:	mov    0x28(%edi),%eax
    35ae:	push   (%eax,%esi,4)
    35b1:	inc    %esi
    35b2:	call   232c <clio_delete_mesh@plt>
    35b7:	add    $0x10,%esp
    35ba:	cmp    %esi,0x24(%edi)
    35bd:	jbe    350b <clio_delete_model+0x4b>
    35c3:	sub    $0xc,%esp
    35c6:	mov    0x28(%edi),%eax
    35c9:	push   (%eax,%esi,4)
    35cc:	inc    %esi
    35cd:	call   232c <clio_delete_mesh@plt>
    35d2:	add    $0x10,%esp
    35d5:	cmp    %esi,0x24(%edi)
    35d8:	ja     35a8 <clio_delete_model+0xe8>
    35da:	jmp    350b <clio_delete_model+0x4b>
    35df:	nop
    35e0:	sub    $0xc,%esp
    35e3:	mov    0x10(%edi),%ecx
    35e6:	push   (%ecx,%esi,4)
    35e9:	inc    %esi
    35ea:	call   24ac <free@plt>
    35ef:	add    $0x10,%esp
    35f2:	cmp    %esi,0x8(%edi)
    35f5:	jbe    352f <clio_delete_model+0x6f>
    35fb:	sub    $0xc,%esp
    35fe:	mov    0x10(%edi),%ecx
    3601:	push   (%ecx,%esi,4)
    3604:	inc    %esi
    3605:	call   24ac <free@plt>
    360a:	add    $0x10,%esp
    360d:	cmp    %esi,0x8(%edi)
    3610:	ja     35e0 <clio_delete_model+0x120>
    3612:	jmp    352f <clio_delete_model+0x6f>
    3617:	nop
    3618:	sub    $0xc,%esp
    361b:	mov    0x20(%edi),%edx
    361e:	push   (%edx,%esi,4)
    3621:	inc    %esi
    3622:	call   24ac <free@plt>
    3627:	add    $0x10,%esp
    362a:	cmp    %esi,0x1c(%edi)
    362d:	jbe    3553 <clio_delete_model+0x93>
    3633:	sub    $0xc,%esp
    3636:	mov    0x20(%edi),%edx
    3639:	push   (%edx,%esi,4)
    363c:	inc    %esi
    363d:	call   24ac <free@plt>
    3642:	add    $0x10,%esp
    3645:	cmp    %esi,0x1c(%edi)
    3648:	ja     3618 <clio_delete_model+0x158>
    364a:	jmp    3553 <clio_delete_model+0x93>
    364f:	nop

00003650 <cliomodel_add_cliomesh>:
    3650:	push   %ebp
    3651:	mov    %esp,%ebp
    3653:	push   %esi
    3654:	push   %ebx
    3655:	mov    0x8(%ebp),%esi
    3658:	mov    0x24(%esi),%eax
    365b:	inc    %eax
    365c:	mov    %eax,0x24(%esi)
    365f:	sub    $0x8,%esp
    3662:	shl    $0x2,%eax
    3665:	push   %eax
    3666:	push   0x28(%esi)
    3669:	call   366e <cliomodel_add_cliomesh+0x1e>
    366e:	pop    %ebx
    366f:	add    $0x8a72,%ebx
    3675:	call   22fc <realloc@plt>
    367a:	mov    0x24(%esi),%ecx
    367d:	mov    0xc(%ebp),%edx
    3680:	mov    %eax,0x28(%esi)
    3683:	mov    %edx,-0x4(%eax,%ecx,4)
    3687:	lea    -0x8(%ebp),%esp
    368a:	pop    %ebx
    368b:	pop    %esi
    368c:	leave
    368d:	ret
    368e:	mov    %esi,%esi

00003690 <cliomodel_add_material>:
    3690:	push   %ebp
    3691:	mov    %esp,%ebp
    3693:	push   %esi
    3694:	push   %ebx
    3695:	mov    0x8(%ebp),%esi
    3698:	mov    0x8(%esi),%eax
    369b:	mov    0xc(%esi),%edx
    369e:	inc    %eax
    369f:	call   36a4 <cliomodel_add_material+0x14>
    36a4:	pop    %ebx
    36a5:	add    $0x8a3c,%ebx
    36ab:	test   %edx,%edx
    36ad:	mov    %eax,0x8(%esi)
    36b0:	je     372c <cliomodel_add_material+0x9c>
    36b2:	sub    $0x8,%esp
    36b5:	shl    $0x2,%eax
    36b8:	push   %eax
    36b9:	push   %edx
    36ba:	call   22fc <realloc@plt>
    36bf:	mov    %eax,%edx
    36c1:	mov    %eax,0xc(%esi)
    36c4:	mov    0x8(%esi),%ecx
    36c7:	mov    0xc(%ebp),%eax
    36ca:	mov    %eax,-0x4(%edx,%ecx,4)
    36ce:	mov    0x10(%esi),%edx
    36d1:	add    $0x10,%esp
    36d4:	test   %edx,%edx
    36d6:	je     374f <cliomodel_add_material+0xbf>
    36d8:	sub    $0x8,%esp
    36db:	lea    0x0(,%ecx,4),%eax
    36e2:	push   %eax
    36e3:	push   %edx
    36e4:	call   22fc <realloc@plt>
    36e9:	mov    %eax,%edx
    36eb:	mov    %eax,0x10(%esi)
    36ee:	mov    0x8(%esi),%ecx
    36f1:	mov    0x10(%ebp),%eax
    36f4:	mov    %eax,-0x4(%edx,%ecx,4)
    36f8:	mov    0x14(%esi),%edx
    36fb:	add    $0x10,%esp
    36fe:	test   %edx,%edx
    3700:	je     3772 <cliomodel_add_material+0xe2>
    3702:	sub    $0x8,%esp
    3705:	lea    0x0(,%ecx,4),%eax
    370c:	push   %eax
    370d:	push   %edx
    370e:	call   22fc <realloc@plt>
    3713:	mov    %eax,0x14(%esi)
    3716:	mov    0x8(%esi),%edx
    3719:	mov    0x14(%ebp),%esi
    371c:	mov    %esi,-0x4(%eax,%edx,4)
    3720:	add    $0x10,%esp
    3723:	lea    -0x8(%ebp),%esp
    3726:	pop    %ebx
    3727:	pop    %esi
    3728:	leave
    3729:	ret
    372a:	mov    %esi,%esi
    372c:	sub    $0xc,%esp
    372f:	push   $0x4c
    3731:	call   20cc <malloc@plt>
    3736:	mov    %eax,%edx
    3738:	mov    %eax,0xc(%esi)
    373b:	mov    0x8(%esi),%ecx
    373e:	mov    0xc(%ebp),%eax
    3741:	mov    %eax,-0x4(%edx,%ecx,4)
    3745:	mov    0x10(%esi),%edx
    3748:	add    $0x10,%esp
    374b:	test   %edx,%edx
    374d:	jne    36d8 <cliomodel_add_material+0x48>
    374f:	sub    $0xc,%esp
    3752:	push   $0x4
    3754:	call   20cc <malloc@plt>
    3759:	mov    %eax,%edx
    375b:	mov    %eax,0x10(%esi)
    375e:	mov    0x8(%esi),%ecx
    3761:	mov    0x10(%ebp),%eax
    3764:	mov    %eax,-0x4(%edx,%ecx,4)
    3768:	mov    0x14(%esi),%edx
    376b:	add    $0x10,%esp
    376e:	test   %edx,%edx
    3770:	jne    3702 <cliomodel_add_material+0x72>
    3772:	sub    $0xc,%esp
    3775:	push   $0x4
    3777:	call   20cc <malloc@plt>
    377c:	mov    %eax,0x14(%esi)
    377f:	mov    0x8(%esi),%edx
    3782:	mov    0x14(%ebp),%esi
    3785:	mov    %esi,-0x4(%eax,%edx,4)
    3789:	add    $0x10,%esp
    378c:	lea    -0x8(%ebp),%esp
    378f:	pop    %ebx
    3790:	pop    %esi
    3791:	leave
    3792:	ret
    3793:	nop

00003794 <clio_peek_char>:
    3794:	push   %ebp
    3795:	mov    %esp,%ebp
    3797:	push   %edi
    3798:	push   %esi
    3799:	push   %ebx
    379a:	sub    $0x18,%esp
    379d:	call   37a2 <clio_peek_char+0xe>
    37a2:	pop    %ebx
    37a3:	add    $0x893e,%ebx
    37a9:	push   0x8(%ebp)
    37ac:	call   207c <ftell@plt>
    37b1:	mov    %eax,%esi
    37b3:	pop    %eax
    37b4:	push   0x8(%ebp)
    37b7:	call   1e3c <fgetc@plt>
    37bc:	add    $0xc,%esp
    37bf:	push   $0x0
    37c1:	push   %esi
    37c2:	push   0x8(%ebp)
    37c5:	mov    %eax,%edi
    37c7:	call   220c <fseek@plt>
    37cc:	lea    -0xc(%ebp),%esp
    37cf:	mov    %edi,%eax
    37d1:	pop    %ebx
    37d2:	movsbl %al,%edi
    37d5:	pop    %esi
    37d6:	mov    %edi,%eax
    37d8:	pop    %edi
    37d9:	leave
    37da:	ret
    37db:	nop

000037dc <clio_get_file_string>:
    37dc:	push   %ebp
    37dd:	mov    %esp,%ebp
    37df:	push   %edi
    37e0:	push   %esi
    37e1:	push   %ebx
    37e2:	sub    $0xc,%esp
    37e5:	lea    -0xd(%ebp),%eax
    37e8:	call   37ed <clio_get_file_string+0x11>
    37ed:	pop    %ebx
    37ee:	add    $0x88f3,%ebx
    37f4:	mov    0x8(%ebp),%edi
    37f7:	xor    %esi,%esi
    37f9:	movb   $0x61,-0xd(%ebp)
    37fd:	mov    %eax,-0x14(%ebp)
    3800:	jmp    380c <clio_get_file_string+0x30>
    3802:	mov    %esi,%esi
    3804:	cmp    $0x95,%esi
    380a:	jg     3829 <clio_get_file_string+0x4d>
    380c:	push   0xc(%ebp)
    380f:	push   $0x1
    3811:	push   $0x1
    3813:	push   -0x14(%ebp)
    3816:	call   210c <fread@plt>
    381b:	mov    -0xd(%ebp),%dl
    381e:	mov    %dl,(%edi,%esi,1)
    3821:	add    $0x10,%esp
    3824:	inc    %esi
    3825:	test   %dl,%dl
    3827:	jne    3804 <clio_get_file_string+0x28>
    3829:	lea    -0xc(%ebp),%esp
    382c:	pop    %ebx
    382d:	pop    %esi
    382e:	mov    %edi,%eax
    3830:	pop    %edi
    3831:	leave
    3832:	ret
    3833:	nop

00003834 <clio_fgets>:
    3834:	push   %ebp
    3835:	mov    %esp,%ebp
    3837:	push   %edi
    3838:	push   %esi
    3839:	push   %ebx
    383a:	sub    $0xc,%esp
    383d:	lea    -0xd(%ebp),%eax
    3840:	call   3845 <clio_fgets+0x11>
    3845:	pop    %ebx
    3846:	add    $0x889b,%ebx
    384c:	mov    0x8(%ebp),%edi
    384f:	xor    %esi,%esi
    3851:	movb   $0x61,-0xd(%ebp)
    3855:	mov    %eax,-0x14(%ebp)
    3858:	jmp    3873 <clio_fgets+0x3f>
    385a:	mov    %esi,%esi
    385c:	mov    -0xd(%ebp),%al
    385f:	cmp    $0xa,%al
    3861:	je     38bb <clio_fgets+0x87>
    3863:	cmp    $0xd,%al
    3865:	je     3897 <clio_fgets+0x63>
    3867:	mov    %al,(%edi,%esi,1)
    386a:	inc    %esi
    386b:	cmp    $0x94,%esi
    3871:	jg     3889 <clio_fgets+0x55>
    3873:	push   0xc(%ebp)
    3876:	push   $0x1
    3878:	push   $0x1
    387a:	push   -0x14(%ebp)
    387d:	call   210c <fread@plt>
    3882:	add    $0x10,%esp
    3885:	test   %eax,%eax
    3887:	jne    385c <clio_fgets+0x28>
    3889:	movb   $0x0,(%edi,%esi,1)
    388d:	lea    -0xc(%ebp),%esp
    3890:	pop    %ebx
    3891:	pop    %esi
    3892:	mov    %edi,%eax
    3894:	pop    %edi
    3895:	leave
    3896:	ret
    3897:	sub    $0xc,%esp
    389a:	push   0xc(%ebp)
    389d:	call   22dc <clio_peek_char@plt>
    38a2:	add    $0x10,%esp
    38a5:	cmp    $0xa,%al
    38a7:	jne    38bb <clio_fgets+0x87>
    38a9:	push   0xc(%ebp)
    38ac:	push   $0x1
    38ae:	push   $0x1
    38b0:	push   -0x14(%ebp)
    38b3:	call   210c <fread@plt>
    38b8:	add    $0x10,%esp
    38bb:	movb   $0xa,(%edi,%esi,1)
    38bf:	inc    %esi
    38c0:	movb   $0x0,(%edi,%esi,1)
    38c4:	lea    -0xc(%ebp),%esp
    38c7:	pop    %ebx
    38c8:	pop    %esi
    38c9:	mov    %edi,%eax
    38cb:	pop    %edi
    38cc:	leave
    38cd:	ret
    38ce:	mov    %esi,%esi

000038d0 <clio_get_8_bits_big_endian>:
    38d0:	push   %ebp
    38d1:	mov    %esp,%ebp
    38d3:	push   %ebx
    38d4:	push   %eax
    38d5:	push   0x8(%ebp)
    38d8:	push   $0x1
    38da:	push   $0x1
    38dc:	call   38e1 <clio_get_8_bits_big_endian+0x11>
    38e1:	pop    %ebx
    38e2:	add    $0x87ff,%ebx
    38e8:	push   0xc(%ebp)
    38eb:	call   210c <fread@plt>
    38f0:	mov    -0x4(%ebp),%ebx
    38f3:	leave
    38f4:	ret
    38f5:	lea    0x0(%esi),%esi

000038f8 <clio_get_16_bits_big_endian>:
    38f8:	push   %ebp
    38f9:	mov    %esp,%ebp
    38fb:	push   %ebx
    38fc:	sub    $0x14,%esp
    38ff:	push   0x8(%ebp)
    3902:	push   $0x1
    3904:	lea    -0x6(%ebp),%ecx
    3907:	push   $0x2
    3909:	push   %ecx
    390a:	call   390f <clio_get_16_bits_big_endian+0x17>
    390f:	pop    %ebx
    3910:	add    $0x87d1,%ebx
    3916:	movw   $0x0,-0x6(%ebp)
    391c:	call   210c <fread@plt>
    3921:	mov    -0x6(%ebp),%dx
    3925:	mov    %dx,-0x8(%ebp)
    3929:	mov    -0x7(%ebp),%al
    392c:	mov    -0x8(%ebp),%cl
    392f:	mov    %al,-0xa(%ebp)
    3932:	mov    %cl,-0x9(%ebp)
    3935:	mov    -0xa(%ebp),%dx
    3939:	mov    0xc(%ebp),%eax
    393c:	mov    %dx,(%eax)
    393f:	mov    -0x4(%ebp),%ebx
    3942:	leave
    3943:	ret

00003944 <clio_get_16_bits_little_endian>:
    3944:	push   %ebp
    3945:	mov    %esp,%ebp
    3947:	push   %ebx
    3948:	push   %edx
    3949:	push   0x8(%ebp)
    394c:	push   $0x1
    394e:	push   $0x2
    3950:	call   3955 <clio_get_16_bits_little_endian+0x11>
    3955:	pop    %ebx
    3956:	add    $0x878b,%ebx
    395c:	push   0xc(%ebp)
    395f:	call   210c <fread@plt>
    3964:	mov    -0x4(%ebp),%ebx
    3967:	leave
    3968:	ret
    3969:	lea    0x0(%esi),%esi

0000396c <clio_get_32_bits_little_endian>:
    396c:	push   %ebp
    396d:	mov    %esp,%ebp
    396f:	push   %ebx
    3970:	push   %ecx
    3971:	push   0x8(%ebp)
    3974:	push   $0x1
    3976:	push   $0x4
    3978:	call   397d <clio_get_32_bits_little_endian+0x11>
    397d:	pop    %ebx
    397e:	add    $0x8763,%ebx
    3984:	push   0xc(%ebp)
    3987:	call   210c <fread@plt>
    398c:	mov    -0x4(%ebp),%ebx
    398f:	leave
    3990:	ret
    3991:	lea    0x0(%esi),%esi

00003994 <clio_get_32_bits_big_endian>:
    3994:	push   %ebp
    3995:	mov    %esp,%ebp
    3997:	push   %ebx
    3998:	sub    $0x14,%esp
    399b:	push   0x8(%ebp)
    399e:	push   $0x1
    39a0:	lea    -0x8(%ebp),%edx
    39a3:	push   $0x4
    39a5:	push   %edx
    39a6:	call   39ab <clio_get_32_bits_big_endian+0x17>
    39ab:	pop    %ebx
    39ac:	add    $0x8735,%ebx
    39b2:	movl   $0x0,-0x8(%ebp)
    39b9:	call   210c <fread@plt>
    39be:	mov    -0x8(%ebp),%eax
    39c1:	mov    %eax,-0xc(%ebp)
    39c4:	mov    -0x9(%ebp),%cl
    39c7:	mov    %cl,-0x10(%ebp)
    39ca:	mov    -0xa(%ebp),%dl
    39cd:	mov    -0xb(%ebp),%al
    39d0:	mov    -0xc(%ebp),%cl
    39d3:	mov    %al,-0xe(%ebp)
    39d6:	mov    %dl,-0xf(%ebp)
    39d9:	mov    %cl,-0xd(%ebp)
    39dc:	mov    -0x10(%ebp),%edx
    39df:	mov    0xc(%ebp),%eax
    39e2:	mov    %edx,(%eax)
    39e4:	mov    -0x4(%ebp),%ebx
    39e7:	leave
    39e8:	ret
    39e9:	lea    0x0(%esi),%esi

000039ec <clio_string_substring>:
    39ec:	push   %ebp
    39ed:	mov    %esp,%ebp
    39ef:	push   %edi
    39f0:	push   %esi
    39f1:	push   %ebx
    39f2:	sub    $0xc,%esp
    39f5:	mov    0x8(%ebp),%esi
    39f8:	call   39fd <clio_string_substring+0x11>
    39fd:	pop    %ebx
    39fe:	add    $0x86e3,%ebx
    3a04:	xor    %eax,%eax
    3a06:	test   %esi,%esi
    3a08:	mov    0xc(%ebp),%edi
    3a0b:	mov    0x10(%ebp),%edx
    3a0e:	je     3a45 <clio_string_substring+0x59>
    3a10:	mov    %edx,%esi
    3a12:	sub    %edi,%esi
    3a14:	mov    %esi,%eax
    3a16:	inc    %eax
    3a17:	mov    %eax,-0x10(%ebp)
    3a1a:	je     3a50 <clio_string_substring+0x64>
    3a1c:	lea    0x2(%esi),%edx
    3a1f:	sub    $0xc,%esp
    3a22:	push   %edx
    3a23:	call   20cc <malloc@plt>
    3a28:	mov    %eax,%esi
    3a2a:	add    $0xc,%esp
    3a2d:	mov    0x8(%ebp),%eax
    3a30:	push   -0x10(%ebp)
    3a33:	add    %edi,%eax
    3a35:	push   %eax
    3a36:	push   %esi
    3a37:	call   24fc <strncpy@plt>
    3a3c:	mov    -0x10(%ebp),%edi
    3a3f:	movb   $0x0,(%esi,%edi,1)
    3a43:	mov    %esi,%eax
    3a45:	lea    -0xc(%ebp),%esp
    3a48:	pop    %ebx
    3a49:	pop    %esi
    3a4a:	pop    %edi
    3a4b:	leave
    3a4c:	ret
    3a4d:	lea    0x0(%esi),%esi
    3a50:	sub    $0xc,%esp
    3a53:	push   %edx
    3a54:	push   %edi
    3a55:	push   $0x0
    3a57:	lea    -0x1d83(%ebx),%ecx
    3a5d:	push   %ecx
    3a5e:	lea    -0x1de8(%ebx),%edx
    3a64:	push   %edx
    3a65:	call   234c <printf@plt>
    3a6a:	add    $0x20,%esp
    3a6d:	jmp    3a1c <clio_string_substring+0x30>
    3a6f:	nop

00003a70 <clio_string_duplicate>:
    3a70:	push   %ebp
    3a71:	mov    %esp,%ebp
    3a73:	push   %edi
    3a74:	push   %esi
    3a75:	push   %ebx
    3a76:	sub    $0xc,%esp
    3a79:	mov    0x8(%ebp),%edi
    3a7c:	call   3a81 <clio_string_duplicate+0x11>
    3a81:	pop    %ebx
    3a82:	add    $0x865f,%ebx
    3a88:	xor    %eax,%eax
    3a8a:	test   %edi,%edi
    3a8c:	je     3abc <clio_string_duplicate+0x4c>
    3a8e:	cld
    3a8f:	mov    0x8(%ebp),%edi
    3a92:	mov    $0xffffffff,%ecx
    3a97:	repnz scas %es:(%edi),%al
    3a99:	not    %ecx
    3a9b:	sub    $0xc,%esp
    3a9e:	push   %ecx
    3a9f:	lea    -0x1(%ecx),%edi
    3aa2:	call   20cc <malloc@plt>
    3aa7:	add    $0xc,%esp
    3aaa:	push   %edi
    3aab:	push   0x8(%ebp)
    3aae:	mov    %eax,%esi
    3ab0:	push   %eax
    3ab1:	call   24fc <strncpy@plt>
    3ab6:	movb   $0x0,(%esi,%edi,1)
    3aba:	mov    %esi,%eax
    3abc:	lea    -0xc(%ebp),%esp
    3abf:	pop    %ebx
    3ac0:	pop    %esi
    3ac1:	pop    %edi
    3ac2:	leave
    3ac3:	ret

00003ac4 <clio_translate_model>:
    3ac4:	push   %ebp
    3ac5:	mov    %esp,%ebp
    3ac7:	push   %edi
    3ac8:	push   %esi
    3ac9:	push   %ebx
    3aca:	sub    $0x38,%esp
    3acd:	call   3ad2 <clio_translate_model+0xe>
    3ad2:	pop    %ebx
    3ad3:	add    $0x860e,%ebx
    3ad9:	push   $0x1
    3adb:	movl   $0x0,-0x18(%ebp)
    3ae2:	call   1eec <clioIsEnabled@plt>
    3ae7:	add    $0x10,%esp
    3aea:	test   %al,%al
    3aec:	jne    3f8d <clio_translate_model+0x4c9>
    3af2:	sub    $0x10,%esp
    3af5:	call   222c <clNewModel@plt>
    3afa:	mov    %eax,(%esp)
    3afd:	call   260c <clDefaultModel@plt>
    3b02:	mov    %eax,-0x1c(%ebp)
    3b05:	movl   $0x1,(%esp)
    3b0c:	call   1eec <clioIsEnabled@plt>
    3b11:	add    $0x10,%esp
    3b14:	test   %al,%al
    3b16:	jne    3f6b <clio_translate_model+0x4a7>
    3b1c:	mov    0xc(%ebp),%edx
    3b1f:	mov    0x8(%edx),%eax
    3b22:	sub    $0xc,%esp
    3b25:	shl    $0x2,%eax
    3b28:	push   %eax
    3b29:	call   20cc <malloc@plt>
    3b2e:	mov    %eax,-0x14(%ebp)
    3b31:	movl   $0x1,(%esp)
    3b38:	call   1eec <clioIsEnabled@plt>
    3b3d:	add    $0x10,%esp
    3b40:	test   %al,%al
    3b42:	jne    3f2b <clio_translate_model+0x467>
    3b48:	mov    0xc(%ebp),%eax
    3b4b:	mov    0x8(%eax),%edi
    3b4e:	xor    %esi,%esi
    3b50:	test   %edi,%edi
    3b52:	jne    3c68 <clio_translate_model+0x1a4>
    3b58:	sub    $0xc,%esp
    3b5b:	push   $0x1
    3b5d:	call   1eec <clioIsEnabled@plt>
    3b62:	add    $0x10,%esp
    3b65:	test   %al,%al
    3b67:	jne    3f49 <clio_translate_model+0x485>
    3b6d:	mov    0xc(%ebp),%edi
    3b70:	mov    0x1c(%edi),%eax
    3b73:	test   %eax,%eax
    3b75:	je     3b96 <clio_translate_model+0xd2>
    3b77:	sub    $0xc,%esp
    3b7a:	shl    $0x2,%eax
    3b7d:	push   %eax
    3b7e:	call   20cc <malloc@plt>
    3b83:	mov    0x1c(%edi),%edx
    3b86:	xor    %esi,%esi
    3b88:	add    $0x10,%esp
    3b8b:	test   %edx,%edx
    3b8d:	mov    %eax,-0x18(%ebp)
    3b90:	jne    3e9c <clio_translate_model+0x3d8>
    3b96:	sub    $0xc,%esp
    3b99:	push   $0x1
    3b9b:	call   1eec <clioIsEnabled@plt>
    3ba0:	add    $0x10,%esp
    3ba3:	test   %al,%al
    3ba5:	jne    3eeb <clio_translate_model+0x427>
    3bab:	mov    0xc(%ebp),%ecx
    3bae:	mov    0x24(%ecx),%edi
    3bb1:	test   %edi,%edi
    3bb3:	movl   $0x0,-0x30(%ebp)
    3bba:	jne    3ce6 <clio_translate_model+0x222>
    3bc0:	sub    $0xc,%esp
    3bc3:	push   $0x1
    3bc5:	call   1eec <clioIsEnabled@plt>
    3bca:	add    $0x10,%esp
    3bcd:	test   %al,%al
    3bcf:	jne    3fab <clio_translate_model+0x4e7>
    3bd5:	sub    $0x8,%esp
    3bd8:	push   -0x1c(%ebp)
    3bdb:	push   0x8(%ebp)
    3bde:	call   226c <clContextAddModel@plt>
    3be3:	pop    %eax
    3be4:	push   -0x14(%ebp)
    3be7:	call   24ac <free@plt>
    3bec:	pop    %eax
    3bed:	push   -0x18(%ebp)
    3bf0:	call   24ac <free@plt>
    3bf5:	movl   $0x1,(%esp)
    3bfc:	call   1eec <clioIsEnabled@plt>
    3c01:	add    $0x10,%esp
    3c04:	test   %al,%al
    3c06:	jne    3f0d <clio_translate_model+0x449>
    3c0c:	mov    -0x1c(%ebp),%eax
    3c0f:	lea    -0xc(%ebp),%esp
    3c12:	pop    %ebx
    3c13:	pop    %esi
    3c14:	pop    %edi
    3c15:	leave
    3c16:	ret
    3c17:	push   %edi
    3c18:	push   %esi
    3c19:	lea    -0x1d6d(%ebx),%ecx
    3c1f:	push   %ecx
    3c20:	lea    -0x1e93(%ebx),%edx
    3c26:	push   %edx
    3c27:	call   234c <printf@plt>
    3c2c:	add    $0x10,%esp
    3c2f:	nop
    3c30:	mov    0xc(%ebp),%edi
    3c33:	sub    $0x8,%esp
    3c36:	mov    0xc(%edi),%eax
    3c39:	push   (%eax,%esi,4)
    3c3c:	push   %ecx
    3c3d:	call   1fbc <clNewMaterial@plt>
    3c42:	mov    %eax,(%esp)
    3c45:	call   203c <clCopyMaterial@plt>
    3c4a:	pop    %ecx
    3c4b:	pop    %edx
    3c4c:	push   %eax
    3c4d:	push   0x8(%ebp)
    3c50:	call   1ecc <clContextAddMaterial@plt>
    3c55:	mov    -0x14(%ebp),%edx
    3c58:	mov    %eax,(%edx,%esi,4)
    3c5b:	inc    %esi
    3c5c:	add    $0x10,%esp
    3c5f:	cmp    %esi,0x8(%edi)
    3c62:	jbe    3b58 <clio_translate_model+0x94>
    3c68:	sub    $0xc,%esp
    3c6b:	push   $0x1
    3c6d:	call   1eec <clioIsEnabled@plt>
    3c72:	add    $0x10,%esp
    3c75:	test   %al,%al
    3c77:	je     3c30 <clio_translate_model+0x16c>
    3c79:	jmp    3c17 <clio_translate_model+0x153>
    3c7b:	mov    -0x24(%ebp),%edi
    3c7e:	mov    0x14(%edi),%eax
    3c81:	test   %eax,%eax
    3c83:	jne    3de0 <clio_translate_model+0x31c>
    3c89:	lea    0x0(%esi),%esi
    3c8c:	mov    -0x24(%ebp),%edi
    3c8f:	mov    0x1c(%edi),%eax
    3c92:	test   %eax,%eax
    3c94:	jne    3e44 <clio_translate_model+0x380>
    3c9a:	sub    $0x8,%esp
    3c9d:	mov    -0x24(%ebp),%edi
    3ca0:	push   0x24(%edi)
    3ca3:	push   %edi
    3ca4:	call   1e6c <clNewPrimitiveSet@plt>
    3ca9:	mov    %eax,(%esp)
    3cac:	call   1fac <clDefaultPrimitiveSet@plt>
    3cb1:	mov    %eax,(%esp)
    3cb4:	call   25bc <clCopyPrimitiveSet@plt>
    3cb9:	pop    %ecx
    3cba:	pop    %esi
    3cbb:	push   %eax
    3cbc:	push   -0x20(%ebp)
    3cbf:	call   24dc <clMeshAddPrimitiveSet@plt>
    3cc4:	pop    %eax
    3cc5:	pop    %edx
    3cc6:	push   -0x20(%ebp)
    3cc9:	push   -0x1c(%ebp)
    3ccc:	call   22ac <clModelAddMesh@plt>
    3cd1:	incl   -0x30(%ebp)
    3cd4:	mov    -0x30(%ebp),%esi
    3cd7:	mov    0xc(%ebp),%ecx
    3cda:	add    $0x10,%esp
    3cdd:	cmp    %esi,0x24(%ecx)
    3ce0:	jbe    3bc0 <clio_translate_model+0xfc>
    3ce6:	mov    0xc(%ebp),%edi
    3ce9:	mov    0x28(%edi),%ecx
    3cec:	mov    -0x30(%ebp),%edx
    3cef:	sub    $0x10,%esp
    3cf2:	mov    (%ecx,%edx,4),%eax
    3cf5:	mov    %eax,-0x24(%ebp)
    3cf8:	call   209c <clNewMesh@plt>
    3cfd:	mov    %eax,(%esp)
    3d00:	call   208c <clDefaultMesh@plt>
    3d05:	mov    -0x24(%ebp),%esi
    3d08:	mov    %eax,-0x20(%ebp)
    3d0b:	mov    (%esi),%eax
    3d0d:	add    $0x10,%esp
    3d10:	cmp    $0xffffffff,%eax
    3d13:	je     3d21 <clio_translate_model+0x25d>
    3d15:	mov    -0x14(%ebp),%ecx
    3d18:	mov    (%ecx,%eax,4),%eax
    3d1b:	mov    -0x20(%ebp),%esi
    3d1e:	mov    %eax,0x8(%esi)
    3d21:	mov    0xc(%ebp),%edi
    3d24:	mov    0x14(%edi),%edx
    3d27:	test   %edx,%edx
    3d29:	je     3d4c <clio_translate_model+0x288>
    3d2b:	mov    -0x24(%ebp),%esi
    3d2e:	mov    (%esi),%eax
    3d30:	cmp    $0xffffffff,%eax
    3d33:	je     3d4c <clio_translate_model+0x288>
    3d35:	mov    (%edx,%eax,4),%eax
    3d38:	cmp    $0xffffffff,%eax
    3d3b:	je     3d4c <clio_translate_model+0x288>
    3d3d:	mov    -0x18(%ebp),%ecx
    3d40:	mov    (%ecx,%eax,4),%eax
    3d43:	mov    -0x20(%ebp),%edx
    3d46:	mov    %eax,0xc(%edx)
    3d49:	lea    0x0(%esi),%esi
    3d4c:	mov    -0x24(%ebp),%esi
    3d4f:	mov    0xc(%esi),%eax
    3d52:	lea    (%eax,%eax,2),%edi
    3d55:	sub    $0xc,%esp
    3d58:	shl    $0x2,%edi
    3d5b:	mov    -0x20(%ebp),%ecx
    3d5e:	mov    %eax,0x14(%ecx)
    3d61:	push   %edi
    3d62:	call   20cc <malloc@plt>
    3d67:	mov    -0x20(%ebp),%edx
    3d6a:	mov    0x14(%edx),%esi
    3d6d:	add    $0x10,%esp
    3d70:	cmp    $0x0,%esi
    3d73:	mov    %eax,%edi
    3d75:	mov    %eax,0x18(%edx)
    3d78:	movl   $0x0,-0x10(%ebp)
    3d7f:	mov    %esi,-0x28(%ebp)
    3d82:	jbe    3c7b <clio_translate_model+0x1b7>
    3d88:	mov    -0x24(%ebp),%ecx
    3d8b:	mov    0x10(%ecx),%eax
    3d8e:	mov    0xc(%ebp),%edx
    3d91:	mov    %eax,-0x2c(%ebp)
    3d94:	mov    0x4(%edx),%ecx
    3d97:	xor    %esi,%esi
    3d99:	lea    0x0(%esi),%esi
    3d9c:	mov    -0x10(%ebp),%edx
    3d9f:	mov    -0x2c(%ebp),%eax
    3da2:	mov    (%eax,%edx,4),%edx
    3da5:	lea    (%edx,%edx,2),%eax
    3da8:	shl    $0x2,%eax
    3dab:	mov    %edx,-0x34(%ebp)
    3dae:	mov    (%eax,%ecx,1),%edx
    3db1:	mov    %edx,(%esi,%edi,1)
    3db4:	incl   -0x10(%ebp)
    3db7:	mov    0x4(%eax,%ecx,1),%edx
    3dbb:	mov    %edx,0x4(%esi,%edi,1)
    3dbf:	mov    0x8(%eax,%ecx,1),%eax
    3dc3:	mov    -0x10(%ebp),%edx
    3dc6:	mov    %eax,0x8(%esi,%edi,1)
    3dca:	add    $0xc,%esi
    3dcd:	cmp    %edx,-0x28(%ebp)
    3dd0:	ja     3d9c <clio_translate_model+0x2d8>
    3dd2:	mov    -0x24(%ebp),%edi
    3dd5:	mov    0x14(%edi),%eax
    3dd8:	test   %eax,%eax
    3dda:	je     3c8c <clio_translate_model+0x1c8>
    3de0:	sub    $0xc,%esp
    3de3:	shl    $0x4,%eax
    3de6:	push   %eax
    3de7:	call   20cc <malloc@plt>
    3dec:	mov    -0x20(%ebp),%esi
    3def:	mov    %eax,0x1c(%esi)
    3df2:	mov    %eax,%edx
    3df4:	mov    -0x24(%ebp),%eax
    3df7:	mov    0x14(%eax),%ecx
    3dfa:	xor    %edi,%edi
    3dfc:	add    $0x10,%esp
    3dff:	xor    %esi,%esi
    3e01:	test   %ecx,%ecx
    3e03:	jne    3e12 <clio_translate_model+0x34e>
    3e05:	jmp    3c8c <clio_translate_model+0x1c8>
    3e0a:	mov    %esi,%esi
    3e0c:	mov    -0x20(%ebp),%ecx
    3e0f:	mov    0x1c(%ecx),%edx
    3e12:	mov    -0x24(%ebp),%ecx
    3e15:	mov    0x18(%ecx),%eax
    3e18:	sub    $0x8,%esp
    3e1b:	add    %esi,%eax
    3e1d:	push   %eax
    3e1e:	lea    (%edx,%esi,1),%eax
    3e21:	push   %eax
    3e22:	call   1e4c <clCopyColour@plt>
    3e27:	inc    %edi
    3e28:	mov    -0x24(%ebp),%edx
    3e2b:	add    $0x10,%esp
    3e2e:	add    $0x10,%esi
    3e31:	cmp    %edi,0x14(%edx)
    3e34:	ja     3e0c <clio_translate_model+0x348>
    3e36:	mov    -0x24(%ebp),%edi
    3e39:	mov    0x1c(%edi),%eax
    3e3c:	test   %eax,%eax
    3e3e:	je     3c9a <clio_translate_model+0x1d6>
    3e44:	sub    $0xc,%esp
    3e47:	shl    $0x3,%eax
    3e4a:	push   %eax
    3e4b:	call   20cc <malloc@plt>
    3e50:	mov    -0x20(%ebp),%esi
    3e53:	mov    %eax,0x24(%esi)
    3e56:	mov    %eax,%ecx
    3e58:	mov    -0x24(%ebp),%eax
    3e5b:	mov    0x1c(%eax),%edx
    3e5e:	xor    %esi,%esi
    3e60:	add    $0x10,%esp
    3e63:	test   %edx,%edx
    3e65:	jne    3e72 <clio_translate_model+0x3ae>
    3e67:	jmp    3c9a <clio_translate_model+0x1d6>
    3e6c:	mov    -0x20(%ebp),%edi
    3e6f:	mov    0x24(%edi),%ecx
    3e72:	mov    -0x24(%ebp),%edi
    3e75:	lea    0x0(,%esi,8),%eax
    3e7c:	mov    0x20(%edi),%edx
    3e7f:	sub    $0x8,%esp
    3e82:	add    %eax,%edx
    3e84:	push   %edx
    3e85:	lea    (%ecx,%eax,1),%edx
    3e88:	push   %edx
    3e89:	inc    %esi
    3e8a:	call   238c <clCopyTexCoord@plt>
    3e8f:	add    $0x10,%esp
    3e92:	cmp    %esi,0x1c(%edi)
    3e95:	ja     3e6c <clio_translate_model+0x3a8>
    3e97:	jmp    3c9a <clio_translate_model+0x1d6>
    3e9c:	mov    0xc(%ebp),%ecx
    3e9f:	sub    $0xc,%esp
    3ea2:	mov    0x20(%ecx),%eax
    3ea5:	push   (%eax,%esi,4)
    3ea8:	call   25dc <clioLoadTexture@plt>
    3ead:	add    $0x10,%esp
    3eb0:	test   %eax,%eax
    3eb2:	je     3fc9 <clio_translate_model+0x505>
    3eb8:	sub    $0x8,%esp
    3ebb:	push   %eax
    3ebc:	push   0x8(%ebp)
    3ebf:	call   240c <clContextAddTexture@plt>
    3ec4:	mov    -0x18(%ebp),%edi
    3ec7:	mov    %eax,(%edi,%esi,4)
    3eca:	mov    0xc(%ebp),%ecx
    3ecd:	inc    %esi
    3ece:	add    $0x10,%esp
    3ed1:	cmp    %esi,0x1c(%ecx)
    3ed4:	ja     3e9c <clio_translate_model+0x3d8>
    3ed6:	sub    $0xc,%esp
    3ed9:	push   $0x1
    3edb:	call   1eec <clioIsEnabled@plt>
    3ee0:	add    $0x10,%esp
    3ee3:	test   %al,%al
    3ee5:	je     3bab <clio_translate_model+0xe7>
    3eeb:	push   %eax
    3eec:	mov    0xc(%ebp),%eax
    3eef:	push   0x24(%eax)
    3ef2:	lea    -0x1d6d(%ebx),%edx
    3ef8:	push   %edx
    3ef9:	lea    -0x1e7f(%ebx),%esi
    3eff:	push   %esi
    3f00:	call   234c <printf@plt>
    3f05:	add    $0x10,%esp
    3f08:	jmp    3bab <clio_translate_model+0xe7>
    3f0d:	sub    $0x8,%esp
    3f10:	lea    -0x1d6d(%ebx),%ecx
    3f16:	push   %ecx
    3f17:	lea    -0x21c5(%ebx),%esi
    3f1d:	push   %esi
    3f1e:	call   234c <printf@plt>
    3f23:	add    $0x10,%esp
    3f26:	jmp    3c0c <clio_translate_model+0x148>
    3f2b:	sub    $0x8,%esp
    3f2e:	lea    -0x1d6d(%ebx),%esi
    3f34:	push   %esi
    3f35:	lea    -0x1e69(%ebx),%ecx
    3f3b:	push   %ecx
    3f3c:	call   234c <printf@plt>
    3f41:	add    $0x10,%esp
    3f44:	jmp    3b48 <clio_translate_model+0x84>
    3f49:	mov    0xc(%ebp),%edi
    3f4c:	push   %edx
    3f4d:	push   0x1c(%edi)
    3f50:	lea    -0x1d6d(%ebx),%ecx
    3f56:	push   %ecx
    3f57:	lea    -0x1e58(%ebx),%esi
    3f5d:	push   %esi
    3f5e:	call   234c <printf@plt>
    3f63:	add    $0x10,%esp
    3f66:	jmp    3b6d <clio_translate_model+0xa9>
    3f6b:	mov    0xc(%ebp),%edi
    3f6e:	push   %eax
    3f6f:	push   0x8(%edi)
    3f72:	lea    -0x1d6d(%ebx),%esi
    3f78:	push   %esi
    3f79:	lea    -0x1e40(%ebx),%ecx
    3f7f:	push   %ecx
    3f80:	call   234c <printf@plt>
    3f85:	add    $0x10,%esp
    3f88:	jmp    3b1c <clio_translate_model+0x58>
    3f8d:	sub    $0x8,%esp
    3f90:	lea    -0x1d6d(%ebx),%edx
    3f96:	push   %edx
    3f97:	lea    -0x21d3(%ebx),%eax
    3f9d:	push   %eax
    3f9e:	call   234c <printf@plt>
    3fa3:	add    $0x10,%esp
    3fa6:	jmp    3af2 <clio_translate_model+0x2e>
    3fab:	sub    $0x8,%esp
    3fae:	lea    -0x1d6d(%ebx),%edx
    3fb4:	push   %edx
    3fb5:	lea    -0x1e27(%ebx),%eax
    3fbb:	push   %eax
    3fbc:	call   234c <printf@plt>
    3fc1:	add    $0x10,%esp
    3fc4:	jmp    3bd5 <clio_translate_model+0x111>
    3fc9:	push   %eax
    3fca:	mov    0xc(%ebp),%eax
    3fcd:	mov    0x20(%eax),%edx
    3fd0:	push   (%edx,%esi,4)
    3fd3:	lea    -0x1d6d(%ebx),%edi
    3fd9:	push   %edi
    3fda:	lea    -0x1da8(%ebx),%esi
    3fe0:	push   %esi
    3fe1:	call   234c <printf@plt>
    3fe6:	xor    %eax,%eax
    3fe8:	jmp    3c0f <clio_translate_model+0x14b>
    3fed:	lea    0x0(%esi),%esi

00003ff0 <clio_print_byte>:
    3ff0:	push   %ebp
    3ff1:	mov    %esp,%ebp
    3ff3:	push   %edi
    3ff4:	push   %esi
    3ff5:	push   %ebx
    3ff6:	sub    $0xc,%esp
    3ff9:	call   3ffe <clio_print_byte+0xe>
    3ffe:	pop    %ebx
    3fff:	add    $0x80e2,%ebx
    4005:	xor    %esi,%esi
    4007:	movsbl 0x8(%ebp),%edi
    400b:	jmp    4023 <clio_print_byte+0x33>
    400d:	lea    0x0(%esi),%esi
    4010:	sub    $0xc,%esp
    4013:	push   $0x31
    4015:	inc    %esi
    4016:	call   202c <putchar@plt>
    401b:	add    $0x10,%esp
    401e:	cmp    $0x7,%esi
    4021:	ja     4040 <clio_print_byte+0x50>
    4023:	mov    %edi,%eax
    4025:	mov    %esi,%ecx
    4027:	sar    %cl,%eax
    4029:	test   $0x1,%al
    402b:	jne    4010 <clio_print_byte+0x20>
    402d:	sub    $0xc,%esp
    4030:	push   $0x30
    4032:	inc    %esi
    4033:	call   202c <putchar@plt>
    4038:	add    $0x10,%esp
    403b:	cmp    $0x7,%esi
    403e:	jbe    4023 <clio_print_byte+0x33>
    4040:	lea    -0xc(%ebp),%esp
    4043:	pop    %ebx
    4044:	pop    %esi
    4045:	pop    %edi
    4046:	leave
    4047:	ret

00004048 <clio_load_3DS>:
    4048:	push   %ebp
    4049:	mov    %esp,%ebp
    404b:	push   %edi
    404c:	push   %esi
    404d:	push   %ebx
    404e:	sub    $0x8c,%esp
    4054:	call   4059 <clio_load_3DS+0x11>
    4059:	pop    %ebx
    405a:	add    $0x8087,%ebx
    4060:	movl   $0x0,-0x34(%ebp)
    4067:	movl   $0x0,-0x38(%ebp)
    406e:	movl   $0x0,-0x3c(%ebp)
    4075:	call   24cc <clio_new_model@plt>
    407a:	mov    %eax,(%esp)
    407d:	call   215c <clio_default_model@plt>
    4082:	mov    %eax,-0x40(%ebp)
    4085:	movl   $0x96,(%esp)
    408c:	call   20cc <malloc@plt>
    4091:	mov    %eax,-0x2c(%ebp)
    4094:	movl   $0x96,(%esp)
    409b:	call   20cc <malloc@plt>
    40a0:	mov    %eax,-0x30(%ebp)
    40a3:	movb   $0x0,(%eax)
    40a6:	pop    %eax
    40a7:	pop    %edx
    40a8:	lea    -0x1d4a(%ebx),%eax
    40ae:	push   %eax
    40af:	push   0x8(%ebp)
    40b2:	call   251c <fopen@plt>
    40b7:	xor    %esi,%esi
    40b9:	add    $0x10,%esp
    40bc:	test   %eax,%eax
    40be:	mov    %eax,-0x24(%ebp)
    40c1:	je     56fa <clio_load_3DS+0x16b2>
    40c7:	push   %eax
    40c8:	push   $0x2
    40ca:	push   $0x0
    40cc:	push   -0x24(%ebp)
    40cf:	call   220c <fseek@plt>
    40d4:	pop    %eax
    40d5:	push   -0x24(%ebp)
    40d8:	call   207c <ftell@plt>
    40dd:	mov    %eax,-0x28(%ebp)
    40e0:	pop    %eax
    40e1:	push   -0x24(%ebp)
    40e4:	call   204c <rewind@plt>
    40e9:	movl   $0x1,(%esp)
    40f0:	call   1eec <clioIsEnabled@plt>
    40f5:	add    $0x10,%esp
    40f8:	test   %al,%al
    40fa:	jne    450e <clio_load_3DS+0x4c6>
    4100:	lea    -0x16(%ebp),%edi
    4103:	sub    $0xc,%esp
    4106:	push   -0x24(%ebp)
    4109:	call   207c <ftell@plt>
    410e:	add    $0x10,%esp
    4111:	cmp    -0x28(%ebp),%eax
    4114:	jge    418b <clio_load_3DS+0x143>
    4116:	sub    $0x8,%esp
    4119:	lea    -0xe(%ebp),%ecx
    411c:	push   %ecx
    411d:	push   -0x24(%ebp)
    4120:	call   236c <clio_get_16_bits_little_endian@plt>
    4125:	pop    %ecx
    4126:	pop    %eax
    4127:	lea    -0x14(%ebp),%edx
    412a:	push   %edx
    412b:	push   -0x24(%ebp)
    412e:	call   23ec <clio_get_32_bits_little_endian@plt>
    4133:	movzwl -0xe(%ebp),%eax
    4137:	add    $0x10,%esp
    413a:	cmp    $0x4120,%eax
    413f:	je     452d <clio_load_3DS+0x4e5>
    4145:	jg     4471 <clio_load_3DS+0x429>
    414b:	cmp    $0x4000,%eax
    4150:	je     4b3f <clio_load_3DS+0xaf7>
    4156:	jg     44b2 <clio_load_3DS+0x46a>
    415c:	cmp    $0x3d3d,%eax
    4161:	je     4103 <clio_load_3DS+0xbb>
    4163:	push   %eax
    4164:	mov    -0x14(%ebp),%eax
    4167:	push   $0x1
    4169:	sub    $0x6,%eax
    416c:	push   %eax
    416d:	push   -0x24(%ebp)
    4170:	call   220c <fseek@plt>
    4175:	add    $0x10,%esp
    4178:	sub    $0xc,%esp
    417b:	push   -0x24(%ebp)
    417e:	call   207c <ftell@plt>
    4183:	add    $0x10,%esp
    4186:	cmp    -0x28(%ebp),%eax
    4189:	jl     4116 <clio_load_3DS+0xce>
    418b:	sub    $0xc,%esp
    418e:	mov    -0x40(%ebp),%edx
    4191:	mov    0x24(%edx),%edi
    4194:	push   $0x1
    4196:	mov    %edi,-0x48(%ebp)
    4199:	call   1eec <clioIsEnabled@plt>
    419e:	add    $0x10,%esp
    41a1:	test   %al,%al
    41a3:	jne    4ba3 <clio_load_3DS+0xb5b>
    41a9:	mov    -0x40(%ebp),%edi
    41ac:	mov    (%edi),%ecx
    41ae:	lea    (%ecx,%ecx,2),%eax
    41b1:	sub    $0xc,%esp
    41b4:	shl    $0x2,%eax
    41b7:	push   %eax
    41b8:	call   20cc <malloc@plt>
    41bd:	lea    (%esi,%esi,2),%edx
    41c0:	shl    $0x2,%edx
    41c3:	mov    %eax,0x4(%edi)
    41c6:	mov    %edx,(%esp)
    41c9:	call   20cc <malloc@plt>
    41ce:	mov    0x8(%edi),%esi
    41d1:	shl    $0x2,%esi
    41d4:	mov    %esi,(%esp)
    41d7:	mov    %eax,-0x44(%ebp)
    41da:	call   20cc <malloc@plt>
    41df:	mov    %eax,0xc(%edi)
    41e2:	mov    0x8(%edi),%eax
    41e5:	xor    %esi,%esi
    41e7:	add    $0x10,%esp
    41ea:	cmp    $0x0,%eax
    41ed:	jbe    4213 <clio_load_3DS+0x1cb>
    41ef:	sub    $0x10,%esp
    41f2:	call   1fbc <clNewMaterial@plt>
    41f7:	mov    %eax,(%esp)
    41fa:	call   21dc <clDefaultMaterial@plt>
    41ff:	mov    -0x40(%ebp),%edi
    4202:	mov    0xc(%edi),%edx
    4205:	mov    %eax,(%edx,%esi,4)
    4208:	inc    %esi
    4209:	mov    0x8(%edi),%eax
    420c:	add    $0x10,%esp
    420f:	cmp    %esi,%eax
    4211:	ja     41ef <clio_load_3DS+0x1a7>
    4213:	sub    $0xc,%esp
    4216:	shl    $0x2,%eax
    4219:	push   %eax
    421a:	call   20cc <malloc@plt>
    421f:	mov    %eax,%esi
    4221:	mov    -0x40(%ebp),%ecx
    4224:	mov    -0x40(%ebp),%eax
    4227:	mov    %esi,0x10(%eax)
    422a:	mov    0x8(%ecx),%eax
    422d:	xor    %edi,%edi
    422f:	add    $0x10,%esp
    4232:	cmp    $0x0,%eax
    4235:	ja     4242 <clio_load_3DS+0x1fa>
    4237:	jmp    4260 <clio_load_3DS+0x218>
    4239:	lea    0x0(%esi),%esi
    423c:	mov    -0x40(%ebp),%edx
    423f:	mov    0x10(%edx),%esi
    4242:	sub    $0xc,%esp
    4245:	push   $0x96
    424a:	call   20cc <malloc@plt>
    424f:	mov    %eax,(%esi,%edi,4)
    4252:	mov    -0x40(%ebp),%esi
    4255:	inc    %edi
    4256:	mov    0x8(%esi),%eax
    4259:	add    $0x10,%esp
    425c:	cmp    %edi,%eax
    425e:	ja     423c <clio_load_3DS+0x1f4>
    4260:	sub    $0xc,%esp
    4263:	shl    $0x2,%eax
    4266:	push   %eax
    4267:	call   20cc <malloc@plt>
    426c:	mov    -0x40(%ebp),%edi
    426f:	mov    0x8(%edi),%ecx
    4272:	xor    %edx,%edx
    4274:	add    $0x10,%esp
    4277:	test   %ecx,%ecx
    4279:	mov    %eax,0x14(%edi)
    427c:	je     4290 <clio_load_3DS+0x248>
    427e:	mov    %esi,%esi
    4280:	movl   $0xffffffff,(%eax,%edx,4)
    4287:	mov    -0x40(%ebp),%esi
    428a:	inc    %edx
    428b:	cmp    %edx,0x8(%esi)
    428e:	ja     4280 <clio_load_3DS+0x238>
    4290:	sub    $0x8,%esp
    4293:	push   $0x2f
    4295:	push   0x8(%ebp)
    4298:	call   23bc <strrchr@plt>
    429d:	add    $0x10,%esp
    42a0:	test   %eax,%eax
    42a2:	mov    %eax,%esi
    42a4:	je     53db <clio_load_3DS+0x1393>
    42aa:	sub    $0x8,%esp
    42ad:	push   $0x2f
    42af:	push   0x8(%ebp)
    42b2:	call   23bc <strrchr@plt>
    42b7:	mov    %esi,%eax
    42b9:	add    $0xc,%esp
    42bc:	sub    0x8(%ebp),%eax
    42bf:	push   %eax
    42c0:	push   $0x0
    42c2:	push   0x8(%ebp)
    42c5:	call   258c <clio_string_substring@plt>
    42ca:	mov    -0x40(%ebp),%esi
    42cd:	mov    %eax,0x18(%esi)
    42d0:	movl   $0x1,(%esp)
    42d7:	call   1eec <clioIsEnabled@plt>
    42dc:	add    $0x10,%esp
    42df:	test   %al,%al
    42e1:	jne    4bce <clio_load_3DS+0xb86>
    42e7:	mov    -0x40(%ebp),%esi
    42ea:	mov    0x1c(%esi),%eax
    42ed:	test   %eax,%eax
    42ef:	jne    4b89 <clio_load_3DS+0xb41>
    42f5:	mov    -0x40(%ebp),%edi
    42f8:	mov    0x24(%edi),%esi
    42fb:	sub    $0xc,%esp
    42fe:	shl    $0x2,%esi
    4301:	push   %esi
    4302:	call   20cc <malloc@plt>
    4307:	mov    -0x40(%ebp),%ecx
    430a:	mov    %eax,0x28(%edi)
    430d:	mov    0x24(%ecx),%eax
    4310:	xor    %esi,%esi
    4312:	add    $0x10,%esp
    4315:	test   %eax,%eax
    4317:	jne    454c <clio_load_3DS+0x504>
    431d:	mov    -0x40(%ebp),%eax
    4320:	sub    $0xc,%esp
    4323:	movl   $0x0,(%eax)
    4329:	movl   $0xffffffff,0x24(%eax)
    4330:	movl   $0x0,0x8(%eax)
    4337:	movl   $0x0,0x1c(%eax)
    433e:	push   $0x1
    4340:	movl   $0x0,-0x68(%ebp)
    4347:	call   1eec <clioIsEnabled@plt>
    434c:	add    $0x10,%esp
    434f:	test   %al,%al
    4351:	jne    4b6b <clio_load_3DS+0xb23>
    4357:	sub    $0xc,%esp
    435a:	push   -0x24(%ebp)
    435d:	call   204c <rewind@plt>
    4362:	lea    -0x1d58(%ebx),%ecx
    4368:	add    $0x10,%esp
    436b:	mov    %ecx,-0x4c(%ebp)
    436e:	mov    %esi,%esi
    4370:	sub    $0xc,%esp
    4373:	push   -0x24(%ebp)
    4376:	call   207c <ftell@plt>
    437b:	add    $0x10,%esp
    437e:	cmp    -0x28(%ebp),%eax
    4381:	jge    4430 <clio_load_3DS+0x3e8>
    4387:	sub    $0x8,%esp
    438a:	lea    -0xe(%ebp),%eax
    438d:	push   %eax
    438e:	push   -0x24(%ebp)
    4391:	call   236c <clio_get_16_bits_little_endian@plt>
    4396:	pop    %eax
    4397:	pop    %edx
    4398:	lea    -0x14(%ebp),%edx
    439b:	push   %edx
    439c:	push   -0x24(%ebp)
    439f:	call   23ec <clio_get_32_bits_little_endian@plt>
    43a4:	movl   $0x1,(%esp)
    43ab:	call   1eec <clioIsEnabled@plt>
    43b0:	add    $0x10,%esp
    43b3:	test   %al,%al
    43b5:	jne    4604 <clio_load_3DS+0x5bc>
    43bb:	movzwl -0xe(%ebp),%eax
    43bf:	cmp    $0x4165,%eax
    43c4:	je     4644 <clio_load_3DS+0x5fc>
    43ca:	jg     459c <clio_load_3DS+0x554>
    43d0:	cmp    $0x4100,%eax
    43d5:	je     4bf0 <clio_load_3DS+0xba8>
    43db:	jg     4650 <clio_load_3DS+0x608>
    43e1:	cmp    $0x30,%eax
    43e4:	je     4c10 <clio_load_3DS+0xbc8>
    43ea:	jg     4884 <clio_load_3DS+0x83c>
    43f0:	cmp    $0x2,%eax
    43f3:	je     50a0 <clio_load_3DS+0x1058>
    43f9:	cmp    $0x11,%eax
    43fc:	je     5139 <clio_load_3DS+0x10f1>
    4402:	mov    %esi,%esi
    4404:	mov    -0x14(%ebp),%ecx
    4407:	push   %esi
    4408:	push   $0x1
    440a:	sub    $0x6,%ecx
    440d:	push   %ecx
    440e:	push   -0x24(%ebp)
    4411:	call   220c <fseek@plt>
    4416:	add    $0x10,%esp
    4419:	sub    $0xc,%esp
    441c:	push   -0x24(%ebp)
    441f:	call   207c <ftell@plt>
    4424:	add    $0x10,%esp
    4427:	cmp    -0x28(%ebp),%eax
    442a:	jl     4387 <clio_load_3DS+0x33f>
    4430:	sub    $0xc,%esp
    4433:	push   -0x44(%ebp)
    4436:	call   24ac <free@plt>
    443b:	pop    %ecx
    443c:	push   -0x2c(%ebp)
    443f:	call   24ac <free@plt>
    4444:	pop    %edx
    4445:	push   -0x30(%ebp)
    4448:	call   24ac <free@plt>
    444d:	pop    %eax
    444e:	push   -0x24(%ebp)
    4451:	call   23ac <fclose@plt>
    4456:	add    $0x10,%esp
    4459:	test   %eax,%eax
    445b:	jne    539f <clio_load_3DS+0x1357>
    4461:	mov    -0x40(%ebp),%ecx
    4464:	incl   0x24(%ecx)
    4467:	mov    %ecx,%eax
    4469:	lea    -0xc(%ebp),%esp
    446c:	pop    %ebx
    446d:	pop    %esi
    446e:	pop    %edi
    446f:	leave
    4470:	ret
    4471:	cmp    $0x4d4d,%eax
    4476:	je     4103 <clio_load_3DS+0xbb>
    447c:	jg     44ed <clio_load_3DS+0x4a5>
    447e:	cmp    $0x4130,%eax
    4483:	jne    4163 <clio_load_3DS+0x11b>
    4489:	sub    $0x8,%esp
    448c:	push   -0x24(%ebp)
    448f:	push   -0x2c(%ebp)
    4492:	call   25fc <clio_get_file_string@plt>
    4497:	pop    %eax
    4498:	pop    %edx
    4499:	push   %edi
    449a:	push   -0x24(%ebp)
    449d:	call   236c <clio_get_16_bits_little_endian@plt>
    44a2:	add    $0xc,%esp
    44a5:	movzwl -0x16(%ebp),%eax
    44a9:	push   $0x1
    44ab:	shl    $1,%eax
    44ad:	jmp    416c <clio_load_3DS+0x124>
    44b2:	cmp    $0x4100,%eax
    44b7:	je     4b55 <clio_load_3DS+0xb0d>
    44bd:	cmp    $0x4110,%eax
    44c2:	jne    4163 <clio_load_3DS+0x11b>
    44c8:	sub    $0x8,%esp
    44cb:	push   %edi
    44cc:	push   -0x24(%ebp)
    44cf:	call   236c <clio_get_16_bits_little_endian@plt>
    44d4:	movzwl -0x16(%ebp),%ecx
    44d8:	mov    -0x40(%ebp),%edx
    44db:	add    $0xc,%esp
    44de:	lea    (%ecx,%ecx,2),%eax
    44e1:	add    %ecx,(%edx)
    44e3:	shl    $0x2,%eax
    44e6:	push   $0x1
    44e8:	jmp    416c <clio_load_3DS+0x124>
    44ed:	cmp    $0xa200,%eax
    44f2:	je     4b60 <clio_load_3DS+0xb18>
    44f8:	cmp    $0xafff,%eax
    44fd:	jne    4163 <clio_load_3DS+0x11b>
    4503:	mov    -0x40(%ebp),%eax
    4506:	incl   0x8(%eax)
    4509:	jmp    4103 <clio_load_3DS+0xbb>
    450e:	push   %eax
    450f:	push   -0x28(%ebp)
    4512:	lea    -0x1d58(%ebx),%eax
    4518:	push   %eax
    4519:	lea    -0x1d47(%ebx),%edi
    451f:	push   %edi
    4520:	call   234c <printf@plt>
    4525:	add    $0x10,%esp
    4528:	jmp    4100 <clio_load_3DS+0xb8>
    452d:	sub    $0x8,%esp
    4530:	push   %edi
    4531:	push   -0x24(%ebp)
    4534:	call   236c <clio_get_16_bits_little_endian@plt>
    4539:	movzwl -0x16(%ebp),%eax
    453d:	add    $0xc,%esp
    4540:	add    %eax,%esi
    4542:	push   $0x1
    4544:	shl    $0x3,%eax
    4547:	jmp    416c <clio_load_3DS+0x124>
    454c:	sub    $0x10,%esp
    454f:	call   1edc <clio_new_mesh@plt>
    4554:	mov    %eax,(%esp)
    4557:	call   247c <clio_default_mesh@plt>
    455c:	mov    -0x40(%ebp),%ecx
    455f:	mov    0x28(%ecx),%edx
    4562:	mov    %eax,(%edx,%esi,4)
    4565:	inc    %esi
    4566:	add    $0x10,%esp
    4569:	cmp    %esi,0x24(%ecx)
    456c:	jbe    431d <clio_load_3DS+0x2d5>
    4572:	sub    $0x10,%esp
    4575:	call   1edc <clio_new_mesh@plt>
    457a:	mov    %eax,(%esp)
    457d:	call   247c <clio_default_mesh@plt>
    4582:	mov    -0x40(%ebp),%ecx
    4585:	mov    0x28(%ecx),%edx
    4588:	mov    %eax,(%edx,%esi,4)
    458b:	inc    %esi
    458c:	add    $0x10,%esp
    458f:	cmp    %esi,0x24(%ecx)
    4592:	ja     454c <clio_load_3DS+0x504>
    4594:	jmp    431d <clio_load_3DS+0x2d5>
    4599:	lea    0x0(%esi),%esi
    459c:	cmp    $0xa040,%eax
    45a1:	je     47b4 <clio_load_3DS+0x76c>
    45a7:	jg     4778 <clio_load_3DS+0x730>
    45ad:	cmp    $0xa000,%eax
    45b2:	je     4eb7 <clio_load_3DS+0xe6f>
    45b8:	jg     48ec <clio_load_3DS+0x8a4>
    45be:	cmp    $0x4600,%eax
    45c3:	je     4404 <clio_load_3DS+0x3bc>
    45c9:	cmp    $0x4d4d,%eax
    45ce:	jne    4404 <clio_load_3DS+0x3bc>
    45d4:	sub    $0xc,%esp
    45d7:	push   $0x1
    45d9:	call   1eec <clioIsEnabled@plt>
    45de:	add    $0x10,%esp
    45e1:	test   %al,%al
    45e3:	je     4370 <clio_load_3DS+0x328>
    45e9:	sub    $0x8,%esp
    45ec:	push   -0x4c(%ebp)
    45ef:	lea    -0x1cd4(%ebx),%eax
    45f5:	push   %eax
    45f6:	call   234c <printf@plt>
    45fb:	add    $0x10,%esp
    45fe:	jmp    4419 <clio_load_3DS+0x3d1>
    4603:	nop
    4604:	sub    $0x8,%esp
    4607:	push   -0x14(%ebp)
    460a:	movzwl -0xe(%ebp),%esi
    460e:	push   %esi
    460f:	push   -0x28(%ebp)
    4612:	sub    $0x8,%esp
    4615:	push   -0x24(%ebp)
    4618:	call   207c <ftell@plt>
    461d:	add    $0xc,%esp
    4620:	push   %eax
    4621:	push   -0x4c(%ebp)
    4624:	lea    -0x1cb0(%ebx),%edi
    462a:	push   %edi
    462b:	call   234c <printf@plt>
    4630:	movzwl -0xe(%ebp),%eax
    4634:	add    $0x20,%esp
    4637:	cmp    $0x4165,%eax
    463c:	jne    43ca <clio_load_3DS+0x382>
    4642:	mov    %esi,%esi
    4644:	push   %eax
    4645:	push   $0x1
    4647:	push   $0x1
    4649:	jmp    440e <clio_load_3DS+0x3c6>
    464e:	mov    %esi,%esi
    4650:	cmp    $0x4130,%eax
    4655:	je     4c9d <clio_load_3DS+0xc55>
    465b:	jg     47c0 <clio_load_3DS+0x778>
    4661:	cmp    $0x4110,%eax
    4666:	je     4f6f <clio_load_3DS+0xf27>
    466c:	cmp    $0x4120,%eax
    4671:	jne    4404 <clio_load_3DS+0x3bc>
    4677:	sub    $0xc,%esp
    467a:	push   $0x1
    467c:	call   1eec <clioIsEnabled@plt>
    4681:	add    $0x10,%esp
    4684:	test   %al,%al
    4686:	jne    54d7 <clio_load_3DS+0x148f>
    468c:	sub    $0x8,%esp
    468f:	lea    -0x16(%ebp),%eax
    4692:	push   %eax
    4693:	push   -0x24(%ebp)
    4696:	call   236c <clio_get_16_bits_little_endian@plt>
    469b:	movl   $0x1,(%esp)
    46a2:	call   1eec <clioIsEnabled@plt>
    46a7:	add    $0x10,%esp
    46aa:	test   %al,%al
    46ac:	jne    54ba <clio_load_3DS+0x1472>
    46b2:	mov    -0x16(%ebp),%dx
    46b6:	mov    -0x68(%ebp),%edi
    46b9:	movzwl %dx,%esi
    46bc:	add    %edi,%esi
    46be:	cmp    %edi,%esi
    46c0:	jbe    4747 <clio_load_3DS+0x6ff>
    46c6:	lea    -0x1e(%ebp),%eax
    46c9:	lea    (%edi,%edi,2),%ecx
    46cc:	mov    %eax,-0x5c(%ebp)
    46cf:	mov    %eax,-0x60(%ebp)
    46d2:	lea    0x0(,%ecx,4),%esi
    46d9:	sub    $0x8,%esp
    46dc:	push   -0x60(%ebp)
    46df:	push   -0x24(%ebp)
    46e2:	call   236c <clio_get_16_bits_little_endian@plt>
    46e7:	movzwl -0x1e(%ebp),%eax
    46eb:	mov    -0x44(%ebp),%edx
    46ee:	mov    %eax,(%esi,%edx,1)
    46f1:	pop    %eax
    46f2:	pop    %edx
    46f3:	push   -0x5c(%ebp)
    46f6:	push   -0x24(%ebp)
    46f9:	call   236c <clio_get_16_bits_little_endian@plt>
    46fe:	movzwl -0x1e(%ebp),%ecx
    4702:	mov    -0x44(%ebp),%edx
    4705:	mov    %ecx,0x4(%esi,%edx,1)
    4709:	pop    %ecx
    470a:	pop    %eax
    470b:	push   -0x5c(%ebp)
    470e:	push   -0x24(%ebp)
    4711:	call   236c <clio_get_16_bits_little_endian@plt>
    4716:	movzwl -0x1e(%ebp),%eax
    471a:	mov    -0x44(%ebp),%ecx
    471d:	mov    %eax,0x8(%esi,%ecx,1)
    4721:	pop    %eax
    4722:	pop    %edx
    4723:	mov    -0x5c(%ebp),%edx
    4726:	push   %edx
    4727:	push   -0x24(%ebp)
    472a:	mov    %edx,-0x60(%ebp)
    472d:	call   236c <clio_get_16_bits_little_endian@plt>
    4732:	mov    -0x16(%ebp),%dx
    4736:	movzwl %dx,%ecx
    4739:	inc    %edi
    473a:	add    -0x68(%ebp),%ecx
    473d:	add    $0x10,%esp
    4740:	add    $0xc,%esi
    4743:	cmp    %edi,%ecx
    4745:	ja     46d9 <clio_load_3DS+0x691>
    4747:	sub    $0xc,%esp
    474a:	movzwl %dx,%edi
    474d:	push   $0x1
    474f:	add    %edi,-0x68(%ebp)
    4752:	mov    %edi,-0x38(%ebp)
    4755:	call   1eec <clioIsEnabled@plt>
    475a:	add    $0x10,%esp
    475d:	test   %al,%al
    475f:	je     4370 <clio_load_3DS+0x328>
    4765:	sub    $0x8,%esp
    4768:	push   -0x4c(%ebp)
    476b:	lea    -0x1c78(%ebx),%eax
    4771:	jmp    45f5 <clio_load_3DS+0x5ad>
    4776:	mov    %esi,%esi
    4778:	cmp    $0xa230,%eax
    477d:	je     4e68 <clio_load_3DS+0xe20>
    4783:	jg     4914 <clio_load_3DS+0x8cc>
    4789:	cmp    $0xa050,%eax
    478e:	je     4b27 <clio_load_3DS+0xadf>
    4794:	jg     4ab4 <clio_load_3DS+0xa6c>
    479a:	cmp    $0xa041,%eax
    479f:	jne    4404 <clio_load_3DS+0x3bc>
    47a5:	movl   $0x5,-0x34(%ebp)
    47ac:	jmp    4370 <clio_load_3DS+0x328>
    47b1:	lea    0x0(%esi),%esi
    47b4:	movl   $0x4,-0x34(%ebp)
    47bb:	jmp    4370 <clio_load_3DS+0x328>
    47c0:	cmp    $0x4150,%eax
    47c5:	je     50ea <clio_load_3DS+0x10a2>
    47cb:	jg     4a38 <clio_load_3DS+0x9f0>
    47d1:	cmp    $0x4140,%eax
    47d6:	jne    4404 <clio_load_3DS+0x3bc>
    47dc:	sub    $0xc,%esp
    47df:	push   $0x1
    47e1:	call   1eec <clioIsEnabled@plt>
    47e6:	add    $0x10,%esp
    47e9:	test   %al,%al
    47eb:	jne    5540 <clio_load_3DS+0x14f8>
    47f1:	mov    -0x40(%ebp),%edi
    47f4:	mov    0x24(%edi),%edx
    47f7:	cmp    -0x48(%ebp),%edx
    47fa:	jae    550b <clio_load_3DS+0x14c3>
    4800:	mov    -0x40(%ebp),%edi
    4803:	mov    0x28(%edi),%eax
    4806:	mov    (%eax,%edx,4),%edi
    4809:	test   %edi,%edi
    480b:	je     56ce <clio_load_3DS+0x1686>
    4811:	sub    $0x8,%esp
    4814:	lea    -0x16(%ebp),%edx
    4817:	push   %edx
    4818:	push   -0x24(%ebp)
    481b:	call   236c <clio_get_16_bits_little_endian@plt>
    4820:	movl   $0x1,(%esp)
    4827:	call   1eec <clioIsEnabled@plt>
    482c:	add    $0x10,%esp
    482f:	test   %al,%al
    4831:	jne    5693 <clio_load_3DS+0x164b>
    4837:	movzwl -0x16(%ebp),%eax
    483b:	test   %eax,%eax
    483d:	mov    %eax,0x1c(%edi)
    4840:	jne    5623 <clio_load_3DS+0x15db>
    4846:	sub    $0xc,%esp
    4849:	push   $0x1
    484b:	call   1eec <clioIsEnabled@plt>
    4850:	add    $0x10,%esp
    4853:	test   %al,%al
    4855:	jne    56b0 <clio_load_3DS+0x1668>
    485b:	sub    $0xc,%esp
    485e:	push   $0x1
    4860:	call   1eec <clioIsEnabled@plt>
    4865:	add    $0x10,%esp
    4868:	test   %al,%al
    486a:	je     4370 <clio_load_3DS+0x328>
    4870:	sub    $0x8,%esp
    4873:	push   -0x4c(%ebp)
    4876:	lea    -0x1c54(%ebx),%eax
    487c:	jmp    45f5 <clio_load_3DS+0x5ad>
    4881:	lea    0x0(%esi),%esi
    4884:	cmp    $0x3d3d,%eax
    4889:	je     4370 <clio_load_3DS+0x328>
    488f:	jg     4a4d <clio_load_3DS+0xa05>
    4895:	cmp    $0x100,%eax
    489a:	jne    4404 <clio_load_3DS+0x3bc>
    48a0:	sub    $0xc,%esp
    48a3:	push   $0x1
    48a5:	call   1eec <clioIsEnabled@plt>
    48aa:	add    $0x10,%esp
    48ad:	test   %al,%al
    48af:	jne    555a <clio_load_3DS+0x1512>
    48b5:	sub    $0x8,%esp
    48b8:	lea    -0x1c(%ebp),%eax
    48bb:	push   %eax
    48bc:	push   -0x24(%ebp)
    48bf:	call   23ec <clio_get_32_bits_little_endian@plt>
    48c4:	movl   $0x1,(%esp)
    48cb:	call   1eec <clioIsEnabled@plt>
    48d0:	add    $0x10,%esp
    48d3:	test   %al,%al
    48d5:	je     4370 <clio_load_3DS+0x328>
    48db:	sub    $0x8,%esp
    48de:	push   -0x4c(%ebp)
    48e1:	lea    -0x1c2c(%ebx),%eax
    48e7:	jmp    45f5 <clio_load_3DS+0x5ad>
    48ec:	cmp    $0xa020,%eax
    48f1:	je     4b33 <clio_load_3DS+0xaeb>
    48f7:	jg     4b10 <clio_load_3DS+0xac8>
    48fd:	cmp    $0xa010,%eax
    4902:	jne    4404 <clio_load_3DS+0x3bc>
    4908:	movl   $0x1,-0x34(%ebp)
    490f:	jmp    4370 <clio_load_3DS+0x328>
    4914:	cmp    $0xa33a,%eax
    4919:	je     5230 <clio_load_3DS+0x11e8>
    491f:	jg     4aa4 <clio_load_3DS+0xa5c>
    4925:	cmp    $0xa300,%eax
    492a:	jne    4404 <clio_load_3DS+0x3bc>
    4930:	sub    $0xc,%esp
    4933:	push   $0x1
    4935:	call   1eec <clioIsEnabled@plt>
    493a:	add    $0x10,%esp
    493d:	test   %al,%al
    493f:	jne    55ef <clio_load_3DS+0x15a7>
    4945:	sub    $0x8,%esp
    4948:	push   -0x24(%ebp)
    494b:	push   -0x2c(%ebp)
    494e:	call   25fc <clio_get_file_string@plt>
    4953:	movl   $0x1,(%esp)
    495a:	call   1eec <clioIsEnabled@plt>
    495f:	add    $0x10,%esp
    4962:	test   %al,%al
    4964:	jne    55cf <clio_load_3DS+0x1587>
    496a:	sub    $0x8,%esp
    496d:	mov    -0x40(%ebp),%ecx
    4970:	push   0x18(%ecx)
    4973:	push   -0x30(%ebp)
    4976:	call   261c <strcpy@plt>
    497b:	pop    %esi
    497c:	pop    %edi
    497d:	push   -0x2c(%ebp)
    4980:	push   %eax
    4981:	call   230c <strcat@plt>
    4986:	mov    %eax,-0x30(%ebp)
    4989:	movl   $0x1,(%esp)
    4990:	call   1eec <clioIsEnabled@plt>
    4995:	add    $0x10,%esp
    4998:	test   %al,%al
    499a:	jne    55b4 <clio_load_3DS+0x156c>
    49a0:	mov    -0x40(%ebp),%ecx
    49a3:	mov    0x1c(%ecx),%esi
    49a6:	cld
    49a7:	mov    %esi,-0x78(%ebp)
    49aa:	xor    %eax,%eax
    49ac:	mov    -0x30(%ebp),%edi
    49af:	mov    $0xffffffff,%ecx
    49b4:	repnz scas %es:(%edi),%al
    49b6:	sub    $0xc,%esp
    49b9:	mov    -0x40(%ebp),%edx
    49bc:	not    %ecx
    49be:	mov    0x20(%edx),%esi
    49c1:	push   %ecx
    49c2:	call   20cc <malloc@plt>
    49c7:	mov    -0x78(%ebp),%edx
    49ca:	mov    %eax,-0x4(%esi,%edx,4)
    49ce:	pop    %eax
    49cf:	pop    %edx
    49d0:	push   -0x30(%ebp)
    49d3:	mov    -0x40(%ebp),%ecx
    49d6:	mov    0x20(%ecx),%esi
    49d9:	mov    0x1c(%ecx),%eax
    49dc:	push   -0x4(%esi,%eax,4)
    49e0:	call   261c <strcpy@plt>
    49e5:	mov    -0x40(%ebp),%esi
    49e8:	mov    0x1c(%esi),%edi
    49eb:	mov    0x20(%esi),%edx
    49ee:	mov    %eax,-0x4(%edx,%edi,4)
    49f2:	movl   $0x1,(%esp)
    49f9:	call   1eec <clioIsEnabled@plt>
    49fe:	add    $0x10,%esp
    4a01:	test   %al,%al
    4a03:	jne    558e <clio_load_3DS+0x1546>
    4a09:	sub    $0xc,%esp
    4a0c:	mov    -0x30(%ebp),%esi
    4a0f:	movb   $0x0,(%esi)
    4a12:	push   $0x1
    4a14:	call   1eec <clioIsEnabled@plt>
    4a19:	add    $0x10,%esp
    4a1c:	test   %al,%al
    4a1e:	je     4370 <clio_load_3DS+0x328>
    4a24:	sub    $0x8,%esp
    4a27:	push   -0x4c(%ebp)
    4a2a:	lea    -0x1c08(%ebx),%eax
    4a30:	jmp    45f5 <clio_load_3DS+0x5ad>
    4a35:	lea    0x0(%esi),%esi
    4a38:	cmp    $0x4160,%eax
    4a3d:	jne    4404 <clio_load_3DS+0x3bc>
    4a43:	push   %eax
    4a44:	push   $0x1
    4a46:	push   $0x30
    4a48:	jmp    440e <clio_load_3DS+0x3c6>
    4a4d:	cmp    $0x4000,%eax
    4a52:	jne    4404 <clio_load_3DS+0x3bc>
    4a58:	sub    $0xc,%esp
    4a5b:	push   $0x1
    4a5d:	call   1eec <clioIsEnabled@plt>
    4a62:	add    $0x10,%esp
    4a65:	test   %al,%al
    4a67:	jne    5574 <clio_load_3DS+0x152c>
    4a6d:	sub    $0x8,%esp
    4a70:	push   -0x24(%ebp)
    4a73:	push   -0x2c(%ebp)
    4a76:	call   25fc <clio_get_file_string@plt>
    4a7b:	movl   $0x1,(%esp)
    4a82:	call   1eec <clioIsEnabled@plt>
    4a87:	add    $0x10,%esp
    4a8a:	test   %al,%al
    4a8c:	je     4370 <clio_load_3DS+0x328>
    4a92:	sub    $0x8,%esp
    4a95:	push   -0x4c(%ebp)
    4a98:	lea    -0x1bdc(%ebx),%eax
    4a9e:	jmp    45f5 <clio_load_3DS+0x5ad>
    4aa3:	nop
    4aa4:	cmp    $0xafff,%eax
    4aa9:	jne    4404 <clio_load_3DS+0x3bc>
    4aaf:	jmp    4370 <clio_load_3DS+0x328>
    4ab4:	cmp    $0xa200,%eax
    4ab9:	jne    4404 <clio_load_3DS+0x3bc>
    4abf:	sub    $0xc,%esp
    4ac2:	push   $0x1
    4ac4:	call   1eec <clioIsEnabled@plt>
    4ac9:	add    $0x10,%esp
    4acc:	test   %al,%al
    4ace:	jne    5609 <clio_load_3DS+0x15c1>
    4ad4:	mov    -0x40(%ebp),%edx
    4ad7:	mov    0x1c(%edx),%eax
    4ada:	mov    0x8(%edx),%ecx
    4add:	mov    0x14(%edx),%edi
    4ae0:	sub    $0xc,%esp
    4ae3:	mov    %eax,-0x4(%edi,%ecx,4)
    4ae7:	incl   0x1c(%edx)
    4aea:	push   $0x1
    4aec:	call   1eec <clioIsEnabled@plt>
    4af1:	add    $0x10,%esp
    4af4:	test   %al,%al
    4af6:	je     4370 <clio_load_3DS+0x328>
    4afc:	sub    $0x8,%esp
    4aff:	push   -0x4c(%ebp)
    4b02:	lea    -0x1bb4(%ebx),%eax
    4b08:	jmp    45f5 <clio_load_3DS+0x5ad>
    4b0d:	lea    0x0(%esi),%esi
    4b10:	cmp    $0xa030,%eax
    4b15:	jne    4404 <clio_load_3DS+0x3bc>
    4b1b:	movl   $0x3,-0x34(%ebp)
    4b22:	jmp    4370 <clio_load_3DS+0x328>
    4b27:	movl   $0x6,-0x34(%ebp)
    4b2e:	jmp    4370 <clio_load_3DS+0x328>
    4b33:	movl   $0x2,-0x34(%ebp)
    4b3a:	jmp    4370 <clio_load_3DS+0x328>
    4b3f:	sub    $0x8,%esp
    4b42:	push   -0x24(%ebp)
    4b45:	push   -0x2c(%ebp)
    4b48:	call   25fc <clio_get_file_string@plt>
    4b4d:	add    $0x10,%esp
    4b50:	jmp    4178 <clio_load_3DS+0x130>
    4b55:	mov    -0x40(%ebp),%eax
    4b58:	incl   0x24(%eax)
    4b5b:	jmp    4103 <clio_load_3DS+0xbb>
    4b60:	mov    -0x40(%ebp),%ecx
    4b63:	incl   0x1c(%ecx)
    4b66:	jmp    4103 <clio_load_3DS+0xbb>
    4b6b:	sub    $0x8,%esp
    4b6e:	lea    -0x1d58(%ebx),%esi
    4b74:	push   %esi
    4b75:	lea    -0x1b88(%ebx),%edi
    4b7b:	push   %edi
    4b7c:	call   234c <printf@plt>
    4b81:	add    $0x10,%esp
    4b84:	jmp    4357 <clio_load_3DS+0x30f>
    4b89:	sub    $0xc,%esp
    4b8c:	shl    $0x2,%eax
    4b8f:	push   %eax
    4b90:	call   20cc <malloc@plt>
    4b95:	mov    -0x40(%ebp),%edx
    4b98:	add    $0x10,%esp
    4b9b:	mov    %eax,0x20(%edx)
    4b9e:	jmp    42f5 <clio_load_3DS+0x2ad>
    4ba3:	push   %edi
    4ba4:	mov    -0x40(%ebp),%edi
    4ba7:	push   0x1c(%edi)
    4baa:	push   0x8(%edi)
    4bad:	push   0x24(%edi)
    4bb0:	push   %esi
    4bb1:	push   (%edi)
    4bb3:	lea    -0x1d58(%ebx),%ecx
    4bb9:	push   %ecx
    4bba:	lea    -0x1b54(%ebx),%eax
    4bc0:	push   %eax
    4bc1:	call   234c <printf@plt>
    4bc6:	add    $0x20,%esp
    4bc9:	jmp    41a9 <clio_load_3DS+0x161>
    4bce:	push   %edi
    4bcf:	push   0x18(%esi)
    4bd2:	lea    -0x1d58(%ebx),%ecx
    4bd8:	push   %ecx
    4bd9:	lea    -0x1d2d(%ebx),%edx
    4bdf:	push   %edx
    4be0:	call   234c <printf@plt>
    4be5:	add    $0x10,%esp
    4be8:	jmp    42e7 <clio_load_3DS+0x29f>
    4bed:	lea    0x0(%esi),%esi
    4bf0:	sub    $0xc,%esp
    4bf3:	push   $0x1
    4bf5:	call   1eec <clioIsEnabled@plt>
    4bfa:	add    $0x10,%esp
    4bfd:	test   %al,%al
    4bff:	jne    4f26 <clio_load_3DS+0xede>
    4c05:	mov    -0x40(%ebp),%ecx
    4c08:	incl   0x24(%ecx)
    4c0b:	jmp    4370 <clio_load_3DS+0x328>
    4c10:	sub    $0xc,%esp
    4c13:	push   $0x1
    4c15:	call   1eec <clioIsEnabled@plt>
    4c1a:	add    $0x10,%esp
    4c1d:	test   %al,%al
    4c1f:	jne    52d6 <clio_load_3DS+0x128e>
    4c25:	cmpl   $0x5,-0x34(%ebp)
    4c29:	je     52f5 <clio_load_3DS+0x12ad>
    4c2f:	ja     505b <clio_load_3DS+0x1013>
    4c35:	cmpl   $0x4,-0x34(%ebp)
    4c39:	jne    56df <clio_load_3DS+0x1697>
    4c3f:	sub    $0x8,%esp
    4c42:	lea    -0x16(%ebp),%edi
    4c45:	push   %edi
    4c46:	push   -0x24(%ebp)
    4c49:	call   236c <clio_get_16_bits_little_endian@plt>
    4c4e:	mov    -0x40(%ebp),%edx
    4c51:	mov    0x8(%edx),%ecx
    4c54:	mov    0xc(%edx),%eax
    4c57:	movzwl -0x16(%ebp),%esi
    4c5b:	mov    -0x4(%eax,%ecx,4),%edx
    4c5f:	push   %esi
    4c60:	fildl  (%esp)
    4c63:	fdivs  -0x1408(%ebx)
    4c69:	add    $0x4,%esp
    4c6c:	fmuls  -0x1404(%ebx)
    4c72:	fstps  0x44(%edx)
    4c75:	movl   $0x1,(%esp)
    4c7c:	call   1eec <clioIsEnabled@plt>
    4c81:	add    $0x10,%esp
    4c84:	test   %al,%al
    4c86:	je     4370 <clio_load_3DS+0x328>
    4c8c:	sub    $0x8,%esp
    4c8f:	push   -0x4c(%ebp)
    4c92:	lea    -0x1b08(%ebx),%eax
    4c98:	jmp    45f5 <clio_load_3DS+0x5ad>
    4c9d:	mov    -0x40(%ebp),%eax
    4ca0:	sub    $0xc,%esp
    4ca3:	mov    0x24(%eax),%ecx
    4ca6:	mov    0x28(%eax),%edx
    4ca9:	mov    (%edx,%ecx,4),%esi
    4cac:	push   $0x1
    4cae:	mov    %esi,-0x50(%ebp)
    4cb1:	call   1eec <clioIsEnabled@plt>
    4cb6:	add    $0x10,%esp
    4cb9:	test   %al,%al
    4cbb:	jne    52bc <clio_load_3DS+0x1274>
    4cc1:	sub    $0x8,%esp
    4cc4:	push   -0x24(%ebp)
    4cc7:	push   -0x2c(%ebp)
    4cca:	call   25fc <clio_get_file_string@plt>
    4ccf:	movl   $0x1,(%esp)
    4cd6:	call   1eec <clioIsEnabled@plt>
    4cdb:	add    $0x10,%esp
    4cde:	test   %al,%al
    4ce0:	jne    527f <clio_load_3DS+0x1237>
    4ce6:	mov    -0x40(%ebp),%edx
    4ce9:	mov    0x8(%edx),%esi
    4cec:	xor    %edi,%edi
    4cee:	cmp    $0x0,%esi
    4cf1:	jbe    4d18 <clio_load_3DS+0xcd0>
    4cf3:	nop
    4cf4:	mov    -0x40(%ebp),%ecx
    4cf7:	sub    $0x8,%esp
    4cfa:	mov    0x10(%ecx),%eax
    4cfd:	push   (%eax,%edi,4)
    4d00:	push   -0x2c(%ebp)
    4d03:	call   1f3c <strcmp@plt>
    4d08:	add    $0x10,%esp
    4d0b:	test   %eax,%eax
    4d0d:	je     4e42 <clio_load_3DS+0xdfa>
    4d13:	inc    %edi
    4d14:	cmp    %edi,%esi
    4d16:	ja     4cf4 <clio_load_3DS+0xcac>
    4d18:	sub    $0x8,%esp
    4d1b:	lea    -0x16(%ebp),%edi
    4d1e:	push   %edi
    4d1f:	push   -0x24(%ebp)
    4d22:	call   236c <clio_get_16_bits_little_endian@plt>
    4d27:	movl   $0x1,(%esp)
    4d2e:	call   1eec <clioIsEnabled@plt>
    4d33:	add    $0x10,%esp
    4d36:	test   %al,%al
    4d38:	jne    529f <clio_load_3DS+0x1257>
    4d3e:	movzwl -0x16(%ebp),%edi
    4d42:	mov    -0x50(%ebp),%eax
    4d45:	mov    0x24(%eax),%esi
    4d48:	lea    (%edi,%edi,2),%edx
    4d4b:	sub    $0xc,%esp
    4d4e:	mov    %edx,0x4(%esi)
    4d51:	shl    $0x2,%edx
    4d54:	push   %edx
    4d55:	call   20cc <malloc@plt>
    4d5a:	xor    %edi,%edi
    4d5c:	add    $0x10,%esp
    4d5f:	cmpw   $0x0,-0x16(%ebp)
    4d64:	mov    %eax,0x8(%esi)
    4d67:	je     4dca <clio_load_3DS+0xd82>
    4d69:	mov    -0x68(%ebp),%ecx
    4d6c:	lea    -0x1e(%ebp),%esi
    4d6f:	sub    -0x38(%ebp),%ecx
    4d72:	mov    %esi,-0x6c(%ebp)
    4d75:	mov    %ecx,-0x54(%ebp)
    4d78:	xor    %esi,%esi
    4d7a:	mov    %esi,%esi
    4d7c:	sub    $0x8,%esp
    4d7f:	push   -0x6c(%ebp)
    4d82:	push   -0x24(%ebp)
    4d85:	call   236c <clio_get_16_bits_little_endian@plt>
    4d8a:	movzwl -0x1e(%ebp),%eax
    4d8e:	mov    -0x50(%ebp),%ecx
    4d91:	add    -0x54(%ebp),%eax
    4d94:	mov    0x24(%ecx),%edx
    4d97:	lea    (%eax,%eax,2),%eax
    4d9a:	mov    0x8(%edx),%ecx
    4d9d:	shl    $0x2,%eax
    4da0:	mov    -0x44(%ebp),%edx
    4da3:	mov    (%eax,%edx,1),%edx
    4da6:	mov    %edx,(%esi,%ecx,1)
    4da9:	add    -0x44(%ebp),%eax
    4dac:	mov    0x4(%eax),%edx
    4daf:	lea    (%esi,%ecx,1),%ecx
    4db2:	mov    %edx,0x4(%ecx)
    4db5:	inc    %edi
    4db6:	movzwl -0x16(%ebp),%edx
    4dba:	mov    0x8(%eax),%eax
    4dbd:	add    $0x10,%esp
    4dc0:	add    $0xc,%esi
    4dc3:	cmp    %edi,%edx
    4dc5:	mov    %eax,0x8(%ecx)
    4dc8:	ja     4d7c <clio_load_3DS+0xd34>
    4dca:	mov    -0x3c(%ebp),%esi
    4dcd:	mov    %esi,%eax
    4dcf:	sub    $0xc,%esp
    4dd2:	mov    -0x50(%ebp),%edx
    4dd5:	shl    $0x2,%eax
    4dd8:	mov    %esi,0xc(%edx)
    4ddb:	push   %eax
    4ddc:	call   20cc <malloc@plt>
    4de1:	xor    %edx,%edx
    4de3:	mov    -0x50(%ebp),%edi
    4de6:	add    $0x10,%esp
    4de9:	mov    %eax,%ecx
    4deb:	cmp    %esi,%edx
    4ded:	mov    %eax,0x10(%edi)
    4df0:	jmp    4e05 <clio_load_3DS+0xdbd>
    4df2:	mov    %esi,%esi
    4df4:	mov    -0x40(%ebp),%esi
    4df7:	mov    (%esi),%edi
    4df9:	sub    -0x3c(%ebp),%edi
    4dfc:	add    %edx,%edi
    4dfe:	mov    %edi,(%ecx,%edx,4)
    4e01:	inc    %edx
    4e02:	cmp    -0x3c(%ebp),%edx
    4e05:	jb     4df4 <clio_load_3DS+0xdac>
    4e07:	sub    $0xc,%esp
    4e0a:	push   $0x1
    4e0c:	call   1eec <clioIsEnabled@plt>
    4e11:	add    $0x10,%esp
    4e14:	test   %al,%al
    4e16:	jne    532a <clio_load_3DS+0x12e2>
    4e1c:	sub    $0xc,%esp
    4e1f:	push   $0x1
    4e21:	call   1eec <clioIsEnabled@plt>
    4e26:	add    $0x10,%esp
    4e29:	test   %al,%al
    4e2b:	je     4370 <clio_load_3DS+0x328>
    4e31:	sub    $0x8,%esp
    4e34:	push   -0x4c(%ebp)
    4e37:	lea    -0x1ae0(%ebx),%eax
    4e3d:	jmp    45f5 <clio_load_3DS+0x5ad>
    4e42:	sub    $0xc,%esp
    4e45:	mov    -0x50(%ebp),%esi
    4e48:	mov    %edi,(%esi)
    4e4a:	push   $0x1
    4e4c:	call   1eec <clioIsEnabled@plt>
    4e51:	add    $0x10,%esp
    4e54:	test   %al,%al
    4e56:	jne    4f40 <clio_load_3DS+0xef8>
    4e5c:	mov    -0x40(%ebp),%edx
    4e5f:	mov    0x8(%edx),%esi
    4e62:	inc    %edi
    4e63:	jmp    4d14 <clio_load_3DS+0xccc>
    4e68:	sub    $0xc,%esp
    4e6b:	push   $0x1
    4e6d:	call   1eec <clioIsEnabled@plt>
    4e72:	add    $0x10,%esp
    4e75:	test   %al,%al
    4e77:	jne    5385 <clio_load_3DS+0x133d>
    4e7d:	push   %eax
    4e7e:	mov    -0x14(%ebp),%eax
    4e81:	push   $0x1
    4e83:	sub    $0x6,%eax
    4e86:	push   %eax
    4e87:	push   -0x24(%ebp)
    4e8a:	call   220c <fseek@plt>
    4e8f:	movl   $0x1,(%esp)
    4e96:	call   1eec <clioIsEnabled@plt>
    4e9b:	add    $0x10,%esp
    4e9e:	test   %al,%al
    4ea0:	je     4370 <clio_load_3DS+0x328>
    4ea6:	sub    $0x8,%esp
    4ea9:	push   -0x4c(%ebp)
    4eac:	lea    -0x1ab4(%ebx),%eax
    4eb2:	jmp    45f5 <clio_load_3DS+0x5ad>
    4eb7:	sub    $0xc,%esp
    4eba:	push   $0x1
    4ebc:	call   1eec <clioIsEnabled@plt>
    4ec1:	add    $0x10,%esp
    4ec4:	test   %al,%al
    4ec6:	jne    536b <clio_load_3DS+0x1323>
    4ecc:	sub    $0x8,%esp
    4ecf:	push   -0x24(%ebp)
    4ed2:	mov    -0x40(%ebp),%esi
    4ed5:	mov    0x8(%esi),%edx
    4ed8:	mov    0x10(%esi),%edi
    4edb:	push   (%edi,%edx,4)
    4ede:	call   25fc <clio_get_file_string@plt>
    4ee3:	movl   $0x1,(%esp)
    4eea:	call   1eec <clioIsEnabled@plt>
    4eef:	add    $0x10,%esp
    4ef2:	test   %al,%al
    4ef4:	jne    5348 <clio_load_3DS+0x1300>
    4efa:	sub    $0xc,%esp
    4efd:	mov    -0x40(%ebp),%edi
    4f00:	incl   0x8(%edi)
    4f03:	push   $0x1
    4f05:	call   1eec <clioIsEnabled@plt>
    4f0a:	add    $0x10,%esp
    4f0d:	test   %al,%al
    4f0f:	je     4370 <clio_load_3DS+0x328>
    4f15:	sub    $0x8,%esp
    4f18:	push   -0x4c(%ebp)
    4f1b:	lea    -0x1a90(%ebx),%eax
    4f21:	jmp    45f5 <clio_load_3DS+0x5ad>
    4f26:	sub    $0x8,%esp
    4f29:	push   -0x4c(%ebp)
    4f2c:	lea    -0x1a64(%ebx),%esi
    4f32:	push   %esi
    4f33:	call   234c <printf@plt>
    4f38:	add    $0x10,%esp
    4f3b:	jmp    4c05 <clio_load_3DS+0xbbd>
    4f40:	sub    $0xc,%esp
    4f43:	push   %edi
    4f44:	mov    -0x40(%ebp),%esi
    4f47:	push   0x24(%esi)
    4f4a:	mov    -0x50(%ebp),%ecx
    4f4d:	push   (%ecx)
    4f4f:	push   -0x4c(%ebp)
    4f52:	lea    -0x1a3c(%ebx),%eax
    4f58:	push   %eax
    4f59:	call   234c <printf@plt>
    4f5e:	mov    -0x40(%ebp),%edx
    4f61:	mov    0x8(%edx),%esi
    4f64:	inc    %edi
    4f65:	add    $0x20,%esp
    4f68:	cmp    %edi,%esi
    4f6a:	jmp    4d16 <clio_load_3DS+0xcce>
    4f6f:	sub    $0xc,%esp
    4f72:	push   $0x1
    4f74:	call   1eec <clioIsEnabled@plt>
    4f79:	add    $0x10,%esp
    4f7c:	test   %al,%al
    4f7e:	jne    5433 <clio_load_3DS+0x13eb>
    4f84:	sub    $0x8,%esp
    4f87:	lea    -0x16(%ebp),%eax
    4f8a:	push   %eax
    4f8b:	push   -0x24(%ebp)
    4f8e:	call   236c <clio_get_16_bits_little_endian@plt>
    4f93:	movl   $0x1,(%esp)
    4f9a:	call   1eec <clioIsEnabled@plt>
    4f9f:	add    $0x10,%esp
    4fa2:	test   %al,%al
    4fa4:	jne    5416 <clio_load_3DS+0x13ce>
    4faa:	mov    -0x40(%ebp),%ecx
    4fad:	mov    (%ecx),%edx
    4faf:	mov    -0x16(%ebp),%cx
    4fb3:	movzwl %cx,%esi
    4fb6:	lea    (%edx,%esi,1),%eax
    4fb9:	cmp    %edx,%eax
    4fbb:	mov    %edx,%edi
    4fbd:	jbe    5028 <clio_load_3DS+0xfe0>
    4fbf:	lea    (%edx,%edx,2),%eax
    4fc2:	lea    0x0(,%eax,4),%esi
    4fc9:	mov    -0x40(%ebp),%edx
    4fcc:	mov    0x4(%edx),%eax
    4fcf:	sub    $0x8,%esp
    4fd2:	add    %esi,%eax
    4fd4:	push   %eax
    4fd5:	push   -0x24(%ebp)
    4fd8:	call   23ec <clio_get_32_bits_little_endian@plt>
    4fdd:	pop    %ecx
    4fde:	mov    -0x40(%ebp),%ecx
    4fe1:	mov    0x4(%ecx),%edx
    4fe4:	add    %esi,%edx
    4fe6:	pop    %eax
    4fe7:	add    $0x4,%edx
    4fea:	push   %edx
    4feb:	push   -0x24(%ebp)
    4fee:	call   23ec <clio_get_32_bits_little_endian@plt>
    4ff3:	pop    %eax
    4ff4:	mov    -0x40(%ebp),%eax
    4ff7:	mov    0x4(%eax),%ecx
    4ffa:	add    %esi,%ecx
    4ffc:	pop    %edx
    4ffd:	add    $0x8,%ecx
    5000:	push   %ecx
    5001:	push   -0x24(%ebp)
    5004:	call   23ec <clio_get_32_bits_little_endian@plt>
    5009:	mov    -0x16(%ebp),%cx
    500d:	movzwl %cx,%edx
    5010:	mov    %edx,-0x74(%ebp)
    5013:	mov    -0x40(%ebp),%eax
    5016:	mov    (%eax),%edx
    5018:	mov    -0x74(%ebp),%eax
    501b:	inc    %edi
    501c:	add    %edx,%eax
    501e:	add    $0x10,%esp
    5021:	add    $0xc,%esi
    5024:	cmp    %edi,%eax
    5026:	ja     4fc9 <clio_load_3DS+0xf81>
    5028:	movzwl %cx,%edi
    502b:	sub    $0xc,%esp
    502e:	add    %edi,%edx
    5030:	mov    -0x40(%ebp),%esi
    5033:	mov    %edx,(%esi)
    5035:	push   $0x1
    5037:	mov    %edi,-0x3c(%ebp)
    503a:	call   1eec <clioIsEnabled@plt>
    503f:	add    $0x10,%esp
    5042:	test   %al,%al
    5044:	je     4370 <clio_load_3DS+0x328>
    504a:	sub    $0x8,%esp
    504d:	push   -0x4c(%ebp)
    5050:	lea    -0x19ec(%ebx),%eax
    5056:	jmp    45f5 <clio_load_3DS+0x5ad>
    505b:	cmpl   $0x6,-0x34(%ebp)
    505f:	jne    56df <clio_load_3DS+0x1697>
    5065:	sub    $0x8,%esp
    5068:	lea    -0x16(%ebp),%edx
    506b:	push   %edx
    506c:	push   -0x24(%ebp)
    506f:	call   236c <clio_get_16_bits_little_endian@plt>
    5074:	mov    -0x40(%ebp),%esi
    5077:	mov    0x8(%esi),%ecx
    507a:	mov    0xc(%esi),%edi
    507d:	movzwl -0x16(%ebp),%eax
    5081:	mov    -0x4(%edi,%ecx,4),%edx
    5085:	push   %eax
    5086:	fildl  (%esp)
    5089:	fdivs  -0x1408(%ebx)
    508f:	fsubrs -0x1410(%ebx)
    5095:	add    $0x4,%esp
    5098:	fstps  0x20(%edx)
    509b:	jmp    4c75 <clio_load_3DS+0xc2d>
    50a0:	sub    $0xc,%esp
    50a3:	push   $0x1
    50a5:	call   1eec <clioIsEnabled@plt>
    50aa:	add    $0x10,%esp
    50ad:	test   %al,%al
    50af:	jne    544d <clio_load_3DS+0x1405>
    50b5:	push   %eax
    50b6:	push   $0x1
    50b8:	push   $0x4
    50ba:	push   -0x24(%ebp)
    50bd:	call   220c <fseek@plt>
    50c2:	movl   $0x1,(%esp)
    50c9:	call   1eec <clioIsEnabled@plt>
    50ce:	add    $0x10,%esp
    50d1:	test   %al,%al
    50d3:	je     4370 <clio_load_3DS+0x328>
    50d9:	sub    $0x8,%esp
    50dc:	push   -0x4c(%ebp)
    50df:	lea    -0x19c8(%ebx),%eax
    50e5:	jmp    45f5 <clio_load_3DS+0x5ad>
    50ea:	sub    $0xc,%esp
    50ed:	push   $0x1
    50ef:	call   1eec <clioIsEnabled@plt>
    50f4:	add    $0x10,%esp
    50f7:	test   %al,%al
    50f9:	jne    53fc <clio_load_3DS+0x13b4>
    50ff:	mov    -0x14(%ebp),%ecx
    5102:	push   %eax
    5103:	push   $0x1
    5105:	sub    $0x6,%ecx
    5108:	push   %ecx
    5109:	push   -0x24(%ebp)
    510c:	call   220c <fseek@plt>
    5111:	movl   $0x1,(%esp)
    5118:	call   1eec <clioIsEnabled@plt>
    511d:	add    $0x10,%esp
    5120:	test   %al,%al
    5122:	je     4370 <clio_load_3DS+0x328>
    5128:	sub    $0x8,%esp
    512b:	push   -0x4c(%ebp)
    512e:	lea    -0x19a4(%ebx),%eax
    5134:	jmp    45f5 <clio_load_3DS+0x5ad>
    5139:	sub    $0xc,%esp
    513c:	push   $0x1
    513e:	call   1eec <clioIsEnabled@plt>
    5143:	add    $0x10,%esp
    5146:	test   %al,%al
    5148:	jne    5486 <clio_load_3DS+0x143e>
    514e:	cmpl   $0x2,-0x34(%ebp)
    5152:	je     54a5 <clio_load_3DS+0x145d>
    5158:	ja     5467 <clio_load_3DS+0x141f>
    515e:	cmpl   $0x1,-0x34(%ebp)
    5162:	jne    56df <clio_load_3DS+0x1697>
    5168:	mov    -0x40(%ebp),%esi
    516b:	mov    0x8(%esi),%edx
    516e:	mov    0xc(%esi),%eax
    5171:	mov    -0x4(%eax,%edx,4),%edi
    5175:	add    $0x4,%edi
    5178:	push   -0x24(%ebp)
    517b:	push   $0x1
    517d:	push   $0x1
    517f:	lea    -0x1f(%ebp),%esi
    5182:	push   %esi
    5183:	call   210c <fread@plt>
    5188:	movzbw -0x1f(%ebp),%ax
    518d:	push   %eax
    518e:	filds  (%esp)
    5191:	lea    -0x1414(%ebx),%edx
    5197:	add    $0x4,%esp
    519a:	fdivs  (%edx)
    519c:	fstps  (%edi)
    519e:	push   -0x24(%ebp)
    51a1:	push   $0x1
    51a3:	push   $0x1
    51a5:	push   %esi
    51a6:	call   210c <fread@plt>
    51ab:	movzbw -0x1f(%ebp),%cx
    51b0:	push   %ecx
    51b1:	filds  (%esp)
    51b4:	lea    -0x1414(%ebx),%eax
    51ba:	add    $0x24,%esp
    51bd:	fdivs  (%eax)
    51bf:	fstps  0x4(%edi)
    51c2:	push   -0x24(%ebp)
    51c5:	push   $0x1
    51c7:	push   $0x1
    51c9:	push   %esi
    51ca:	call   210c <fread@plt>
    51cf:	movzbw -0x1f(%ebp),%dx
    51d4:	push   %edx
    51d5:	filds  (%esp)
    51d8:	mov    -0x40(%ebp),%esi
    51db:	lea    -0x1414(%ebx),%ecx
    51e1:	mov    0xc(%esi),%eax
    51e4:	fdivs  (%ecx)
    51e6:	mov    0x8(%esi),%edx
    51e9:	mov    -0x1410(%ebx),%ecx
    51ef:	mov    -0x4(%eax,%edx,4),%edx
    51f3:	fstps  0x8(%edi)
    51f6:	mov    %ecx,0xc(%edi)
    51f9:	mov    -0x140c(%ebx),%edi
    51ff:	mov    %edi,0x34(%edx)
    5202:	mov    %edi,0x38(%edx)
    5205:	mov    %edi,0x3c(%edx)
    5208:	mov    %ecx,0x40(%edx)
    520b:	pop    %edi
    520c:	pop    %eax
    520d:	push   $0x1
    520f:	call   1eec <clioIsEnabled@plt>
    5214:	add    $0x10,%esp
    5217:	test   %al,%al
    5219:	je     4370 <clio_load_3DS+0x328>
    521f:	sub    $0x8,%esp
    5222:	push   -0x4c(%ebp)
    5225:	lea    -0x1970(%ebx),%eax
    522b:	jmp    45f5 <clio_load_3DS+0x5ad>
    5230:	sub    $0xc,%esp
    5233:	push   $0x1
    5235:	call   1eec <clioIsEnabled@plt>
    523a:	add    $0x10,%esp
    523d:	test   %al,%al
    523f:	jne    54f1 <clio_load_3DS+0x14a9>
    5245:	mov    -0x14(%ebp),%edi
    5248:	push   %eax
    5249:	push   $0x1
    524b:	sub    $0x6,%edi
    524e:	push   %edi
    524f:	push   -0x24(%ebp)
    5252:	call   220c <fseek@plt>
    5257:	movl   $0x1,(%esp)
    525e:	call   1eec <clioIsEnabled@plt>
    5263:	add    $0x10,%esp
    5266:	test   %al,%al
    5268:	je     4370 <clio_load_3DS+0x328>
    526e:	sub    $0x8,%esp
    5271:	push   -0x4c(%ebp)
    5274:	lea    -0x1944(%ebx),%eax
    527a:	jmp    45f5 <clio_load_3DS+0x5ad>
    527f:	push   -0x2c(%ebp)
    5282:	mov    -0x40(%ebp),%ecx
    5285:	push   0x24(%ecx)
    5288:	push   -0x4c(%ebp)
    528b:	lea    -0x1918(%ebx),%esi
    5291:	push   %esi
    5292:	call   234c <printf@plt>
    5297:	add    $0x10,%esp
    529a:	jmp    4ce6 <clio_load_3DS+0xc9e>
    529f:	movzwl -0x16(%ebp),%ecx
    52a3:	push   %eax
    52a4:	push   %ecx
    52a5:	push   -0x4c(%ebp)
    52a8:	lea    -0x1d14(%ebx),%eax
    52ae:	push   %eax
    52af:	call   234c <printf@plt>
    52b4:	add    $0x10,%esp
    52b7:	jmp    4d3e <clio_load_3DS+0xcf6>
    52bc:	sub    $0x8,%esp
    52bf:	push   -0x4c(%ebp)
    52c2:	lea    -0x18f4(%ebx),%edi
    52c8:	push   %edi
    52c9:	call   234c <printf@plt>
    52ce:	add    $0x10,%esp
    52d1:	jmp    4cc1 <clio_load_3DS+0xc79>
    52d6:	sub    $0x8,%esp
    52d9:	push   -0x4c(%ebp)
    52dc:	lea    -0x18c8(%ebx),%edi
    52e2:	push   %edi
    52e3:	call   234c <printf@plt>
    52e8:	add    $0x10,%esp
    52eb:	cmpl   $0x5,-0x34(%ebp)
    52ef:	jne    4c2f <clio_load_3DS+0xbe7>
    52f5:	sub    $0x8,%esp
    52f8:	lea    -0x16(%ebp),%esi
    52fb:	push   %esi
    52fc:	push   -0x24(%ebp)
    52ff:	call   236c <clio_get_16_bits_little_endian@plt>
    5304:	mov    -0x40(%ebp),%edi
    5307:	mov    0x8(%edi),%edx
    530a:	mov    0xc(%edi),%eax
    530d:	movzwl -0x16(%ebp),%esi
    5311:	mov    -0x4(%eax,%edx,4),%edx
    5315:	push   %esi
    5316:	fildl  (%esp)
    5319:	fdivs  -0x1408(%ebx)
    531f:	add    $0x4,%esp
    5322:	fmuls  0x44(%edx)
    5325:	jmp    4c72 <clio_load_3DS+0xc2a>
    532a:	mov    -0x40(%ebp),%eax
    532d:	push   %edi
    532e:	push   0x24(%eax)
    5331:	push   -0x4c(%ebp)
    5334:	lea    -0x189c(%ebx),%ecx
    533a:	push   %ecx
    533b:	call   234c <printf@plt>
    5340:	add    $0x10,%esp
    5343:	jmp    4e1c <clio_load_3DS+0xdd4>
    5348:	mov    0x8(%esi),%eax
    534b:	mov    0x10(%esi),%ecx
    534e:	push   (%ecx,%eax,4)
    5351:	push   0x8(%esi)
    5354:	push   -0x4c(%ebp)
    5357:	lea    -0x1878(%ebx),%esi
    535d:	push   %esi
    535e:	call   234c <printf@plt>
    5363:	add    $0x10,%esp
    5366:	jmp    4efa <clio_load_3DS+0xeb2>
    536b:	sub    $0x8,%esp
    536e:	push   -0x4c(%ebp)
    5371:	lea    -0x1858(%ebx),%eax
    5377:	push   %eax
    5378:	call   234c <printf@plt>
    537d:	add    $0x10,%esp
    5380:	jmp    4ecc <clio_load_3DS+0xe84>
    5385:	sub    $0x8,%esp
    5388:	push   -0x4c(%ebp)
    538b:	lea    -0x182c(%ebx),%ecx
    5391:	push   %ecx
    5392:	call   234c <printf@plt>
    5397:	add    $0x10,%esp
    539a:	jmp    4e7d <clio_load_3DS+0xe35>
    539f:	sub    $0xc,%esp
    53a2:	push   $0x1
    53a4:	call   1eec <clioIsEnabled@plt>
    53a9:	add    $0x10,%esp
    53ac:	test   %al,%al
    53ae:	je     4461 <clio_load_3DS+0x419>
    53b4:	lea    -0x1d58(%ebx),%edx
    53ba:	push   %edx
    53bb:	push   $0x298
    53c0:	lea    -0x1cfb(%ebx),%esi
    53c6:	push   %esi
    53c7:	lea    -0x1804(%ebx),%edi
    53cd:	push   %edi
    53ce:	call   234c <printf@plt>
    53d3:	add    $0x10,%esp
    53d6:	jmp    4461 <clio_load_3DS+0x419>
    53db:	sub    $0xc,%esp
    53de:	push   $0x3
    53e0:	call   20cc <malloc@plt>
    53e5:	mov    -0x40(%ebp),%edi
    53e8:	add    $0x10,%esp
    53eb:	mov    %eax,0x18(%edi)
    53ee:	movw   $0x2f2e,(%eax)
    53f3:	movb   $0x0,0x2(%eax)
    53f7:	jmp    42e7 <clio_load_3DS+0x29f>
    53fc:	sub    $0x8,%esp
    53ff:	push   -0x4c(%ebp)
    5402:	lea    -0x17dc(%ebx),%edx
    5408:	push   %edx
    5409:	call   234c <printf@plt>
    540e:	add    $0x10,%esp
    5411:	jmp    50ff <clio_load_3DS+0x10b7>
    5416:	movzwl -0x16(%ebp),%esi
    541a:	push   %eax
    541b:	push   %esi
    541c:	push   -0x4c(%ebp)
    541f:	lea    -0x17a8(%ebx),%edi
    5425:	push   %edi
    5426:	call   234c <printf@plt>
    542b:	add    $0x10,%esp
    542e:	jmp    4faa <clio_load_3DS+0xf62>
    5433:	sub    $0x8,%esp
    5436:	push   -0x4c(%ebp)
    5439:	lea    -0x1774(%ebx),%edx
    543f:	push   %edx
    5440:	call   234c <printf@plt>
    5445:	add    $0x10,%esp
    5448:	jmp    4f84 <clio_load_3DS+0xf3c>
    544d:	sub    $0x8,%esp
    5450:	push   -0x4c(%ebp)
    5453:	lea    -0x174c(%ebx),%ecx
    5459:	push   %ecx
    545a:	call   234c <printf@plt>
    545f:	add    $0x10,%esp
    5462:	jmp    50b5 <clio_load_3DS+0x106d>
    5467:	cmpl   $0x3,-0x34(%ebp)
    546b:	jne    56df <clio_load_3DS+0x1697>
    5471:	mov    -0x40(%ebp),%eax
    5474:	mov    0x8(%eax),%esi
    5477:	mov    0xc(%eax),%ecx
    547a:	mov    -0x4(%ecx,%esi,4),%edi
    547e:	add    $0x24,%edi
    5481:	jmp    5178 <clio_load_3DS+0x1130>
    5486:	sub    $0x8,%esp
    5489:	push   -0x4c(%ebp)
    548c:	lea    -0x1724(%ebx),%edi
    5492:	push   %edi
    5493:	call   234c <printf@plt>
    5498:	add    $0x10,%esp
    549b:	cmpl   $0x2,-0x34(%ebp)
    549f:	jne    5158 <clio_load_3DS+0x1110>
    54a5:	mov    -0x40(%ebp),%edi
    54a8:	mov    0x8(%edi),%edx
    54ab:	mov    0xc(%edi),%eax
    54ae:	mov    -0x4(%eax,%edx,4),%edi
    54b2:	add    $0x14,%edi
    54b5:	jmp    5178 <clio_load_3DS+0x1130>
    54ba:	movzwl -0x16(%ebp),%edi
    54be:	push   %ecx
    54bf:	push   %edi
    54c0:	push   -0x4c(%ebp)
    54c3:	lea    -0x16f4(%ebx),%edx
    54c9:	push   %edx
    54ca:	call   234c <printf@plt>
    54cf:	add    $0x10,%esp
    54d2:	jmp    46b2 <clio_load_3DS+0x66a>
    54d7:	sub    $0x8,%esp
    54da:	push   -0x4c(%ebp)
    54dd:	lea    -0x16c8(%ebx),%ecx
    54e3:	push   %ecx
    54e4:	call   234c <printf@plt>
    54e9:	add    $0x10,%esp
    54ec:	jmp    468c <clio_load_3DS+0x644>
    54f1:	sub    $0x8,%esp
    54f4:	push   -0x4c(%ebp)
    54f7:	lea    -0x16a4(%ebx),%esi
    54fd:	push   %esi
    54fe:	call   234c <printf@plt>
    5503:	add    $0x10,%esp
    5506:	jmp    5245 <clio_load_3DS+0x11fd>
    550b:	sub    $0xc,%esp
    550e:	push   $0x1
    5510:	call   1eec <clioIsEnabled@plt>
    5515:	add    $0x10,%esp
    5518:	test   %al,%al
    551a:	je     4404 <clio_load_3DS+0x3bc>
    5520:	push   -0x48(%ebp)
    5523:	mov    -0x40(%ebp),%ecx
    5526:	push   0x24(%ecx)
    5529:	push   -0x4c(%ebp)
    552c:	lea    -0x1674(%ebx),%esi
    5532:	push   %esi
    5533:	call   234c <printf@plt>
    5538:	add    $0x10,%esp
    553b:	jmp    4404 <clio_load_3DS+0x3bc>
    5540:	sub    $0x8,%esp
    5543:	push   -0x4c(%ebp)
    5546:	lea    -0x1614(%ebx),%edx
    554c:	push   %edx
    554d:	call   234c <printf@plt>
    5552:	add    $0x10,%esp
    5555:	jmp    47f1 <clio_load_3DS+0x7a9>
    555a:	sub    $0x8,%esp
    555d:	push   -0x4c(%ebp)
    5560:	lea    -0x15ec(%ebx),%edx
    5566:	push   %edx
    5567:	call   234c <printf@plt>
    556c:	add    $0x10,%esp
    556f:	jmp    48b5 <clio_load_3DS+0x86d>
    5574:	sub    $0x8,%esp
    5577:	push   -0x4c(%ebp)
    557a:	lea    -0x15c4(%ebx),%edi
    5580:	push   %edi
    5581:	call   234c <printf@plt>
    5586:	add    $0x10,%esp
    5589:	jmp    4a6d <clio_load_3DS+0xa25>
    558e:	mov    0x1c(%esi),%edx
    5591:	mov    0x20(%esi),%ecx
    5594:	push   -0x4(%ecx,%edx,4)
    5598:	mov    0x1c(%esi),%eax
    559b:	dec    %eax
    559c:	push   %eax
    559d:	push   -0x4c(%ebp)
    55a0:	lea    -0x1598(%ebx),%edi
    55a6:	push   %edi
    55a7:	call   234c <printf@plt>
    55ac:	add    $0x10,%esp
    55af:	jmp    4a09 <clio_load_3DS+0x9c1>
    55b4:	push   %ecx
    55b5:	push   -0x30(%ebp)
    55b8:	push   -0x4c(%ebp)
    55bb:	lea    -0x1574(%ebx),%eax
    55c1:	push   %eax
    55c2:	call   234c <printf@plt>
    55c7:	add    $0x10,%esp
    55ca:	jmp    49a0 <clio_load_3DS+0x958>
    55cf:	mov    -0x40(%ebp),%edi
    55d2:	push   0x18(%edi)
    55d5:	push   -0x2c(%ebp)
    55d8:	push   -0x4c(%ebp)
    55db:	lea    -0x1550(%ebx),%esi
    55e1:	push   %esi
    55e2:	call   234c <printf@plt>
    55e7:	add    $0x10,%esp
    55ea:	jmp    496a <clio_load_3DS+0x922>
    55ef:	sub    $0x8,%esp
    55f2:	push   -0x4c(%ebp)
    55f5:	lea    -0x1524(%ebx),%edx
    55fb:	push   %edx
    55fc:	call   234c <printf@plt>
    5601:	add    $0x10,%esp
    5604:	jmp    4945 <clio_load_3DS+0x8fd>
    5609:	sub    $0x8,%esp
    560c:	push   -0x4c(%ebp)
    560f:	lea    -0x14f4(%ebx),%edx
    5615:	push   %edx
    5616:	call   234c <printf@plt>
    561b:	add    $0x10,%esp
    561e:	jmp    4ad4 <clio_load_3DS+0xa8c>
    5623:	sub    $0xc,%esp
    5626:	shl    $0x3,%eax
    5629:	push   %eax
    562a:	call   20cc <malloc@plt>
    562f:	xor    %esi,%esi
    5631:	add    $0x10,%esp
    5634:	cmpw   $0x0,-0x16(%ebp)
    5639:	mov    %eax,0x20(%edi)
    563c:	je     4846 <clio_load_3DS+0x7fe>
    5642:	lea    -0x1c(%ebp),%eax
    5645:	mov    %eax,-0x64(%ebp)
    5648:	mov    %eax,-0x70(%ebp)
    564b:	sub    $0x8,%esp
    564e:	push   -0x70(%ebp)
    5651:	push   -0x24(%ebp)
    5654:	call   23ec <clio_get_32_bits_little_endian@plt>
    5659:	mov    0x20(%edi),%ecx
    565c:	mov    -0x1c(%ebp),%eax
    565f:	mov    %eax,(%ecx,%esi,8)
    5662:	pop    %edx
    5663:	pop    %ecx
    5664:	mov    -0x64(%ebp),%edx
    5667:	push   %edx
    5668:	push   -0x24(%ebp)
    566b:	mov    %edx,-0x70(%ebp)
    566e:	call   23ec <clio_get_32_bits_little_endian@plt>
    5673:	mov    -0x1c(%ebp),%eax
    5676:	xor    $0x80000000,%eax
    567b:	mov    0x20(%edi),%ecx
    567e:	mov    %eax,0x4(%ecx,%esi,8)
    5682:	movzwl -0x16(%ebp),%edx
    5686:	inc    %esi
    5687:	add    $0x10,%esp
    568a:	cmp    %esi,%edx
    568c:	ja     564b <clio_load_3DS+0x1603>
    568e:	jmp    4846 <clio_load_3DS+0x7fe>
    5693:	movzwl -0x16(%ebp),%ecx
    5697:	push   %esi
    5698:	push   %ecx
    5699:	push   -0x4c(%ebp)
    569c:	lea    -0x1cf1(%ebx),%esi
    56a2:	push   %esi
    56a3:	call   234c <printf@plt>
    56a8:	add    $0x10,%esp
    56ab:	jmp    4837 <clio_load_3DS+0x7ef>
    56b0:	mov    -0x40(%ebp),%esi
    56b3:	push   %eax
    56b4:	push   0x24(%esi)
    56b7:	push   -0x4c(%ebp)
    56ba:	lea    -0x189c(%ebx),%edi
    56c0:	push   %edi
    56c1:	call   234c <printf@plt>
    56c6:	add    $0x10,%esp
    56c9:	jmp    485b <clio_load_3DS+0x813>
    56ce:	sub    $0x8,%esp
    56d1:	push   -0x4c(%ebp)
    56d4:	lea    -0x14c4(%ebx),%eax
    56da:	jmp    45f5 <clio_load_3DS+0x5ad>
    56df:	sub    $0xc,%esp
    56e2:	push   $0x1
    56e4:	call   1eec <clioIsEnabled@plt>
    56e9:	add    $0x10,%esp
    56ec:	test   %al,%al
    56ee:	jne    5723 <clio_load_3DS+0x16db>
    56f0:	sub    $0xc,%esp
    56f3:	push   $0x1
    56f5:	call   243c <exit@plt>
    56fa:	sub    $0xc,%esp
    56fd:	push   0x8(%ebp)
    5700:	lea    -0x1d58(%ebx),%esi
    5706:	push   %esi
    5707:	push   $0x77
    5709:	lea    -0x1cfb(%ebx),%ecx
    570f:	push   %ecx
    5710:	lea    -0x1470(%ebx),%edx
    5716:	push   %edx
    5717:	call   234c <printf@plt>
    571c:	xor    %eax,%eax
    571e:	jmp    4469 <clio_load_3DS+0x421>
    5723:	sub    $0x8,%esp
    5726:	push   -0x4c(%ebp)
    5729:	lea    -0x1438(%ebx),%eax
    572f:	push   %eax
    5730:	call   234c <printf@plt>
    5735:	add    $0x10,%esp
    5738:	jmp    56f0 <clio_load_3DS+0x16a8>
    573a:	nop
    573b:	nop

0000573c <read_face>:
    573c:	push   %ebp
    573d:	mov    %esp,%ebp
    573f:	push   %edi
    5740:	push   %esi
    5741:	push   %ebx
    5742:	sub    $0xf4,%esp
    5748:	mov    %edx,-0xec(%ebp)
    574e:	movl   $0x0,-0xc8(%ebp)
    5758:	movl   $0x0,-0xd8(%ebp)
    5762:	movl   $0x0,-0xe8(%ebp)
    576c:	push   %eax
    576d:	lea    -0xb8(%ebp),%eax
    5773:	call   5778 <read_face+0x3c>
    5778:	pop    %ebx
    5779:	add    $0x6968,%ebx
    577f:	mov    %eax,-0xf0(%ebp)
    5785:	push   %eax
    5786:	call   1e2c <clio_fgets@plt>
    578b:	pop    %ecx
    578c:	pop    %esi
    578d:	push   $0xa
    578f:	push   -0xf0(%ebp)
    5795:	call   23bc <strrchr@plt>
    579a:	xor    %edi,%edi
    579c:	add    $0x10,%esp
    579f:	test   %eax,%eax
    57a1:	je     57a6 <read_face+0x6a>
    57a3:	movb   $0x0,(%eax)
    57a6:	mov    -0xb7(%ebp),%al
    57ac:	test   %al,%al
    57ae:	lea    -0xb7(%ebp),%esi
    57b4:	je     57d1 <read_face+0x95>
    57b6:	mov    %esi,%esi
    57b8:	cmp    $0x20,%al
    57ba:	je     57ca <read_face+0x8e>
    57bc:	cmp    $0x2f,%al
    57be:	je     57ca <read_face+0x8e>
    57c0:	cmpb   $0x20,-0x1(%esi)
    57c4:	je     58b6 <read_face+0x17a>
    57ca:	inc    %esi
    57cb:	mov    (%esi),%al
    57cd:	test   %al,%al
    57cf:	jne    57b8 <read_face+0x7c>
    57d1:	mov    -0xec(%ebp),%edx
    57d7:	test   %edx,%edx
    57d9:	je     587a <read_face+0x13e>
    57df:	xor    %eax,%eax
    57e1:	cmp    %edi,%eax
    57e3:	jae    5827 <read_face+0xeb>
    57e5:	lea    0x0(%esi),%esi
    57e8:	decl   -0xc8(%ebp,%eax,4)
    57ef:	inc    %eax
    57f0:	cmp    %edi,%eax
    57f2:	jb     57e8 <read_face+0xac>
    57f4:	xor    %eax,%eax
    57f6:	cmp    %edi,%eax
    57f8:	jae    5827 <read_face+0xeb>
    57fa:	mov    0x22c(%ebx),%edx
    5800:	sub    %edx,-0xc8(%ebp,%eax,4)
    5807:	inc    %eax
    5808:	cmp    %edi,%eax
    580a:	jb     5800 <read_face+0xc4>
    580c:	xor    %edx,%edx
    580e:	jmp    5823 <read_face+0xe7>
    5810:	mov    -0xc8(%ebp,%edx,4),%eax
    5817:	cmp    $0x989680,%eax
    581c:	ja     5940 <read_face+0x204>
    5822:	inc    %edx
    5823:	cmp    %edi,%edx
    5825:	jb     5810 <read_face+0xd4>
    5827:	mov    -0xec(%ebp),%eax
    582d:	mov    0x28(%eax),%edx
    5830:	mov    0x23c(%ebx),%ecx
    5836:	mov    (%edx,%ecx,4),%esi
    5839:	mov    0x244(%ebx),%eax
    583f:	mov    0x240(%ebx),%edx
    5845:	mov    0x24(%esi),%ecx
    5848:	lea    (%edx,%eax,2),%esi
    584b:	lea    (%esi,%esi,2),%eax
    584e:	mov    0x8(%ecx),%edx
    5851:	cmp    $0x3,%edi
    5854:	lea    (%edx,%eax,4),%edx
    5857:	je     58d5 <read_face+0x199>
    5859:	cmp    $0x4,%edi
    585c:	je     58fd <read_face+0x1c1>
    5862:	push   %eax
    5863:	push   %edi
    5864:	lea    -0x1400(%ebx),%esi
    586a:	push   %esi
    586b:	lea    -0x13ac(%ebx),%edx
    5871:	push   %edx
    5872:	call   234c <printf@plt>
    5877:	add    $0x10,%esp
    587a:	cmp    $0x3,%edi
    587d:	je     58ef <read_face+0x1b3>
    587f:	cmp    $0x4,%edi
    5882:	je     5932 <read_face+0x1f6>
    5888:	sub    $0xc,%esp
    588b:	push   0x248(%ebx)
    5891:	push   -0xf0(%ebp)
    5897:	push   %edi
    5898:	lea    -0x1400(%ebx),%eax
    589e:	push   %eax
    589f:	lea    -0x1388(%ebx),%ecx
    58a5:	push   %ecx
    58a6:	call   234c <printf@plt>
    58ab:	add    $0x20,%esp
    58ae:	lea    -0xc(%ebp),%esp
    58b1:	pop    %ebx
    58b2:	pop    %esi
    58b3:	pop    %edi
    58b4:	leave
    58b5:	ret
    58b6:	push   $0x0
    58b8:	push   $0xa
    58ba:	push   $0x0
    58bc:	push   %esi
    58bd:	call   228c <__strtol_internal@plt>
    58c2:	mov    %eax,-0xc8(%ebp,%edi,4)
    58c9:	inc    %esi
    58ca:	add    $0x10,%esp
    58cd:	inc    %edi
    58ce:	mov    (%esi),%al
    58d0:	jmp    57cd <read_face+0x91>
    58d5:	mov    -0xc8(%ebp),%ecx
    58db:	mov    %ecx,(%edx)
    58dd:	mov    -0xc4(%ebp),%esi
    58e3:	mov    %esi,0x4(%edx)
    58e6:	mov    -0xc0(%ebp),%edi
    58ec:	mov    %edi,0x8(%edx)
    58ef:	incl   0x240(%ebx)
    58f5:	lea    -0xc(%ebp),%esp
    58f8:	pop    %ebx
    58f9:	pop    %esi
    58fa:	pop    %edi
    58fb:	leave
    58fc:	ret
    58fd:	mov    -0xc8(%ebp),%edi
    5903:	mov    %edi,(%edx)
    5905:	mov    -0xc4(%ebp),%eax
    590b:	mov    %eax,0x4(%edx)
    590e:	mov    -0xc0(%ebp),%ecx
    5914:	mov    %ecx,0x8(%edx)
    5917:	mov    -0xc8(%ebp),%esi
    591d:	mov    %esi,0xc(%edx)
    5920:	mov    -0xc0(%ebp),%edi
    5926:	mov    %edi,0x10(%edx)
    5929:	mov    -0xbc(%ebp),%eax
    592f:	mov    %eax,0x14(%edx)
    5932:	incl   0x244(%ebx)
    5938:	lea    -0xc(%ebp),%esp
    593b:	pop    %ebx
    593c:	pop    %esi
    593d:	pop    %edi
    593e:	leave
    593f:	ret
    5940:	push   %eax
    5941:	push   %edx
    5942:	lea    -0x1400(%ebx),%esi
    5948:	push   %esi
    5949:	lea    -0x1340(%ebx),%ecx
    594f:	push   %ecx
    5950:	call   234c <printf@plt>
    5955:	movl   $0x1,(%esp)
    595c:	call   243c <exit@plt>
    5961:	lea    0x0(%esi),%esi

00005964 <clio_load_OBJ>:
    5964:	push   %ebp
    5965:	mov    %esp,%ebp
    5967:	push   %edi
    5968:	push   %esi
    5969:	push   %ebx
    596a:	sub    $0x2fc,%esp
    5970:	call   5975 <clio_load_OBJ+0x11>
    5975:	pop    %ebx
    5976:	add    $0x676b,%ebx
    597c:	mov    0x8(%ebp),%esi
    597f:	movb   $0x0,0x228(%ebx)
    5986:	movl   $0x0,0x22c(%ebx)
    5990:	movl   $0x0,0x230(%ebx)
    599a:	movl   $0x0,0x234(%ebx)
    59a4:	movl   $0x0,0x238(%ebx)
    59ae:	movl   $0x0,0x23c(%ebx)
    59b8:	movl   $0x0,0x240(%ebx)
    59c2:	movl   $0x0,0x244(%ebx)
    59cc:	movl   $0x0,0x248(%ebx)
    59d6:	call   24cc <clio_new_model@plt>
    59db:	mov    %eax,(%esp)
    59de:	call   215c <clio_default_model@plt>
    59e3:	mov    %eax,-0x2a4(%ebp)
    59e9:	movl   $0x96,(%esp)
    59f0:	call   20cc <malloc@plt>
    59f5:	mov    -0x2a4(%ebp),%edx
    59fb:	mov    %eax,0x18(%edx)
    59fe:	pop    %ecx
    59ff:	pop    %edi
    5a00:	push   $0x2f
    5a02:	push   %esi
    5a03:	call   23bc <strrchr@plt>
    5a08:	sub    %esi,%eax
    5a0a:	add    $0xc,%esp
    5a0d:	push   %eax
    5a0e:	push   $0x0
    5a10:	push   %esi
    5a11:	call   258c <clio_string_substring@plt>
    5a16:	mov    -0x2a4(%ebp),%ecx
    5a1c:	mov    %eax,0x18(%ecx)
    5a1f:	pop    %eax
    5a20:	pop    %edx
    5a21:	lea    -0x1028(%ebx),%eax
    5a27:	push   %eax
    5a28:	push   %esi
    5a29:	mov    %eax,-0x2c0(%ebp)
    5a2f:	call   251c <fopen@plt>
    5a34:	add    $0x10,%esp
    5a37:	test   %eax,%eax
    5a39:	mov    %eax,-0x2a0(%ebp)
    5a3f:	je     6c64 <clio_load_OBJ+0x1300>
    5a45:	sub    $0xc,%esp
    5a48:	push   $0x1
    5a4a:	call   1eec <clioIsEnabled@plt>
    5a4f:	add    $0x10,%esp
    5a52:	test   %al,%al
    5a54:	jne    619f <clio_load_OBJ+0x83b>
    5a5a:	lea    -0x158(%ebp),%esi
    5a60:	jmp    5a88 <clio_load_OBJ+0x124>
    5a62:	cmp    $0x6f,%eax
    5a65:	je     5ae2 <clio_load_OBJ+0x17e>
    5a67:	cmp    $0x76,%eax
    5a6a:	je     5af3 <clio_load_OBJ+0x18f>
    5a70:	sub    $0x8,%esp
    5a73:	push   -0x2a0(%ebp)
    5a79:	lea    -0x1f8(%ebp),%eax
    5a7f:	push   %eax
    5a80:	call   1e2c <clio_fgets@plt>
    5a85:	add    $0x10,%esp
    5a88:	sub    $0xc,%esp
    5a8b:	push   -0x2a0(%ebp)
    5a91:	call   1e9c <feof@plt>
    5a96:	add    $0x10,%esp
    5a99:	test   %eax,%eax
    5a9b:	jne    5b59 <clio_load_OBJ+0x1f5>
    5aa1:	sub    $0xc,%esp
    5aa4:	push   -0x2a0(%ebp)
    5aaa:	incl   0x248(%ebx)
    5ab0:	call   22dc <clio_peek_char@plt>
    5ab5:	movsbl %al,%eax
    5ab8:	add    $0x10,%esp
    5abb:	cmp    $0x67,%eax
    5abe:	je     5ae2 <clio_load_OBJ+0x17e>
    5ac0:	jg     5a62 <clio_load_OBJ+0xfe>
    5ac2:	cmp    $0x23,%eax
    5ac5:	je     5ae2 <clio_load_OBJ+0x17e>
    5ac7:	cmp    $0x66,%eax
    5aca:	jne    5a70 <clio_load_OBJ+0x10c>
    5acc:	xor    %edx,%edx
    5ace:	mov    -0x2a0(%ebp),%eax
    5ad4:	movb   $0x1,0x228(%ebx)
    5adb:	call   573c <read_face>
    5ae0:	jmp    5a88 <clio_load_OBJ+0x124>
    5ae2:	sub    $0x8,%esp
    5ae5:	push   -0x2a0(%ebp)
    5aeb:	lea    -0xb8(%ebp),%eax
    5af1:	jmp    5a7f <clio_load_OBJ+0x11b>
    5af3:	sub    $0x8,%esp
    5af6:	push   -0x2a0(%ebp)
    5afc:	push   %esi
    5afd:	call   1e2c <clio_fgets@plt>
    5b02:	add    $0x10,%esp
    5b05:	cmpb   $0x0,0x228(%ebx)
    5b0c:	je     5b1b <clio_load_OBJ+0x1b7>
    5b0e:	incl   0x23c(%ebx)
    5b14:	movb   $0x0,0x228(%ebx)
    5b1b:	movsbl -0x157(%ebp),%eax
    5b22:	cmp    $0x6e,%eax
    5b25:	je     6194 <clio_load_OBJ+0x830>
    5b2b:	jg     6180 <clio_load_OBJ+0x81c>
    5b31:	cmp    $0x20,%eax
    5b34:	jne    6beb <clio_load_OBJ+0x1287>
    5b3a:	sub    $0xc,%esp
    5b3d:	push   -0x2a0(%ebp)
    5b43:	incl   0x230(%ebx)
    5b49:	call   1e9c <feof@plt>
    5b4e:	add    $0x10,%esp
    5b51:	test   %eax,%eax
    5b53:	je     5aa1 <clio_load_OBJ+0x13d>
    5b59:	sub    $0xc,%esp
    5b5c:	push   $0x1
    5b5e:	incl   0x23c(%ebx)
    5b64:	call   1eec <clioIsEnabled@plt>
    5b69:	add    $0x10,%esp
    5b6c:	test   %al,%al
    5b6e:	jne    621a <clio_load_OBJ+0x8b6>
    5b74:	sub    $0xc,%esp
    5b77:	push   $0x1
    5b79:	call   1eec <clioIsEnabled@plt>
    5b7e:	add    $0x10,%esp
    5b81:	test   %al,%al
    5b83:	jne    61db <clio_load_OBJ+0x877>
    5b89:	mov    0x230(%ebx),%eax
    5b8f:	lea    (%eax,%eax,2),%edx
    5b92:	sub    $0xc,%esp
    5b95:	shl    $0x2,%edx
    5b98:	mov    -0x2a4(%ebp),%esi
    5b9e:	mov    %eax,(%esi)
    5ba0:	push   %edx
    5ba1:	call   20cc <malloc@plt>
    5ba6:	mov    -0x2a4(%ebp),%ecx
    5bac:	mov    0x23c(%ebx),%edi
    5bb2:	mov    %edi,0x24(%ecx)
    5bb5:	mov    %eax,0x4(%ecx)
    5bb8:	shl    $0x2,%edi
    5bbb:	mov    %edi,(%esp)
    5bbe:	call   20cc <malloc@plt>
    5bc3:	mov    -0x2a4(%ebp),%esi
    5bc9:	mov    %eax,0x28(%esi)
    5bcc:	mov    0x24(%esi),%eax
    5bcf:	xor    %edi,%edi
    5bd1:	add    $0x10,%esp
    5bd4:	test   %eax,%eax
    5bd6:	je     5c98 <clio_load_OBJ+0x334>
    5bdc:	lea    -0x13f6(%ebx),%ecx
    5be2:	mov    %ecx,-0x2c4(%ebp)
    5be8:	jmp    5c67 <clio_load_OBJ+0x303>
    5bea:	sub    $0x10,%esp
    5bed:	call   1edc <clio_new_mesh@plt>
    5bf2:	mov    %eax,(%esp)
    5bf5:	call   247c <clio_default_mesh@plt>
    5bfa:	mov    -0x2a4(%ebp),%ecx
    5c00:	mov    0x28(%ecx),%edx
    5c03:	mov    %eax,(%edx,%edi,4)
    5c06:	movb   $0x0,0x4(%eax)
    5c0a:	movl   $0x0,(%eax)
    5c10:	mov    0x28(%ecx),%eax
    5c13:	mov    (%eax,%edi,4),%esi
    5c16:	movl   $0xffffffff,0x8(%esi)
    5c1d:	movl   $0x0,0x14(%esi)
    5c24:	movl   $0x0,0x18(%esi)
    5c2b:	movl   $0x0,0x1c(%esi)
    5c32:	movl   $0x0,0x20(%esi)
    5c39:	call   1e6c <clNewPrimitiveSet@plt>
    5c3e:	mov    %eax,(%esp)
    5c41:	call   1fac <clDefaultPrimitiveSet@plt>
    5c46:	mov    %eax,0x24(%esi)
    5c49:	mov    -0x2a4(%ebp),%esi
    5c4f:	mov    0x28(%esi),%edx
    5c52:	mov    (%edx,%edi,4),%ecx
    5c55:	mov    0x24(%ecx),%eax
    5c58:	movl   $0x4,(%eax)
    5c5e:	inc    %edi
    5c5f:	add    $0x10,%esp
    5c62:	cmp    %edi,0x24(%esi)
    5c65:	jbe    5c98 <clio_load_OBJ+0x334>
    5c67:	sub    $0xc,%esp
    5c6a:	push   $0x1
    5c6c:	call   1eec <clioIsEnabled@plt>
    5c71:	add    $0x10,%esp
    5c74:	test   %al,%al
    5c76:	je     5bea <clio_load_OBJ+0x286>
    5c7c:	push   %eax
    5c7d:	push   %edi
    5c7e:	push   -0x2c4(%ebp)
    5c84:	lea    -0x1104(%ebx),%edx
    5c8a:	push   %edx
    5c8b:	call   234c <printf@plt>
    5c90:	add    $0x10,%esp
    5c93:	jmp    5bea <clio_load_OBJ+0x286>
    5c98:	push   %esi
    5c99:	push   $0x0
    5c9b:	push   $0x0
    5c9d:	push   -0x2a0(%ebp)
    5ca3:	movb   $0x0,0x228(%ebx)
    5caa:	movl   $0x0,0x22c(%ebx)
    5cb4:	movl   $0x0,0x230(%ebx)
    5cbe:	movl   $0x0,0x234(%ebx)
    5cc8:	movl   $0x0,0x238(%ebx)
    5cd2:	movl   $0x0,0x23c(%ebx)
    5cdc:	movl   $0x0,0x240(%ebx)
    5ce6:	movl   $0x0,0x244(%ebx)
    5cf0:	movl   $0x0,0x248(%ebx)
    5cfa:	call   220c <fseek@plt>
    5cff:	movl   $0x1,(%esp)
    5d06:	call   1eec <clioIsEnabled@plt>
    5d0b:	add    $0x10,%esp
    5d0e:	test   %al,%al
    5d10:	jne    61bd <clio_load_OBJ+0x859>
    5d16:	lea    -0x13c8(%ebx),%eax
    5d1c:	mov    %eax,-0x2ac(%ebp)
    5d22:	sub    $0xc,%esp
    5d25:	push   -0x2a0(%ebp)
    5d2b:	call   1e9c <feof@plt>
    5d30:	add    $0x10,%esp
    5d33:	test   %eax,%eax
    5d35:	jne    5d96 <clio_load_OBJ+0x432>
    5d37:	sub    $0xc,%esp
    5d3a:	push   -0x2a0(%ebp)
    5d40:	incl   0x248(%ebx)
    5d46:	call   22dc <clio_peek_char@plt>
    5d4b:	movsbl %al,%eax
    5d4e:	add    $0x10,%esp
    5d51:	cmp    $0x6d,%eax
    5d54:	je     6271 <clio_load_OBJ+0x90d>
    5d5a:	jg     6105 <clio_load_OBJ+0x7a1>
    5d60:	cmp    $0x66,%eax
    5d63:	je     68d8 <clio_load_OBJ+0xf74>
    5d69:	sub    $0x8,%esp
    5d6c:	push   -0x2a0(%ebp)
    5d72:	lea    -0x298(%ebp),%eax
    5d78:	push   %eax
    5d79:	call   1e2c <clio_fgets@plt>
    5d7e:	add    $0x10,%esp
    5d81:	sub    $0xc,%esp
    5d84:	push   -0x2a0(%ebp)
    5d8a:	call   1e9c <feof@plt>
    5d8f:	add    $0x10,%esp
    5d92:	test   %eax,%eax
    5d94:	je     5d37 <clio_load_OBJ+0x3d3>
    5d96:	mov    -0x2a4(%ebp),%esi
    5d9c:	mov    0x23c(%ebx),%edi
    5da2:	mov    0x28(%esi),%ecx
    5da5:	mov    (%ecx,%edi,4),%eax
    5da8:	mov    0x240(%ebx),%edx
    5dae:	mov    0x244(%ebx),%ecx
    5db4:	mov    0x24(%eax),%esi
    5db7:	lea    (%edx,%ecx,2),%eax
    5dba:	sub    $0xc,%esp
    5dbd:	lea    (%eax,%eax,2),%ecx
    5dc0:	mov    %ecx,0x4(%esi)
    5dc3:	inc    %edi
    5dc4:	push   $0x1
    5dc6:	mov    %edi,0x23c(%ebx)
    5dcc:	call   1eec <clioIsEnabled@plt>
    5dd1:	add    $0x10,%esp
    5dd4:	test   %al,%al
    5dd6:	jne    6ba2 <clio_load_OBJ+0x123e>
    5ddc:	sub    $0xc,%esp
    5ddf:	push   $0x1
    5de1:	call   1eec <clioIsEnabled@plt>
    5de6:	add    $0x10,%esp
    5de9:	test   %al,%al
    5deb:	je     68f1 <clio_load_OBJ+0xf8d>
    5df1:	mov    -0x2a4(%ebp),%eax
    5df7:	mov    0x24(%eax),%ecx
    5dfa:	xor    %esi,%esi
    5dfc:	test   %ecx,%ecx
    5dfe:	je     5e72 <clio_load_OBJ+0x50e>
    5e00:	lea    -0x13f6(%ebx),%edi
    5e06:	mov    %edi,-0x2e4(%ebp)
    5e0c:	lea    -0x10eb(%ebx),%edi
    5e12:	mov    -0x2a4(%ebp),%eax
    5e18:	mov    0x28(%eax),%edx
    5e1b:	mov    (%edx,%esi,4),%ecx
    5e1e:	mov    0x24(%ecx),%edx
    5e21:	mov    $0xaaaaaaab,%eax
    5e26:	mull   0x4(%edx)
    5e29:	mov    %edx,%eax
    5e2b:	shr    $1,%eax
    5e2d:	push   %eax
    5e2e:	push   %esi
    5e2f:	push   -0x2e4(%ebp)
    5e35:	push   %edi
    5e36:	call   234c <printf@plt>
    5e3b:	mov    -0x2a4(%ebp),%ecx
    5e41:	inc    %esi
    5e42:	mov    0x24(%ecx),%edx
    5e45:	add    $0x10,%esp
    5e48:	cmp    %esi,%edx
    5e4a:	ja     5e12 <clio_load_OBJ+0x4ae>
    5e4c:	xor    %edi,%edi
    5e4e:	cmp    $0x0,%edx
    5e51:	jbe    5e72 <clio_load_OBJ+0x50e>
    5e53:	mov    -0x2a4(%ebp),%esi
    5e59:	mov    0x28(%esi),%eax
    5e5c:	mov    (%eax,%edi,4),%ecx
    5e5f:	mov    0x24(%ecx),%esi
    5e62:	mov    0x4(%esi),%eax
    5e65:	test   %eax,%eax
    5e67:	jne    623c <clio_load_OBJ+0x8d8>
    5e6d:	inc    %edi
    5e6e:	cmp    %edi,%edx
    5e70:	ja     5e53 <clio_load_OBJ+0x4ef>
    5e72:	push   %eax
    5e73:	push   $0x0
    5e75:	push   $0x0
    5e77:	push   -0x2a0(%ebp)
    5e7d:	movb   $0x0,0x228(%ebx)
    5e84:	movl   $0x0,0x22c(%ebx)
    5e8e:	movl   $0x0,0x230(%ebx)
    5e98:	movl   $0x0,0x234(%ebx)
    5ea2:	movl   $0x0,0x238(%ebx)
    5eac:	movl   $0x0,0x23c(%ebx)
    5eb6:	movl   $0x0,0x240(%ebx)
    5ec0:	movl   $0x0,0x244(%ebx)
    5eca:	movl   $0x0,0x248(%ebx)
    5ed4:	call   220c <fseek@plt>
    5ed9:	movl   $0x1,(%esp)
    5ee0:	call   1eec <clioIsEnabled@plt>
    5ee5:	add    $0x10,%esp
    5ee8:	test   %al,%al
    5eea:	jne    6b84 <clio_load_OBJ+0x1220>
    5ef0:	lea    -0x298(%ebp),%edi
    5ef6:	sub    $0xc,%esp
    5ef9:	push   -0x2a0(%ebp)
    5eff:	call   1e9c <feof@plt>
    5f04:	add    $0x10,%esp
    5f07:	test   %eax,%eax
    5f09:	jne    5ff0 <clio_load_OBJ+0x68c>
    5f0f:	sub    $0xc,%esp
    5f12:	push   -0x2a0(%ebp)
    5f18:	incl   0x248(%ebx)
    5f1e:	call   22dc <clio_peek_char@plt>
    5f23:	movsbl %al,%eax
    5f26:	add    $0x10,%esp
    5f29:	cmp    $0x66,%eax
    5f2c:	je     6639 <clio_load_OBJ+0xcd5>
    5f32:	cmp    $0x76,%eax
    5f35:	jne    661c <clio_load_OBJ+0xcb8>
    5f3b:	cmpb   $0x0,0x228(%ebx)
    5f42:	jne    666a <clio_load_OBJ+0xd06>
    5f48:	sub    $0x8,%esp
    5f4b:	push   -0x2a0(%ebp)
    5f51:	push   %edi
    5f52:	call   1e2c <clio_fgets@plt>
    5f57:	pop    %eax
    5f58:	pop    %edx
    5f59:	push   $0xa
    5f5b:	push   %edi
    5f5c:	call   23bc <strrchr@plt>
    5f61:	add    $0x10,%esp
    5f64:	test   %eax,%eax
    5f66:	je     5f6b <clio_load_OBJ+0x607>
    5f68:	movb   $0x0,(%eax)
    5f6b:	cmpb   $0x0,0x228(%ebx)
    5f72:	je     5f81 <clio_load_OBJ+0x61d>
    5f74:	incl   0x23c(%ebx)
    5f7a:	movb   $0x0,0x228(%ebx)
    5f81:	movsbl -0x297(%ebp),%eax
    5f88:	cmp    $0x6e,%eax
    5f8b:	je     6709 <clio_load_OBJ+0xda5>
    5f91:	jg     6656 <clio_load_OBJ+0xcf2>
    5f97:	cmp    $0x20,%eax
    5f9a:	jne    5ef6 <clio_load_OBJ+0x592>
    5fa0:	mov    0x230(%ebx),%esi
    5fa6:	mov    -0x2a4(%ebp),%ecx
    5fac:	mov    0x4(%ecx),%edx
    5faf:	lea    (%esi,%esi,2),%eax
    5fb2:	lea    (%edx,%eax,4),%eax
    5fb5:	sub    $0xc,%esp
    5fb8:	lea    0x8(%eax),%esi
    5fbb:	push   %esi
    5fbc:	lea    0x4(%eax),%ecx
    5fbf:	push   %ecx
    5fc0:	push   %eax
    5fc1:	lea    -0x10ce(%ebx),%edx
    5fc7:	push   %edx
    5fc8:	push   %edi
    5fc9:	call   248c <sscanf@plt>
    5fce:	add    $0x20,%esp
    5fd1:	sub    $0xc,%esp
    5fd4:	push   -0x2a0(%ebp)
    5fda:	incl   0x230(%ebx)
    5fe0:	call   1e9c <feof@plt>
    5fe5:	add    $0x10,%esp
    5fe8:	test   %eax,%eax
    5fea:	je     5f0f <clio_load_OBJ+0x5ab>
    5ff0:	sub    $0xc,%esp
    5ff3:	push   $0x1
    5ff5:	call   1eec <clioIsEnabled@plt>
    5ffa:	add    $0x10,%esp
    5ffd:	test   %al,%al
    5fff:	jne    6b66 <clio_load_OBJ+0x1202>
    6005:	mov    -0x2a4(%ebp),%edi
    600b:	mov    0x23c(%ebx),%esi
    6011:	mov    0x28(%edi),%ecx
    6014:	mov    (%ecx,%esi,4),%edi
    6017:	mov    0x240(%ebx),%edx
    601d:	mov    0x244(%ebx),%ecx
    6023:	lea    (%edx,%ecx,2),%eax
    6026:	mov    0x230(%ebx),%ecx
    602c:	mov    0x24(%edi),%esi
    602f:	sub    0x22c(%ebx),%ecx
    6035:	lea    (%eax,%eax,2),%edx
    6038:	mov    %edx,0x4(%esi)
    603b:	sub    $0xc,%esp
    603e:	mov    %ecx,0xc(%edi)
    6041:	shl    $0x2,%ecx
    6044:	push   %ecx
    6045:	call   20cc <malloc@plt>
    604a:	mov    -0x2a4(%ebp),%esi
    6050:	mov    %eax,0x10(%edi)
    6053:	mov    0x23c(%ebx),%edx
    6059:	mov    0x28(%esi),%edi
    605c:	mov    (%edi,%edx,4),%eax
    605f:	mov    0xc(%eax),%esi
    6062:	xor    %ecx,%ecx
    6064:	add    $0x10,%esp
    6067:	test   %esi,%esi
    6069:	je     608b <clio_load_OBJ+0x727>
    606b:	mov    (%edi,%edx,4),%eax
    606e:	mov    0x22c(%ebx),%esi
    6074:	mov    0x10(%eax),%edx
    6077:	add    %ecx,%esi
    6079:	mov    %esi,(%edx,%ecx,4)
    607c:	mov    0x23c(%ebx),%edx
    6082:	inc    %ecx
    6083:	mov    (%edi,%edx,4),%eax
    6086:	cmp    %ecx,0xc(%eax)
    6089:	ja     606b <clio_load_OBJ+0x707>
    608b:	mov    -0x2a4(%ebp),%ecx
    6091:	lea    0x1(%edx),%esi
    6094:	mov    0x24(%ecx),%edx
    6097:	cmp    $0x0,%edx
    609a:	mov    %esi,0x23c(%ebx)
    60a0:	movl   $0x0,-0x2e8(%ebp)
    60aa:	jmp    60d6 <clio_load_OBJ+0x772>
    60ac:	mov    -0x2e8(%ebp),%esi
    60b2:	mov    (%edi,%esi,4),%eax
    60b5:	mov    0xc(%eax),%ecx
    60b8:	test   %ecx,%ecx
    60ba:	je     60ca <clio_load_OBJ+0x766>
    60bc:	mov    0x24(%eax),%esi
    60bf:	mov    0x4(%esi),%ecx
    60c2:	test   %ecx,%ecx
    60c4:	je     6796 <clio_load_OBJ+0xe32>
    60ca:	incl   -0x2e8(%ebp)
    60d0:	cmp    -0x2e8(%ebp),%edx
    60d6:	ja     60ac <clio_load_OBJ+0x748>
    60d8:	mov    -0x2a4(%ebp),%esi
    60de:	mov    0x8(%esi),%edx
    60e1:	test   %edx,%edx
    60e3:	je     6a61 <clio_load_OBJ+0x10fd>
    60e9:	sub    $0xc,%esp
    60ec:	push   -0x2a0(%ebp)
    60f2:	call   23ac <fclose@plt>
    60f7:	mov    -0x2a4(%ebp),%eax
    60fd:	lea    -0xc(%ebp),%esp
    6100:	pop    %ebx
    6101:	pop    %esi
    6102:	pop    %edi
    6103:	leave
    6104:	ret
    6105:	cmp    $0x75,%eax
    6108:	je     6810 <clio_load_OBJ+0xeac>
    610e:	cmp    $0x76,%eax
    6111:	jne    5d69 <clio_load_OBJ+0x405>
    6117:	cmpb   $0x0,0x228(%ebx)
    611e:	je     616c <clio_load_OBJ+0x808>
    6120:	mov    -0x2a4(%ebp),%eax
    6126:	mov    0x23c(%ebx),%ecx
    612c:	mov    0x28(%eax),%edi
    612f:	mov    (%edi,%ecx,4),%esi
    6132:	mov    0x240(%ebx),%edx
    6138:	mov    0x244(%ebx),%eax
    613e:	mov    0x24(%esi),%edi
    6141:	lea    (%edx,%eax,2),%esi
    6144:	lea    (%esi,%esi,2),%edx
    6147:	inc    %ecx
    6148:	mov    %edx,0x4(%edi)
    614b:	mov    %ecx,0x23c(%ebx)
    6151:	movl   $0x0,0x240(%ebx)
    615b:	movl   $0x0,0x244(%ebx)
    6165:	movb   $0x0,0x228(%ebx)
    616c:	sub    $0x8,%esp
    616f:	push   -0x2a0(%ebp)
    6175:	lea    -0x1f8(%ebp),%eax
    617b:	jmp    5d78 <clio_load_OBJ+0x414>
    6180:	cmp    $0x74,%eax
    6183:	jne    6beb <clio_load_OBJ+0x1287>
    6189:	incl   0x238(%ebx)
    618f:	jmp    5a88 <clio_load_OBJ+0x124>
    6194:	incl   0x234(%ebx)
    619a:	jmp    5a88 <clio_load_OBJ+0x124>
    619f:	sub    $0x8,%esp
    61a2:	lea    -0x13f6(%ebx),%ecx
    61a8:	push   %ecx
    61a9:	lea    -0x10c3(%ebx),%eax
    61af:	push   %eax
    61b0:	call   234c <printf@plt>
    61b5:	add    $0x10,%esp
    61b8:	jmp    5a5a <clio_load_OBJ+0xf6>
    61bd:	sub    $0x8,%esp
    61c0:	lea    -0x13f6(%ebx),%esi
    61c6:	push   %esi
    61c7:	lea    -0x10ac(%ebx),%edi
    61cd:	push   %edi
    61ce:	call   234c <printf@plt>
    61d3:	add    $0x10,%esp
    61d6:	jmp    5d16 <clio_load_OBJ+0x3b2>
    61db:	push   0x23c(%ebx)
    61e1:	push   0x244(%ebx)
    61e7:	push   0x240(%ebx)
    61ed:	push   0x234(%ebx)
    61f3:	push   0x238(%ebx)
    61f9:	push   0x230(%ebx)
    61ff:	lea    -0x13f6(%ebx),%edx
    6205:	push   %edx
    6206:	lea    -0x1308(%ebx),%ecx
    620c:	push   %ecx
    620d:	call   234c <printf@plt>
    6212:	add    $0x20,%esp
    6215:	jmp    5b89 <clio_load_OBJ+0x225>
    621a:	push   %eax
    621b:	push   0x23c(%ebx)
    6221:	lea    -0x13f6(%ebx),%eax
    6227:	push   %eax
    6228:	lea    -0x12b4(%ebx),%esi
    622e:	push   %esi
    622f:	call   234c <printf@plt>
    6234:	add    $0x10,%esp
    6237:	jmp    5b74 <clio_load_OBJ+0x210>
    623c:	sub    $0xc,%esp
    623f:	shl    $0x2,%eax
    6242:	push   %eax
    6243:	call   20cc <malloc@plt>
    6248:	mov    %eax,0x8(%esi)
    624b:	movl   $0x1,(%esp)
    6252:	call   1eec <clioIsEnabled@plt>
    6257:	add    $0x10,%esp
    625a:	test   %al,%al
    625c:	jne    68ff <clio_load_OBJ+0xf9b>
    6262:	mov    -0x2a4(%ebp),%esi
    6268:	mov    0x24(%esi),%edx
    626b:	inc    %edi
    626c:	jmp    5e6e <clio_load_OBJ+0x50a>
    6271:	sub    $0xc,%esp
    6274:	push   $0x96
    6279:	movb   $0x1,0x229(%ebx)
    6280:	call   20cc <malloc@plt>
    6285:	pop    %esi
    6286:	pop    %edi
    6287:	push   -0x2a0(%ebp)
    628d:	lea    -0xb8(%ebp),%esi
    6293:	push   %esi
    6294:	mov    %eax,%edi
    6296:	call   1e2c <clio_fgets@plt>
    629b:	movl   $0x1,(%esp)
    62a2:	call   1eec <clioIsEnabled@plt>
    62a7:	add    $0x10,%esp
    62aa:	test   %al,%al
    62ac:	jne    6a1b <clio_load_OBJ+0x10b7>
    62b2:	sub    $0x8,%esp
    62b5:	push   $0x20
    62b7:	push   %esi
    62b8:	call   1e7c <strchr@plt>
    62bd:	mov    %eax,%esi
    62bf:	movl   $0x1,(%esp)
    62c6:	call   1eec <clioIsEnabled@plt>
    62cb:	add    $0x10,%esp
    62ce:	test   %al,%al
    62d0:	jne    69ff <clio_load_OBJ+0x109b>
    62d6:	sub    $0xc,%esp
    62d9:	push   $0x1
    62db:	call   1eec <clioIsEnabled@plt>
    62e0:	inc    %esi
    62e1:	add    $0x10,%esp
    62e4:	test   %al,%al
    62e6:	jne    69e3 <clio_load_OBJ+0x107f>
    62ec:	sub    $0x8,%esp
    62ef:	push   $0xa
    62f1:	push   %esi
    62f2:	call   23bc <strrchr@plt>
    62f7:	add    $0x10,%esp
    62fa:	test   %eax,%eax
    62fc:	je     6301 <clio_load_OBJ+0x99d>
    62fe:	movb   $0x0,(%eax)
    6301:	sub    $0xc,%esp
    6304:	push   $0x1
    6306:	call   1eec <clioIsEnabled@plt>
    630b:	add    $0x10,%esp
    630e:	test   %al,%al
    6310:	jne    69c7 <clio_load_OBJ+0x1063>
    6316:	sub    $0x8,%esp
    6319:	push   $0x20
    631b:	push   %esi
    631c:	call   23bc <strrchr@plt>
    6321:	add    $0x10,%esp
    6324:	test   %eax,%eax
    6326:	je     632b <clio_load_OBJ+0x9c7>
    6328:	movb   $0x0,(%eax)
    632b:	sub    $0xc,%esp
    632e:	push   $0x1
    6330:	call   1eec <clioIsEnabled@plt>
    6335:	add    $0x10,%esp
    6338:	test   %al,%al
    633a:	jne    69ab <clio_load_OBJ+0x1047>
    6340:	sub    $0x8,%esp
    6343:	mov    -0x2a4(%ebp),%ecx
    6349:	push   0x18(%ecx)
    634c:	push   %edi
    634d:	call   261c <strcpy@plt>
    6352:	mov    %eax,%edi
    6354:	movl   $0x1,(%esp)
    635b:	call   1eec <clioIsEnabled@plt>
    6360:	add    $0x10,%esp
    6363:	test   %al,%al
    6365:	jne    698f <clio_load_OBJ+0x102b>
    636b:	sub    $0x8,%esp
    636e:	push   %esi
    636f:	push   %edi
    6370:	call   230c <strcat@plt>
    6375:	mov    %eax,%edi
    6377:	movl   $0x1,(%esp)
    637e:	call   1eec <clioIsEnabled@plt>
    6383:	add    $0x10,%esp
    6386:	test   %al,%al
    6388:	jne    6939 <clio_load_OBJ+0xfd5>
    638e:	sub    $0x8,%esp
    6391:	push   -0x2c0(%ebp)
    6397:	push   %edi
    6398:	call   251c <fopen@plt>
    639d:	add    $0x10,%esp
    63a0:	test   %eax,%eax
    63a2:	mov    %eax,%esi
    63a4:	je     696c <clio_load_OBJ+0x1008>
    63aa:	sub    $0xc,%esp
    63ad:	push   $0x1
    63af:	call   1eec <clioIsEnabled@plt>
    63b4:	add    $0x10,%esp
    63b7:	test   %al,%al
    63b9:	jne    6a37 <clio_load_OBJ+0x10d3>
    63bf:	sub    $0xc,%esp
    63c2:	push   %edi
    63c3:	call   24ac <free@plt>
    63c8:	add    $0x10,%esp
    63cb:	cmpb   $0x0,0x229(%ebx)
    63d2:	lea    -0x298(%ebp),%edi
    63d8:	je     5d22 <clio_load_OBJ+0x3be>
    63de:	sub    $0xc,%esp
    63e1:	push   %esi
    63e2:	call   1e9c <feof@plt>
    63e7:	add    $0x10,%esp
    63ea:	test   %eax,%eax
    63ec:	jne    5d22 <clio_load_OBJ+0x3be>
    63f2:	sub    $0xc,%esp
    63f5:	push   $0x96
    63fa:	call   20cc <malloc@plt>
    63ff:	mov    %eax,-0x2b0(%ebp)
    6405:	movb   $0x0,(%eax)
    6408:	call   1fbc <clNewMaterial@plt>
    640d:	mov    %eax,(%esp)
    6410:	call   21dc <clDefaultMaterial@plt>
    6415:	mov    %eax,-0x2b4(%ebp)
    641b:	add    $0x10,%esp
    641e:	mov    %esi,%esi
    6420:	sub    $0x8,%esp
    6423:	push   %esi
    6424:	push   %edi
    6425:	call   1e2c <clio_fgets@plt>
    642a:	mov    -0x298(%ebp),%dl
    6430:	add    $0x10,%esp
    6433:	cmp    $0x20,%dl
    6436:	mov    %edi,%eax
    6438:	jne    6442 <clio_load_OBJ+0xade>
    643a:	mov    %esi,%esi
    643c:	inc    %eax
    643d:	cmpb   $0x20,(%eax)
    6440:	je     643c <clio_load_OBJ+0xad8>
    6442:	movsbl %dl,%eax
    6445:	cmp    $0x4e,%eax
    6448:	je     64ae <clio_load_OBJ+0xb4a>
    644a:	jg     6470 <clio_load_OBJ+0xb0c>
    644c:	cmp    $0x4b,%eax
    644f:	je     64cd <clio_load_OBJ+0xb69>
    6451:	jg     6464 <clio_load_OBJ+0xb00>
    6453:	test   %eax,%eax
    6455:	je     6c14 <clio_load_OBJ+0x12b0>
    645b:	cmp    $0xa,%eax
    645e:	je     6c14 <clio_load_OBJ+0x12b0>
    6464:	xor    %edx,%edx
    6466:	test   %dl,%dl
    6468:	je     6420 <clio_load_OBJ+0xabc>
    646a:	jmp    63de <clio_load_OBJ+0xa7a>
    646f:	nop
    6470:	cmp    $0x64,%eax
    6473:	je     656e <clio_load_OBJ+0xc0a>
    6479:	cmp    $0x6e,%eax
    647c:	jne    6464 <clio_load_OBJ+0xb00>
    647e:	sub    $0x8,%esp
    6481:	lea    -0x291(%ebp),%edx
    6487:	push   %edx
    6488:	push   -0x2b0(%ebp)
    648e:	call   261c <strcpy@plt>
    6493:	pop    %eax
    6494:	pop    %edx
    6495:	push   $0xa
    6497:	push   -0x2b0(%ebp)
    649d:	call   23bc <strrchr@plt>
    64a2:	add    $0x10,%esp
    64a5:	test   %eax,%eax
    64a7:	je     6464 <clio_load_OBJ+0xb00>
    64a9:	movb   $0x0,(%eax)
    64ac:	jmp    6464 <clio_load_OBJ+0xb00>
    64ae:	push   %ecx
    64af:	push   $0x0
    64b1:	push   $0x0
    64b3:	lea    -0x295(%ebp),%edx
    64b9:	push   %edx
    64ba:	call   1e5c <__strtod_internal@plt>
    64bf:	mov    -0x2b4(%ebp),%eax
    64c5:	add    $0x10,%esp
    64c8:	fstps  0x44(%eax)
    64cb:	jmp    6464 <clio_load_OBJ+0xb00>
    64cd:	movsbl -0x297(%ebp),%eax
    64d4:	cmp    $0x64,%eax
    64d7:	je     6714 <clio_load_OBJ+0xdb0>
    64dd:	jg     6590 <clio_load_OBJ+0xc2c>
    64e3:	cmp    $0x61,%eax
    64e6:	jne    6464 <clio_load_OBJ+0xb00>
    64ec:	sub    $0x8,%esp
    64ef:	push   $0x20
    64f1:	push   %edi
    64f2:	call   1e7c <strchr@plt>
    64f7:	add    $0xc,%esp
    64fa:	push   $0x0
    64fc:	inc    %eax
    64fd:	push   $0x0
    64ff:	push   %eax
    6500:	mov    %eax,-0x2d4(%ebp)
    6506:	call   1e5c <__strtod_internal@plt>
    650b:	pop    %eax
    650c:	pop    %edx
    650d:	mov    -0x2b4(%ebp),%edx
    6513:	fstps  0x4(%edx)
    6516:	push   $0x20
    6518:	push   -0x2d4(%ebp)
    651e:	call   1e7c <strchr@plt>
    6523:	add    $0xc,%esp
    6526:	push   $0x0
    6528:	inc    %eax
    6529:	push   $0x0
    652b:	push   %eax
    652c:	mov    %eax,-0x2d8(%ebp)
    6532:	call   1e5c <__strtod_internal@plt>
    6537:	pop    %ecx
    6538:	pop    %eax
    6539:	mov    -0x2b4(%ebp),%eax
    653f:	fstps  0x8(%eax)
    6542:	push   $0x20
    6544:	push   -0x2d8(%ebp)
    654a:	call   1e7c <strchr@plt>
    654f:	add    $0xc,%esp
    6552:	push   $0x0
    6554:	push   $0x0
    6556:	inc    %eax
    6557:	push   %eax
    6558:	call   1e5c <__strtod_internal@plt>
    655d:	mov    -0x2b4(%ebp),%ecx
    6563:	add    $0x10,%esp
    6566:	fstps  0xc(%ecx)
    6569:	jmp    6464 <clio_load_OBJ+0xb00>
    656e:	push   %edx
    656f:	push   $0x0
    6571:	push   $0x0
    6573:	lea    -0x296(%ebp),%eax
    6579:	push   %eax
    657a:	call   1e5c <__strtod_internal@plt>
    657f:	mov    -0x2b4(%ebp),%ecx
    6585:	add    $0x10,%esp
    6588:	fstps  0x20(%ecx)
    658b:	jmp    6464 <clio_load_OBJ+0xb00>
    6590:	cmp    $0x73,%eax
    6593:	jne    6464 <clio_load_OBJ+0xb00>
    6599:	sub    $0x8,%esp
    659c:	push   $0x20
    659e:	push   %edi
    659f:	call   1e7c <strchr@plt>
    65a4:	add    $0xc,%esp
    65a7:	push   $0x0
    65a9:	inc    %eax
    65aa:	push   $0x0
    65ac:	push   %eax
    65ad:	mov    %eax,-0x2dc(%ebp)
    65b3:	call   1e5c <__strtod_internal@plt>
    65b8:	pop    %eax
    65b9:	pop    %edx
    65ba:	mov    -0x2b4(%ebp),%edx
    65c0:	fstps  0x24(%edx)
    65c3:	push   $0x20
    65c5:	push   -0x2dc(%ebp)
    65cb:	call   1e7c <strchr@plt>
    65d0:	add    $0xc,%esp
    65d3:	push   $0x0
    65d5:	inc    %eax
    65d6:	push   $0x0
    65d8:	push   %eax
    65d9:	mov    %eax,-0x2e0(%ebp)
    65df:	call   1e5c <__strtod_internal@plt>
    65e4:	pop    %ecx
    65e5:	pop    %eax
    65e6:	mov    -0x2b4(%ebp),%eax
    65ec:	fstps  0x28(%eax)
    65ef:	push   $0x20
    65f1:	push   -0x2e0(%ebp)
    65f7:	call   1e7c <strchr@plt>
    65fc:	add    $0xc,%esp
    65ff:	push   $0x0
    6601:	push   $0x0
    6603:	inc    %eax
    6604:	push   %eax
    6605:	call   1e5c <__strtod_internal@plt>
    660a:	mov    -0x2b4(%ebp),%ecx
    6610:	add    $0x10,%esp
    6613:	fstps  0x2c(%ecx)
    6616:	jmp    6464 <clio_load_OBJ+0xb00>
    661b:	nop
    661c:	sub    $0x8,%esp
    661f:	push   -0x2a0(%ebp)
    6625:	lea    -0x1f8(%ebp),%eax
    662b:	push   %eax
    662c:	call   1e2c <clio_fgets@plt>
    6631:	add    $0x10,%esp
    6634:	jmp    5ef6 <clio_load_OBJ+0x592>
    6639:	mov    -0x2a4(%ebp),%edx
    663f:	mov    -0x2a0(%ebp),%eax
    6645:	movb   $0x1,0x228(%ebx)
    664c:	call   573c <read_face>
    6651:	jmp    5ef6 <clio_load_OBJ+0x592>
    6656:	cmp    $0x74,%eax
    6659:	jne    5ef6 <clio_load_OBJ+0x592>
    665f:	incl   0x238(%ebx)
    6665:	jmp    5ef6 <clio_load_OBJ+0x592>
    666a:	mov    -0x2a4(%ebp),%esi
    6670:	mov    0x28(%esi),%ecx
    6673:	mov    0x23c(%ebx),%eax
    6679:	mov    0x230(%ebx),%edx
    667f:	mov    (%ecx,%eax,4),%esi
    6682:	sub    0x22c(%ebx),%edx
    6688:	mov    %edx,0xc(%esi)
    668b:	sub    $0xc,%esp
    668e:	shl    $0x2,%edx
    6691:	push   %edx
    6692:	call   20cc <malloc@plt>
    6697:	mov    %eax,0x10(%esi)
    669a:	mov    -0x2a4(%ebp),%eax
    66a0:	mov    0x23c(%ebx),%edx
    66a6:	mov    0x28(%eax),%esi
    66a9:	mov    (%esi,%edx,4),%eax
    66ac:	xor    %ecx,%ecx
    66ae:	add    $0x10,%esp
    66b1:	cmpl   $0x0,0xc(%eax)
    66b5:	je     66d4 <clio_load_OBJ+0xd70>
    66b7:	mov    0x10(%eax),%edx
    66ba:	mov    0x22c(%ebx),%eax
    66c0:	add    %ecx,%eax
    66c2:	mov    %eax,(%edx,%ecx,4)
    66c5:	mov    0x23c(%ebx),%edx
    66cb:	inc    %ecx
    66cc:	mov    (%esi,%edx,4),%eax
    66cf:	cmp    %ecx,0xc(%eax)
    66d2:	ja     66b7 <clio_load_OBJ+0xd53>
    66d4:	mov    0x230(%ebx),%esi
    66da:	lea    0x1(%edx),%ecx
    66dd:	mov    %esi,0x22c(%ebx)
    66e3:	mov    %ecx,0x23c(%ebx)
    66e9:	movl   $0x0,0x240(%ebx)
    66f3:	movl   $0x0,0x244(%ebx)
    66fd:	movb   $0x0,0x228(%ebx)
    6704:	jmp    5f48 <clio_load_OBJ+0x5e4>
    6709:	incl   0x234(%ebx)
    670f:	jmp    5ef6 <clio_load_OBJ+0x592>
    6714:	sub    $0x8,%esp
    6717:	push   $0x20
    6719:	push   %edi
    671a:	call   1e7c <strchr@plt>
    671f:	add    $0xc,%esp
    6722:	push   $0x0
    6724:	inc    %eax
    6725:	push   $0x0
    6727:	push   %eax
    6728:	mov    %eax,-0x2cc(%ebp)
    672e:	call   1e5c <__strtod_internal@plt>
    6733:	pop    %eax
    6734:	pop    %edx
    6735:	mov    -0x2b4(%ebp),%edx
    673b:	fstps  0x14(%edx)
    673e:	push   $0x20
    6740:	push   -0x2cc(%ebp)
    6746:	call   1e7c <strchr@plt>
    674b:	add    $0xc,%esp
    674e:	push   $0x0
    6750:	inc    %eax
    6751:	push   $0x0
    6753:	push   %eax
    6754:	mov    %eax,-0x2d0(%ebp)
    675a:	call   1e5c <__strtod_internal@plt>
    675f:	pop    %ecx
    6760:	pop    %eax
    6761:	mov    -0x2b4(%ebp),%eax
    6767:	fstps  0x18(%eax)
    676a:	push   $0x20
    676c:	push   -0x2d0(%ebp)
    6772:	call   1e7c <strchr@plt>
    6777:	add    $0xc,%esp
    677a:	push   $0x0
    677c:	push   $0x0
    677e:	inc    %eax
    677f:	push   %eax
    6780:	call   1e5c <__strtod_internal@plt>
    6785:	mov    -0x2b4(%ebp),%ecx
    678b:	add    $0x10,%esp
    678e:	fstps  0x1c(%ecx)
    6791:	jmp    6464 <clio_load_OBJ+0xb00>
    6796:	movl   $0x0,(%esi)
    679c:	mov    0xc(%eax),%edi
    679f:	mov    %edi,0x4(%esi)
    67a2:	sub    $0xc,%esp
    67a5:	shl    $0x2,%edi
    67a8:	push   %edi
    67a9:	call   20cc <malloc@plt>
    67ae:	mov    %eax,0x8(%esi)
    67b1:	mov    -0x2a4(%ebp),%eax
    67b7:	mov    0x28(%eax),%edi
    67ba:	mov    -0x2e8(%ebp),%ecx
    67c0:	mov    (%edi,%ecx,4),%eax
    67c3:	mov    0xc(%eax),%esi
    67c6:	xor    %edx,%edx
    67c8:	add    $0x10,%esp
    67cb:	test   %esi,%esi
    67cd:	je     6a53 <clio_load_OBJ+0x10ef>
    67d3:	mov    %eax,%ecx
    67d5:	mov    0x24(%eax),%esi
    67d8:	mov    0x8(%esi),%eax
    67db:	mov    0x10(%ecx),%esi
    67de:	mov    %eax,-0x2b8(%ebp)
    67e4:	mov    %esi,-0x2ec(%ebp)
    67ea:	mov    -0x2ec(%ebp),%esi
    67f0:	mov    (%esi,%edx,4),%eax
    67f3:	mov    -0x2b8(%ebp),%esi
    67f9:	mov    %eax,(%esi,%edx,4)
    67fc:	inc    %edx
    67fd:	cmp    %edx,0xc(%ecx)
    6800:	ja     67ea <clio_load_OBJ+0xe86>
    6802:	mov    -0x2a4(%ebp),%ecx
    6808:	mov    0x24(%ecx),%edx
    680b:	jmp    60ca <clio_load_OBJ+0x766>
    6810:	sub    $0x8,%esp
    6813:	push   -0x2a0(%ebp)
    6819:	lea    -0x158(%ebp),%esi
    681f:	push   %esi
    6820:	call   1e2c <clio_fgets@plt>
    6825:	add    $0x10,%esp
    6828:	cmpb   $0x0,0x229(%ebx)
    682f:	je     5d22 <clio_load_OBJ+0x3be>
    6835:	sub    $0x8,%esp
    6838:	push   $0x20
    683a:	push   %esi
    683b:	call   23bc <strrchr@plt>
    6840:	pop    %edx
    6841:	pop    %ecx
    6842:	inc    %eax
    6843:	push   $0xa
    6845:	push   %eax
    6846:	mov    %eax,-0x2c8(%ebp)
    684c:	call   23bc <strrchr@plt>
    6851:	add    $0x10,%esp
    6854:	test   %eax,%eax
    6856:	je     685b <clio_load_OBJ+0xef7>
    6858:	movb   $0x0,(%eax)
    685b:	sub    $0xc,%esp
    685e:	push   $0x1
    6860:	call   1eec <clioIsEnabled@plt>
    6865:	add    $0x10,%esp
    6868:	test   %al,%al
    686a:	jne    6bc4 <clio_load_OBJ+0x1260>
    6870:	mov    -0x2a4(%ebp),%ecx
    6876:	mov    0x8(%ecx),%edi
    6879:	xor    %esi,%esi
    687b:	cmp    $0x0,%edi
    687e:	jbe    5d22 <clio_load_OBJ+0x3be>
    6884:	mov    0x10(%ecx),%edx
    6887:	mov    0x23c(%ebx),%eax
    688d:	mov    %edx,-0x2bc(%ebp)
    6893:	mov    %eax,-0x2a8(%ebp)
    6899:	sub    $0x8,%esp
    689c:	mov    -0x2bc(%ebp),%ecx
    68a2:	push   (%ecx,%esi,4)
    68a5:	push   -0x2c8(%ebp)
    68ab:	call   1f3c <strcmp@plt>
    68b0:	add    $0x10,%esp
    68b3:	test   %eax,%eax
    68b5:	jne    68ce <clio_load_OBJ+0xf6a>
    68b7:	mov    -0x2a4(%ebp),%edx
    68bd:	mov    0x28(%edx),%eax
    68c0:	mov    -0x2a8(%ebp),%ecx
    68c6:	mov    (%eax,%ecx,4),%edi
    68c9:	mov    %esi,(%edi)
    68cb:	mov    0x8(%edx),%edi
    68ce:	inc    %esi
    68cf:	cmp    %esi,%edi
    68d1:	ja     6899 <clio_load_OBJ+0xf35>
    68d3:	jmp    5d22 <clio_load_OBJ+0x3be>
    68d8:	xor    %edx,%edx
    68da:	mov    -0x2a0(%ebp),%eax
    68e0:	movb   $0x1,0x228(%ebx)
    68e7:	call   573c <read_face>
    68ec:	jmp    5d22 <clio_load_OBJ+0x3be>
    68f1:	mov    -0x2a4(%ebp),%esi
    68f7:	mov    0x24(%esi),%edx
    68fa:	jmp    5e4c <clio_load_OBJ+0x4e8>
    68ff:	mov    -0x2a4(%ebp),%edx
    6905:	mov    0x28(%edx),%eax
    6908:	mov    (%eax,%edi,4),%ecx
    690b:	mov    0x24(%ecx),%esi
    690e:	push   0x4(%esi)
    6911:	push   %edi
    6912:	lea    -0x13f6(%ebx),%eax
    6918:	push   %eax
    6919:	lea    -0x128c(%ebx),%edx
    691f:	push   %edx
    6920:	call   234c <printf@plt>
    6925:	mov    -0x2a4(%ebp),%ecx
    692b:	mov    0x24(%ecx),%edx
    692e:	inc    %edi
    692f:	add    $0x10,%esp
    6932:	cmp    %edi,%edx
    6934:	jmp    5e70 <clio_load_OBJ+0x50c>
    6939:	push   %eax
    693a:	push   %edi
    693b:	push   -0x2ac(%ebp)
    6941:	lea    -0x1250(%ebx),%esi
    6947:	push   %esi
    6948:	call   234c <printf@plt>
    694d:	add    $0x10,%esp
    6950:	sub    $0x8,%esp
    6953:	push   -0x2c0(%ebp)
    6959:	push   %edi
    695a:	call   251c <fopen@plt>
    695f:	add    $0x10,%esp
    6962:	test   %eax,%eax
    6964:	mov    %eax,%esi
    6966:	jne    63aa <clio_load_OBJ+0xa46>
    696c:	push   %ecx
    696d:	push   %edi
    696e:	push   -0x2ac(%ebp)
    6974:	lea    -0x1230(%ebx),%ecx
    697a:	push   %ecx
    697b:	call   234c <printf@plt>
    6980:	add    $0x10,%esp
    6983:	movb   $0x0,0x229(%ebx)
    698a:	jmp    63bf <clio_load_OBJ+0xa5b>
    698f:	push   %eax
    6990:	push   %edi
    6991:	push   -0x2ac(%ebp)
    6997:	lea    -0x1250(%ebx),%edx
    699d:	push   %edx
    699e:	call   234c <printf@plt>
    69a3:	add    $0x10,%esp
    69a6:	jmp    636b <clio_load_OBJ+0xa07>
    69ab:	push   %eax
    69ac:	push   %esi
    69ad:	push   -0x2ac(%ebp)
    69b3:	lea    -0x1095(%ebx),%eax
    69b9:	push   %eax
    69ba:	call   234c <printf@plt>
    69bf:	add    $0x10,%esp
    69c2:	jmp    6340 <clio_load_OBJ+0x9dc>
    69c7:	push   %eax
    69c8:	push   %esi
    69c9:	push   -0x2ac(%ebp)
    69cf:	lea    -0x1095(%ebx),%edx
    69d5:	push   %edx
    69d6:	call   234c <printf@plt>
    69db:	add    $0x10,%esp
    69de:	jmp    6316 <clio_load_OBJ+0x9b2>
    69e3:	push   %eax
    69e4:	push   %esi
    69e5:	push   -0x2ac(%ebp)
    69eb:	lea    -0x1095(%ebx),%ecx
    69f1:	push   %ecx
    69f2:	call   234c <printf@plt>
    69f7:	add    $0x10,%esp
    69fa:	jmp    62ec <clio_load_OBJ+0x988>
    69ff:	push   %edx
    6a00:	push   %esi
    6a01:	push   -0x2ac(%ebp)
    6a07:	lea    -0x1095(%ebx),%eax
    6a0d:	push   %eax
    6a0e:	call   234c <printf@plt>
    6a13:	add    $0x10,%esp
    6a16:	jmp    62d6 <clio_load_OBJ+0x972>
    6a1b:	push   %ecx
    6a1c:	push   %esi
    6a1d:	push   -0x2ac(%ebp)
    6a23:	lea    -0x107b(%ebx),%edx
    6a29:	push   %edx
    6a2a:	call   234c <printf@plt>
    6a2f:	add    $0x10,%esp
    6a32:	jmp    62b2 <clio_load_OBJ+0x94e>
    6a37:	push   %eax
    6a38:	push   %edi
    6a39:	push   -0x2ac(%ebp)
    6a3f:	lea    -0x11d8(%ebx),%eax
    6a45:	push   %eax
    6a46:	call   234c <printf@plt>
    6a4b:	add    $0x10,%esp
    6a4e:	jmp    63bf <clio_load_OBJ+0xa5b>
    6a53:	mov    -0x2a4(%ebp),%eax
    6a59:	mov    0x24(%eax),%edx
    6a5c:	jmp    60ca <clio_load_OBJ+0x766>
    6a61:	sub    $0xc,%esp
    6a64:	movl   $0x1,0x8(%esi)
    6a6b:	push   $0x4
    6a6d:	call   20cc <malloc@plt>
    6a72:	mov    %eax,0xc(%esi)
    6a75:	call   1fbc <clNewMaterial@plt>
    6a7a:	mov    %eax,(%esp)
    6a7d:	call   21dc <clDefaultMaterial@plt>
    6a82:	mov    0xc(%esi),%edi
    6a85:	mov    %eax,(%edi)
    6a87:	mov    -0x1410(%ebx),%esi
    6a8d:	mov    -0x140c(%ebx),%edi
    6a93:	mov    %esi,(%esp)
    6a96:	push   %edi
    6a97:	push   %edi
    6a98:	push   %esi
    6a99:	mov    -0x2a4(%ebp),%ecx
    6a9f:	mov    0xc(%ecx),%eax
    6aa2:	mov    (%eax),%edx
    6aa4:	add    $0x4,%edx
    6aa7:	push   %edx
    6aa8:	call   229c <cluSetColour@plt>
    6aad:	add    $0x14,%esp
    6ab0:	push   %esi
    6ab1:	push   %edi
    6ab2:	push   %esi
    6ab3:	push   %edi
    6ab4:	mov    -0x2a4(%ebp),%ecx
    6aba:	mov    0xc(%ecx),%eax
    6abd:	mov    (%eax),%edx
    6abf:	add    $0x14,%edx
    6ac2:	push   %edx
    6ac3:	call   229c <cluSetColour@plt>
    6ac8:	add    $0x14,%esp
    6acb:	push   %esi
    6acc:	push   %esi
    6acd:	push   %edi
    6ace:	push   %edi
    6acf:	mov    -0x2a4(%ebp),%esi
    6ad5:	mov    0xc(%esi),%eax
    6ad8:	mov    (%eax),%ecx
    6ada:	add    $0x24,%ecx
    6add:	push   %ecx
    6ade:	call   229c <cluSetColour@plt>
    6ae3:	add    $0x14,%esp
    6ae6:	push   $0x4
    6ae8:	call   20cc <malloc@plt>
    6aed:	mov    %eax,0x14(%esi)
    6af0:	movl   $0xffffffff,(%eax)
    6af6:	movl   $0x4,(%esp)
    6afd:	call   20cc <malloc@plt>
    6b02:	mov    -0x2a4(%ebp),%edx
    6b08:	mov    %eax,0x10(%edx)
    6b0b:	mov    %eax,%edi
    6b0d:	movl   $0x96,(%esp)
    6b14:	call   20cc <malloc@plt>
    6b19:	mov    %eax,(%edi)
    6b1b:	mov    -0x2a4(%ebp),%eax
    6b21:	mov    0x10(%eax),%ecx
    6b24:	mov    (%ecx),%esi
    6b26:	movl   $0x61666564,(%esi)
    6b2c:	movl   $0x746c75,0x4(%esi)
    6b33:	mov    -0x2a4(%ebp),%ecx
    6b39:	mov    0x24(%ecx),%edi
    6b3c:	xor    %edx,%edx
    6b3e:	add    $0x10,%esp
    6b41:	test   %edi,%edi
    6b43:	je     60e9 <clio_load_OBJ+0x785>
    6b49:	mov    0x28(%ecx),%ecx
    6b4c:	mov    (%ecx,%edx,4),%edi
    6b4f:	movl   $0x0,(%edi)
    6b55:	inc    %edx
    6b56:	mov    -0x2a4(%ebp),%eax
    6b5c:	cmp    %edx,0x24(%eax)
    6b5f:	ja     6b4c <clio_load_OBJ+0x11e8>
    6b61:	jmp    60e9 <clio_load_OBJ+0x785>
    6b66:	sub    $0x8,%esp
    6b69:	lea    -0x13f6(%ebx),%edx
    6b6f:	push   %edx
    6b70:	lea    -0x106f(%ebx),%edi
    6b76:	push   %edi
    6b77:	call   234c <printf@plt>
    6b7c:	add    $0x10,%esp
    6b7f:	jmp    6005 <clio_load_OBJ+0x6a1>
    6b84:	sub    $0x8,%esp
    6b87:	lea    -0x13f6(%ebx),%ecx
    6b8d:	push   %ecx
    6b8e:	lea    -0x105a(%ebx),%edi
    6b94:	push   %edi
    6b95:	call   234c <printf@plt>
    6b9a:	add    $0x10,%esp
    6b9d:	jmp    5ef0 <clio_load_OBJ+0x58c>
    6ba2:	push   %ecx
    6ba3:	push   0x23c(%ebx)
    6ba9:	lea    -0x13f6(%ebx),%edx
    6baf:	push   %edx
    6bb0:	lea    -0x11b4(%ebx),%edi
    6bb6:	push   %edi
    6bb7:	call   234c <printf@plt>
    6bbc:	add    $0x10,%esp
    6bbf:	jmp    5ddc <clio_load_OBJ+0x478>
    6bc4:	push   -0x2c8(%ebp)
    6bca:	push   0x23c(%ebx)
    6bd0:	lea    -0x13d9(%ebx),%edx
    6bd6:	push   %edx
    6bd7:	lea    -0x118c(%ebx),%ecx
    6bdd:	push   %ecx
    6bde:	call   234c <printf@plt>
    6be3:	add    $0x10,%esp
    6be6:	jmp    6870 <clio_load_OBJ+0xf0c>
    6beb:	push   0x248(%ebx)
    6bf1:	push   %esi
    6bf2:	lea    -0x13e8(%ebx),%edi
    6bf8:	push   %edi
    6bf9:	lea    -0x1168(%ebx),%edx
    6bff:	push   %edx
    6c00:	call   234c <printf@plt>
    6c05:	movl   $0x1,(%esp)
    6c0c:	call   243c <exit@plt>
    6c11:	lea    0x0(%esi),%esi
    6c14:	mov    -0x2b0(%ebp),%eax
    6c1a:	cmpb   $0x0,(%eax)
    6c1d:	je     63de <clio_load_OBJ+0xa7a>
    6c23:	push   $0xffffffff
    6c25:	push   %eax
    6c26:	push   -0x2b4(%ebp)
    6c2c:	push   -0x2a4(%ebp)
    6c32:	call   20fc <cliomodel_add_material@plt>
    6c37:	movl   $0x1,(%esp)
    6c3e:	call   1eec <clioIsEnabled@plt>
    6c43:	add    $0x10,%esp
    6c46:	test   %al,%al
    6c48:	je     63de <clio_load_OBJ+0xa7a>
    6c4e:	sub    $0xc,%esp
    6c51:	push   -0x2b4(%ebp)
    6c57:	call   21bc <clPrintMaterial@plt>
    6c5c:	add    $0x10,%esp
    6c5f:	jmp    63de <clio_load_OBJ+0xa7a>
    6c64:	sub    $0x8,%esp
    6c67:	lea    -0x13f6(%ebx),%esi
    6c6d:	push   %esi
    6c6e:	lea    -0x112c(%ebx),%edi
    6c74:	push   %edi
    6c75:	call   234c <printf@plt>
    6c7a:	xor    %eax,%eax
    6c7c:	jmp    60fd <clio_load_OBJ+0x799>
    6c81:	nop
    6c82:	nop
    6c83:	nop

00006c84 <clio_load_PLY>:
    6c84:	push   %ebp
    6c85:	mov    %esp,%ebp
    6c87:	push   %edi
    6c88:	push   %esi
    6c89:	push   %ebx
    6c8a:	sub    $0xd8,%esp
    6c90:	call   6c95 <clio_load_PLY+0x11>
    6c95:	pop    %ebx
    6c96:	add    $0x544b,%ebx
    6c9c:	push   $0x1
    6c9e:	call   1eec <clioIsEnabled@plt>
    6ca3:	add    $0x10,%esp
    6ca6:	lea    -0x1043(%ebx),%edx
    6cac:	test   %al,%al
    6cae:	mov    %edx,-0x7c(%ebp)
    6cb1:	jne    7530 <clio_load_PLY+0x8ac>
    6cb7:	sub    $0xc,%esp
    6cba:	movl   $0x0,-0x2c(%ebp)
    6cc1:	movb   $0x1,-0x49(%ebp)
    6cc5:	push   $0x96
    6cca:	call   20cc <malloc@plt>
    6ccf:	mov    %eax,-0x24(%ebp)
    6cd2:	call   24cc <clio_new_model@plt>
    6cd7:	mov    %eax,(%esp)
    6cda:	call   215c <clio_default_model@plt>
    6cdf:	mov    %eax,-0x40(%ebp)
    6ce2:	movl   $0x1,0x8(%eax)
    6ce9:	movl   $0x4,(%esp)
    6cf0:	call   20cc <malloc@plt>
    6cf5:	mov    -0x40(%ebp),%edx
    6cf8:	mov    %eax,0xc(%edx)
    6cfb:	call   1fbc <clNewMaterial@plt>
    6d00:	mov    %eax,(%esp)
    6d03:	call   21dc <clDefaultMaterial@plt>
    6d08:	mov    -0x40(%ebp),%ecx
    6d0b:	mov    0xc(%ecx),%esi
    6d0e:	movl   $0x0,0x1c(%ecx)
    6d15:	mov    %eax,(%esi)
    6d17:	movl   $0x4,(%esp)
    6d1e:	call   20cc <malloc@plt>
    6d23:	mov    -0x40(%ebp),%edi
    6d26:	mov    %eax,0x14(%edi)
    6d29:	movl   $0xffffffff,(%eax)
    6d2f:	movl   $0x4,(%esp)
    6d36:	call   20cc <malloc@plt>
    6d3b:	mov    -0x40(%ebp),%edx
    6d3e:	mov    %eax,0x10(%edx)
    6d41:	movl   $0x96,(%esp)
    6d48:	mov    %eax,%esi
    6d4a:	call   20cc <malloc@plt>
    6d4f:	mov    -0x40(%ebp),%ecx
    6d52:	mov    %eax,(%esi)
    6d54:	mov    0x10(%ecx),%eax
    6d57:	mov    (%eax),%edi
    6d59:	movl   $0x61666564,(%edi)
    6d5f:	movl   $0x746c75,0x4(%edi)
    6d66:	movl   $0x96,(%esp)
    6d6d:	call   20cc <malloc@plt>
    6d72:	mov    -0x40(%ebp),%esi
    6d75:	mov    %eax,0x18(%esi)
    6d78:	movb   $0x0,(%eax)
    6d7b:	pop    %eax
    6d7c:	pop    %edx
    6d7d:	lea    -0x1028(%ebx),%edx
    6d83:	push   %edx
    6d84:	push   0x8(%ebp)
    6d87:	call   251c <fopen@plt>
    6d8c:	add    $0x10,%esp
    6d8f:	test   %eax,%eax
    6d91:	mov    %eax,-0x20(%ebp)
    6d94:	je     792a <clio_load_PLY+0xca6>
    6d9a:	push   %edi
    6d9b:	push   -0x20(%ebp)
    6d9e:	push   $0x96
    6da3:	push   -0x24(%ebp)
    6da6:	call   223c <fgets@plt>
    6dab:	lea    -0x1035(%ebx),%edi
    6db1:	mov    $0x3,%ecx
    6db6:	cld
    6db7:	mov    -0x24(%ebp),%esi
    6dba:	repz cmpsb %es:(%edi),%ds:(%esi)
    6dbc:	seta   %dl
    6dbf:	setb   %cl
    6dc2:	add    $0x10,%esp
    6dc5:	cmp    %cl,%dl
    6dc7:	je     6dea <clio_load_PLY+0x166>
    6dc9:	jmp    7908 <clio_load_PLY+0xc84>
    6dce:	mov    %esi,%esi
    6dd0:	cld
    6dd1:	lea    -0x1031(%ebx),%edi
    6dd7:	mov    -0x90(%ebp),%esi
    6ddd:	mov    $0xa,%ecx
    6de2:	repz cmpsb %es:(%edi),%ds:(%esi)
    6de4:	je     6f6f <clio_load_PLY+0x2eb>
    6dea:	sub    $0xc,%esp
    6ded:	push   -0x20(%ebp)
    6df0:	call   1e9c <feof@plt>
    6df5:	add    $0x10,%esp
    6df8:	test   %eax,%eax
    6dfa:	jne    6f6f <clio_load_PLY+0x2eb>
    6e00:	push   %esi
    6e01:	push   -0x20(%ebp)
    6e04:	push   $0x96
    6e09:	push   -0x24(%ebp)
    6e0c:	call   223c <fgets@plt>
    6e11:	mov    -0x24(%ebp),%eax
    6e14:	mov    $0x6,%ecx
    6e19:	mov    %eax,-0x90(%ebp)
    6e1f:	cld
    6e20:	lea    -0x1026(%ebx),%edi
    6e26:	mov    %eax,%esi
    6e28:	repz cmpsb %es:(%edi),%ds:(%esi)
    6e2a:	seta   %dl
    6e2d:	setb   %cl
    6e30:	add    $0x10,%esp
    6e33:	cmp    %cl,%dl
    6e35:	jne    6eb6 <clio_load_PLY+0x232>
    6e37:	mov    -0x24(%ebp),%edx
    6e3a:	add    $0x7,%edx
    6e3d:	mov    %edx,-0x28(%ebp)
    6e40:	lea    -0x101f(%ebx),%edi
    6e46:	mov    %edx,%esi
    6e48:	mov    $0x5,%ecx
    6e4d:	repz cmpsb %es:(%edi),%ds:(%esi)
    6e4f:	je     73ff <clio_load_PLY+0x77b>
    6e55:	cld
    6e56:	lea    -0x1019(%ebx),%edi
    6e5c:	mov    -0x28(%ebp),%esi
    6e5f:	mov    $0x11,%ecx
    6e64:	repz cmpsb %es:(%edi),%ds:(%esi)
    6e66:	je     73c7 <clio_load_PLY+0x743>
    6e6c:	cld
    6e6d:	lea    -0x1007(%ebx),%edi
    6e73:	mov    -0x28(%ebp),%esi
    6e76:	mov    $0x14,%ecx
    6e7b:	repz cmpsb %es:(%edi),%ds:(%esi)
    6e7d:	je     738f <clio_load_PLY+0x70b>
    6e83:	mov    -0x28(%ebp),%edx
    6e86:	add    $0x6,%edx
    6e89:	mov    %edx,-0x90(%ebp)
    6e8f:	push   %ecx
    6e90:	push   $0x0
    6e92:	push   $0x0
    6e94:	push   -0x24(%ebp)
    6e97:	call   1e5c <__strtod_internal@plt>
    6e9c:	fstps  -0x14(%ebp)
    6e9f:	movl   $0x1,(%esp)
    6ea6:	call   1eec <clioIsEnabled@plt>
    6eab:	add    $0x10,%esp
    6eae:	test   %al,%al
    6eb0:	jne    736f <clio_load_PLY+0x6eb>
    6eb6:	cld
    6eb7:	lea    -0xff2(%ebx),%edi
    6ebd:	mov    -0x90(%ebp),%esi
    6ec3:	mov    $0x7,%ecx
    6ec8:	repz cmpsb %es:(%edi),%ds:(%esi)
    6eca:	jne    6f06 <clio_load_PLY+0x282>
    6ecc:	addl   $0x8,-0x90(%ebp)
    6ed3:	lea    -0xfea(%ebx),%edi
    6ed9:	mov    -0x90(%ebp),%esi
    6edf:	mov    $0x6,%ecx
    6ee4:	repz cmpsb %es:(%edi),%ds:(%esi)
    6ee6:	je     731e <clio_load_PLY+0x69a>
    6eec:	cld
    6eed:	lea    -0xfe3(%ebx),%edi
    6ef3:	mov    -0x90(%ebp),%esi
    6ef9:	mov    $0x4,%ecx
    6efe:	repz cmpsb %es:(%edi),%ds:(%esi)
    6f00:	je     72d1 <clio_load_PLY+0x64d>
    6f06:	cld
    6f07:	lea    -0xfde(%ebx),%edi
    6f0d:	mov    -0x90(%ebp),%esi
    6f13:	mov    $0x7,%ecx
    6f18:	repz cmpsb %es:(%edi),%ds:(%esi)
    6f1a:	jne    6dd0 <clio_load_PLY+0x14c>
    6f20:	sub    $0xc,%esp
    6f23:	addl   $0x8,-0x90(%ebp)
    6f2a:	push   $0x1
    6f2c:	call   1eec <clioIsEnabled@plt>
    6f31:	add    $0x10,%esp
    6f34:	test   %al,%al
    6f36:	je     6dd0 <clio_load_PLY+0x14c>
    6f3c:	push   %eax
    6f3d:	push   -0x90(%ebp)
    6f43:	push   -0x7c(%ebp)
    6f46:	lea    -0xfd6(%ebx),%eax
    6f4c:	push   %eax
    6f4d:	call   234c <printf@plt>
    6f52:	lea    -0x1031(%ebx),%edi
    6f58:	cld
    6f59:	mov    -0x90(%ebp),%esi
    6f5f:	mov    $0xa,%ecx
    6f64:	add    $0x10,%esp
    6f67:	repz cmpsb %es:(%edi),%ds:(%esi)
    6f69:	jne    6dea <clio_load_PLY+0x166>
    6f6f:	sub    $0xc,%esp
    6f72:	push   -0x20(%ebp)
    6f75:	call   207c <ftell@plt>
    6f7a:	add    $0xc,%esp
    6f7d:	mov    %eax,-0x50(%ebp)
    6f80:	push   %eax
    6f81:	push   -0x7c(%ebp)
    6f84:	lea    -0xfcc(%ebx),%edx
    6f8a:	push   %edx
    6f8b:	call   234c <printf@plt>
    6f90:	add    $0x10,%esp
    6f93:	cmpb   $0x0,-0x49(%ebp)
    6f97:	je     7549 <clio_load_PLY+0x8c5>
    6f9d:	cmpb   $0x0,-0x49(%ebp)
    6fa1:	movl   $0x0,-0x30(%ebp)
    6fa8:	movl   $0x0,-0x34(%ebp)
    6faf:	je     7447 <clio_load_PLY+0x7c3>
    6fb5:	mov    -0x40(%ebp),%eax
    6fb8:	mov    (%eax),%edx
    6fba:	xor    %esi,%esi
    6fbc:	test   %edx,%edx
    6fbe:	jne    75c4 <clio_load_PLY+0x940>
    6fc4:	mov    -0x2c(%ebp),%esi
    6fc7:	test   %esi,%esi
    6fc9:	je     7071 <clio_load_PLY+0x3ed>
    6fcf:	lea    -0x1ead(%ebx),%ecx
    6fd5:	mov    -0x2c(%ebp),%edi
    6fd8:	mov    %ecx,-0x80(%ebp)
    6fdb:	jmp    6fe7 <clio_load_PLY+0x363>
    6fdd:	lea    0x0(%esi),%esi
    6fe0:	dec    %edi
    6fe1:	je     7071 <clio_load_PLY+0x3ed>
    6fe7:	push   %ecx
    6fe8:	push   -0x20(%ebp)
    6feb:	push   $0x96
    6ff0:	push   -0x24(%ebp)
    6ff3:	call   223c <fgets@plt>
    6ff8:	pop    %eax
    6ff9:	pop    %edx
    6ffa:	push   -0x80(%ebp)
    6ffd:	push   -0x24(%ebp)
    7000:	call   255c <strtok@plt>
    7005:	add    $0x10,%esp
    7008:	push   $0x0
    700a:	push   $0xa
    700c:	push   $0x0
    700e:	push   %eax
    700f:	call   228c <__strtol_internal@plt>
    7014:	movzbl %al,%edx
    7017:	add    $0x10,%esp
    701a:	cmp    $0x3,%edx
    701d:	mov    %al,-0x15(%ebp)
    7020:	je     7437 <clio_load_PLY+0x7b3>
    7026:	cmp    $0x4,%edx
    7029:	je     743f <clio_load_PLY+0x7bb>
    702f:	xor    %esi,%esi
    7031:	test   %al,%al
    7033:	je     6fe0 <clio_load_PLY+0x35c>
    7035:	lea    0x0(%esi),%esi
    7038:	sub    $0x8,%esp
    703b:	push   -0x80(%ebp)
    703e:	push   $0x0
    7040:	call   255c <strtok@plt>
    7045:	inc    %esi
    7046:	movzbl -0x15(%ebp),%edx
    704a:	add    $0x10,%esp
    704d:	cmp    %esi,%edx
    704f:	jbe    6fe0 <clio_load_PLY+0x35c>
    7051:	sub    $0x8,%esp
    7054:	push   -0x80(%ebp)
    7057:	push   $0x0
    7059:	call   255c <strtok@plt>
    705e:	inc    %esi
    705f:	movzbl -0x15(%ebp),%edx
    7063:	add    $0x10,%esp
    7066:	cmp    %esi,%edx
    7068:	ja     7038 <clio_load_PLY+0x3b4>
    706a:	dec    %edi
    706b:	jne    6fe7 <clio_load_PLY+0x363>
    7071:	push   %edi
    7072:	push   $0x0
    7074:	push   -0x50(%ebp)
    7077:	push   -0x20(%ebp)
    707a:	call   220c <fseek@plt>
    707f:	pop    %esi
    7080:	push   -0x34(%ebp)
    7083:	push   -0x30(%ebp)
    7086:	mov    -0x40(%ebp),%edi
    7089:	push   (%edi)
    708b:	push   -0x7c(%ebp)
    708e:	lea    -0xf30(%ebx),%esi
    7094:	push   %esi
    7095:	call   234c <printf@plt>
    709a:	mov    -0x40(%ebp),%ecx
    709d:	mov    (%ecx),%eax
    709f:	lea    (%eax,%eax,2),%edx
    70a2:	add    $0x14,%esp
    70a5:	shl    $0x2,%edx
    70a8:	push   %edx
    70a9:	call   20cc <malloc@plt>
    70ae:	mov    -0x30(%ebp),%esi
    70b1:	mov    -0x40(%ebp),%edi
    70b4:	add    $0x10,%esp
    70b7:	test   %esi,%esi
    70b9:	mov    %eax,0x4(%edi)
    70bc:	movl   $0x0,-0x44(%ebp)
    70c3:	jne    77ef <clio_load_PLY+0xb6b>
    70c9:	mov    -0x34(%ebp),%ecx
    70cc:	test   %ecx,%ecx
    70ce:	movl   $0x0,-0x48(%ebp)
    70d5:	jne    779a <clio_load_PLY+0xb16>
    70db:	cmpb   $0x0,-0x49(%ebp)
    70df:	movl   $0x0,-0x38(%ebp)
    70e6:	movl   $0x0,-0x3c(%ebp)
    70ed:	je     7671 <clio_load_PLY+0x9ed>
    70f3:	mov    -0x40(%ebp),%eax
    70f6:	mov    (%eax),%edx
    70f8:	test   %edx,%edx
    70fa:	movl   $0x0,-0x98(%ebp)
    7104:	je     71b8 <clio_load_PLY+0x534>
    710a:	lea    -0x1ead(%ebx),%ecx
    7110:	mov    %ecx,-0x94(%ebp)
    7116:	xor    %edi,%edi
    7118:	push   %ecx
    7119:	push   -0x20(%ebp)
    711c:	push   $0x96
    7121:	push   -0x24(%ebp)
    7124:	call   223c <fgets@plt>
    7129:	pop    %eax
    712a:	pop    %edx
    712b:	push   -0x94(%ebp)
    7131:	push   -0x24(%ebp)
    7134:	call   255c <strtok@plt>
    7139:	mov    -0x40(%ebp),%ecx
    713c:	add    $0xc,%esp
    713f:	mov    0x4(%ecx),%esi
    7142:	push   $0x0
    7144:	push   $0x0
    7146:	push   %eax
    7147:	call   1e5c <__strtod_internal@plt>
    714c:	pop    %ecx
    714d:	pop    %eax
    714e:	fstps  (%edi,%esi,1)
    7151:	push   -0x94(%ebp)
    7157:	push   $0x0
    7159:	call   255c <strtok@plt>
    715e:	mov    -0x40(%ebp),%edx
    7161:	add    $0xc,%esp
    7164:	mov    0x4(%edx),%esi
    7167:	push   $0x0
    7169:	push   $0x0
    716b:	push   %eax
    716c:	call   1e5c <__strtod_internal@plt>
    7171:	pop    %eax
    7172:	pop    %edx
    7173:	fstps  0x4(%edi,%esi,1)
    7177:	push   -0x94(%ebp)
    717d:	push   $0x0
    717f:	call   255c <strtok@plt>
    7184:	add    $0xc,%esp
    7187:	mov    -0x40(%ebp),%ecx
    718a:	mov    0x4(%ecx),%esi
    718d:	push   $0x0
    718f:	push   $0x0
    7191:	push   %eax
    7192:	call   1e5c <__strtod_internal@plt>
    7197:	incl   -0x98(%ebp)
    719d:	fstps  0x8(%edi,%esi,1)
    71a1:	mov    -0x40(%ebp),%edx
    71a4:	mov    -0x98(%ebp),%esi
    71aa:	add    $0x10,%esp
    71ad:	add    $0xc,%edi
    71b0:	cmp    %esi,(%edx)
    71b2:	ja     7118 <clio_load_PLY+0x494>
    71b8:	mov    -0x2c(%ebp),%edi
    71bb:	test   %edi,%edi
    71bd:	je     7278 <clio_load_PLY+0x5f4>
    71c3:	lea    -0x1ead(%ebx),%edx
    71c9:	mov    -0x2c(%ebp),%eax
    71cc:	mov    %edx,-0x9c(%ebp)
    71d2:	mov    %eax,-0xa0(%ebp)
    71d8:	jmp    71f1 <clio_load_PLY+0x56d>
    71da:	mov    %esi,%esi
    71dc:	cmp    $0x4,%eax
    71df:	je     762f <clio_load_PLY+0x9ab>
    71e5:	decl   -0xa0(%ebp)
    71eb:	je     7278 <clio_load_PLY+0x5f4>
    71f1:	push   %ecx
    71f2:	push   -0x20(%ebp)
    71f5:	push   $0x96
    71fa:	push   -0x24(%ebp)
    71fd:	call   223c <fgets@plt>
    7202:	pop    %eax
    7203:	pop    %edx
    7204:	push   -0x9c(%ebp)
    720a:	push   -0x24(%ebp)
    720d:	call   255c <strtok@plt>
    7212:	add    $0x10,%esp
    7215:	push   $0x0
    7217:	push   $0xa
    7219:	push   $0x0
    721b:	push   %eax
    721c:	call   228c <__strtol_internal@plt>
    7221:	mov    %al,-0x15(%ebp)
    7224:	movzbl %al,%eax
    7227:	add    $0x10,%esp
    722a:	cmp    $0x3,%eax
    722d:	jne    71dc <clio_load_PLY+0x558>
    722f:	mov    $0x2,%edi
    7234:	sub    $0x8,%esp
    7237:	push   -0x9c(%ebp)
    723d:	push   $0x0
    723f:	call   255c <strtok@plt>
    7244:	mov    -0x44(%ebp),%ecx
    7247:	mov    0x24(%ecx),%edx
    724a:	add    $0x10,%esp
    724d:	mov    0x8(%edx),%esi
    7250:	push   $0x0
    7252:	push   $0xa
    7254:	push   $0x0
    7256:	push   %eax
    7257:	call   228c <__strtol_internal@plt>
    725c:	mov    -0x38(%ebp),%ecx
    725f:	add    $0x10,%esp
    7262:	mov    %eax,(%esi,%ecx,4)
    7265:	inc    %ecx
    7266:	dec    %edi
    7267:	mov    %ecx,-0x38(%ebp)
    726a:	jns    7234 <clio_load_PLY+0x5b0>
    726c:	decl   -0xa0(%ebp)
    7272:	jne    71f1 <clio_load_PLY+0x56d>
    7278:	sub    $0xc,%esp
    727b:	push   -0x20(%ebp)
    727e:	call   23ac <fclose@plt>
    7283:	add    $0x10,%esp
    7286:	test   %eax,%eax
    7288:	jne    78e5 <clio_load_PLY+0xc61>
    728e:	mov    -0x30(%ebp),%ecx
    7291:	test   %ecx,%ecx
    7293:	jne    78a1 <clio_load_PLY+0xc1d>
    7299:	mov    -0x34(%ebp),%edx
    729c:	test   %edx,%edx
    729e:	jne    785e <clio_load_PLY+0xbda>
    72a4:	sub    $0xc,%esp
    72a7:	push   -0x24(%ebp)
    72aa:	call   24ac <free@plt>
    72af:	movl   $0x1,(%esp)
    72b6:	call   1eec <clioIsEnabled@plt>
    72bb:	add    $0x10,%esp
    72be:	test   %al,%al
    72c0:	jne    7844 <clio_load_PLY+0xbc0>
    72c6:	mov    -0x40(%ebp),%eax
    72c9:	lea    -0xc(%ebp),%esp
    72cc:	pop    %ebx
    72cd:	pop    %esi
    72ce:	pop    %edi
    72cf:	leave
    72d0:	ret
    72d1:	addl   $0x5,-0x90(%ebp)
    72d8:	push   $0x0
    72da:	push   $0xa
    72dc:	push   $0x0
    72de:	push   -0x90(%ebp)
    72e4:	call   228c <__strtol_internal@plt>
    72e9:	mov    %eax,-0x2c(%ebp)
    72ec:	movl   $0x1,(%esp)
    72f3:	call   1eec <clioIsEnabled@plt>
    72f8:	add    $0x10,%esp
    72fb:	test   %al,%al
    72fd:	je     6f06 <clio_load_PLY+0x282>
    7303:	push   %eax
    7304:	push   -0x2c(%ebp)
    7307:	push   -0x7c(%ebp)
    730a:	lea    -0xfaf(%ebx),%edx
    7310:	push   %edx
    7311:	call   234c <printf@plt>
    7316:	add    $0x10,%esp
    7319:	jmp    6f06 <clio_load_PLY+0x282>
    731e:	addl   $0x7,-0x90(%ebp)
    7325:	push   $0x0
    7327:	push   $0xa
    7329:	push   $0x0
    732b:	push   -0x90(%ebp)
    7331:	call   228c <__strtol_internal@plt>
    7336:	mov    -0x40(%ebp),%edx
    7339:	mov    %eax,(%edx)
    733b:	movl   $0x1,(%esp)
    7342:	call   1eec <clioIsEnabled@plt>
    7347:	add    $0x10,%esp
    734a:	test   %al,%al
    734c:	je     6eec <clio_load_PLY+0x268>
    7352:	push   %edx
    7353:	mov    -0x40(%ebp),%edi
    7356:	push   (%edi)
    7358:	push   -0x7c(%ebp)
    735b:	lea    -0xf98(%ebx),%eax
    7361:	push   %eax
    7362:	call   234c <printf@plt>
    7367:	add    $0x10,%esp
    736a:	jmp    6eec <clio_load_PLY+0x268>
    736f:	sub    $0x8,%esp
    7372:	flds   -0x14(%ebp)
    7375:	fstpl  (%esp)
    7378:	push   -0x7c(%ebp)
    737b:	lea    -0xf7e(%ebx),%edi
    7381:	push   %edi
    7382:	call   234c <printf@plt>
    7387:	add    $0x10,%esp
    738a:	jmp    6eb6 <clio_load_PLY+0x232>
    738f:	sub    $0xc,%esp
    7392:	push   $0x1
    7394:	call   1eec <clioIsEnabled@plt>
    7399:	add    $0x10,%esp
    739c:	test   %al,%al
    739e:	jne    73a9 <clio_load_PLY+0x725>
    73a0:	movb   $0x0,-0x49(%ebp)
    73a4:	jmp    6e83 <clio_load_PLY+0x1ff>
    73a9:	sub    $0x8,%esp
    73ac:	push   -0x7c(%ebp)
    73af:	lea    -0xef4(%ebx),%eax
    73b5:	push   %eax
    73b6:	call   234c <printf@plt>
    73bb:	add    $0x10,%esp
    73be:	movb   $0x0,-0x49(%ebp)
    73c2:	jmp    6e83 <clio_load_PLY+0x1ff>
    73c7:	sub    $0xc,%esp
    73ca:	push   $0x1
    73cc:	call   1eec <clioIsEnabled@plt>
    73d1:	add    $0x10,%esp
    73d4:	test   %al,%al
    73d6:	jne    73e1 <clio_load_PLY+0x75d>
    73d8:	movb   $0x0,-0x49(%ebp)
    73dc:	jmp    6e6c <clio_load_PLY+0x1e8>
    73e1:	sub    $0x8,%esp
    73e4:	push   -0x7c(%ebp)
    73e7:	lea    -0xec8(%ebx),%edx
    73ed:	push   %edx
    73ee:	call   234c <printf@plt>
    73f3:	add    $0x10,%esp
    73f6:	movb   $0x0,-0x49(%ebp)
    73fa:	jmp    6e6c <clio_load_PLY+0x1e8>
    73ff:	sub    $0xc,%esp
    7402:	push   $0x1
    7404:	call   1eec <clioIsEnabled@plt>
    7409:	add    $0x10,%esp
    740c:	test   %al,%al
    740e:	jne    7419 <clio_load_PLY+0x795>
    7410:	movb   $0x1,-0x49(%ebp)
    7414:	jmp    6e55 <clio_load_PLY+0x1d1>
    7419:	sub    $0x8,%esp
    741c:	push   -0x7c(%ebp)
    741f:	lea    -0xf64(%ebx),%eax
    7425:	push   %eax
    7426:	call   234c <printf@plt>
    742b:	add    $0x10,%esp
    742e:	movb   $0x1,-0x49(%ebp)
    7432:	jmp    6e55 <clio_load_PLY+0x1d1>
    7437:	incl   -0x30(%ebp)
    743a:	jmp    702f <clio_load_PLY+0x3ab>
    743f:	incl   -0x34(%ebp)
    7442:	jmp    702f <clio_load_PLY+0x3ab>
    7447:	mov    -0x40(%ebp),%esi
    744a:	mov    (%esi),%eax
    744c:	xor    %edi,%edi
    744e:	test   %eax,%eax
    7450:	je     7494 <clio_load_PLY+0x810>
    7452:	lea    -0x14(%ebp),%esi
    7455:	mov    %esi,-0x88(%ebp)
    745b:	nop
    745c:	sub    $0x8,%esp
    745f:	push   -0x88(%ebp)
    7465:	push   -0x20(%ebp)
    7468:	call   224c <clio_get_32_bits_big_endian@plt>
    746d:	pop    %ecx
    746e:	pop    %eax
    746f:	push   %esi
    7470:	push   -0x20(%ebp)
    7473:	call   224c <clio_get_32_bits_big_endian@plt>
    7478:	pop    %eax
    7479:	pop    %edx
    747a:	mov    %esi,-0x88(%ebp)
    7480:	push   %esi
    7481:	push   -0x20(%ebp)
    7484:	call   224c <clio_get_32_bits_big_endian@plt>
    7489:	inc    %edi
    748a:	mov    -0x40(%ebp),%ecx
    748d:	add    $0x10,%esp
    7490:	cmp    %edi,(%ecx)
    7492:	ja     745c <clio_load_PLY+0x7d8>
    7494:	mov    -0x2c(%ebp),%edi
    7497:	test   %edi,%edi
    7499:	je     7071 <clio_load_PLY+0x3ed>
    749f:	lea    -0x15(%ebp),%eax
    74a2:	lea    -0x1c(%ebp),%edx
    74a5:	mov    -0x2c(%ebp),%edi
    74a8:	mov    %eax,-0x84(%ebp)
    74ae:	mov    %edx,-0x8c(%ebp)
    74b4:	jmp    74bf <clio_load_PLY+0x83b>
    74b6:	mov    %esi,%esi
    74b8:	dec    %edi
    74b9:	je     7071 <clio_load_PLY+0x3ed>
    74bf:	sub    $0x8,%esp
    74c2:	push   -0x84(%ebp)
    74c8:	push   -0x20(%ebp)
    74cb:	call   1e0c <clio_get_8_bits_big_endian@plt>
    74d0:	mov    -0x15(%ebp),%dl
    74d3:	movzbl %dl,%eax
    74d6:	add    $0x10,%esp
    74d9:	cmp    $0x3,%eax
    74dc:	je     761f <clio_load_PLY+0x99b>
    74e2:	cmp    $0x4,%eax
    74e5:	je     7627 <clio_load_PLY+0x9a3>
    74eb:	xor    %esi,%esi
    74ed:	test   %dl,%dl
    74ef:	je     74b8 <clio_load_PLY+0x834>
    74f1:	lea    0x0(%esi),%esi
    74f4:	sub    $0x8,%esp
    74f7:	push   -0x8c(%ebp)
    74fd:	push   -0x20(%ebp)
    7500:	call   224c <clio_get_32_bits_big_endian@plt>
    7505:	inc    %esi
    7506:	movzbl -0x15(%ebp),%ecx
    750a:	add    $0x10,%esp
    750d:	cmp    %esi,%ecx
    750f:	jbe    74b8 <clio_load_PLY+0x834>
    7511:	sub    $0x8,%esp
    7514:	push   -0x8c(%ebp)
    751a:	push   -0x20(%ebp)
    751d:	call   224c <clio_get_32_bits_big_endian@plt>
    7522:	inc    %esi
    7523:	movzbl -0x15(%ebp),%ecx
    7527:	add    $0x10,%esp
    752a:	cmp    %esi,%ecx
    752c:	ja     74f4 <clio_load_PLY+0x870>
    752e:	jmp    74b8 <clio_load_PLY+0x834>
    7530:	push   %ecx
    7531:	push   0x8(%ebp)
    7534:	push   %edx
    7535:	lea    -0xf4a(%ebx),%eax
    753b:	push   %eax
    753c:	call   234c <printf@plt>
    7541:	add    $0x10,%esp
    7544:	jmp    6cb7 <clio_load_PLY+0x33>
    7549:	sub    $0x8,%esp
    754c:	push   -0x7c(%ebp)
    754f:	lea    -0xea0(%ebx),%eax
    7555:	push   %eax
    7556:	call   234c <printf@plt>
    755b:	pop    %eax
    755c:	push   -0x20(%ebp)
    755f:	call   23ac <fclose@plt>
    7564:	add    $0x10,%esp
    7567:	test   %eax,%eax
    7569:	jne    7605 <clio_load_PLY+0x981>
    756f:	sub    $0x8,%esp
    7572:	lea    -0x1d4a(%ebx),%esi
    7578:	push   %esi
    7579:	push   0x8(%ebp)
    757c:	call   251c <fopen@plt>
    7581:	add    $0x10,%esp
    7584:	test   %eax,%eax
    7586:	mov    %eax,-0x20(%ebp)
    7589:	je     793e <clio_load_PLY+0xcba>
    758f:	push   %eax
    7590:	push   $0x0
    7592:	push   -0x50(%ebp)
    7595:	push   -0x20(%ebp)
    7598:	call   220c <fseek@plt>
    759d:	pop    %eax
    759e:	push   -0x20(%ebp)
    75a1:	call   207c <ftell@plt>
    75a6:	add    $0xc,%esp
    75a9:	push   %eax
    75aa:	push   -0x7c(%ebp)
    75ad:	lea    -0xe78(%ebx),%ecx
    75b3:	push   %ecx
    75b4:	call   234c <printf@plt>
    75b9:	add    $0x10,%esp
    75bc:	jmp    6f9d <clio_load_PLY+0x319>
    75c1:	lea    0x0(%esi),%esi
    75c4:	push   %edi
    75c5:	push   -0x20(%ebp)
    75c8:	push   $0x96
    75cd:	push   -0x24(%ebp)
    75d0:	call   223c <fgets@plt>
    75d5:	inc    %esi
    75d6:	mov    -0x40(%ebp),%edi
    75d9:	add    $0x10,%esp
    75dc:	cmp    %esi,(%edi)
    75de:	jbe    6fc4 <clio_load_PLY+0x340>
    75e4:	push   %edi
    75e5:	push   -0x20(%ebp)
    75e8:	push   $0x96
    75ed:	push   -0x24(%ebp)
    75f0:	call   223c <fgets@plt>
    75f5:	inc    %esi
    75f6:	mov    -0x40(%ebp),%edi
    75f9:	add    $0x10,%esp
    75fc:	cmp    %esi,(%edi)
    75fe:	ja     75c4 <clio_load_PLY+0x940>
    7600:	jmp    6fc4 <clio_load_PLY+0x340>
    7605:	sub    $0x8,%esp
    7608:	push   -0x7c(%ebp)
    760b:	lea    -0xe4c(%ebx),%edi
    7611:	push   %edi
    7612:	call   234c <printf@plt>
    7617:	add    $0x10,%esp
    761a:	jmp    756f <clio_load_PLY+0x8eb>
    761f:	incl   -0x30(%ebp)
    7622:	jmp    74eb <clio_load_PLY+0x867>
    7627:	incl   -0x34(%ebp)
    762a:	jmp    74eb <clio_load_PLY+0x867>
    762f:	mov    $0x3,%edi
    7634:	sub    $0x8,%esp
    7637:	push   -0x9c(%ebp)
    763d:	push   $0x0
    763f:	call   255c <strtok@plt>
    7644:	mov    -0x48(%ebp),%ecx
    7647:	mov    0x24(%ecx),%edx
    764a:	add    $0x10,%esp
    764d:	mov    0x8(%edx),%esi
    7650:	push   $0x0
    7652:	push   $0xa
    7654:	push   $0x0
    7656:	push   %eax
    7657:	call   228c <__strtol_internal@plt>
    765c:	mov    -0x3c(%ebp),%edx
    765f:	add    $0x10,%esp
    7662:	mov    %eax,(%esi,%edx,4)
    7665:	inc    %edx
    7666:	dec    %edi
    7667:	mov    %edx,-0x3c(%ebp)
    766a:	jns    7634 <clio_load_PLY+0x9b0>
    766c:	jmp    71e5 <clio_load_PLY+0x561>
    7671:	mov    -0x40(%ebp),%eax
    7674:	mov    (%eax),%edi
    7676:	test   %edi,%edi
    7678:	movl   $0x0,-0xa8(%ebp)
    7682:	je     76fc <clio_load_PLY+0xa78>
    7684:	lea    -0x14(%ebp),%edi
    7687:	mov    %edi,-0xa4(%ebp)
    768d:	xor    %esi,%esi
    768f:	nop
    7690:	sub    $0x8,%esp
    7693:	push   -0xa4(%ebp)
    7699:	push   -0x20(%ebp)
    769c:	call   224c <clio_get_32_bits_big_endian@plt>
    76a1:	mov    -0x40(%ebp),%eax
    76a4:	mov    0x4(%eax),%edx
    76a7:	mov    -0x14(%ebp),%ecx
    76aa:	mov    %ecx,(%esi,%edx,1)
    76ad:	pop    %ecx
    76ae:	pop    %eax
    76af:	push   %edi
    76b0:	push   -0x20(%ebp)
    76b3:	call   224c <clio_get_32_bits_big_endian@plt>
    76b8:	mov    -0x40(%ebp),%eax
    76bb:	mov    0x4(%eax),%edx
    76be:	mov    -0x14(%ebp),%ecx
    76c1:	mov    %ecx,0x4(%esi,%edx,1)
    76c5:	pop    %eax
    76c6:	pop    %edx
    76c7:	mov    %edi,-0xa4(%ebp)
    76cd:	push   %edi
    76ce:	push   -0x20(%ebp)
    76d1:	call   224c <clio_get_32_bits_big_endian@plt>
    76d6:	mov    -0x40(%ebp),%edx
    76d9:	mov    0x4(%edx),%ecx
    76dc:	incl   -0xa8(%ebp)
    76e2:	mov    -0x14(%ebp),%eax
    76e5:	mov    %eax,0x8(%esi,%ecx,1)
    76e9:	mov    -0x40(%ebp),%edx
    76ec:	mov    -0xa8(%ebp),%ecx
    76f2:	add    $0x10,%esp
    76f5:	add    $0xc,%esi
    76f8:	cmp    %ecx,(%edx)
    76fa:	ja     7690 <clio_load_PLY+0xa0c>
    76fc:	mov    -0x2c(%ebp),%esi
    76ff:	test   %esi,%esi
    7701:	je     7278 <clio_load_PLY+0x5f4>
    7707:	lea    -0x15(%ebp),%edi
    770a:	mov    %edi,-0xac(%ebp)
    7710:	mov    -0x2c(%ebp),%edi
    7713:	jmp    7724 <clio_load_PLY+0xaa0>
    7715:	lea    0x0(%esi),%esi
    7718:	cmp    $0x4,%eax
    771b:	je     776c <clio_load_PLY+0xae8>
    771d:	dec    %edi
    771e:	je     7278 <clio_load_PLY+0x5f4>
    7724:	sub    $0x8,%esp
    7727:	push   -0xac(%ebp)
    772d:	push   -0x20(%ebp)
    7730:	call   1e0c <clio_get_8_bits_big_endian@plt>
    7735:	movzbl -0x15(%ebp),%eax
    7739:	add    $0x10,%esp
    773c:	cmp    $0x3,%eax
    773f:	jne    7718 <clio_load_PLY+0xa94>
    7741:	mov    $0x2,%esi
    7746:	mov    -0x44(%ebp),%edx
    7749:	mov    0x24(%edx),%eax
    774c:	mov    0x8(%eax),%eax
    774f:	mov    -0x38(%ebp),%ecx
    7752:	sub    $0x8,%esp
    7755:	lea    (%eax,%ecx,4),%edx
    7758:	push   %edx
    7759:	push   -0x20(%ebp)
    775c:	call   224c <clio_get_32_bits_big_endian@plt>
    7761:	incl   -0x38(%ebp)
    7764:	add    $0x10,%esp
    7767:	dec    %esi
    7768:	jns    7746 <clio_load_PLY+0xac2>
    776a:	jmp    771d <clio_load_PLY+0xa99>
    776c:	mov    $0x3,%esi
    7771:	lea    0x0(%esi),%esi
    7774:	mov    -0x48(%ebp),%edx
    7777:	mov    0x24(%edx),%eax
    777a:	mov    0x8(%eax),%edx
    777d:	mov    -0x3c(%ebp),%ecx
    7780:	sub    $0x8,%esp
    7783:	lea    (%edx,%ecx,4),%eax
    7786:	push   %eax
    7787:	push   -0x20(%ebp)
    778a:	call   224c <clio_get_32_bits_big_endian@plt>
    778f:	incl   -0x3c(%ebp)
    7792:	add    $0x10,%esp
    7795:	dec    %esi
    7796:	jns    7774 <clio_load_PLY+0xaf0>
    7798:	jmp    771d <clio_load_PLY+0xa99>
    779a:	sub    $0x10,%esp
    779d:	call   1edc <clio_new_mesh@plt>
    77a2:	mov    %eax,(%esp)
    77a5:	call   247c <clio_default_mesh@plt>
    77aa:	mov    -0x34(%ebp),%esi
    77ad:	mov    0x24(%eax),%edi
    77b0:	shl    $0x2,%esi
    77b3:	movl   $0x0,(%eax)
    77b9:	movl   $0xffffffff,0x8(%eax)
    77c0:	mov    %esi,0x4(%edi)
    77c3:	shl    $0x2,%esi
    77c6:	movl   $0x7,(%edi)
    77cc:	mov    %eax,-0x48(%ebp)
    77cf:	mov    %esi,(%esp)
    77d2:	call   20cc <malloc@plt>
    77d7:	mov    %eax,0x8(%edi)
    77da:	pop    %edi
    77db:	pop    %eax
    77dc:	push   -0x48(%ebp)
    77df:	push   -0x40(%ebp)
    77e2:	call   201c <cliomodel_add_cliomesh@plt>
    77e7:	add    $0x10,%esp
    77ea:	jmp    70db <clio_load_PLY+0x457>
    77ef:	sub    $0x10,%esp
    77f2:	call   1edc <clio_new_mesh@plt>
    77f7:	mov    %eax,(%esp)
    77fa:	call   247c <clio_default_mesh@plt>
    77ff:	mov    0x24(%eax),%esi
    7802:	movl   $0x0,(%eax)
    7808:	movl   $0xffffffff,0x8(%eax)
    780f:	mov    %eax,-0x44(%ebp)
    7812:	mov    -0x30(%ebp),%eax
    7815:	lea    (%eax,%eax,2),%edx
    7818:	mov    %edx,0x4(%esi)
    781b:	shl    $0x2,%edx
    781e:	movl   $0x4,(%esi)
    7824:	mov    %edx,(%esp)
    7827:	call   20cc <malloc@plt>
    782c:	mov    %eax,0x8(%esi)
    782f:	pop    %eax
    7830:	pop    %edx
    7831:	push   -0x44(%ebp)
    7834:	push   -0x40(%ebp)
    7837:	call   201c <cliomodel_add_cliomesh@plt>
    783c:	add    $0x10,%esp
    783f:	jmp    70c9 <clio_load_PLY+0x445>
    7844:	sub    $0x8,%esp
    7847:	push   -0x7c(%ebp)
    784a:	lea    -0x21c5(%ebx),%edi
    7850:	push   %edi
    7851:	call   234c <printf@plt>
    7856:	add    $0x10,%esp
    7859:	jmp    72c6 <clio_load_PLY+0x642>
    785e:	mov    -0x40(%ebp),%ecx
    7861:	mov    (%ecx),%eax
    7863:	mov    -0x48(%ebp),%edx
    7866:	mov    %eax,0xc(%edx)
    7869:	sub    $0xc,%esp
    786c:	shl    $0x2,%eax
    786f:	push   %eax
    7870:	call   20cc <malloc@plt>
    7875:	mov    -0x48(%ebp),%esi
    7878:	mov    0xc(%esi),%ecx
    787b:	mov    -0x48(%ebp),%edi
    787e:	xor    %edx,%edx
    7880:	add    $0x10,%esp
    7883:	test   %ecx,%ecx
    7885:	mov    %eax,0x10(%edi)
    7888:	je     72a4 <clio_load_PLY+0x620>
    788e:	mov    %esi,%esi
    7890:	mov    %edx,(%eax,%edx,4)
    7893:	mov    -0x48(%ebp),%esi
    7896:	inc    %edx
    7897:	cmp    %edx,0xc(%esi)
    789a:	ja     7890 <clio_load_PLY+0xc0c>
    789c:	jmp    72a4 <clio_load_PLY+0x620>
    78a1:	mov    -0x40(%ebp),%esi
    78a4:	mov    (%esi),%eax
    78a6:	mov    -0x44(%ebp),%ecx
    78a9:	sub    $0xc,%esp
    78ac:	mov    %eax,0xc(%ecx)
    78af:	shl    $0x2,%eax
    78b2:	push   %eax
    78b3:	call   20cc <malloc@plt>
    78b8:	mov    -0x44(%ebp),%edi
    78bb:	mov    -0x44(%ebp),%edx
    78be:	mov    0xc(%edi),%esi
    78c1:	mov    %eax,0x10(%edx)
    78c4:	add    $0x10,%esp
    78c7:	xor    %edx,%edx
    78c9:	test   %esi,%esi
    78cb:	je     7299 <clio_load_PLY+0x615>
    78d1:	lea    0x0(%esi),%esi
    78d4:	mov    %edx,(%eax,%edx,4)
    78d7:	mov    -0x44(%ebp),%edi
    78da:	inc    %edx
    78db:	cmp    %edx,0xc(%edi)
    78de:	ja     78d4 <clio_load_PLY+0xc50>
    78e0:	jmp    7299 <clio_load_PLY+0x615>
    78e5:	push   -0x7c(%ebp)
    78e8:	push   $0x18f
    78ed:	lea    -0xf3a(%ebx),%edi
    78f3:	push   %edi
    78f4:	lea    -0xe24(%ebx),%esi
    78fa:	push   %esi
    78fb:	call   234c <printf@plt>
    7900:	add    $0x10,%esp
    7903:	jmp    728e <clio_load_PLY+0x60a>
    7908:	push   -0x7c(%ebp)
    790b:	lea    -0xf3a(%ebx),%eax
    7911:	push   $0x62
    7913:	push   %eax
    7914:	lea    -0xdf8(%ebx),%eax
    791a:	push   %eax
    791b:	call   234c <printf@plt>
    7920:	lea    -0xc(%ebp),%esp
    7923:	pop    %ebx
    7924:	pop    %esi
    7925:	xor    %eax,%eax
    7927:	pop    %edi
    7928:	leave
    7929:	ret
    792a:	push   -0x7c(%ebp)
    792d:	lea    -0xf3a(%ebx),%eax
    7933:	push   $0x5a
    7935:	push   %eax
    7936:	lea    -0xdc4(%ebx),%eax
    793c:	jmp    791a <clio_load_PLY+0xc96>
    793e:	sub    $0x8,%esp
    7941:	push   -0x7c(%ebp)
    7944:	lea    -0xd90(%ebx),%eax
    794a:	jmp    791a <clio_load_PLY+0xc96>

0000794c <clio_load_ZFX>:
    794c:	push   %ebp
    794d:	mov    %esp,%ebp
    794f:	push   %edi
    7950:	push   %esi
    7951:	push   %ebx
    7952:	sub    $0x260,%esp
    7958:	call   795d <clio_load_ZFX+0x11>
    795d:	pop    %ebx
    795e:	add    $0x4783,%ebx
    7964:	mov    0xc(%ebp),%esi
    7967:	push   %esi
    7968:	lea    -0xd60(%ebx),%ecx
    796e:	push   %ecx
    796f:	lea    -0xf4a(%ebx),%edx
    7975:	push   %edx
    7976:	mov    %ecx,-0x218(%ebp)
    797c:	call   234c <printf@plt>
    7981:	movl   $0x0,0x24c(%ebx)
    798b:	movl   $0x0,0x250(%ebx)
    7995:	movl   $0x0,0x254(%ebx)
    799f:	movl   $0x0,0x258(%ebx)
    79a9:	movl   $0x0,0x25c(%ebx)
    79b3:	call   222c <clNewModel@plt>
    79b8:	mov    %eax,(%esp)
    79bb:	call   260c <clDefaultModel@plt>
    79c0:	mov    %eax,-0x204(%ebp)
    79c6:	movl   $0x96,(%esp)
    79cd:	call   20cc <malloc@plt>
    79d2:	mov    %eax,0x26c(%ebx)
    79d8:	pop    %eax
    79d9:	pop    %edx
    79da:	push   $0x2f
    79dc:	push   %esi
    79dd:	call   23bc <strrchr@plt>
    79e2:	sub    %esi,%eax
    79e4:	add    $0xc,%esp
    79e7:	push   %eax
    79e8:	push   $0x0
    79ea:	push   %esi
    79eb:	call   258c <clio_string_substring@plt>
    79f0:	pop    %ecx
    79f1:	pop    %edi
    79f2:	mov    %eax,0x26c(%ebx)
    79f8:	lea    -0x1028(%ebx),%eax
    79fe:	push   %eax
    79ff:	push   %esi
    7a00:	call   251c <fopen@plt>
    7a05:	add    $0x10,%esp
    7a08:	test   %eax,%eax
    7a0a:	mov    %eax,-0x200(%ebp)
    7a10:	je     86a8 <clio_load_ZFX+0xd5c>
    7a16:	sub    $0x8,%esp
    7a19:	push   -0x200(%ebp)
    7a1f:	lea    -0xb8(%ebp),%edi
    7a25:	push   %edi
    7a26:	call   1e2c <clio_fgets@plt>
    7a2b:	sub    $0x8,%esp
    7a2e:	push   $0x20
    7a30:	push   %edi
    7a31:	call   1e7c <strchr@plt>
    7a36:	add    $0x20,%esp
    7a39:	push   $0x0
    7a3b:	push   $0xa
    7a3d:	push   $0x0
    7a3f:	push   %eax
    7a40:	call   228c <__strtol_internal@plt>
    7a45:	add    $0xc,%esp
    7a48:	push   %eax
    7a49:	push   -0x218(%ebp)
    7a4f:	mov    %eax,0x24c(%ebx)
    7a55:	lea    -0xd2b(%ebx),%eax
    7a5b:	push   %eax
    7a5c:	xor    %esi,%esi
    7a5e:	call   234c <printf@plt>
    7a63:	add    $0x10,%esp
    7a66:	cmp    0x24c(%ebx),%esi
    7a6c:	movl   $0x0,-0x208(%ebp)
    7a76:	jae    80f1 <clio_load_ZFX+0x7a5>
    7a7c:	lea    -0xd52(%ebx),%edx
    7a82:	mov    %edx,-0x21c(%ebp)
    7a88:	lea    -0x158(%ebp),%edi
    7a8e:	lea    -0xf98(%ebx),%eax
    7a94:	lea    -0xd12(%ebx),%esi
    7a9a:	lea    -0x1cf1(%ebx),%ecx
    7aa0:	lea    -0xfaf(%ebx),%edx
    7aa6:	mov    %edi,-0x214(%ebp)
    7aac:	mov    %eax,-0x230(%ebp)
    7ab2:	mov    %esi,-0x234(%ebp)
    7ab8:	mov    %ecx,-0x238(%ebp)
    7abe:	mov    %edx,-0x23c(%ebp)
    7ac4:	sub    $0x10,%esp
    7ac7:	call   209c <clNewMesh@plt>
    7acc:	mov    %eax,(%esp)
    7acf:	call   208c <clDefaultMesh@plt>
    7ad4:	mov    %eax,0x260(%ebx)
    7ada:	movl   $0x10000,(%esp)
    7ae1:	call   1dfc <clIsEnabled@plt>
    7ae6:	add    $0x10,%esp
    7ae9:	test   %al,%al
    7aeb:	jne    85d3 <clio_load_ZFX+0xc87>
    7af1:	sub    $0x8,%esp
    7af4:	push   -0x200(%ebp)
    7afa:	push   -0x214(%ebp)
    7b00:	call   1e2c <clio_fgets@plt>
    7b05:	pop    %eax
    7b06:	pop    %edx
    7b07:	push   $0x20
    7b09:	push   -0x214(%ebp)
    7b0f:	call   1e7c <strchr@plt>
    7b14:	add    $0x10,%esp
    7b17:	push   $0x0
    7b19:	push   $0xa
    7b1b:	push   $0x0
    7b1d:	push   %eax
    7b1e:	call   228c <__strtol_internal@plt>
    7b23:	add    $0xc,%esp
    7b26:	push   %eax
    7b27:	push   -0x21c(%ebp)
    7b2d:	push   -0x230(%ebp)
    7b33:	mov    %eax,0x250(%ebx)
    7b39:	call   234c <printf@plt>
    7b3e:	mov    0x250(%ebx),%edx
    7b44:	mov    0x260(%ebx),%edi
    7b4a:	lea    (%edx,%edx,2),%eax
    7b4d:	shl    $0x2,%eax
    7b50:	mov    %edx,0x14(%edi)
    7b53:	xor    %esi,%esi
    7b55:	mov    %eax,(%esp)
    7b58:	call   20cc <malloc@plt>
    7b5d:	add    $0x10,%esp
    7b60:	cmp    0x250(%ebx),%esi
    7b66:	mov    %eax,0x18(%edi)
    7b69:	movl   $0x0,-0x20c(%ebp)
    7b73:	jae    7c62 <clio_load_ZFX+0x316>
    7b79:	lea    -0x1f8(%ebp),%ecx
    7b7f:	mov    %ecx,-0x22c(%ebp)
    7b85:	movl   $0x0,-0x248(%ebp)
    7b8f:	nop
    7b90:	sub    $0x8,%esp
    7b93:	mov    0x260(%ebx),%esi
    7b99:	mov    -0x248(%ebp),%edi
    7b9f:	add    0x18(%esi),%edi
    7ba2:	push   -0x200(%ebp)
    7ba8:	push   -0x22c(%ebp)
    7bae:	call   1e2c <clio_fgets@plt>
    7bb3:	pop    %esi
    7bb4:	pop    %eax
    7bb5:	push   $0xa
    7bb7:	push   -0x22c(%ebp)
    7bbd:	call   23bc <strrchr@plt>
    7bc2:	add    $0x10,%esp
    7bc5:	test   %eax,%eax
    7bc7:	je     7bcc <clio_load_ZFX+0x280>
    7bc9:	movb   $0x0,(%eax)
    7bcc:	cmpb   $0x20,-0x1f8(%ebp)
    7bd3:	mov    -0x22c(%ebp),%esi
    7bd9:	jne    7be2 <clio_load_ZFX+0x296>
    7bdb:	nop
    7bdc:	inc    %esi
    7bdd:	cmpb   $0x20,(%esi)
    7be0:	je     7bdc <clio_load_ZFX+0x290>
    7be2:	push   %ecx
    7be3:	push   $0x0
    7be5:	push   $0x0
    7be7:	push   %esi
    7be8:	call   1e5c <__strtod_internal@plt>
    7bed:	pop    %eax
    7bee:	pop    %edx
    7bef:	fstps  (%edi)
    7bf1:	push   $0x20
    7bf3:	push   %esi
    7bf4:	call   1e7c <strchr@plt>
    7bf9:	mov    %eax,%esi
    7bfb:	add    $0x10,%esp
    7bfe:	cmpb   $0x20,(%esi)
    7c01:	jne    7c0a <clio_load_ZFX+0x2be>
    7c03:	nop
    7c04:	inc    %esi
    7c05:	cmpb   $0x20,(%esi)
    7c08:	je     7c04 <clio_load_ZFX+0x2b8>
    7c0a:	push   %ecx
    7c0b:	push   $0x0
    7c0d:	push   $0x0
    7c0f:	push   %esi
    7c10:	call   1e5c <__strtod_internal@plt>
    7c15:	pop    %eax
    7c16:	pop    %edx
    7c17:	fstps  0x4(%edi)
    7c1a:	push   $0x20
    7c1c:	push   %esi
    7c1d:	call   1e7c <strchr@plt>
    7c22:	add    $0x10,%esp
    7c25:	cmpb   $0x20,(%eax)
    7c28:	jne    7c32 <clio_load_ZFX+0x2e6>
    7c2a:	mov    %esi,%esi
    7c2c:	inc    %eax
    7c2d:	cmpb   $0x20,(%eax)
    7c30:	je     7c2c <clio_load_ZFX+0x2e0>
    7c32:	push   %ecx
    7c33:	push   $0x0
    7c35:	push   $0x0
    7c37:	push   %eax
    7c38:	call   1e5c <__strtod_internal@plt>
    7c3d:	incl   -0x20c(%ebp)
    7c43:	fstps  0x8(%edi)
    7c46:	mov    -0x20c(%ebp),%edi
    7c4c:	add    $0x10,%esp
    7c4f:	addl   $0xc,-0x248(%ebp)
    7c56:	cmp    0x250(%ebx),%edi
    7c5c:	jb     7b90 <clio_load_ZFX+0x244>
    7c62:	sub    $0x8,%esp
    7c65:	push   -0x200(%ebp)
    7c6b:	push   -0x214(%ebp)
    7c71:	call   1e2c <clio_fgets@plt>
    7c76:	pop    %eax
    7c77:	pop    %edx
    7c78:	push   $0x20
    7c7a:	push   -0x214(%ebp)
    7c80:	call   1e7c <strchr@plt>
    7c85:	add    $0x10,%esp
    7c88:	push   $0x0
    7c8a:	push   $0xa
    7c8c:	push   $0x0
    7c8e:	push   %eax
    7c8f:	call   228c <__strtol_internal@plt>
    7c94:	add    $0xc,%esp
    7c97:	push   %eax
    7c98:	push   -0x21c(%ebp)
    7c9e:	push   -0x234(%ebp)
    7ca4:	mov    %eax,0x254(%ebx)
    7caa:	call   234c <printf@plt>
    7caf:	mov    0x260(%ebx),%esi
    7cb5:	mov    0x14(%esi),%ecx
    7cb8:	lea    (%ecx,%ecx,2),%edx
    7cbb:	shl    $0x2,%edx
    7cbe:	mov    %edx,(%esp)
    7cc1:	call   20cc <malloc@plt>
    7cc6:	mov    %eax,0x20(%esi)
    7cc9:	xor    %eax,%eax
    7ccb:	add    $0x10,%esp
    7cce:	cmp    0x254(%ebx),%eax
    7cd4:	movl   $0x0,-0x24c(%ebp)
    7cde:	jae    7dce <clio_load_ZFX+0x482>
    7ce4:	lea    -0x1f8(%ebp),%edi
    7cea:	mov    %edi,-0x250(%ebp)
    7cf0:	movl   $0x0,-0x244(%ebp)
    7cfa:	mov    %esi,%esi
    7cfc:	sub    $0x8,%esp
    7cff:	mov    0x260(%ebx),%eax
    7d05:	mov    -0x244(%ebp),%edi
    7d0b:	add    0x20(%eax),%edi
    7d0e:	push   -0x200(%ebp)
    7d14:	push   -0x250(%ebp)
    7d1a:	call   1e2c <clio_fgets@plt>
    7d1f:	pop    %esi
    7d20:	pop    %eax
    7d21:	push   $0xa
    7d23:	push   -0x250(%ebp)
    7d29:	call   23bc <strrchr@plt>
    7d2e:	add    $0x10,%esp
    7d31:	test   %eax,%eax
    7d33:	je     7d38 <clio_load_ZFX+0x3ec>
    7d35:	movb   $0x0,(%eax)
    7d38:	cmpb   $0x20,-0x1f8(%ebp)
    7d3f:	mov    -0x250(%ebp),%esi
    7d45:	jne    7d4e <clio_load_ZFX+0x402>
    7d47:	nop
    7d48:	inc    %esi
    7d49:	cmpb   $0x20,(%esi)
    7d4c:	je     7d48 <clio_load_ZFX+0x3fc>
    7d4e:	push   %ecx
    7d4f:	push   $0x0
    7d51:	push   $0x0
    7d53:	push   %esi
    7d54:	call   1e5c <__strtod_internal@plt>
    7d59:	pop    %eax
    7d5a:	pop    %edx
    7d5b:	fstps  (%edi)
    7d5d:	push   $0x20
    7d5f:	push   %esi
    7d60:	call   1e7c <strchr@plt>
    7d65:	mov    %eax,%esi
    7d67:	add    $0x10,%esp
    7d6a:	cmpb   $0x20,(%esi)
    7d6d:	jne    7d76 <clio_load_ZFX+0x42a>
    7d6f:	nop
    7d70:	inc    %esi
    7d71:	cmpb   $0x20,(%esi)
    7d74:	je     7d70 <clio_load_ZFX+0x424>
    7d76:	push   %ecx
    7d77:	push   $0x0
    7d79:	push   $0x0
    7d7b:	push   %esi
    7d7c:	call   1e5c <__strtod_internal@plt>
    7d81:	pop    %eax
    7d82:	pop    %edx
    7d83:	fstps  0x4(%edi)
    7d86:	push   $0x20
    7d88:	push   %esi
    7d89:	call   1e7c <strchr@plt>
    7d8e:	add    $0x10,%esp
    7d91:	cmpb   $0x20,(%eax)
    7d94:	jne    7d9e <clio_load_ZFX+0x452>
    7d96:	mov    %esi,%esi
    7d98:	inc    %eax
    7d99:	cmpb   $0x20,(%eax)
    7d9c:	je     7d98 <clio_load_ZFX+0x44c>
    7d9e:	push   %ecx
    7d9f:	push   $0x0
    7da1:	push   $0x0
    7da3:	push   %eax
    7da4:	call   1e5c <__strtod_internal@plt>
    7da9:	incl   -0x24c(%ebp)
    7daf:	mov    -0x24c(%ebp),%esi
    7db5:	add    $0x10,%esp
    7db8:	addl   $0xc,-0x244(%ebp)
    7dbf:	cmp    0x254(%ebx),%esi
    7dc5:	fstps  0x8(%edi)
    7dc8:	jb     7cfc <clio_load_ZFX+0x3b0>
    7dce:	sub    $0x8,%esp
    7dd1:	push   -0x200(%ebp)
    7dd7:	push   -0x214(%ebp)
    7ddd:	call   1e2c <clio_fgets@plt>
    7de2:	pop    %eax
    7de3:	pop    %edx
    7de4:	push   $0x20
    7de6:	push   -0x214(%ebp)
    7dec:	call   1e7c <strchr@plt>
    7df1:	add    $0x10,%esp
    7df4:	push   $0x0
    7df6:	push   $0xa
    7df8:	push   $0x0
    7dfa:	push   %eax
    7dfb:	call   228c <__strtol_internal@plt>
    7e00:	add    $0xc,%esp
    7e03:	push   %eax
    7e04:	push   -0x21c(%ebp)
    7e0a:	push   -0x238(%ebp)
    7e10:	mov    %eax,0x258(%ebx)
    7e16:	call   234c <printf@plt>
    7e1b:	mov    0x260(%ebx),%edi
    7e21:	mov    0x14(%edi),%edx
    7e24:	shl    $0x3,%edx
    7e27:	mov    %edx,(%esp)
    7e2a:	call   20cc <malloc@plt>
    7e2f:	mov    %eax,0x24(%edi)
    7e32:	xor    %edi,%edi
    7e34:	add    $0x10,%esp
    7e37:	cmp    0x258(%ebx),%edi
    7e3d:	jae    7ef6 <clio_load_ZFX+0x5aa>
    7e43:	lea    -0x1f8(%ebp),%ecx
    7e49:	mov    %ecx,-0x254(%ebp)
    7e4f:	nop
    7e50:	sub    $0x8,%esp
    7e53:	mov    0x260(%ebx),%edx
    7e59:	mov    0x24(%edx),%esi
    7e5c:	push   -0x200(%ebp)
    7e62:	lea    (%esi,%edi,8),%eax
    7e65:	push   -0x254(%ebp)
    7e6b:	mov    %eax,-0x210(%ebp)
    7e71:	call   1e2c <clio_fgets@plt>
    7e76:	pop    %esi
    7e77:	pop    %eax
    7e78:	push   $0xa
    7e7a:	push   -0x254(%ebp)
    7e80:	call   23bc <strrchr@plt>
    7e85:	add    $0x10,%esp
    7e88:	test   %eax,%eax
    7e8a:	je     7e8f <clio_load_ZFX+0x543>
    7e8c:	movb   $0x0,(%eax)
    7e8f:	cmpb   $0x20,-0x1f8(%ebp)
    7e96:	mov    -0x254(%ebp),%esi
    7e9c:	jne    7ea6 <clio_load_ZFX+0x55a>
    7e9e:	mov    %esi,%esi
    7ea0:	inc    %esi
    7ea1:	cmpb   $0x20,(%esi)
    7ea4:	je     7ea0 <clio_load_ZFX+0x554>
    7ea6:	push   %ecx
    7ea7:	push   $0x0
    7ea9:	push   $0x0
    7eab:	push   %esi
    7eac:	call   1e5c <__strtod_internal@plt>
    7eb1:	pop    %eax
    7eb2:	pop    %edx
    7eb3:	mov    -0x210(%ebp),%ecx
    7eb9:	fstps  (%ecx)
    7ebb:	push   $0x20
    7ebd:	push   %esi
    7ebe:	call   1e7c <strchr@plt>
    7ec3:	add    $0x10,%esp
    7ec6:	cmpb   $0x20,(%eax)
    7ec9:	jne    7ed2 <clio_load_ZFX+0x586>
    7ecb:	nop
    7ecc:	inc    %eax
    7ecd:	cmpb   $0x20,(%eax)
    7ed0:	je     7ecc <clio_load_ZFX+0x580>
    7ed2:	push   %ecx
    7ed3:	push   $0x0
    7ed5:	push   $0x0
    7ed7:	push   %eax
    7ed8:	inc    %edi
    7ed9:	call   1e5c <__strtod_internal@plt>
    7ede:	add    $0x10,%esp
    7ee1:	mov    -0x210(%ebp),%eax
    7ee7:	cmp    0x258(%ebx),%edi
    7eed:	fstps  0x4(%eax)
    7ef0:	jb     7e50 <clio_load_ZFX+0x504>
    7ef6:	sub    $0x8,%esp
    7ef9:	push   -0x200(%ebp)
    7eff:	push   -0x214(%ebp)
    7f05:	call   1e2c <clio_fgets@plt>
    7f0a:	pop    %eax
    7f0b:	pop    %edx
    7f0c:	push   $0x20
    7f0e:	push   -0x214(%ebp)
    7f14:	call   1e7c <strchr@plt>
    7f19:	add    $0x10,%esp
    7f1c:	push   $0x0
    7f1e:	push   $0xa
    7f20:	push   $0x0
    7f22:	push   %eax
    7f23:	call   228c <__strtol_internal@plt>
    7f28:	add    $0xc,%esp
    7f2b:	push   %eax
    7f2c:	push   -0x21c(%ebp)
    7f32:	push   -0x23c(%ebp)
    7f38:	mov    %eax,0x25c(%ebx)
    7f3e:	call   234c <printf@plt>
    7f43:	mov    0x260(%ebx),%esi
    7f49:	movl   $0x1,0x2c(%esi)
    7f50:	movl   $0xc,(%esp)
    7f57:	call   20cc <malloc@plt>
    7f5c:	mov    %eax,0x30(%esi)
    7f5f:	call   1e6c <clNewPrimitiveSet@plt>
    7f64:	mov    %eax,(%esp)
    7f67:	call   1fac <clDefaultPrimitiveSet@plt>
    7f6c:	mov    0x260(%ebx),%edi
    7f72:	mov    0x25c(%ebx),%ecx
    7f78:	mov    %eax,%esi
    7f7a:	lea    (%ecx,%ecx,2),%edx
    7f7d:	mov    0x30(%edi),%eax
    7f80:	shl    $0x2,%edx
    7f83:	mov    %esi,(%eax)
    7f85:	mov    %ecx,0x4(%esi)
    7f88:	xor    %edi,%edi
    7f8a:	mov    %edx,(%esp)
    7f8d:	call   20cc <malloc@plt>
    7f92:	add    $0x10,%esp
    7f95:	cmp    0x25c(%ebx),%edi
    7f9b:	mov    %eax,0x8(%esi)
    7f9e:	movl   $0x0,-0x258(%ebp)
    7fa8:	jae    809b <clio_load_ZFX+0x74f>
    7fae:	lea    -0x1f8(%ebp),%edx
    7fb4:	mov    %edx,-0x25c(%ebp)
    7fba:	movl   $0x0,-0x240(%ebp)
    7fc4:	mov    0x260(%ebx),%edi
    7fca:	mov    0x30(%edi),%eax
    7fcd:	mov    (%eax),%ecx
    7fcf:	sub    $0x8,%esp
    7fd2:	mov    -0x240(%ebp),%edi
    7fd8:	add    0x8(%ecx),%edi
    7fdb:	push   -0x200(%ebp)
    7fe1:	push   -0x25c(%ebp)
    7fe7:	call   1e2c <clio_fgets@plt>
    7fec:	pop    %esi
    7fed:	pop    %eax
    7fee:	push   $0xa
    7ff0:	push   -0x25c(%ebp)
    7ff6:	call   23bc <strrchr@plt>
    7ffb:	add    $0x10,%esp
    7ffe:	test   %eax,%eax
    8000:	je     8005 <clio_load_ZFX+0x6b9>
    8002:	movb   $0x0,(%eax)
    8005:	cmpb   $0x20,-0x1f8(%ebp)
    800c:	mov    -0x25c(%ebp),%esi
    8012:	jne    801a <clio_load_ZFX+0x6ce>
    8014:	inc    %esi
    8015:	cmpb   $0x20,(%esi)
    8018:	je     8014 <clio_load_ZFX+0x6c8>
    801a:	push   $0x0
    801c:	push   $0xa
    801e:	push   $0x0
    8020:	push   %esi
    8021:	call   228c <__strtol_internal@plt>
    8026:	pop    %edx
    8027:	pop    %ecx
    8028:	mov    %eax,(%edi)
    802a:	push   $0x20
    802c:	push   %esi
    802d:	call   1e7c <strchr@plt>
    8032:	mov    %eax,%esi
    8034:	add    $0x10,%esp
    8037:	cmpb   $0x20,(%esi)
    803a:	jne    8042 <clio_load_ZFX+0x6f6>
    803c:	inc    %esi
    803d:	cmpb   $0x20,(%esi)
    8040:	je     803c <clio_load_ZFX+0x6f0>
    8042:	push   $0x0
    8044:	push   $0xa
    8046:	push   $0x0
    8048:	push   %esi
    8049:	call   228c <__strtol_internal@plt>
    804e:	pop    %edx
    804f:	pop    %ecx
    8050:	mov    %eax,0x4(%edi)
    8053:	push   $0x20
    8055:	push   %esi
    8056:	call   1e7c <strchr@plt>
    805b:	add    $0x10,%esp
    805e:	cmpb   $0x20,(%eax)
    8061:	jne    806a <clio_load_ZFX+0x71e>
    8063:	nop
    8064:	inc    %eax
    8065:	cmpb   $0x20,(%eax)
    8068:	je     8064 <clio_load_ZFX+0x718>
    806a:	push   $0x0
    806c:	push   $0xa
    806e:	push   $0x0
    8070:	push   %eax
    8071:	call   228c <__strtol_internal@plt>
    8076:	incl   -0x258(%ebp)
    807c:	mov    %eax,0x8(%edi)
    807f:	mov    -0x258(%ebp),%esi
    8085:	add    $0x10,%esp
    8088:	addl   $0xc,-0x240(%ebp)
    808f:	cmp    0x25c(%ebx),%esi
    8095:	jb     7fc4 <clio_load_ZFX+0x678>
    809b:	sub    $0xc,%esp
    809e:	mov    0x260(%ebx),%ecx
    80a4:	mov    -0x208(%ebp),%edx
    80aa:	mov    %edx,0x8(%ecx)
    80ad:	push   $0x10000
    80b2:	call   1dfc <clIsEnabled@plt>
    80b7:	add    $0x10,%esp
    80ba:	test   %al,%al
    80bc:	jne    85f0 <clio_load_ZFX+0xca4>
    80c2:	sub    $0x8,%esp
    80c5:	push   0x260(%ebx)
    80cb:	push   -0x204(%ebp)
    80d1:	call   22ac <clModelAddMesh@plt>
    80d6:	incl   -0x208(%ebp)
    80dc:	mov    -0x208(%ebp),%edi
    80e2:	add    $0x10,%esp
    80e5:	cmp    0x24c(%ebx),%edi
    80eb:	jb     7ac4 <clio_load_ZFX+0x178>
    80f1:	sub    $0x8,%esp
    80f4:	push   -0x204(%ebp)
    80fa:	push   0x8(%ebp)
    80fd:	xor    %esi,%esi
    80ff:	call   226c <clContextAddModel@plt>
    8104:	add    $0x10,%esp
    8107:	cmp    0x24c(%ebx),%esi
    810d:	movl   $0x0,-0x260(%ebp)
    8117:	jae    860d <clio_load_ZFX+0xcc1>
    811d:	lea    -0x1f8(%ebp),%edx
    8123:	lea    -0xf68(%ebx),%ecx
    8129:	mov    %edx,-0x264(%ebp)
    812f:	mov    %ecx,-0x220(%ebp)
    8135:	sub    $0x10,%esp
    8138:	call   1fbc <clNewMaterial@plt>
    813d:	mov    %eax,(%esp)
    8140:	call   21dc <clDefaultMaterial@plt>
    8145:	mov    %eax,0x264(%ebx)
    814b:	movl   $0x10000,(%esp)
    8152:	call   1dfc <clIsEnabled@plt>
    8157:	add    $0x10,%esp
    815a:	test   %al,%al
    815c:	jne    8597 <clio_load_ZFX+0xc4b>
    8162:	sub    $0x8,%esp
    8165:	push   -0x200(%ebp)
    816b:	push   -0x264(%ebp)
    8171:	call   1e2c <clio_fgets@plt>
    8176:	pop    %ecx
    8177:	pop    %esi
    8178:	push   $0x20
    817a:	push   -0x264(%ebp)
    8180:	call   1e7c <strchr@plt>
    8185:	add    $0xc,%esp
    8188:	push   $0x0
    818a:	push   $0x0
    818c:	push   %eax
    818d:	mov    %eax,%esi
    818f:	mov    0x264(%ebx),%edi
    8195:	call   1e5c <__strtod_internal@plt>
    819a:	pop    %eax
    819b:	pop    %edx
    819c:	fstps  0x4(%edi)
    819f:	push   $0x20
    81a1:	push   %esi
    81a2:	call   1e7c <strchr@plt>
    81a7:	mov    %eax,%edi
    81a9:	add    $0x10,%esp
    81ac:	cmpb   $0x20,(%edi)
    81af:	jne    81ba <clio_load_ZFX+0x86e>
    81b1:	lea    0x0(%esi),%esi
    81b4:	inc    %edi
    81b5:	cmpb   $0x20,(%edi)
    81b8:	je     81b4 <clio_load_ZFX+0x868>
    81ba:	push   %eax
    81bb:	push   $0x0
    81bd:	push   $0x0
    81bf:	push   %edi
    81c0:	mov    0x264(%ebx),%esi
    81c6:	call   1e5c <__strtod_internal@plt>
    81cb:	pop    %ecx
    81cc:	pop    %eax
    81cd:	fstps  0x8(%esi)
    81d0:	push   $0x20
    81d2:	push   %edi
    81d3:	call   1e7c <strchr@plt>
    81d8:	add    $0x10,%esp
    81db:	cmpb   $0x20,(%eax)
    81de:	jne    81e6 <clio_load_ZFX+0x89a>
    81e0:	inc    %eax
    81e1:	cmpb   $0x20,(%eax)
    81e4:	je     81e0 <clio_load_ZFX+0x894>
    81e6:	push   %edx
    81e7:	push   $0x0
    81e9:	push   $0x0
    81eb:	push   %eax
    81ec:	mov    0x264(%ebx),%esi
    81f2:	call   1e5c <__strtod_internal@plt>
    81f7:	mov    -0x1410(%ebx),%edx
    81fd:	mov    0x264(%ebx),%ecx
    8203:	mov    %edx,0x10(%ecx)
    8206:	fstps  0xc(%esi)
    8209:	add    $0x4,%ecx
    820c:	mov    %ecx,(%esp)
    820f:	call   206c <clPrintColour@plt>
    8214:	pop    %edi
    8215:	pop    %eax
    8216:	push   -0x200(%ebp)
    821c:	push   -0x264(%ebp)
    8222:	call   1e2c <clio_fgets@plt>
    8227:	pop    %ecx
    8228:	pop    %esi
    8229:	push   $0x20
    822b:	push   -0x264(%ebp)
    8231:	call   1e7c <strchr@plt>
    8236:	add    $0xc,%esp
    8239:	push   $0x0
    823b:	push   $0x0
    823d:	push   %eax
    823e:	mov    %eax,%esi
    8240:	mov    0x264(%ebx),%edi
    8246:	call   1e5c <__strtod_internal@plt>
    824b:	pop    %eax
    824c:	pop    %edx
    824d:	fstps  0x14(%edi)
    8250:	push   $0x20
    8252:	push   %esi
    8253:	call   1e7c <strchr@plt>
    8258:	mov    %eax,%edi
    825a:	add    $0x10,%esp
    825d:	cmpb   $0x20,(%edi)
    8260:	jne    826a <clio_load_ZFX+0x91e>
    8262:	mov    %esi,%esi
    8264:	inc    %edi
    8265:	cmpb   $0x20,(%edi)
    8268:	je     8264 <clio_load_ZFX+0x918>
    826a:	push   %eax
    826b:	push   $0x0
    826d:	push   $0x0
    826f:	push   %edi
    8270:	mov    0x264(%ebx),%esi
    8276:	call   1e5c <__strtod_internal@plt>
    827b:	pop    %ecx
    827c:	pop    %eax
    827d:	fstps  0x18(%esi)
    8280:	push   $0x20
    8282:	push   %edi
    8283:	call   1e7c <strchr@plt>
    8288:	add    $0x10,%esp
    828b:	cmpb   $0x20,(%eax)
    828e:	jne    8296 <clio_load_ZFX+0x94a>
    8290:	inc    %eax
    8291:	cmpb   $0x20,(%eax)
    8294:	je     8290 <clio_load_ZFX+0x944>
    8296:	push   %edx
    8297:	push   $0x0
    8299:	push   $0x0
    829b:	push   %eax
    829c:	mov    0x264(%ebx),%esi
    82a2:	call   1e5c <__strtod_internal@plt>
    82a7:	mov    -0x1410(%ebx),%ecx
    82ad:	mov    0x264(%ebx),%eax
    82b3:	fstps  0x1c(%esi)
    82b6:	mov    %ecx,0x20(%eax)
    82b9:	add    $0x14,%eax
    82bc:	mov    %eax,(%esp)
    82bf:	call   206c <clPrintColour@plt>
    82c4:	pop    %edi
    82c5:	pop    %eax
    82c6:	push   -0x200(%ebp)
    82cc:	push   -0x264(%ebp)
    82d2:	call   1e2c <clio_fgets@plt>
    82d7:	pop    %ecx
    82d8:	pop    %esi
    82d9:	push   $0x20
    82db:	push   -0x264(%ebp)
    82e1:	call   1e7c <strchr@plt>
    82e6:	add    $0xc,%esp
    82e9:	push   $0x0
    82eb:	push   $0x0
    82ed:	push   %eax
    82ee:	mov    %eax,%esi
    82f0:	mov    0x264(%ebx),%edi
    82f6:	call   1e5c <__strtod_internal@plt>
    82fb:	pop    %eax
    82fc:	pop    %edx
    82fd:	fstps  0x24(%edi)
    8300:	push   $0x20
    8302:	push   %esi
    8303:	call   1e7c <strchr@plt>
    8308:	mov    %eax,%edi
    830a:	add    $0x10,%esp
    830d:	cmpb   $0x20,(%edi)
    8310:	jne    831a <clio_load_ZFX+0x9ce>
    8312:	mov    %esi,%esi
    8314:	inc    %edi
    8315:	cmpb   $0x20,(%edi)
    8318:	je     8314 <clio_load_ZFX+0x9c8>
    831a:	push   %eax
    831b:	push   $0x0
    831d:	push   $0x0
    831f:	push   %edi
    8320:	mov    0x264(%ebx),%esi
    8326:	call   1e5c <__strtod_internal@plt>
    832b:	pop    %ecx
    832c:	pop    %eax
    832d:	fstps  0x28(%esi)
    8330:	push   $0x20
    8332:	push   %edi
    8333:	call   1e7c <strchr@plt>
    8338:	add    $0x10,%esp
    833b:	cmpb   $0x20,(%eax)
    833e:	jne    8346 <clio_load_ZFX+0x9fa>
    8340:	inc    %eax
    8341:	cmpb   $0x20,(%eax)
    8344:	je     8340 <clio_load_ZFX+0x9f4>
    8346:	push   %edx
    8347:	push   $0x0
    8349:	push   $0x0
    834b:	push   %eax
    834c:	mov    0x264(%ebx),%esi
    8352:	call   1e5c <__strtod_internal@plt>
    8357:	mov    -0x1410(%ebx),%edx
    835d:	mov    0x264(%ebx),%eax
    8363:	mov    %edx,0x30(%eax)
    8366:	fstps  0x2c(%esi)
    8369:	add    $0x24,%eax
    836c:	mov    %eax,(%esp)
    836f:	call   206c <clPrintColour@plt>
    8374:	pop    %edi
    8375:	pop    %eax
    8376:	push   -0x200(%ebp)
    837c:	push   -0x264(%ebp)
    8382:	call   1e2c <clio_fgets@plt>
    8387:	pop    %ecx
    8388:	pop    %esi
    8389:	push   $0x20
    838b:	push   -0x264(%ebp)
    8391:	call   1e7c <strchr@plt>
    8396:	add    $0xc,%esp
    8399:	push   $0x0
    839b:	push   $0x0
    839d:	push   %eax
    839e:	mov    %eax,%esi
    83a0:	mov    0x264(%ebx),%edi
    83a6:	call   1e5c <__strtod_internal@plt>
    83ab:	pop    %eax
    83ac:	pop    %edx
    83ad:	fstps  0x34(%edi)
    83b0:	push   $0x20
    83b2:	push   %esi
    83b3:	call   1e7c <strchr@plt>
    83b8:	mov    %eax,%edi
    83ba:	add    $0x10,%esp
    83bd:	cmpb   $0x20,(%edi)
    83c0:	jne    83ca <clio_load_ZFX+0xa7e>
    83c2:	mov    %esi,%esi
    83c4:	inc    %edi
    83c5:	cmpb   $0x20,(%edi)
    83c8:	je     83c4 <clio_load_ZFX+0xa78>
    83ca:	push   %ecx
    83cb:	push   $0x0
    83cd:	push   $0x0
    83cf:	push   %edi
    83d0:	mov    0x264(%ebx),%esi
    83d6:	call   1e5c <__strtod_internal@plt>
    83db:	pop    %eax
    83dc:	pop    %edx
    83dd:	fstps  0x38(%esi)
    83e0:	push   $0x20
    83e2:	push   %edi
    83e3:	call   1e7c <strchr@plt>
    83e8:	add    $0x10,%esp
    83eb:	cmpb   $0x20,(%eax)
    83ee:	jne    83f6 <clio_load_ZFX+0xaaa>
    83f0:	inc    %eax
    83f1:	cmpb   $0x20,(%eax)
    83f4:	je     83f0 <clio_load_ZFX+0xaa4>
    83f6:	push   %ecx
    83f7:	push   $0x0
    83f9:	push   $0x0
    83fb:	push   %eax
    83fc:	mov    0x264(%ebx),%esi
    8402:	call   1e5c <__strtod_internal@plt>
    8407:	mov    0x264(%ebx),%eax
    840d:	mov    -0x1410(%ebx),%edx
    8413:	fstps  0x3c(%esi)
    8416:	mov    %edx,0x40(%eax)
    8419:	add    $0x34,%eax
    841c:	mov    %eax,(%esp)
    841f:	call   206c <clPrintColour@plt>
    8424:	pop    %eax
    8425:	pop    %edx
    8426:	push   -0x200(%ebp)
    842c:	push   -0x264(%ebp)
    8432:	call   1e2c <clio_fgets@plt>
    8437:	add    $0xc,%esp
    843a:	push   $0x0
    843c:	push   $0x0
    843e:	push   -0x264(%ebp)
    8444:	mov    0x264(%ebx),%edi
    844a:	call   1e5c <__strtod_internal@plt>
    844f:	pop    %eax
    8450:	mov    0x264(%ebx),%ecx
    8456:	fstps  0x44(%edi)
    8459:	flds   0x44(%ecx)
    845c:	fstpl  (%esp)
    845f:	push   -0x220(%ebp)
    8465:	call   234c <printf@plt>
    846a:	movl   $0x10000,(%esp)
    8471:	call   1dfc <clIsEnabled@plt>
    8476:	add    $0x10,%esp
    8479:	test   %al,%al
    847b:	jne    85b5 <clio_load_ZFX+0xc69>
    8481:	sub    $0x8,%esp
    8484:	push   0x264(%ebx)
    848a:	push   0x8(%ebp)
    848d:	call   1ecc <clContextAddMaterial@plt>
    8492:	incl   -0x260(%ebp)
    8498:	mov    0x24c(%ebx),%eax
    849e:	add    $0x10,%esp
    84a1:	cmp    %eax,-0x260(%ebp)
    84a7:	jb     8135 <clio_load_ZFX+0x7e9>
    84ad:	xor    %esi,%esi
    84af:	cmp    %eax,%esi
    84b1:	jae    860d <clio_load_ZFX+0xcc1>
    84b7:	lea    -0xcf9(%ebx),%edx
    84bd:	lea    -0x21c5(%ebx),%eax
    84c3:	lea    -0x1f8(%ebp),%edi
    84c9:	mov    %edx,-0x224(%ebp)
    84cf:	mov    %eax,-0x228(%ebp)
    84d5:	jmp    854c <clio_load_ZFX+0xc00>
    84d7:	sub    $0x8,%esp
    84da:	push   -0x200(%ebp)
    84e0:	push   %edi
    84e1:	call   1e2c <clio_fgets@plt>
    84e6:	pop    %ecx
    84e7:	pop    %eax
    84e8:	push   $0xa
    84ea:	push   %edi
    84eb:	call   23bc <strrchr@plt>
    84f0:	add    $0x10,%esp
    84f3:	test   %eax,%eax
    84f5:	je     84fa <clio_load_ZFX+0xbae>
    84f7:	movb   $0x0,(%eax)
    84fa:	sub    $0x8,%esp
    84fd:	push   $0x5c
    84ff:	push   %edi
    8500:	call   23bc <strrchr@plt>
    8505:	pop    %ecx
    8506:	pop    %edx
    8507:	inc    %eax
    8508:	push   %eax
    8509:	push   -0x224(%ebp)
    850f:	call   234c <printf@plt>
    8514:	movl   $0x1,(%esp)
    851b:	call   1eec <clioIsEnabled@plt>
    8520:	add    $0x10,%esp
    8523:	test   %al,%al
    8525:	jne    868b <clio_load_ZFX+0xd3f>
    852b:	sub    $0x8,%esp
    852e:	push   0x268(%ebx)
    8534:	push   0x8(%ebp)
    8537:	inc    %esi
    8538:	call   240c <clContextAddTexture@plt>
    853d:	add    $0x10,%esp
    8540:	cmp    0x24c(%ebx),%esi
    8546:	jae    8619 <clio_load_ZFX+0xccd>
    854c:	sub    $0x10,%esp
    854f:	call   23cc <clNewTexture@plt>
    8554:	mov    %eax,(%esp)
    8557:	call   1f8c <clDefaultTexture@plt>
    855c:	mov    %eax,0x268(%ebx)
    8562:	movl   $0x1,(%esp)
    8569:	call   1eec <clioIsEnabled@plt>
    856e:	add    $0x10,%esp
    8571:	test   %al,%al
    8573:	je     84d7 <clio_load_ZFX+0xb8b>
    8579:	sub    $0x8,%esp
    857c:	lea    -0xd38(%ebx),%eax
    8582:	push   %eax
    8583:	lea    -0x21d3(%ebx),%ecx
    8589:	push   %ecx
    858a:	call   234c <printf@plt>
    858f:	add    $0x10,%esp
    8592:	jmp    84d7 <clio_load_ZFX+0xb8b>
    8597:	sub    $0x8,%esp
    859a:	lea    -0xd46(%ebx),%edi
    85a0:	push   %edi
    85a1:	lea    -0xce2(%ebx),%eax
    85a7:	push   %eax
    85a8:	call   234c <printf@plt>
    85ad:	add    $0x10,%esp
    85b0:	jmp    8162 <clio_load_ZFX+0x816>
    85b5:	sub    $0x8,%esp
    85b8:	lea    -0xd46(%ebx),%edi
    85be:	push   %edi
    85bf:	lea    -0xcd4(%ebx),%ecx
    85c5:	push   %ecx
    85c6:	call   234c <printf@plt>
    85cb:	add    $0x10,%esp
    85ce:	jmp    8481 <clio_load_ZFX+0xb35>
    85d3:	sub    $0x8,%esp
    85d6:	push   -0x21c(%ebp)
    85dc:	lea    -0xce2(%ebx),%ecx
    85e2:	push   %ecx
    85e3:	call   234c <printf@plt>
    85e8:	add    $0x10,%esp
    85eb:	jmp    7af1 <clio_load_ZFX+0x1a5>
    85f0:	sub    $0x8,%esp
    85f3:	push   -0x21c(%ebp)
    85f9:	lea    -0xcd4(%ebx),%eax
    85ff:	push   %eax
    8600:	call   234c <printf@plt>
    8605:	add    $0x10,%esp
    8608:	jmp    80c2 <clio_load_ZFX+0x776>
    860d:	lea    -0x21c5(%ebx),%esi
    8613:	mov    %esi,-0x228(%ebp)
    8619:	sub    $0xc,%esp
    861c:	push   $0x1
    861e:	call   1eec <clioIsEnabled@plt>
    8623:	add    $0x10,%esp
    8626:	test   %al,%al
    8628:	jne    8659 <clio_load_ZFX+0xd0d>
    862a:	sub    $0xc,%esp
    862d:	push   -0x200(%ebp)
    8633:	call   23ac <fclose@plt>
    8638:	pop    %eax
    8639:	pop    %edx
    863a:	push   -0x218(%ebp)
    8640:	push   -0x228(%ebp)
    8646:	call   234c <printf@plt>
    864b:	mov    -0x204(%ebp),%eax
    8651:	lea    -0xc(%ebp),%esp
    8654:	pop    %ebx
    8655:	pop    %esi
    8656:	pop    %edi
    8657:	leave
    8658:	ret
    8659:	sub    $0x8,%esp
    865c:	push   0x25c(%ebx)
    8662:	push   0x258(%ebx)
    8668:	push   0x254(%ebx)
    866e:	push   0x250(%ebx)
    8674:	push   -0x218(%ebp)
    867a:	lea    -0xcc4(%ebx),%edi
    8680:	push   %edi
    8681:	call   234c <printf@plt>
    8686:	add    $0x20,%esp
    8689:	jmp    862a <clio_load_ZFX+0xcde>
    868b:	sub    $0x8,%esp
    868e:	lea    -0xd38(%ebx),%edx
    8694:	push   %edx
    8695:	push   -0x228(%ebp)
    869b:	call   234c <printf@plt>
    86a0:	add    $0x10,%esp
    86a3:	jmp    852b <clio_load_ZFX+0xbdf>
    86a8:	sub    $0x8,%esp
    86ab:	push   -0x218(%ebp)
    86b1:	lea    -0xc88(%ebx),%edi
    86b7:	push   %edi
    86b8:	call   234c <printf@plt>
    86bd:	xor    %eax,%eax
    86bf:	jmp    8651 <clio_load_ZFX+0xd05>
    86c1:	nop
    86c2:	nop
    86c3:	nop

000086c4 <clio_load_PLY2>:
    86c4:	push   %ebp
    86c5:	mov    %esp,%ebp
    86c7:	push   %edi
    86c8:	push   %esi
    86c9:	push   %ebx
    86ca:	sub    $0x38,%esp
    86cd:	call   86d2 <clio_load_PLY2+0xe>
    86d2:	pop    %ebx
    86d3:	add    $0x3a0e,%ebx
    86d9:	push   $0x1
    86db:	mov    0x8(%ebp),%esi
    86de:	call   1eec <clioIsEnabled@plt>
    86e3:	add    $0x10,%esp
    86e6:	test   %al,%al
    86e8:	jne    8a1e <clio_load_PLY2+0x35a>
    86ee:	sub    $0xc,%esp
    86f1:	push   $0x96
    86f6:	call   20cc <malloc@plt>
    86fb:	mov    %eax,-0x18(%ebp)
    86fe:	call   24cc <clio_new_model@plt>
    8703:	mov    %eax,(%esp)
    8706:	call   215c <clio_default_model@plt>
    870b:	movl   $0x1,0x24(%eax)
    8712:	mov    %eax,%edi
    8714:	movl   $0x4,(%esp)
    871b:	call   20cc <malloc@plt>
    8720:	mov    %eax,0x28(%edi)
    8723:	call   1edc <clio_new_mesh@plt>
    8728:	mov    %eax,(%esp)
    872b:	call   247c <clio_default_mesh@plt>
    8730:	mov    %eax,-0x20(%ebp)
    8733:	mov    -0x20(%ebp),%edx
    8736:	mov    0x28(%edi),%eax
    8739:	movl   $0x0,(%edx)
    873f:	movl   $0xffffffff,0x8(%edx)
    8746:	mov    %edx,(%eax)
    8748:	movl   $0x1,0x8(%edi)
    874f:	movl   $0x4,(%esp)
    8756:	call   20cc <malloc@plt>
    875b:	mov    %eax,0xc(%edi)
    875e:	call   1fbc <clNewMaterial@plt>
    8763:	mov    %eax,(%esp)
    8766:	call   21dc <clDefaultMaterial@plt>
    876b:	mov    0xc(%edi),%ecx
    876e:	mov    %eax,(%ecx)
    8770:	movl   $0x0,0x1c(%edi)
    8777:	pop    %eax
    8778:	pop    %edx
    8779:	lea    -0x1028(%ebx),%edx
    877f:	push   %edx
    8780:	push   %esi
    8781:	call   251c <fopen@plt>
    8786:	add    $0x10,%esp
    8789:	test   %eax,%eax
    878b:	mov    %eax,-0x14(%ebp)
    878e:	je     8a80 <clio_load_PLY2+0x3bc>
    8794:	push   %eax
    8795:	push   -0x14(%ebp)
    8798:	push   $0x96
    879d:	push   -0x18(%ebp)
    87a0:	call   223c <fgets@plt>
    87a5:	add    $0x10,%esp
    87a8:	push   $0x0
    87aa:	push   $0xa
    87ac:	push   $0x0
    87ae:	push   -0x18(%ebp)
    87b1:	call   228c <__strtol_internal@plt>
    87b6:	mov    %eax,(%edi)
    87b8:	movl   $0x1,(%esp)
    87bf:	call   1eec <clioIsEnabled@plt>
    87c4:	add    $0x10,%esp
    87c7:	test   %al,%al
    87c9:	jne    8a67 <clio_load_PLY2+0x3a3>
    87cf:	push   %eax
    87d0:	push   -0x14(%ebp)
    87d3:	push   $0x96
    87d8:	push   -0x18(%ebp)
    87db:	call   223c <fgets@plt>
    87e0:	add    $0x10,%esp
    87e3:	push   $0x0
    87e5:	push   $0xa
    87e7:	push   $0x0
    87e9:	push   -0x18(%ebp)
    87ec:	call   228c <__strtol_internal@plt>
    87f1:	mov    %eax,-0x24(%ebp)
    87f4:	movl   $0x1,(%esp)
    87fb:	call   1eec <clioIsEnabled@plt>
    8800:	add    $0x10,%esp
    8803:	test   %al,%al
    8805:	jne    8a4d <clio_load_PLY2+0x389>
    880b:	mov    (%edi),%ecx
    880d:	lea    (%ecx,%ecx,2),%esi
    8810:	sub    $0xc,%esp
    8813:	shl    $0x2,%esi
    8816:	push   %esi
    8817:	call   20cc <malloc@plt>
    881c:	mov    %eax,0x4(%edi)
    881f:	mov    (%edi),%eax
    8821:	add    $0x10,%esp
    8824:	test   %eax,%eax
    8826:	movl   $0x0,-0x1c(%ebp)
    882d:	je     88d5 <clio_load_PLY2+0x211>
    8833:	lea    -0x1ead(%ebx),%edx
    8839:	mov    %edx,-0x28(%ebp)
    883c:	movl   $0x0,-0x30(%ebp)
    8843:	nop
    8844:	push   %ecx
    8845:	push   -0x14(%ebp)
    8848:	push   $0x96
    884d:	push   -0x18(%ebp)
    8850:	call   223c <fgets@plt>
    8855:	pop    %eax
    8856:	pop    %edx
    8857:	push   -0x28(%ebp)
    885a:	push   -0x18(%ebp)
    885d:	call   255c <strtok@plt>
    8862:	add    $0xc,%esp
    8865:	mov    0x4(%edi),%esi
    8868:	push   $0x0
    886a:	push   $0x0
    886c:	push   %eax
    886d:	call   1e5c <__strtod_internal@plt>
    8872:	pop    %ecx
    8873:	pop    %eax
    8874:	mov    -0x30(%ebp),%eax
    8877:	fstps  (%eax,%esi,1)
    887a:	push   -0x28(%ebp)
    887d:	push   $0x0
    887f:	call   255c <strtok@plt>
    8884:	add    $0xc,%esp
    8887:	mov    0x4(%edi),%esi
    888a:	push   $0x0
    888c:	push   $0x0
    888e:	push   %eax
    888f:	call   1e5c <__strtod_internal@plt>
    8894:	pop    %eax
    8895:	pop    %edx
    8896:	mov    -0x30(%ebp),%edx
    8899:	fstps  0x4(%edx,%esi,1)
    889d:	push   -0x28(%ebp)
    88a0:	push   $0x0
    88a2:	call   255c <strtok@plt>
    88a7:	add    $0xc,%esp
    88aa:	mov    0x4(%edi),%esi
    88ad:	push   $0x0
    88af:	push   $0x0
    88b1:	push   %eax
    88b2:	call   1e5c <__strtod_internal@plt>
    88b7:	incl   -0x1c(%ebp)
    88ba:	mov    -0x30(%ebp),%ecx
    88bd:	mov    -0x1c(%ebp),%eax
    88c0:	add    $0x10,%esp
    88c3:	fstps  0x8(%ecx,%esi,1)
    88c7:	add    $0xc,%ecx
    88ca:	cmp    %eax,(%edi)
    88cc:	mov    %ecx,-0x30(%ebp)
    88cf:	ja     8844 <clio_load_PLY2+0x180>
    88d5:	mov    -0x24(%ebp),%ecx
    88d8:	test   %ecx,%ecx
    88da:	je     8984 <clio_load_PLY2+0x2c0>
    88e0:	lea    -0x1ead(%ebx),%edx
    88e6:	mov    %edx,-0x34(%ebp)
    88e9:	movl   $0x0,-0x2c(%ebp)
    88f0:	mov    -0x24(%ebp),%esi
    88f3:	nop
    88f4:	push   %eax
    88f5:	push   -0x14(%ebp)
    88f8:	push   $0x96
    88fd:	push   -0x18(%ebp)
    8900:	call   223c <fgets@plt>
    8905:	pop    %ecx
    8906:	pop    %eax
    8907:	push   -0x34(%ebp)
    890a:	push   -0x18(%ebp)
    890d:	call   255c <strtok@plt>
    8912:	pop    %eax
    8913:	pop    %edx
    8914:	push   -0x34(%ebp)
    8917:	push   $0x0
    8919:	call   255c <strtok@plt>
    891e:	add    $0x10,%esp
    8921:	push   $0x0
    8923:	push   $0xa
    8925:	push   $0x0
    8927:	push   %eax
    8928:	call   228c <__strtol_internal@plt>
    892d:	pop    %edx
    892e:	pop    %ecx
    892f:	mov    -0x2c(%ebp),%ecx
    8932:	mov    %eax,(%ecx)
    8934:	push   -0x34(%ebp)
    8937:	push   $0x0
    8939:	call   255c <strtok@plt>
    893e:	add    $0x10,%esp
    8941:	push   $0x0
    8943:	push   $0xa
    8945:	push   $0x0
    8947:	push   %eax
    8948:	call   228c <__strtol_internal@plt>
    894d:	pop    %edx
    894e:	pop    %ecx
    894f:	mov    -0x2c(%ebp),%edx
    8952:	mov    %eax,0x4(%edx)
    8955:	push   -0x34(%ebp)
    8958:	push   $0x0
    895a:	call   255c <strtok@plt>
    895f:	add    $0x10,%esp
    8962:	push   $0x0
    8964:	push   $0xa
    8966:	push   $0x0
    8968:	push   %eax
    8969:	call   228c <__strtol_internal@plt>
    896e:	mov    -0x2c(%ebp),%ecx
    8971:	add    $0x10,%esp
    8974:	mov    %eax,0x8(%ecx)
    8977:	add    $0xc,%ecx
    897a:	dec    %esi
    897b:	mov    %ecx,-0x2c(%ebp)
    897e:	jne    88f4 <clio_load_PLY2+0x230>
    8984:	sub    $0xc,%esp
    8987:	push   -0x14(%ebp)
    898a:	call   23ac <fclose@plt>
    898f:	add    $0x10,%esp
    8992:	test   %eax,%eax
    8994:	jne    8a36 <clio_load_PLY2+0x372>
    899a:	mov    (%edi),%eax
    899c:	mov    -0x20(%ebp),%edx
    899f:	mov    %eax,0xc(%edx)
    89a2:	sub    $0xc,%esp
    89a5:	shl    $0x2,%eax
    89a8:	push   %eax
    89a9:	call   20cc <malloc@plt>
    89ae:	mov    -0x20(%ebp),%ecx
    89b1:	mov    0xc(%ecx),%esi
    89b4:	xor    %edx,%edx
    89b6:	add    $0x10,%esp
    89b9:	test   %esi,%esi
    89bb:	mov    %eax,0x10(%ecx)
    89be:	je     89cc <clio_load_PLY2+0x308>
    89c0:	mov    %edx,(%eax,%edx,4)
    89c3:	mov    -0x20(%ebp),%esi
    89c6:	inc    %edx
    89c7:	cmp    %edx,0xc(%esi)
    89ca:	ja     89c0 <clio_load_PLY2+0x2fc>
    89cc:	mov    -0x24(%ebp),%edx
    89cf:	mov    -0x20(%ebp),%ecx
    89d2:	mov    %edx,%eax
    89d4:	mov    0x24(%ecx),%esi
    89d7:	sub    $0xc,%esp
    89da:	shl    $0x2,%eax
    89dd:	mov    %edx,0x4(%esi)
    89e0:	push   %eax
    89e1:	call   20cc <malloc@plt>
    89e6:	mov    %eax,0x8(%esi)
    89e9:	mov    -0x20(%ebp),%esi
    89ec:	mov    0x24(%esi),%eax
    89ef:	mov    0x4(%eax),%ecx
    89f2:	xor    %edx,%edx
    89f4:	add    $0x10,%esp
    89f7:	test   %ecx,%ecx
    89f9:	je     8a09 <clio_load_PLY2+0x345>
    89fb:	mov    0x8(%eax),%ecx
    89fe:	mov    %esi,%esi
    8a00:	mov    %edx,(%ecx,%edx,4)
    8a03:	inc    %edx
    8a04:	cmp    %edx,0x4(%eax)
    8a07:	ja     8a00 <clio_load_PLY2+0x33c>
    8a09:	sub    $0xc,%esp
    8a0c:	push   -0x18(%ebp)
    8a0f:	call   24ac <free@plt>
    8a14:	lea    -0xc(%ebp),%esp
    8a17:	pop    %ebx
    8a18:	pop    %esi
    8a19:	mov    %edi,%eax
    8a1b:	pop    %edi
    8a1c:	leave
    8a1d:	ret
    8a1e:	sub    $0x8,%esp
    8a21:	push   %esi
    8a22:	lea    -0xc60(%ebx),%eax
    8a28:	push   %eax
    8a29:	call   234c <printf@plt>
    8a2e:	add    $0x10,%esp
    8a31:	jmp    86ee <clio_load_PLY2+0x2a>
    8a36:	sub    $0xc,%esp
    8a39:	lea    -0xc4c(%ebx),%esi
    8a3f:	push   %esi
    8a40:	call   20ac <puts@plt>
    8a45:	add    $0x10,%esp
    8a48:	jmp    899a <clio_load_PLY2+0x2d6>
    8a4d:	sub    $0x8,%esp
    8a50:	push   -0x24(%ebp)
    8a53:	lea    -0xc28(%ebx),%edx
    8a59:	push   %edx
    8a5a:	call   234c <printf@plt>
    8a5f:	add    $0x10,%esp
    8a62:	jmp    880b <clio_load_PLY2+0x147>
    8a67:	sub    $0x8,%esp
    8a6a:	push   (%edi)
    8a6c:	lea    -0xc04(%ebx),%ecx
    8a72:	push   %ecx
    8a73:	call   234c <printf@plt>
    8a78:	add    $0x10,%esp
    8a7b:	jmp    87cf <clio_load_PLY2+0x10b>
    8a80:	sub    $0xc,%esp
    8a83:	lea    -0xbe0(%ebx),%esi
    8a89:	push   %esi
    8a8a:	call   20ac <puts@plt>
    8a8f:	movl   $0x1,(%esp)
    8a96:	call   243c <exit@plt>
    8a9b:	nop

00008a9c <clioTestMesh>:
    8a9c:	push   %ebp
    8a9d:	mov    %esp,%ebp
    8a9f:	push   %edi
    8aa0:	push   %esi
    8aa1:	push   %ebx
    8aa2:	sub    $0xc,%esp
    8aa5:	mov    0x8(%ebp),%eax
    8aa8:	mov    0x24(%eax),%edx
    8aab:	call   8ab0 <clioTestMesh+0x14>
    8ab0:	pop    %ebx
    8ab1:	add    $0x3630,%ebx
    8ab7:	test   %edx,%edx
    8ab9:	movb   $0x1,-0xd(%ebp)
    8abd:	je     8b8a <clioTestMesh+0xee>
    8ac3:	cmpl   $0xffffffff,0xc(%eax)
    8ac7:	je     8be5 <clioTestMesh+0x149>
    8acd:	mov    0x8(%ebp),%eax
    8ad0:	mov    0x24(%eax),%ecx
    8ad3:	test   %ecx,%ecx
    8ad5:	je     8ba5 <clioTestMesh+0x109>
    8adb:	mov    0x8(%ebp),%ecx
    8ade:	mov    0x2c(%ecx),%edx
    8ae1:	cmp    $0x0,%edx
    8ae4:	movl   $0x0,-0x14(%ebp)
    8aeb:	jbe    8b7e <clioTestMesh+0xe2>
    8af1:	mov    0x30(%ecx),%eax
    8af4:	mov    %eax,-0x18(%ebp)
    8af7:	nop
    8af8:	mov    -0x14(%ebp),%ecx
    8afb:	mov    -0x18(%ebp),%edi
    8afe:	mov    (%edi,%ecx,4),%eax
    8b01:	mov    0x4(%eax),%ecx
    8b04:	xor    %esi,%esi
    8b06:	test   %ecx,%ecx
    8b08:	je     8b72 <clioTestMesh+0xd6>
    8b0a:	mov    %eax,%edx
    8b0c:	jmp    8b1f <clioTestMesh+0x83>
    8b0e:	mov    %esi,%esi
    8b10:	mov    -0x14(%ebp),%eax
    8b13:	mov    -0x18(%ebp),%edi
    8b16:	inc    %esi
    8b17:	mov    (%edi,%eax,4),%edx
    8b1a:	cmp    %esi,0x4(%edx)
    8b1d:	jbe    8b6c <clioTestMesh+0xd0>
    8b1f:	mov    0x8(%ebp),%edi
    8b22:	mov    0x8(%edx),%eax
    8b25:	mov    0x14(%edi),%ecx
    8b28:	cmp    %ecx,(%eax,%esi,4)
    8b2b:	jb     8b10 <clioTestMesh+0x74>
    8b2d:	sub    $0x8,%esp
    8b30:	push   %ecx
    8b31:	mov    0x8(%edx),%ecx
    8b34:	push   (%ecx,%esi,4)
    8b37:	push   %esi
    8b38:	push   -0x14(%ebp)
    8b3b:	lea    -0xbb5(%ebx),%eax
    8b41:	push   %eax
    8b42:	lea    -0xb88(%ebx),%ecx
    8b48:	push   %ecx
    8b49:	call   234c <printf@plt>
    8b4e:	mov    0x30(%edi),%edx
    8b51:	mov    %edx,-0x18(%ebp)
    8b54:	mov    -0x14(%ebp),%eax
    8b57:	mov    -0x18(%ebp),%edi
    8b5a:	inc    %esi
    8b5b:	mov    (%edi,%eax,4),%edx
    8b5e:	add    $0x20,%esp
    8b61:	cmp    %esi,0x4(%edx)
    8b64:	movb   $0x0,-0xd(%ebp)
    8b68:	ja     8b1f <clioTestMesh+0x83>
    8b6a:	mov    %esi,%esi
    8b6c:	mov    0x8(%ebp),%esi
    8b6f:	mov    0x2c(%esi),%edx
    8b72:	incl   -0x14(%ebp)
    8b75:	cmp    -0x14(%ebp),%edx
    8b78:	ja     8af8 <clioTestMesh+0x5c>
    8b7e:	movzbl -0xd(%ebp),%eax
    8b82:	lea    -0xc(%ebp),%esp
    8b85:	pop    %ebx
    8b86:	pop    %esi
    8b87:	pop    %edi
    8b88:	leave
    8b89:	ret
    8b8a:	mov    0x8(%ebp),%edx
    8b8d:	mov    0xc(%edx),%eax
    8b90:	inc    %eax
    8b91:	je     8adb <clioTestMesh+0x3f>
    8b97:	mov    0x8(%ebp),%eax
    8b9a:	mov    0x24(%eax),%ecx
    8b9d:	test   %ecx,%ecx
    8b9f:	jne    8adb <clioTestMesh+0x3f>
    8ba5:	sub    $0xc,%esp
    8ba8:	push   $0x1
    8baa:	call   1eec <clioIsEnabled@plt>
    8baf:	add    $0x10,%esp
    8bb2:	test   %al,%al
    8bb4:	jne    8bbf <clioTestMesh+0x123>
    8bb6:	movb   $0x0,-0xd(%ebp)
    8bba:	jmp    8adb <clioTestMesh+0x3f>
    8bbf:	mov    0x8(%ebp),%edx
    8bc2:	push   %esi
    8bc3:	push   0xc(%edx)
    8bc6:	lea    -0xbb5(%ebx),%edi
    8bcc:	push   %edi
    8bcd:	lea    -0xb30(%ebx),%esi
    8bd3:	push   %esi
    8bd4:	call   234c <printf@plt>
    8bd9:	add    $0x10,%esp
    8bdc:	movb   $0x0,-0xd(%ebp)
    8be0:	jmp    8adb <clioTestMesh+0x3f>
    8be5:	sub    $0xc,%esp
    8be8:	push   $0x1
    8bea:	call   1eec <clioIsEnabled@plt>
    8bef:	add    $0x10,%esp
    8bf2:	test   %al,%al
    8bf4:	jne    8c02 <clioTestMesh+0x166>
    8bf6:	mov    0x8(%ebp),%edi
    8bf9:	mov    0xc(%edi),%eax
    8bfc:	movb   $0x0,-0xd(%ebp)
    8c00:	jmp    8b90 <clioTestMesh+0xf4>
    8c02:	mov    0x8(%ebp),%esi
    8c05:	push   %eax
    8c06:	push   0xc(%esi)
    8c09:	lea    -0xbb5(%ebx),%ecx
    8c0f:	push   %ecx
    8c10:	lea    -0xaf4(%ebx),%eax
    8c16:	push   %eax
    8c17:	call   234c <printf@plt>
    8c1c:	add    $0x10,%esp
    8c1f:	jmp    8bf6 <clioTestMesh+0x15a>
    8c21:	lea    0x0(%esi),%esi

00008c24 <clioTestModel>:
    8c24:	push   %ebp
    8c25:	mov    %esp,%ebp
    8c27:	push   %edi
    8c28:	push   %esi
    8c29:	push   %ebx
    8c2a:	sub    $0xc,%esp
    8c2d:	mov    0x8(%ebp),%edi
    8c30:	mov    (%edi),%esi
    8c32:	call   8c37 <clioTestModel+0x13>
    8c37:	pop    %ebx
    8c38:	add    $0x34a9,%ebx
    8c3e:	test   %esi,%esi
    8c40:	movb   $0x1,-0xd(%ebp)
    8c44:	je     8cf1 <clioTestModel+0xcd>
    8c4a:	mov    0x4(%edi),%ecx
    8c4d:	xor    %esi,%esi
    8c4f:	cmp    $0x0,%ecx
    8c52:	jbe    8cab <clioTestModel+0x87>
    8c54:	mov    0x8(%edi),%eax
    8c57:	mov    (%eax,%esi,4),%edx
    8c5a:	mov    (%edi),%eax
    8c5c:	cmp    %eax,(%edx)
    8c5e:	je     8c84 <clioTestModel+0x60>
    8c60:	sub    $0xc,%esp
    8c63:	push   %eax
    8c64:	push   (%edx)
    8c66:	push   %esi
    8c67:	lea    -0xba8(%ebx),%edx
    8c6d:	push   %edx
    8c6e:	lea    -0xab0(%ebx),%ecx
    8c74:	push   %ecx
    8c75:	call   234c <printf@plt>
    8c7a:	movb   $0x0,-0xd(%ebp)
    8c7e:	add    $0x20,%esp
    8c81:	mov    0x4(%edi),%ecx
    8c84:	inc    %esi
    8c85:	cmp    %esi,%ecx
    8c87:	ja     8c54 <clioTestModel+0x30>
    8c89:	xor    %esi,%esi
    8c8b:	cmp    $0x0,%ecx
    8c8e:	jbe    8cab <clioTestModel+0x87>
    8c90:	sub    $0xc,%esp
    8c93:	mov    0x8(%edi),%eax
    8c96:	push   (%eax,%esi,4)
    8c99:	call   225c <clioTestMesh@plt>
    8c9e:	add    $0x10,%esp
    8ca1:	test   %al,%al
    8ca3:	je     8cb8 <clioTestModel+0x94>
    8ca5:	inc    %esi
    8ca6:	cmp    %esi,0x4(%edi)
    8ca9:	ja     8c90 <clioTestModel+0x6c>
    8cab:	movzbl -0xd(%ebp),%eax
    8caf:	lea    -0xc(%ebp),%esp
    8cb2:	pop    %ebx
    8cb3:	pop    %esi
    8cb4:	pop    %edi
    8cb5:	leave
    8cb6:	ret
    8cb7:	nop
    8cb8:	sub    $0xc,%esp
    8cbb:	push   $0x1
    8cbd:	call   1eec <clioIsEnabled@plt>
    8cc2:	add    $0x10,%esp
    8cc5:	test   %al,%al
    8cc7:	jne    8cd3 <clioTestModel+0xaf>
    8cc9:	movb   $0x0,-0xd(%ebp)
    8ccd:	inc    %esi
    8cce:	cmp    %esi,0x4(%edi)
    8cd1:	jmp    8ca9 <clioTestModel+0x85>
    8cd3:	push   %ecx
    8cd4:	push   %esi
    8cd5:	lea    -0xba8(%ebx),%edx
    8cdb:	push   %edx
    8cdc:	lea    -0xa60(%ebx),%ecx
    8ce2:	push   %ecx
    8ce3:	call   234c <printf@plt>
    8ce8:	add    $0x10,%esp
    8ceb:	movb   $0x0,-0xd(%ebp)
    8cef:	jmp    8ccd <clioTestModel+0xa9>
    8cf1:	sub    $0x8,%esp
    8cf4:	lea    -0xba8(%ebx),%edx
    8cfa:	push   %edx
    8cfb:	lea    -0xa34(%ebx),%eax
    8d01:	push   %eax
    8d02:	call   234c <printf@plt>
    8d07:	add    $0x10,%esp
    8d0a:	jmp    8c4a <clioTestModel+0x26>
    8d0f:	nop

00008d10 <clioTestContext>:
    8d10:	push   %ebp
    8d11:	mov    %esp,%ebp
    8d13:	push   %edi
    8d14:	push   %esi
    8d15:	push   %ebx
    8d16:	sub    $0xc,%esp
    8d19:	mov    0x8(%ebp),%edi
    8d1c:	mov    0x18(%edi),%edx
    8d1f:	call   8d24 <clioTestContext+0x14>
    8d24:	pop    %ebx
    8d25:	add    $0x33bc,%ebx
    8d2b:	xor    %esi,%esi
    8d2d:	cmp    $0x0,%edx
    8d30:	movb   $0x1,-0xd(%ebp)
    8d34:	jbe    8d8f <clioTestContext+0x7f>
    8d36:	mov    %esi,%esi
    8d38:	mov    0x1c(%edi),%eax
    8d3b:	mov    (%eax,%esi,4),%eax
    8d3e:	cmp    %edi,(%eax)
    8d40:	je     8d66 <clioTestContext+0x56>
    8d42:	sub    $0xc,%esp
    8d45:	push   %edi
    8d46:	push   (%eax)
    8d48:	push   %esi
    8d49:	lea    -0xb9a(%ebx),%ecx
    8d4f:	push   %ecx
    8d50:	lea    -0xa04(%ebx),%edx
    8d56:	push   %edx
    8d57:	call   234c <printf@plt>
    8d5c:	movb   $0x0,-0xd(%ebp)
    8d60:	add    $0x20,%esp
    8d63:	mov    0x18(%edi),%edx
    8d66:	inc    %esi
    8d67:	cmp    %esi,%edx
    8d69:	ja     8d38 <clioTestContext+0x28>
    8d6b:	xor    %esi,%esi
    8d6d:	cmp    $0x0,%edx
    8d70:	jbe    8d8f <clioTestContext+0x7f>
    8d72:	mov    %esi,%esi
    8d74:	sub    $0xc,%esp
    8d77:	mov    0x1c(%edi),%eax
    8d7a:	push   (%eax,%esi,4)
    8d7d:	call   254c <clioTestModel@plt>
    8d82:	add    $0x10,%esp
    8d85:	test   %al,%al
    8d87:	je     8d9c <clioTestContext+0x8c>
    8d89:	inc    %esi
    8d8a:	cmp    %esi,0x18(%edi)
    8d8d:	ja     8d74 <clioTestContext+0x64>
    8d8f:	movzbl -0xd(%ebp),%eax
    8d93:	lea    -0xc(%ebp),%esp
    8d96:	pop    %ebx
    8d97:	pop    %esi
    8d98:	pop    %edi
    8d99:	leave
    8d9a:	ret
    8d9b:	nop
    8d9c:	push   %eax
    8d9d:	push   %esi
    8d9e:	lea    -0xb9a(%ebx),%ecx
    8da4:	push   %ecx
    8da5:	lea    -0x9b0(%ebx),%edx
    8dab:	push   %edx
    8dac:	inc    %esi
    8dad:	call   234c <printf@plt>
    8db2:	add    $0x10,%esp
    8db5:	cmp    %esi,0x18(%edi)
    8db8:	movb   $0x0,-0xd(%ebp)
    8dbc:	jmp    8d8d <clioTestContext+0x7d>
    8dbe:	nop
    8dbf:	nop

00008dc0 <clio_build_heightmap>:
    8dc0:	push   %ebp
    8dc1:	mov    %esp,%ebp
    8dc3:	push   %edi
    8dc4:	push   %esi
    8dc5:	push   %ebx
    8dc6:	call   8dcb <clio_build_heightmap+0xb>
    8dcb:	pop    %ebx
    8dcc:	add    $0x3315,%ebx
    8dd2:	sub    $0x74,%esp
    8dd5:	lea    -0x985(%ebx),%edi
    8ddb:	push   %edi
    8ddc:	mov    %edi,-0x3c(%ebp)
    8ddf:	lea    -0x21d3(%ebx),%edi
    8de5:	push   %edi
    8de6:	mov    0xc(%ebp),%esi
    8de9:	call   234c <printf@plt>
    8dee:	lea    0x27c(%ebx),%edx
    8df4:	mov    %edx,(%esp)
    8df7:	call   25ac <clDefaultNormal@plt>
    8dfc:	mov    -0x7fc(%ebx),%ecx
    8e02:	mov    -0x7f8(%ebx),%eax
    8e08:	mov    %ecx,0x288(%ebx)
    8e0e:	mov    %ecx,0x290(%ebx)
    8e14:	mov    %esi,(%esp)
    8e17:	mov    %eax,0x28c(%ebx)
    8e1d:	call   1f9c <clPrintImage@plt>
    8e22:	pop    %eax
    8e23:	pop    %edx
    8e24:	lea    -0x970(%ebx),%edx
    8e2a:	push   %edx
    8e2b:	push   %edi
    8e2c:	mov    %edx,-0x40(%ebp)
    8e2f:	mov    %esi,0x270(%ebx)
    8e35:	call   234c <printf@plt>
    8e3a:	pop    %edi
    8e3b:	push   0x270(%ebx)
    8e41:	call   239c <clImageNumPixels@plt>
    8e46:	pop    %esi
    8e47:	push   0x270(%ebx)
    8e4d:	mov    %eax,0x274(%ebx)
    8e53:	call   239c <clImageNumPixels@plt>
    8e58:	add    $0xc,%esp
    8e5b:	push   %eax
    8e5c:	push   -0x40(%ebp)
    8e5f:	lea    -0x934(%ebx),%eax
    8e65:	push   %eax
    8e66:	call   234c <printf@plt>
    8e6b:	pop    %ecx
    8e6c:	push   0x270(%ebx)
    8e72:	call   219c <clImagePixelSize@plt>
    8e77:	add    $0xc,%esp
    8e7a:	push   %eax
    8e7b:	push   -0x40(%ebp)
    8e7e:	lea    -0x914(%ebx),%edi
    8e84:	push   %edi
    8e85:	call   234c <printf@plt>
    8e8a:	pop    %edx
    8e8b:	push   0x270(%ebx)
    8e91:	call   256c <clImageNumElements@plt>
    8e96:	add    $0xc,%esp
    8e99:	push   %eax
    8e9a:	push   -0x40(%ebp)
    8e9d:	lea    -0x8f4(%ebx),%esi
    8ea3:	push   %esi
    8ea4:	call   234c <printf@plt>
    8ea9:	pop    %eax
    8eaa:	push   0x270(%ebx)
    8eb0:	call   200c <clImageElementSize@plt>
    8eb5:	add    $0xc,%esp
    8eb8:	push   %eax
    8eb9:	lea    -0x8d0(%ebx),%ecx
    8ebf:	push   -0x40(%ebp)
    8ec2:	push   %ecx
    8ec3:	call   234c <printf@plt>
    8ec8:	pop    %eax
    8ec9:	push   0x270(%ebx)
    8ecf:	call   253c <clImageDataSize@plt>
    8ed4:	add    $0xc,%esp
    8ed7:	push   %eax
    8ed8:	push   -0x40(%ebp)
    8edb:	lea    -0x8ac(%ebx),%edx
    8ee1:	push   %edx
    8ee2:	call   234c <printf@plt>
    8ee7:	mov    0x274(%ebx),%eax
    8eed:	shl    $0x2,%eax
    8ef0:	xor    %edi,%edi
    8ef2:	mov    %eax,(%esp)
    8ef5:	call   20cc <malloc@plt>
    8efa:	add    $0x10,%esp
    8efd:	cmp    0x274(%ebx),%edi
    8f03:	mov    %eax,-0x34(%ebp)
    8f06:	mov    %eax,0x278(%ebx)
    8f0c:	jb     8f19 <clio_build_heightmap+0x159>
    8f0e:	jmp    8f58 <clio_build_heightmap+0x198>
    8f10:	mov    0x278(%ebx),%esi
    8f16:	mov    %esi,-0x34(%ebp)
    8f19:	sub    $0xc,%esp
    8f1c:	mov    0x270(%ebx),%edx
    8f22:	mov    0x10(%edx),%esi
    8f25:	push   %edx
    8f26:	call   200c <clImageElementSize@plt>
    8f2b:	imul   %edi,%eax
    8f2e:	add    $0x10,%esp
    8f31:	movsbw (%esi,%eax,1),%ax
    8f36:	push   %eax
    8f37:	filds  (%esp)
    8f3a:	fmuls  -0x7f4(%ebx)
    8f40:	fmuls  0x28c(%ebx)
    8f46:	mov    -0x34(%ebp),%ecx
    8f49:	fstps  (%ecx,%edi,4)
    8f4c:	inc    %edi
    8f4d:	add    $0x4,%esp
    8f50:	cmp    0x274(%ebx),%edi
    8f56:	jb     8f10 <clio_build_heightmap+0x150>
    8f58:	sub    $0x8,%esp
    8f5b:	push   -0x40(%ebp)
    8f5e:	lea    -0x21c5(%ebx),%esi
    8f64:	push   %esi
    8f65:	mov    %esi,-0x38(%ebp)
    8f68:	call   234c <printf@plt>
    8f6d:	call   222c <clNewModel@plt>
    8f72:	mov    %eax,(%esp)
    8f75:	call   260c <clDefaultModel@plt>
    8f7a:	mov    %eax,-0x68(%ebp)
    8f7d:	call   209c <clNewMesh@plt>
    8f82:	mov    %eax,(%esp)
    8f85:	call   208c <clDefaultMesh@plt>
    8f8a:	mov    %eax,-0x18(%ebp)
    8f8d:	add    $0xc,%esp
    8f90:	mov    0x274(%ebx),%ecx
    8f96:	mov    -0x18(%ebp),%eax
    8f99:	mov    %ecx,0x14(%eax)
    8f9c:	push   %ecx
    8f9d:	push   -0x3c(%ebp)
    8fa0:	lea    -0x88c(%ebx),%edi
    8fa6:	push   %edi
    8fa7:	call   234c <printf@plt>
    8fac:	mov    -0x18(%ebp),%edx
    8faf:	mov    0x14(%edx),%esi
    8fb2:	lea    (%esi,%esi,2),%eax
    8fb5:	shl    $0x2,%eax
    8fb8:	mov    %eax,(%esp)
    8fbb:	call   20cc <malloc@plt>
    8fc0:	mov    0x270(%ebx),%esi
    8fc6:	mov    (%esi),%edi
    8fc8:	mov    -0x18(%ebp),%ecx
    8fcb:	add    $0x10,%esp
    8fce:	test   %edi,%edi
    8fd0:	mov    %eax,0x18(%ecx)
    8fd3:	movl   $0x0,-0x14(%ebp)
    8fda:	je     90c5 <clio_build_heightmap+0x305>
    8fe0:	mov    0x4(%esi),%edx
    8fe3:	test   %edx,%edx
    8fe5:	movl   $0x0,-0x10(%ebp)
    8fec:	je     90b7 <clio_build_heightmap+0x2f7>
    8ff2:	mov    %esi,%esi
    8ff4:	mov    -0x14(%ebp),%ecx
    8ff7:	imul   (%esi),%ecx
    8ffa:	mov    -0x10(%ebp),%edx
    8ffd:	lea    (%ecx,%edx,1),%edi
    9000:	mov    0x274(%ebx),%eax
    9006:	cmp    %eax,%edi
    9008:	jae    93ab <clio_build_heightmap+0x5eb>
    900e:	mov    -0x18(%ebp),%edx
    9011:	mov    0x18(%edx),%eax
    9014:	lea    (%edi,%edi,2),%ecx
    9017:	xor    %edx,%edx
    9019:	push   %edx
    901a:	lea    (%eax,%ecx,4),%ecx
    901d:	mov    -0x10(%ebp),%eax
    9020:	push   %eax
    9021:	fildll (%esp)
    9024:	xor    %edx,%edx
    9026:	add    $0x8,%esp
    9029:	push   %edx
    902a:	mov    -0x14(%ebp),%eax
    902d:	push   %eax
    902e:	fildll (%esp)
    9031:	xor    %edx,%edx
    9033:	add    $0x8,%esp
    9036:	mov    (%esi),%eax
    9038:	push   %edx
    9039:	push   %eax
    903a:	fildll (%esp)
    903d:	flds   0x288(%ebx)
    9043:	add    $0x8,%esp
    9046:	xor    %edx,%edx
    9048:	lea    -0x7f0(%ebx),%eax
    904e:	fdiv   %st,%st(1)
    9050:	fmuls  (%eax)
    9052:	mov    0x4(%esi),%eax
    9055:	push   %edx
    9056:	push   %eax
    9057:	fsubrs 0x27c(%ebx)
    905d:	fxch   %st(1)
    905f:	fmulp  %st,%st(3)
    9061:	faddp  %st,%st(2)
    9063:	flds   0x290(%ebx)
    9069:	fildll (%esp)
    906c:	fdivr  %st(1),%st
    906e:	fmulp  %st,%st(2)
    9070:	fxch   %st(1)
    9072:	lea    -0x7f0(%ebx),%esi
    9078:	fadds  0x284(%ebx)
    907e:	fxch   %st(1)
    9080:	fmuls  (%esi)
    9082:	add    $0x4,%esp
    9085:	fsubrp %st,%st(1)
    9087:	fstps  (%esp)
    908a:	mov    0x278(%ebx),%eax
    9090:	push   (%eax,%edi,4)
    9093:	sub    $0x4,%esp
    9096:	fstps  (%esp)
    9099:	push   %ecx
    909a:	call   1ffc <cluSetVertex@plt>
    909f:	incl   -0x10(%ebp)
    90a2:	mov    0x270(%ebx),%esi
    90a8:	mov    -0x10(%ebp),%edi
    90ab:	add    $0x10,%esp
    90ae:	cmp    %edi,0x4(%esi)
    90b1:	ja     8ff4 <clio_build_heightmap+0x234>
    90b7:	incl   -0x14(%ebp)
    90ba:	mov    -0x14(%ebp),%edi
    90bd:	cmp    %edi,(%esi)
    90bf:	ja     8fe0 <clio_build_heightmap+0x220>
    90c5:	mov    -0x18(%ebp),%edx
    90c8:	mov    0x14(%edx),%edi
    90cb:	lea    (%edi,%edi,2),%eax
    90ce:	sub    $0xc,%esp
    90d1:	shl    $0x2,%eax
    90d4:	push   %eax
    90d5:	call   20cc <malloc@plt>
    90da:	mov    -0x18(%ebp),%esi
    90dd:	mov    %eax,0x24(%esi)
    90e0:	mov    0x270(%ebx),%esi
    90e6:	mov    (%esi),%ecx
    90e8:	add    $0x10,%esp
    90eb:	test   %ecx,%ecx
    90ed:	movl   $0x0,-0x58(%ebp)
    90f4:	je     91a5 <clio_build_heightmap+0x3e5>
    90fa:	mov    %esi,%esi
    90fc:	mov    0x4(%esi),%ecx
    90ff:	test   %ecx,%ecx
    9101:	movl   $0x0,-0x5c(%ebp)
    9108:	je     9197 <clio_build_heightmap+0x3d7>
    910e:	mov    %esi,%esi
    9110:	mov    (%esi),%edi
    9112:	mov    -0x58(%ebp),%eax
    9115:	imul   %edi,%eax
    9118:	mov    -0x5c(%ebp),%ecx
    911b:	lea    (%eax,%ecx,1),%edx
    911e:	mov    0x274(%ebx),%eax
    9124:	cmp    %eax,%edx
    9126:	jae    93d1 <clio_build_heightmap+0x611>
    912c:	mov    -0x18(%ebp),%ecx
    912f:	mov    0x24(%ecx),%eax
    9132:	lea    (%eax,%edx,8),%ecx
    9135:	xor    %edx,%edx
    9137:	push   %edx
    9138:	mov    -0x5c(%ebp),%eax
    913b:	push   %eax
    913c:	fildll (%esp)
    913f:	lea    -0x1(%edi),%eax
    9142:	add    $0x8,%esp
    9145:	xor    %edi,%edi
    9147:	push   %edi
    9148:	push   %eax
    9149:	fildll (%esp)
    914c:	xor    %edx,%edx
    914e:	add    $0x8,%esp
    9151:	push   %edx
    9152:	mov    -0x58(%ebp),%edi
    9155:	push   %edi
    9156:	mov    0x4(%esi),%eax
    9159:	fildll (%esp)
    915c:	fxch   %st(2)
    915e:	xor    %esi,%esi
    9160:	add    $0x8,%esp
    9163:	push   %esi
    9164:	dec    %eax
    9165:	push   %eax
    9166:	fdivp  %st,%st(1)
    9168:	fildll (%esp)
    916b:	fdivrp %st,%st(2)
    916d:	fxch   %st(1)
    916f:	sub    $0x4,%esp
    9172:	fstps  0x4(%esp)
    9176:	fstps  (%esp)
    9179:	push   %ecx
    917a:	call   1f1c <cluSetTexCoord@plt>
    917f:	incl   -0x5c(%ebp)
    9182:	mov    0x270(%ebx),%esi
    9188:	mov    -0x5c(%ebp),%edx
    918b:	add    $0x10,%esp
    918e:	cmp    %edx,0x4(%esi)
    9191:	ja     9110 <clio_build_heightmap+0x350>
    9197:	incl   -0x58(%ebp)
    919a:	mov    -0x58(%ebp),%edi
    919d:	cmp    %edi,(%esi)
    919f:	ja     90fc <clio_build_heightmap+0x33c>
    91a5:	sub    $0x10,%esp
    91a8:	call   1e6c <clNewPrimitiveSet@plt>
    91ad:	mov    %eax,(%esp)
    91b0:	call   1fac <clDefaultPrimitiveSet@plt>
    91b5:	movl   $0x4,(%eax)
    91bb:	mov    0x270(%ebx),%ecx
    91c1:	mov    (%ecx),%edi
    91c3:	mov    0x4(%ecx),%edx
    91c6:	mov    %eax,-0x1c(%ebp)
    91c9:	lea    (%edi,%edi,2),%eax
    91cc:	dec    %edx
    91cd:	lea    -0x6(%eax,%eax,1),%edi
    91d1:	add    $0xc,%esp
    91d4:	imul   %edx,%edi
    91d7:	mov    -0x1c(%ebp),%esi
    91da:	mov    %edi,0x4(%esi)
    91dd:	push   %edi
    91de:	push   -0x3c(%ebp)
    91e1:	lea    -0x868(%ebx),%ecx
    91e7:	push   %ecx
    91e8:	call   234c <printf@plt>
    91ed:	mov    -0x1c(%ebp),%eax
    91f0:	mov    0x4(%eax),%edx
    91f3:	shl    $0x2,%edx
    91f6:	mov    %edx,(%esp)
    91f9:	call   20cc <malloc@plt>
    91fe:	mov    0x270(%ebx),%ecx
    9204:	mov    -0x1c(%ebp),%esi
    9207:	add    $0x10,%esp
    920a:	cmpl   $0x1,(%ecx)
    920d:	mov    %eax,-0x24(%ebp)
    9210:	mov    %eax,0x8(%esi)
    9213:	movl   $0x0,-0x20(%ebp)
    921a:	movl   $0x0,-0x60(%ebp)
    9221:	je     9350 <clio_build_heightmap+0x590>
    9227:	lea    -0x961(%ebx),%edx
    922d:	lea    -0x83c(%ebx),%esi
    9233:	mov    %edx,-0x4c(%ebp)
    9236:	mov    %esi,-0x50(%ebp)
    9239:	movl   $0x0,-0x54(%ebp)
    9240:	mov    -0x60(%ebp),%edx
    9243:	inc    %edx
    9244:	cmpl   $0x1,0x4(%ecx)
    9248:	movl   $0x0,-0x64(%ebp)
    924f:	mov    %edx,-0x30(%ebp)
    9252:	je     933f <clio_build_heightmap+0x57f>
    9258:	mov    -0x4c(%ebp),%eax
    925b:	mov    %eax,-0x28(%ebp)
    925e:	mov    -0x50(%ebp),%esi
    9261:	mov    -0x54(%ebp),%eax
    9264:	mov    %esi,-0x2c(%ebp)
    9267:	mov    %edx,-0x44(%ebp)
    926a:	mov    %eax,-0x48(%ebp)
    926d:	lea    0x0(%esi),%esi
    9270:	mov    -0x60(%ebp),%eax
    9273:	imul   (%ecx),%eax
    9276:	add    -0x64(%ebp),%eax
    9279:	mov    0x274(%ebx),%edx
    927f:	cmp    %edx,%eax
    9281:	jae    93dc <clio_build_heightmap+0x61c>
    9287:	mov    -0x48(%ebp),%esi
    928a:	mov    -0x24(%ebp),%edi
    928d:	mov    %eax,(%esi,%edi,1)
    9290:	mov    %esi,%edi
    9292:	mov    -0x64(%ebp),%esi
    9295:	inc    %esi
    9296:	mov    %esi,-0x74(%ebp)
    9299:	mov    -0x44(%ebp),%esi
    929c:	mov    %esi,%eax
    929e:	imul   (%ecx),%eax
    92a1:	add    -0x74(%ebp),%eax
    92a4:	add    -0x24(%ebp),%edi
    92a7:	cmp    %edx,%eax
    92a9:	mov    %esi,-0x30(%ebp)
    92ac:	jae    93ef <clio_build_heightmap+0x62f>
    92b2:	mov    %eax,0x4(%edi)
    92b5:	mov    -0x60(%ebp),%eax
    92b8:	imul   (%ecx),%eax
    92bb:	add    -0x74(%ebp),%eax
    92be:	cmp    %edx,%eax
    92c0:	jae    9404 <clio_build_heightmap+0x644>
    92c6:	mov    %eax,0x8(%edi)
    92c9:	mov    -0x48(%ebp),%eax
    92cc:	add    $0xc,%eax
    92cf:	mov    %eax,-0x70(%ebp)
    92d2:	mov    -0x60(%ebp),%eax
    92d5:	imul   (%ecx),%eax
    92d8:	add    -0x64(%ebp),%eax
    92db:	cmp    %edx,%eax
    92dd:	mov    %eax,-0x6c(%ebp)
    92e0:	jae    93dc <clio_build_heightmap+0x61c>
    92e6:	mov    -0x6c(%ebp),%edi
    92e9:	mov    -0x48(%ebp),%eax
    92ec:	mov    -0x24(%ebp),%esi
    92ef:	mov    %edi,0xc(%eax,%esi,1)
    92f3:	mov    -0x30(%ebp),%eax
    92f6:	imul   (%ecx),%eax
    92f9:	mov    -0x70(%ebp),%edi
    92fc:	add    -0x64(%ebp),%eax
    92ff:	add    %esi,%edi
    9301:	cmp    %edx,%eax
    9303:	jae    93fa <clio_build_heightmap+0x63a>
    9309:	mov    %eax,0x4(%edi)
    930c:	mov    -0x30(%ebp),%eax
    930f:	imul   (%ecx),%eax
    9312:	add    -0x74(%ebp),%eax
    9315:	cmp    %edx,%eax
    9317:	jae    9411 <clio_build_heightmap+0x651>
    931d:	mov    %eax,0x8(%edi)
    9320:	mov    -0x74(%ebp),%esi
    9323:	mov    0x4(%ecx),%edx
    9326:	mov    %esi,-0x64(%ebp)
    9329:	dec    %edx
    932a:	addl   $0x2,-0x20(%ebp)
    932e:	addl   $0x18,-0x54(%ebp)
    9332:	addl   $0x18,-0x48(%ebp)
    9336:	cmp    -0x64(%ebp),%edx
    9339:	ja     9270 <clio_build_heightmap+0x4b0>
    933f:	mov    (%ecx),%eax
    9341:	mov    -0x30(%ebp),%edi
    9344:	dec    %eax
    9345:	cmp    %edi,%eax
    9347:	mov    %edi,-0x60(%ebp)
    934a:	ja     9240 <clio_build_heightmap+0x480>
    9350:	push   %edi
    9351:	push   -0x20(%ebp)
    9354:	push   -0x3c(%ebp)
    9357:	lea    -0x951(%ebx),%ecx
    935d:	push   %ecx
    935e:	call   234c <printf@plt>
    9363:	pop    %ecx
    9364:	pop    %esi
    9365:	push   -0x1c(%ebp)
    9368:	push   -0x18(%ebp)
    936b:	call   24dc <clMeshAddPrimitiveSet@plt>
    9370:	pop    %eax
    9371:	pop    %edx
    9372:	push   -0x18(%ebp)
    9375:	push   -0x68(%ebp)
    9378:	call   22ac <clModelAddMesh@plt>
    937d:	pop    %esi
    937e:	pop    %edi
    937f:	push   -0x68(%ebp)
    9382:	push   0x8(%ebp)
    9385:	call   226c <clContextAddModel@plt>
    938a:	pop    %ecx
    938b:	push   -0x18(%ebp)
    938e:	call   21fc <cluMeshGenerateNormals@plt>
    9393:	pop    %eax
    9394:	pop    %edx
    9395:	push   -0x3c(%ebp)
    9398:	push   -0x38(%ebp)
    939b:	call   234c <printf@plt>
    93a0:	mov    -0x68(%ebp),%eax
    93a3:	lea    -0xc(%ebp),%esp
    93a6:	pop    %ebx
    93a7:	pop    %esi
    93a8:	pop    %edi
    93a9:	leave
    93aa:	ret
    93ab:	sub    $0x8,%esp
    93ae:	push   %eax
    93af:	push   %edi
    93b0:	push   -0x14(%ebp)
    93b3:	push   %edx
    93b4:	lea    -0x961(%ebx),%edi
    93ba:	push   %edi
    93bb:	lea    -0x83c(%ebx),%esi
    93c1:	push   %esi
    93c2:	call   234c <printf@plt>
    93c7:	add    $0x14,%esp
    93ca:	push   $0x1
    93cc:	call   243c <exit@plt>
    93d1:	sub    $0x8,%esp
    93d4:	push   %eax
    93d5:	push   %edx
    93d6:	push   -0x58(%ebp)
    93d9:	push   %ecx
    93da:	jmp    93b4 <clio_build_heightmap+0x5f4>
    93dc:	sub    $0x8,%esp
    93df:	push   %edx
    93e0:	push   %eax
    93e1:	push   -0x60(%ebp)
    93e4:	push   -0x64(%ebp)
    93e7:	push   -0x28(%ebp)
    93ea:	push   -0x2c(%ebp)
    93ed:	jmp    93c2 <clio_build_heightmap+0x602>
    93ef:	sub    $0x8,%esp
    93f2:	push   %edx
    93f3:	push   %eax
    93f4:	push   %esi
    93f5:	push   -0x74(%ebp)
    93f8:	jmp    93e7 <clio_build_heightmap+0x627>
    93fa:	sub    $0x8,%esp
    93fd:	push   %edx
    93fe:	push   %eax
    93ff:	push   -0x30(%ebp)
    9402:	jmp    93e4 <clio_build_heightmap+0x624>
    9404:	sub    $0x8,%esp
    9407:	push   %edx
    9408:	push   %eax
    9409:	push   -0x60(%ebp)
    940c:	push   -0x74(%ebp)
    940f:	jmp    93e7 <clio_build_heightmap+0x627>
    9411:	sub    $0x8,%esp
    9414:	push   %edx
    9415:	push   %eax
    9416:	push   -0x30(%ebp)
    9419:	push   -0x74(%ebp)
    941c:	jmp    93e7 <clio_build_heightmap+0x627>
    941e:	nop
    941f:	nop

00009420 <clio_load_PNG>:
    9420:	push   %ebp
    9421:	mov    %esp,%ebp
    9423:	push   %edi
    9424:	push   %esi
    9425:	push   %ebx
    9426:	call   942b <clio_load_PNG+0xb>
    942b:	pop    %ebx
    942c:	add    $0x2cb5,%ebx
    9432:	sub    $0x44,%esp
    9435:	lea    -0x1d4a(%ebx),%eax
    943b:	push   %eax
    943c:	mov    0xc(%ebp),%edi
    943f:	push   %edi
    9440:	call   251c <fopen@plt>
    9445:	add    $0x10,%esp
    9448:	test   %eax,%eax
    944a:	mov    %eax,-0x2c(%ebp)
    944d:	je     9534 <clio_load_PNG+0x114>
    9453:	sub    $0xc,%esp
    9456:	push   $0x8
    9458:	call   20cc <malloc@plt>
    945d:	push   -0x2c(%ebp)
    9460:	push   $0x8
    9462:	push   $0x1
    9464:	push   %eax
    9465:	mov    %eax,%esi
    9467:	call   210c <fread@plt>
    946c:	add    $0x1c,%esp
    946f:	push   $0x8
    9471:	push   $0x0
    9473:	push   %esi
    9474:	call   1f2c <png_sig_cmp@plt>
    9479:	test   %eax,%eax
    947b:	sete   -0x39(%ebp)
    947f:	mov    %esi,(%esp)
    9482:	call   24ac <free@plt>
    9487:	add    $0x10,%esp
    948a:	cmpb   $0x0,-0x39(%ebp)
    948e:	je     94cc <clio_load_PNG+0xac>
    9490:	push   $0x0
    9492:	push   $0x0
    9494:	push   $0x0
    9496:	lea    -0x7c0(%ebx),%edi
    949c:	push   %edi
    949d:	call   1f4c <png_create_read_struct@plt>
    94a2:	add    $0x10,%esp
    94a5:	test   %eax,%eax
    94a7:	mov    %eax,-0x10(%ebp)
    94aa:	jne    94e0 <clio_load_PNG+0xc0>
    94ac:	lea    -0x7ec(%ebx),%eax
    94b2:	sub    $0x8,%esp
    94b5:	push   %eax
    94b6:	lea    -0x7b8(%ebx),%eax
    94bc:	push   %eax
    94bd:	call   234c <printf@plt>
    94c2:	lea    -0xc(%ebp),%esp
    94c5:	pop    %ebx
    94c6:	pop    %esi
    94c7:	pop    %edi
    94c8:	leave
    94c9:	ret
    94ca:	mov    %esi,%esi
    94cc:	push   %eax
    94cd:	push   %edi
    94ce:	lea    -0x7ec(%ebx),%ecx
    94d4:	push   %ecx
    94d5:	lea    -0x784(%ebx),%eax
    94db:	jmp    94bc <clio_load_PNG+0x9c>
    94dd:	lea    0x0(%esi),%esi
    94e0:	sub    $0xc,%esp
    94e3:	push   %eax
    94e4:	call   24ec <png_create_info_struct@plt>
    94e9:	add    $0x10,%esp
    94ec:	test   %eax,%eax
    94ee:	mov    %eax,-0x14(%ebp)
    94f1:	je     952c <clio_load_PNG+0x10c>
    94f3:	sub    $0xc,%esp
    94f6:	push   -0x10(%ebp)
    94f9:	call   24ec <png_create_info_struct@plt>
    94fe:	add    $0x10,%esp
    9501:	test   %eax,%eax
    9503:	mov    %eax,-0x28(%ebp)
    9506:	jne    9548 <clio_load_PNG+0x128>
    9508:	push   %ecx
    9509:	push   $0x0
    950b:	lea    -0x14(%ebp),%edx
    950e:	push   %edx
    950f:	lea    -0x10(%ebp),%ecx
    9512:	push   %ecx
    9513:	call   246c <png_destroy_read_struct@plt>
    9518:	pop    %eax
    9519:	pop    %edx
    951a:	lea    -0x7ec(%ebx),%esi
    9520:	push   %esi
    9521:	lea    -0x75c(%ebx),%eax
    9527:	jmp    94bc <clio_load_PNG+0x9c>
    9529:	lea    0x0(%esi),%esi
    952c:	push   %esi
    952d:	push   $0x0
    952f:	push   $0x0
    9531:	jmp    950f <clio_load_PNG+0xef>
    9533:	nop
    9534:	push   %eax
    9535:	push   %edi
    9536:	lea    -0x7ec(%ebx),%edx
    953c:	push   %edx
    953d:	lea    -0x718(%ebx),%eax
    9543:	jmp    94bc <clio_load_PNG+0x9c>
    9548:	sub    $0xc,%esp
    954b:	push   -0x10(%ebp)
    954e:	call   252c <_setjmp@plt>
    9553:	add    $0x10,%esp
    9556:	test   %eax,%eax
    9558:	jne    95ff <clio_load_PNG+0x1df>
    955e:	sub    $0x8,%esp
    9561:	push   -0x2c(%ebp)
    9564:	push   -0x10(%ebp)
    9567:	call   25ec <png_init_io@plt>
    956c:	pop    %ecx
    956d:	pop    %esi
    956e:	push   $0x8
    9570:	push   -0x10(%ebp)
    9573:	call   1f6c <png_set_sig_bytes@plt>
    9578:	push   $0x0
    957a:	push   $0x0
    957c:	push   -0x14(%ebp)
    957f:	push   -0x10(%ebp)
    9582:	call   20dc <png_read_png@plt>
    9587:	add    $0x14,%esp
    958a:	push   $0x0
    958c:	push   $0x0
    958e:	push   $0x0
    9590:	lea    -0x18(%ebp),%esi
    9593:	push   %esi
    9594:	lea    -0x1c(%ebp),%ecx
    9597:	push   %ecx
    9598:	lea    -0x20(%ebp),%edx
    959b:	push   %edx
    959c:	lea    -0x24(%ebp),%eax
    959f:	push   %eax
    95a0:	push   -0x14(%ebp)
    95a3:	push   -0x10(%ebp)
    95a6:	call   22cc <png_get_IHDR@plt>
    95ab:	add    $0x28,%esp
    95ae:	push   -0x14(%ebp)
    95b1:	mov    -0x20(%ebp),%edi
    95b4:	push   -0x10(%ebp)
    95b7:	mov    -0x24(%ebp),%esi
    95ba:	mov    %edi,-0x30(%ebp)
    95bd:	call   1eac <png_get_rowbytes@plt>
    95c2:	mov    %eax,-0x34(%ebp)
    95c5:	pop    %eax
    95c6:	pop    %edx
    95c7:	push   -0x14(%ebp)
    95ca:	push   -0x10(%ebp)
    95cd:	call   21ec <png_get_rows@plt>
    95d2:	pop    %edi
    95d3:	push   0x8(%ebp)
    95d6:	mov    %eax,-0x38(%ebp)
    95d9:	call   1fcc <clClearImage@plt>
    95de:	mov    0x8(%ebp),%ecx
    95e1:	mov    -0x18(%ebp),%eax
    95e4:	mov    %esi,(%ecx)
    95e6:	add    $0x10,%esp
    95e9:	mov    -0x30(%ebp),%esi
    95ec:	cmp    $0x6,%eax
    95ef:	mov    %esi,0x4(%ecx)
    95f2:	ja     9645 <.L9>
    95f4:	mov    -0x7dc(%ebx,%eax,4),%edi
    95fb:	add    %ebx,%edi
    95fd:	jmp    *%edi
    95ff:	push   %eax
    9600:	push   $0x0
    9602:	lea    -0x14(%ebp),%edx
    9605:	push   %edx
    9606:	lea    -0x10(%ebp),%eax
    9609:	push   %eax
    960a:	call   246c <png_destroy_read_struct@plt>
    960f:	pop    %eax
    9610:	push   -0x2c(%ebp)
    9613:	call   23ac <fclose@plt>
    9618:	pop    %edi
    9619:	pop    %eax
    961a:	lea    -0x7ec(%ebx),%edi
    9620:	push   %edi
    9621:	lea    -0x6f0(%ebx),%eax
    9627:	jmp    94bc <clio_load_PNG+0x9c>

0000962c <.L11>:
    962c:	sub    $0x8,%esp
    962f:	lea    -0x7ec(%ebx),%edx
    9635:	push   %edx
    9636:	lea    -0x6b4(%ebx),%eax
    963c:	push   %eax
    963d:	call   234c <printf@plt>
    9642:	add    $0x10,%esp

00009645 <.L9>:
    9645:	mov    -0x1c(%ebp),%eax
    9648:	cmp    $0x10,%eax
    964b:	je     971d <.L13+0x81>
    9651:	ja     96a8 <.L13+0xc>
    9653:	cmp    $0x8,%eax
    9656:	je     9729 <.L13+0x8d>
    965c:	push   %esi
    965d:	push   -0x1c(%ebp)
    9660:	lea    -0x7ec(%ebx),%esi
    9666:	push   %esi
    9667:	lea    -0x66c(%ebx),%eax
    966d:	jmp    94bc <clio_load_PNG+0x9c>

00009672 <.L10>:
    9672:	mov    0x8(%ebp),%eax
    9675:	movl   $0x1909,0x8(%eax)
    967c:	jmp    9645 <.L9>

0000967e <.L14>:
    967e:	mov    0x8(%ebp),%edi
    9681:	movl   $0x1908,0x8(%edi)
    9688:	jmp    9645 <.L9>

0000968a <.L12>:
    968a:	sub    $0x8,%esp
    968d:	lea    -0x7ec(%ebx),%ecx
    9693:	push   %ecx
    9694:	lea    -0x630(%ebx),%eax
    969a:	jmp    963c <.L11+0x10>

0000969c <.L13>:
    969c:	mov    0x8(%ebp),%esi
    969f:	movl   $0x1907,0x8(%esi)
    96a6:	jmp    9645 <.L9>
    96a8:	cmp    $0x20,%eax
    96ab:	jne    965c <.L9+0x17>
    96ad:	mov    0x8(%ebp),%ecx
    96b0:	movl   $0x1404,0xc(%ecx)
    96b7:	mov    -0x34(%ebp),%eax
    96ba:	sub    $0xc,%esp
    96bd:	imul   -0x30(%ebp),%eax
    96c1:	push   %eax
    96c2:	xor    %esi,%esi
    96c4:	call   20cc <malloc@plt>
    96c9:	mov    0x8(%ebp),%edi
    96cc:	add    $0x10,%esp
    96cf:	cmp    -0x30(%ebp),%esi
    96d2:	mov    %eax,0x10(%edi)
    96d5:	jae    96fd <.L13+0x61>
    96d7:	xor    %edi,%edi
    96d9:	mov    0x8(%ebp),%ecx
    96dc:	mov    0x10(%ecx),%eax
    96df:	push   %ecx
    96e0:	push   -0x34(%ebp)
    96e3:	mov    -0x38(%ebp),%edx
    96e6:	add    %edi,%eax
    96e8:	push   (%edx,%esi,4)
    96eb:	push   %eax
    96ec:	inc    %esi
    96ed:	call   237c <memcpy@plt>
    96f2:	add    $0x10,%esp
    96f5:	add    -0x34(%ebp),%edi
    96f8:	cmp    -0x30(%ebp),%esi
    96fb:	jb     96d9 <.L13+0x3d>
    96fd:	lea    -0x28(%ebp),%eax
    9700:	push   %edx
    9701:	push   %eax
    9702:	lea    -0x14(%ebp),%edi
    9705:	push   %edi
    9706:	lea    -0x10(%ebp),%esi
    9709:	push   %esi
    970a:	call   246c <png_destroy_read_struct@plt>
    970f:	pop    %eax
    9710:	push   -0x2c(%ebp)
    9713:	call   23ac <fclose@plt>
    9718:	jmp    94c2 <clio_load_PNG+0xa2>
    971d:	mov    0x8(%ebp),%edx
    9720:	movl   $0x1402,0xc(%edx)
    9727:	jmp    96b7 <.L13+0x1b>
    9729:	mov    0x8(%ebp),%eax
    972c:	movl   $0x1401,0xc(%eax)
    9733:	jmp    96b7 <.L13+0x1b>
    9735:	nop
    9736:	nop
    9737:	nop

00009738 <clio_load_JPEG>:
    9738:	push   %ebp
    9739:	mov    %esp,%ebp
    973b:	push   %edi
    973c:	push   %esi
    973d:	push   %ebx
    973e:	sub    $0x290,%esp
    9744:	call   9749 <clio_load_JPEG+0x11>
    9749:	pop    %ebx
    974a:	add    $0x2997,%ebx
    9750:	push   0xc(%ebp)
    9753:	lea    -0x5ed(%ebx),%ecx
    9759:	mov    %ecx,-0x288(%ebp)
    975f:	lea    -0xf4a(%ebx),%edx
    9765:	push   %ecx
    9766:	push   %edx
    9767:	call   234c <printf@plt>
    976c:	pop    %eax
    976d:	pop    %edx
    976e:	lea    -0x1d4a(%ebx),%eax
    9774:	push   %eax
    9775:	push   0xc(%ebp)
    9778:	call   251c <fopen@plt>
    977d:	add    $0x10,%esp
    9780:	test   %eax,%eax
    9782:	mov    %eax,-0x27c(%ebp)
    9788:	je     999f <clio_load_JPEG+0x267>
    978e:	lea    -0x278(%ebp),%ecx
    9794:	sub    $0xc,%esp
    9797:	push   %ecx
    9798:	call   217c <jpeg_std_error@plt>
    979d:	mov    %eax,-0x1e8(%ebp)
    97a3:	pop    %edi
    97a4:	pop    %eax
    97a5:	lea    -0x5de(%ebx),%edx
    97ab:	push   -0x288(%ebp)
    97b1:	push   %edx
    97b2:	call   234c <printf@plt>
    97b7:	add    $0xc,%esp
    97ba:	push   $0x1d0
    97bf:	push   $0x3e
    97c1:	lea    -0x1e8(%ebp),%eax
    97c7:	mov    %eax,-0x28c(%ebp)
    97cd:	push   %eax
    97ce:	call   218c <jpeg_CreateDecompress@plt>
    97d3:	pop    %ecx
    97d4:	pop    %esi
    97d5:	push   -0x288(%ebp)
    97db:	lea    -0x5c2(%ebx),%edi
    97e1:	push   %edi
    97e2:	call   234c <printf@plt>
    97e7:	pop    %eax
    97e8:	pop    %edx
    97e9:	push   -0x27c(%ebp)
    97ef:	push   -0x28c(%ebp)
    97f5:	call   231c <jpeg_stdio_src@plt>
    97fa:	pop    %edi
    97fb:	pop    %eax
    97fc:	push   -0x288(%ebp)
    9802:	lea    -0x5a6(%ebx),%esi
    9808:	push   %esi
    9809:	call   234c <printf@plt>
    980e:	pop    %ecx
    980f:	pop    %esi
    9810:	push   $0x1
    9812:	push   -0x28c(%ebp)
    9818:	call   22bc <jpeg_read_header@plt>
    981d:	pop    %eax
    981e:	pop    %edx
    981f:	lea    -0x592(%ebx),%ecx
    9825:	push   -0x288(%ebp)
    982b:	push   %ecx
    982c:	call   234c <printf@plt>
    9831:	pop    %edi
    9832:	push   -0x28c(%ebp)
    9838:	call   205c <jpeg_start_decompress@plt>
    983d:	mov    -0x178(%ebp),%eax
    9843:	mov    %eax,%edx
    9845:	imul   -0x16c(%ebp),%edx
    984c:	add    $0xc,%esp
    984f:	mov    %edx,-0x284(%ebp)
    9855:	push   %eax
    9856:	push   -0x288(%ebp)
    985c:	lea    -0x577(%ebx),%edi
    9862:	push   %edi
    9863:	call   234c <printf@plt>
    9868:	mov    0x8(%ebp),%ecx
    986b:	mov    -0x178(%ebp),%esi
    9871:	mov    %esi,(%ecx)
    9873:	add    $0xc,%esp
    9876:	push   -0x174(%ebp)
    987c:	push   -0x288(%ebp)
    9882:	lea    -0x55d(%ebx),%eax
    9888:	push   %eax
    9889:	call   234c <printf@plt>
    988e:	mov    -0x174(%ebp),%edx
    9894:	mov    0x8(%ebp),%edi
    9897:	add    $0xc,%esp
    989a:	mov    %edx,0x4(%edi)
    989d:	push   -0x16c(%ebp)
    98a3:	push   -0x288(%ebp)
    98a9:	lea    -0x534(%ebx),%esi
    98af:	push   %esi
    98b0:	call   234c <printf@plt>
    98b5:	mov    0x8(%ebp),%ecx
    98b8:	movl   $0x1907,0x8(%ecx)
    98bf:	movl   $0x1401,0xc(%ecx)
    98c6:	mov    -0x284(%ebp),%eax
    98cc:	imul   -0x174(%ebp),%eax
    98d3:	mov    %eax,(%esp)
    98d6:	call   20cc <malloc@plt>
    98db:	mov    0x8(%ebp),%edx
    98de:	mov    %eax,0x10(%edx)
    98e1:	push   $0x1
    98e3:	push   -0x284(%ebp)
    98e9:	push   $0x1
    98eb:	push   -0x28c(%ebp)
    98f1:	mov    -0x1e4(%ebp),%edi
    98f7:	call   *0x8(%edi)
    98fa:	mov    -0x174(%ebp),%esi
    9900:	xor    %edi,%edi
    9902:	add    $0x20,%esp
    9905:	test   %esi,%esi
    9907:	mov    %eax,-0x280(%ebp)
    990d:	je     9959 <clio_load_JPEG+0x221>
    990f:	xor    %esi,%esi
    9911:	lea    0x0(%esi),%esi
    9914:	push   %ecx
    9915:	push   $0x1
    9917:	push   -0x280(%ebp)
    991d:	push   -0x28c(%ebp)
    9923:	call   1e8c <jpeg_read_scanlines@plt>
    9928:	add    $0xc,%esp
    992b:	mov    0x8(%ebp),%ecx
    992e:	mov    0x10(%ecx),%eax
    9931:	push   -0x284(%ebp)
    9937:	mov    -0x280(%ebp),%edx
    993d:	add    %esi,%eax
    993f:	push   (%edx)
    9941:	push   %eax
    9942:	inc    %edi
    9943:	call   237c <memcpy@plt>
    9948:	add    $0x10,%esp
    994b:	add    -0x284(%ebp),%esi
    9951:	cmp    %edi,-0x174(%ebp)
    9957:	ja     9914 <clio_load_JPEG+0x1dc>
    9959:	sub    $0xc,%esp
    995c:	push   -0x28c(%ebp)
    9962:	call   22ec <jpeg_finish_decompress@plt>
    9967:	pop    %edx
    9968:	push   -0x28c(%ebp)
    996e:	call   216c <jpeg_destroy_decompress@plt>
    9973:	pop    %eax
    9974:	push   -0x27c(%ebp)
    997a:	call   23ac <fclose@plt>
    997f:	add    $0xc,%esp
    9982:	push   0xc(%ebp)
    9985:	push   -0x288(%ebp)
    998b:	lea    -0x542(%ebx),%eax
    9991:	push   %eax
    9992:	call   234c <printf@plt>
    9997:	lea    -0xc(%ebp),%esp
    999a:	pop    %ebx
    999b:	pop    %esi
    999c:	pop    %edi
    999d:	leave
    999e:	ret
    999f:	push   %eax
    99a0:	push   0xc(%ebp)
    99a3:	push   -0x288(%ebp)
    99a9:	lea    -0x718(%ebx),%eax
    99af:	push   %eax
    99b0:	call   234c <printf@plt>
    99b5:	lea    -0xc(%ebp),%esp
    99b8:	pop    %ebx
    99b9:	pop    %esi
    99ba:	pop    %edi
    99bb:	leave
    99bc:	ret
    99bd:	nop
    99be:	nop
    99bf:	nop

000099c0 <get_packet_type>:
    99c0:	push   %ebp
    99c1:	mov    %esp,%ebp
    99c3:	mov    0x8(%ebp),%eax
    99c6:	movsbl (%eax),%eax
    99c9:	shr    $0x1f,%eax
    99cc:	leave
    99cd:	ret
    99ce:	mov    %esi,%esi

000099d0 <decode_rle_packet>:
    99d0:	push   %ebp
    99d1:	mov    %esp,%ebp
    99d3:	push   %edi
    99d4:	push   %esi
    99d5:	push   %ebx
    99d6:	sub    $0xc,%esp
    99d9:	mov    0x8(%ebp),%ecx
    99dc:	movzbl (%ecx),%edx
    99df:	call   99e4 <decode_rle_packet+0x14>
    99e4:	pop    %ebx
    99e5:	add    $0x26fc,%ebx
    99eb:	push   0xc(%ebp)
    99ee:	push   0x29c(%ebx)
    99f4:	push   $0x1
    99f6:	lea    -0x10(%ebp),%eax
    99f9:	sub    $0x7f,%edx
    99fc:	push   %eax
    99fd:	mov    0x10(%ebp),%esi
    9a00:	mov    %edx,-0x18(%ebp)
    9a03:	mov    %eax,-0x14(%ebp)
    9a06:	call   210c <fread@plt>
    9a0b:	xor    %ecx,%ecx
    9a0d:	add    $0x10,%esp
    9a10:	jmp    9a59 <decode_rle_packet+0x89>
    9a12:	mov    %esi,%esi
    9a14:	mov    0x298(%ebx),%edi
    9a1a:	add    %ecx,%edi
    9a1c:	imul   0x29c(%ebx),%edi
    9a23:	mov    -0x10(%ebp),%al
    9a26:	mov    %al,0x2(%edi,%esi,1)
    9a2a:	mov    0x298(%ebx),%eax
    9a30:	mov    -0x14(%ebp),%edi
    9a33:	add    %ecx,%eax
    9a35:	imul   0x29c(%ebx),%eax
    9a3c:	mov    0x1(%edi),%dl
    9a3f:	mov    %dl,0x1(%eax,%esi,1)
    9a43:	mov    0x298(%ebx),%eax
    9a49:	add    %ecx,%eax
    9a4b:	imul   0x29c(%ebx),%eax
    9a52:	mov    0x2(%edi),%dl
    9a55:	mov    %dl,(%eax,%esi,1)
    9a58:	inc    %ecx
    9a59:	cmp    -0x18(%ebp),%ecx
    9a5c:	jb     9a14 <decode_rle_packet+0x44>
    9a5e:	mov    -0x18(%ebp),%esi
    9a61:	add    %esi,0x298(%ebx)
    9a67:	lea    -0xc(%ebp),%esp
    9a6a:	pop    %ebx
    9a6b:	pop    %esi
    9a6c:	pop    %edi
    9a6d:	leave
    9a6e:	ret
    9a6f:	nop

00009a70 <decode_raw_packet>:
    9a70:	push   %ebp
    9a71:	mov    %esp,%ebp
    9a73:	push   %edi
    9a74:	push   %esi
    9a75:	push   %ebx
    9a76:	sub    $0xc,%esp
    9a79:	mov    0x8(%ebp),%edx
    9a7c:	movzbl (%edx),%eax
    9a7f:	inc    %eax
    9a80:	xor    %esi,%esi
    9a82:	call   9a87 <decode_raw_packet+0x17>
    9a87:	pop    %ebx
    9a88:	add    $0x2659,%ebx
    9a8e:	cmp    %eax,%esi
    9a90:	mov    0x10(%ebp),%edi
    9a93:	mov    %eax,-0x14(%ebp)
    9a96:	jae    9afe <decode_raw_packet+0x8e>
    9a98:	lea    -0x10(%ebp),%ecx
    9a9b:	mov    %ecx,-0x18(%ebp)
    9a9e:	mov    %esi,%esi
    9aa0:	push   0xc(%ebp)
    9aa3:	push   0x29c(%ebx)
    9aa9:	push   $0x1
    9aab:	push   %ecx
    9aac:	call   210c <fread@plt>
    9ab1:	mov    0x298(%ebx),%ecx
    9ab7:	add    %esi,%ecx
    9ab9:	imul   0x29c(%ebx),%ecx
    9ac0:	mov    -0x10(%ebp),%al
    9ac3:	mov    %al,0x2(%ecx,%edi,1)
    9ac7:	mov    0x298(%ebx),%eax
    9acd:	add    %esi,%eax
    9acf:	imul   0x29c(%ebx),%eax
    9ad6:	mov    -0xf(%ebp),%dl
    9ad9:	mov    -0x18(%ebp),%ecx
    9adc:	mov    %dl,0x1(%eax,%edi,1)
    9ae0:	mov    0x298(%ebx),%eax
    9ae6:	add    %esi,%eax
    9ae8:	imul   0x29c(%ebx),%eax
    9aef:	mov    -0xe(%ebp),%dl
    9af2:	mov    %dl,(%eax,%edi,1)
    9af5:	inc    %esi
    9af6:	add    $0x10,%esp
    9af9:	cmp    -0x14(%ebp),%esi
    9afc:	jb     9aa0 <decode_raw_packet+0x30>
    9afe:	mov    -0x14(%ebp),%esi
    9b01:	add    %esi,0x298(%ebx)
    9b07:	lea    -0xc(%ebp),%esp
    9b0a:	pop    %ebx
    9b0b:	pop    %esi
    9b0c:	pop    %edi
    9b0d:	leave
    9b0e:	ret
    9b0f:	nop

00009b10 <read_packet>:
    9b10:	push   %ebp
    9b11:	mov    %esp,%ebp
    9b13:	push   %edi
    9b14:	push   %esi
    9b15:	push   %ebx
    9b16:	sub    $0xc,%esp
    9b19:	mov    0x8(%ebp),%edi
    9b1c:	push   %edi
    9b1d:	push   $0x1
    9b1f:	push   $0x1
    9b21:	lea    -0xd(%ebp),%esi
    9b24:	call   9b29 <read_packet+0x19>
    9b29:	pop    %ebx
    9b2a:	add    $0x25b7,%ebx
    9b30:	push   %esi
    9b31:	call   210c <fread@plt>
    9b36:	incl   0x294(%ebx)
    9b3c:	mov    %esi,(%esp)
    9b3f:	call   241c <get_packet_type@plt>
    9b44:	add    $0x10,%esp
    9b47:	test   %eax,%eax
    9b49:	je     9b64 <read_packet+0x54>
    9b4b:	dec    %eax
    9b4c:	jne    9b7a <read_packet+0x6a>
    9b4e:	push   %edx
    9b4f:	push   0xc(%ebp)
    9b52:	push   %edi
    9b53:	push   %esi
    9b54:	call   1f0c <decode_rle_packet@plt>
    9b59:	add    $0x10,%esp
    9b5c:	lea    -0xc(%ebp),%esp
    9b5f:	pop    %ebx
    9b60:	pop    %esi
    9b61:	pop    %edi
    9b62:	leave
    9b63:	ret
    9b64:	push   %eax
    9b65:	push   0xc(%ebp)
    9b68:	push   %edi
    9b69:	push   %esi
    9b6a:	call   1ebc <decode_raw_packet@plt>
    9b6f:	add    $0x10,%esp
    9b72:	lea    -0xc(%ebp),%esp
    9b75:	pop    %ebx
    9b76:	pop    %esi
    9b77:	pop    %edi
    9b78:	leave
    9b79:	ret
    9b7a:	sub    $0x8,%esp
    9b7d:	lea    -0x512(%ebx),%edx
    9b83:	push   %edx
    9b84:	lea    -0x4f8(%ebx),%eax
    9b8a:	push   %eax
    9b8b:	call   234c <printf@plt>
    9b90:	movl   $0x1,(%esp)
    9b97:	call   243c <exit@plt>

00009b9c <clio_load_TGA>:
    9b9c:	push   %ebp
    9b9d:	mov    %esp,%ebp
    9b9f:	push   %edi
    9ba0:	push   %esi
    9ba1:	push   %ebx
    9ba2:	sub    $0x38,%esp
    9ba5:	call   9baa <clio_load_TGA+0xe>
    9baa:	pop    %ebx
    9bab:	add    $0x2536,%ebx
    9bb1:	mov    0x8(%ebp),%edi
    9bb4:	push   $0x10000
    9bb9:	call   1dfc <clIsEnabled@plt>
    9bbe:	add    $0x10,%esp
    9bc1:	lea    -0x506(%ebx),%edx
    9bc7:	test   %al,%al
    9bc9:	mov    %edx,-0x34(%ebp)
    9bcc:	jne    9dca <clio_load_TGA+0x22e>
    9bd2:	sub    $0xc,%esp
    9bd5:	movl   $0x0,0x294(%ebx)
    9bdf:	movl   $0x0,0x298(%ebx)
    9be9:	push   %edi
    9bea:	call   1fcc <clClearImage@plt>
    9bef:	pop    %eax
    9bf0:	pop    %edx
    9bf1:	lea    -0x1d4a(%ebx),%edx
    9bf7:	push   %edx
    9bf8:	push   0xc(%ebp)
    9bfb:	call   251c <fopen@plt>
    9c00:	add    $0x10,%esp
    9c03:	test   %eax,%eax
    9c05:	mov    %eax,%esi
    9c07:	je     9e17 <clio_load_TGA+0x27b>
    9c0d:	push   %eax
    9c0e:	push   $0x3
    9c10:	lea    -0x28(%ebp),%ecx
    9c13:	push   $0x1
    9c15:	push   %ecx
    9c16:	call   210c <fread@plt>
    9c1b:	add    $0xc,%esp
    9c1e:	push   $0x0
    9c20:	push   $0xc
    9c22:	push   %esi
    9c23:	call   220c <fseek@plt>
    9c28:	pop    %ecx
    9c29:	pop    %eax
    9c2a:	lea    -0x2a(%ebp),%edx
    9c2d:	push   %edx
    9c2e:	push   %esi
    9c2f:	call   236c <clio_get_16_bits_little_endian@plt>
    9c34:	pop    %eax
    9c35:	pop    %edx
    9c36:	lea    -0x2c(%ebp),%eax
    9c39:	push   %eax
    9c3a:	push   %esi
    9c3b:	call   236c <clio_get_16_bits_little_endian@plt>
    9c40:	add    $0xc,%esp
    9c43:	movzwl -0x2a(%ebp),%ecx
    9c47:	push   %ecx
    9c48:	lea    -0x4dc(%ebx),%edx
    9c4e:	push   -0x34(%ebp)
    9c51:	push   %edx
    9c52:	call   234c <printf@plt>
    9c57:	add    $0xc,%esp
    9c5a:	movzwl -0x2c(%ebp),%eax
    9c5e:	push   %eax
    9c5f:	push   -0x34(%ebp)
    9c62:	lea    -0x4c9(%ebx),%ecx
    9c68:	push   %ecx
    9c69:	call   234c <printf@plt>
    9c6e:	push   %esi
    9c6f:	push   $0x1
    9c71:	lea    -0x2d(%ebp),%edx
    9c74:	push   $0x1
    9c76:	push   %edx
    9c77:	call   210c <fread@plt>
    9c7c:	add    $0x18,%esp
    9c7f:	push   -0x34(%ebp)
    9c82:	lea    -0x4b5(%ebx),%eax
    9c88:	push   %eax
    9c89:	call   234c <printf@plt>
    9c8e:	movsbl -0x2d(%ebp),%ecx
    9c92:	mov    %ecx,(%esp)
    9c95:	call   20bc <clio_print_byte@plt>
    9c9a:	movl   $0xa,(%esp)
    9ca1:	call   202c <putchar@plt>
    9ca6:	mov    -0x2d(%ebp),%dl
    9ca9:	shr    $0x3,%dl
    9cac:	add    $0xc,%esp
    9caf:	movzbl %dl,%eax
    9cb2:	mov    %eax,0x29c(%ebx)
    9cb8:	push   %eax
    9cb9:	push   -0x34(%ebp)
    9cbc:	lea    -0x4a7(%ebx),%ecx
    9cc2:	push   %ecx
    9cc3:	call   234c <printf@plt>
    9cc8:	push   %esi
    9cc9:	push   $0x1
    9ccb:	lea    -0x2e(%ebp),%edx
    9cce:	push   $0x1
    9cd0:	push   %edx
    9cd1:	call   210c <fread@plt>
    9cd6:	add    $0x18,%esp
    9cd9:	push   -0x34(%ebp)
    9cdc:	lea    -0x48a(%ebx),%eax
    9ce2:	push   %eax
    9ce3:	call   234c <printf@plt>
    9ce8:	movsbl -0x2e(%ebp),%ecx
    9cec:	mov    %ecx,(%esp)
    9cef:	call   20bc <clio_print_byte@plt>
    9cf4:	movl   $0xa,(%esp)
    9cfb:	call   202c <putchar@plt>
    9d00:	mov    -0x2a(%ebp),%cx
    9d04:	movzwl %cx,%edx
    9d07:	mov    %edx,(%edi)
    9d09:	mov    -0x2c(%ebp),%edx
    9d0c:	movzwl %dx,%eax
    9d0f:	mov    %eax,0x4(%edi)
    9d12:	mov    0x29c(%ebx),%eax
    9d18:	add    $0x10,%esp
    9d1b:	cmp    $0x3,%eax
    9d1e:	je     9dff <clio_load_TGA+0x263>
    9d24:	cmp    $0x4,%eax
    9d27:	je     9e0b <clio_load_TGA+0x26f>
    9d2d:	push   %ecx
    9d2e:	push   %eax
    9d2f:	push   -0x34(%ebp)
    9d32:	lea    -0x474(%ebx),%eax
    9d38:	push   %eax
    9d39:	call   234c <printf@plt>
    9d3e:	add    $0x10,%esp
    9d41:	mov    -0x2a(%ebp),%cx
    9d45:	mov    -0x2c(%ebp),%edx
    9d48:	sub    $0x8,%esp
    9d4b:	movzwl %cx,%eax
    9d4e:	movzwl %dx,%edx
    9d51:	movl   $0x1401,0xc(%edi)
    9d58:	imul   %edx,%eax
    9d5b:	push   $0x1
    9d5d:	imul   0x29c(%ebx),%eax
    9d64:	push   %eax
    9d65:	call   245c <calloc@plt>
    9d6a:	mov    %eax,0x10(%edi)
    9d6d:	movzwl -0x2a(%ebp),%ecx
    9d71:	movzwl -0x2c(%ebp),%eax
    9d75:	imul   %eax,%ecx
    9d78:	add    $0x10,%esp
    9d7b:	cmp    0x298(%ebx),%ecx
    9d81:	jbe    9da6 <clio_load_TGA+0x20a>
    9d83:	nop
    9d84:	sub    $0x8,%esp
    9d87:	push   0x10(%edi)
    9d8a:	push   %esi
    9d8b:	call   1f7c <read_packet@plt>
    9d90:	add    $0x10,%esp
    9d93:	movzwl -0x2a(%ebp),%ecx
    9d97:	movzwl -0x2c(%ebp),%eax
    9d9b:	imul   %eax,%ecx
    9d9e:	cmp    0x298(%ebx),%ecx
    9da4:	ja     9d84 <clio_load_TGA+0x1e8>
    9da6:	sub    $0xc,%esp
    9da9:	push   %esi
    9daa:	call   23ac <fclose@plt>
    9daf:	movl   $0x10000,(%esp)
    9db6:	call   1dfc <clIsEnabled@plt>
    9dbb:	add    $0x10,%esp
    9dbe:	test   %al,%al
    9dc0:	jne    9de2 <clio_load_TGA+0x246>
    9dc2:	lea    -0xc(%ebp),%esp
    9dc5:	pop    %ebx
    9dc6:	pop    %esi
    9dc7:	pop    %edi
    9dc8:	leave
    9dc9:	ret
    9dca:	sub    $0x8,%esp
    9dcd:	push   %edx
    9dce:	lea    -0xce2(%ebx),%eax
    9dd4:	push   %eax
    9dd5:	call   234c <printf@plt>
    9dda:	add    $0x10,%esp
    9ddd:	jmp    9bd2 <clio_load_TGA+0x36>
    9de2:	sub    $0x8,%esp
    9de5:	push   -0x34(%ebp)
    9de8:	lea    -0xcd4(%ebx),%edi
    9dee:	push   %edi
    9def:	call   234c <printf@plt>
    9df4:	add    $0x10,%esp
    9df7:	lea    -0xc(%ebp),%esp
    9dfa:	pop    %ebx
    9dfb:	pop    %esi
    9dfc:	pop    %edi
    9dfd:	leave
    9dfe:	ret
    9dff:	movl   $0x1907,0x8(%edi)
    9e06:	jmp    9d48 <clio_load_TGA+0x1ac>
    9e0b:	movl   $0x1908,0x8(%edi)
    9e12:	jmp    9d48 <clio_load_TGA+0x1ac>
    9e17:	push   %eax
    9e18:	push   0xc(%ebp)
    9e1b:	push   -0x34(%ebp)
    9e1e:	lea    -0x718(%ebx),%esi
    9e24:	push   %esi
    9e25:	call   234c <printf@plt>
    9e2a:	lea    -0xc(%ebp),%esp
    9e2d:	pop    %ebx
    9e2e:	pop    %esi
    9e2f:	pop    %edi
    9e30:	leave
    9e31:	ret
    9e32:	nop
    9e33:	nop

00009e34 <__do_global_ctors_aux>:
    9e34:	push   %ebp
    9e35:	mov    %esp,%ebp
    9e37:	push   %esi
    9e38:	push   %ebx
    9e39:	call   9e3e <__do_global_ctors_aux+0xa>
    9e3e:	pop    %ebx
    9e3f:	add    $0x22a2,%ebx
    9e45:	lea    -0xdc(%ebx),%eax
    9e4b:	lea    -0x4(%eax),%esi
    9e4e:	mov    -0x4(%eax),%eax
    9e51:	jmp    9e5b <__do_global_ctors_aux+0x27>
    9e53:	nop
    9e54:	sub    $0x4,%esi
    9e57:	call   *%eax
    9e59:	mov    (%esi),%eax
    9e5b:	cmp    $0xffffffff,%eax
    9e5e:	jne    9e54 <__do_global_ctors_aux+0x20>
    9e60:	pop    %ebx
    9e61:	pop    %esi
    9e62:	leave
    9e63:	ret

Disassembly of section .fini:

00009e64 <_fini>:
    9e64:	push   %ebp
    9e65:	mov    %esp,%ebp
    9e67:	push   %ebx
    9e68:	call   9e6d <_fini+0x9>
    9e6d:	pop    %ebx
    9e6e:	add    $0x2273,%ebx
    9e74:	push   %eax
    9e75:	call   2650 <__do_global_dtors_aux>
    9e7a:	pop    %ecx
    9e7b:	pop    %ebx
    9e7c:	leave
    9e7d:	ret
