
/home/james/working/zf_new/libCL.so:     file format elf32-i386


Disassembly of section .init:

00002560 <_init>:
    2560:	push   %ebp
    2561:	mov    %esp,%ebp
    2563:	sub    $0x8,%esp
    2566:	call   2d78 <call_gmon_start>
    256b:	call   2df8 <frame_dummy>
    2570:	call   8478 <__do_global_ctors_aux>
    2575:	leave
    2576:	ret

Disassembly of section .plt:

00002578 <.plt>:
    2578:	push   0x4(%ebx)
    257e:	jmp    *0x8(%ebx)
    2584:	add    %al,(%eax)
	...

00002588 <glDrawElements@plt>:
    2588:	jmp    *0xc(%ebx)
    258e:	push   $0x0
    2593:	jmp    2578 <.plt>

00002598 <glTexCoordPointer@plt>:
    2598:	jmp    *0x10(%ebx)
    259e:	push   $0x8
    25a3:	jmp    2578 <.plt>

000025a8 <clUpdateLight@plt>:
    25a8:	jmp    *0x14(%ebx)
    25ae:	push   $0x10
    25b3:	jmp    2578 <.plt>

000025b8 <clIsEnabled@plt>:
    25b8:	jmp    *0x18(%ebx)
    25be:	push   $0x18
    25c3:	jmp    2578 <.plt>

000025c8 <glPixelStorei@plt>:
    25c8:	jmp    *0x1c(%ebx)
    25ce:	push   $0x20
    25d3:	jmp    2578 <.plt>

000025d8 <clClearMaterial@plt>:
    25d8:	jmp    *0x20(%ebx)
    25de:	push   $0x28
    25e3:	jmp    2578 <.plt>

000025e8 <clPrintNormal@plt>:
    25e8:	jmp    *0x24(%ebx)
    25ee:	push   $0x30
    25f3:	jmp    2578 <.plt>

000025f8 <clCopyColour@plt>:
    25f8:	jmp    *0x28(%ebx)
    25fe:	push   $0x38
    2603:	jmp    2578 <.plt>

00002608 <clInitMaterial@plt>:
    2608:	jmp    *0x2c(%ebx)
    260e:	push   $0x40
    2613:	jmp    2578 <.plt>

00002618 <glPopAttrib@plt>:
    2618:	jmp    *0x30(%ebx)
    261e:	push   $0x48
    2623:	jmp    2578 <.plt>

00002628 <glPopClientAttrib@plt>:
    2628:	jmp    *0x34(%ebx)
    262e:	push   $0x50
    2633:	jmp    2578 <.plt>

00002638 <glTexImage2D@plt>:
    2638:	jmp    *0x38(%ebx)
    263e:	push   $0x58
    2643:	jmp    2578 <.plt>

00002648 <clNewPrimitiveSet@plt>:
    2648:	jmp    *0x3c(%ebx)
    264e:	push   $0x60
    2653:	jmp    2578 <.plt>

00002658 <clRenderMesh@plt>:
    2658:	jmp    *0x40(%ebx)
    265e:	push   $0x68
    2663:	jmp    2578 <.plt>

00002668 <glDrawPixels@plt>:
    2668:	jmp    *0x44(%ebx)
    266e:	push   $0x70
    2673:	jmp    2578 <.plt>

00002678 <clInitImage@plt>:
    2678:	jmp    *0x48(%ebx)
    267e:	push   $0x78
    2683:	jmp    2578 <.plt>

00002688 <clWriteMesh@plt>:
    2688:	jmp    *0x4c(%ebx)
    268e:	push   $0x80
    2693:	jmp    2578 <.plt>

00002698 <glGenTextures@plt>:
    2698:	jmp    *0x50(%ebx)
    269e:	push   $0x88
    26a3:	jmp    2578 <.plt>

000026a8 <clCopyVertex@plt>:
    26a8:	jmp    *0x54(%ebx)
    26ae:	push   $0x90
    26b3:	jmp    2578 <.plt>

000026b8 <clWriteModel@plt>:
    26b8:	jmp    *0x58(%ebx)
    26be:	push   $0x98
    26c3:	jmp    2578 <.plt>

000026c8 <clInitPrimitiveSet@plt>:
    26c8:	jmp    *0x5c(%ebx)
    26ce:	push   $0xa0
    26d3:	jmp    2578 <.plt>

000026d8 <glPushClientAttrib@plt>:
    26d8:	jmp    *0x60(%ebx)
    26de:	push   $0xa8
    26e3:	jmp    2578 <.plt>

000026e8 <clInitContext@plt>:
    26e8:	jmp    *0x64(%ebx)
    26ee:	push   $0xb0
    26f3:	jmp    2578 <.plt>

000026f8 <clPrintModel@plt>:
    26f8:	jmp    *0x68(%ebx)
    26fe:	push   $0xb8
    2703:	jmp    2578 <.plt>

00002708 <clDefaultImage@plt>:
    2708:	jmp    *0x6c(%ebx)
    270e:	push   $0xc0
    2713:	jmp    2578 <.plt>

00002718 <fprintf@plt>:
    2718:	jmp    *0x70(%ebx)
    271e:	push   $0xc8
    2723:	jmp    2578 <.plt>

00002728 <glEnableClientState@plt>:
    2728:	jmp    *0x74(%ebx)
    272e:	push   $0xd0
    2733:	jmp    2578 <.plt>

00002738 <clPrintImage@plt>:
    2738:	jmp    *0x78(%ebx)
    273e:	push   $0xd8
    2743:	jmp    2578 <.plt>

00002748 <clNewMaterial@plt>:
    2748:	jmp    *0x7c(%ebx)
    274e:	push   $0xe0
    2753:	jmp    2578 <.plt>

00002758 <clClearImage@plt>:
    2758:	jmp    *0x80(%ebx)
    275e:	push   $0xe8
    2763:	jmp    2578 <.plt>

00002768 <clClearMesh@plt>:
    2768:	jmp    *0x84(%ebx)
    276e:	push   $0xf0
    2773:	jmp    2578 <.plt>

00002778 <clDeletePrimitiveSet@plt>:
    2778:	jmp    *0x88(%ebx)
    277e:	push   $0xf8
    2783:	jmp    2578 <.plt>

00002788 <clClearLight@plt>:
    2788:	jmp    *0x8c(%ebx)
    278e:	push   $0x100
    2793:	jmp    2578 <.plt>

00002798 <clInitLight@plt>:
    2798:	jmp    *0x90(%ebx)
    279e:	push   $0x108
    27a3:	jmp    2578 <.plt>

000027a8 <clUpdateTexture@plt>:
    27a8:	jmp    *0x94(%ebx)
    27ae:	push   $0x110
    27b3:	jmp    2578 <.plt>

000027b8 <clNewLight@plt>:
    27b8:	jmp    *0x98(%ebx)
    27be:	push   $0x118
    27c3:	jmp    2578 <.plt>

000027c8 <clUpdateModel@plt>:
    27c8:	jmp    *0x9c(%ebx)
    27ce:	push   $0x120
    27d3:	jmp    2578 <.plt>

000027d8 <clImageElementSize@plt>:
    27d8:	jmp    *0xa0(%ebx)
    27de:	push   $0x128
    27e3:	jmp    2578 <.plt>

000027e8 <putchar@plt>:
    27e8:	jmp    *0xa4(%ebx)
    27ee:	push   $0x130
    27f3:	jmp    2578 <.plt>

000027f8 <clCopyMaterial@plt>:
    27f8:	jmp    *0xa8(%ebx)
    27fe:	push   $0x138
    2803:	jmp    2578 <.plt>

00002808 <clCopyImage@plt>:
    2808:	jmp    *0xac(%ebx)
    280e:	push   $0x140
    2813:	jmp    2578 <.plt>

00002818 <clPrintColour@plt>:
    2818:	jmp    *0xb0(%ebx)
    281e:	push   $0x148
    2823:	jmp    2578 <.plt>

00002828 <clReadMesh@plt>:
    2828:	jmp    *0xb4(%ebx)
    282e:	push   $0x150
    2833:	jmp    2578 <.plt>

00002838 <clDeleteTexture@plt>:
    2838:	jmp    *0xb8(%ebx)
    283e:	push   $0x158
    2843:	jmp    2578 <.plt>

00002848 <clNewMesh@plt>:
    2848:	jmp    *0xbc(%ebx)
    284e:	push   $0x160
    2853:	jmp    2578 <.plt>

00002858 <glNewList@plt>:
    2858:	jmp    *0xc0(%ebx)
    285e:	push   $0x168
    2863:	jmp    2578 <.plt>

00002868 <clCopyNormal@plt>:
    2868:	jmp    *0xc4(%ebx)
    286e:	push   $0x170
    2873:	jmp    2578 <.plt>

00002878 <clClearPrimitiveSet@plt>:
    2878:	jmp    *0xc8(%ebx)
    287e:	push   $0x178
    2883:	jmp    2578 <.plt>

00002888 <malloc@plt>:
    2888:	jmp    *0xcc(%ebx)
    288e:	push   $0x180
    2893:	jmp    2578 <.plt>

00002898 <clClearModel@plt>:
    2898:	jmp    *0xd0(%ebx)
    289e:	push   $0x188
    28a3:	jmp    2578 <.plt>

000028a8 <clWriteMaterial@plt>:
    28a8:	jmp    *0xd4(%ebx)
    28ae:	push   $0x190
    28b3:	jmp    2578 <.plt>

000028b8 <clClearTexture@plt>:
    28b8:	jmp    *0xd8(%ebx)
    28be:	push   $0x198
    28c3:	jmp    2578 <.plt>

000028c8 <gluBuild2DMipmaps@plt>:
    28c8:	jmp    *0xdc(%ebx)
    28ce:	push   $0x1a0
    28d3:	jmp    2578 <.plt>

000028d8 <glEdgeFlagPointer@plt>:
    28d8:	jmp    *0xe0(%ebx)
    28de:	push   $0x1a8
    28e3:	jmp    2578 <.plt>

000028e8 <fread@plt>:
    28e8:	jmp    *0xe4(%ebx)
    28ee:	push   $0x1b0
    28f3:	jmp    2578 <.plt>

000028f8 <clWriteColour@plt>:
    28f8:	jmp    *0xe8(%ebx)
    28fe:	push   $0x1b8
    2903:	jmp    2578 <.plt>

00002908 <clPrintLight@plt>:
    2908:	jmp    *0xec(%ebx)
    290e:	push   $0x1c0
    2913:	jmp    2578 <.plt>

00002918 <clPrintPrimitiveSet@plt>:
    2918:	jmp    *0xf0(%ebx)
    291e:	push   $0x1c8
    2923:	jmp    2578 <.plt>

00002928 <glColor4fv@plt>:
    2928:	jmp    *0xf4(%ebx)
    292e:	push   $0x1d0
    2933:	jmp    2578 <.plt>

00002938 <clCopyModel@plt>:
    2938:	jmp    *0xf8(%ebx)
    293e:	push   $0x1d8
    2943:	jmp    2578 <.plt>

00002948 <clImagePixelSize@plt>:
    2948:	jmp    *0xfc(%ebx)
    294e:	push   $0x1e0
    2953:	jmp    2578 <.plt>

00002958 <clPrintMaterial@plt>:
    2958:	jmp    *0x100(%ebx)
    295e:	push   $0x1e8
    2963:	jmp    2578 <.plt>

00002968 <clWritePrimitiveSet@plt>:
    2968:	jmp    *0x104(%ebx)
    296e:	push   $0x1f0
    2973:	jmp    2578 <.plt>

00002978 <clLoadTexture@plt>:
    2978:	jmp    *0x108(%ebx)
    297e:	push   $0x1f8
    2983:	jmp    2578 <.plt>

00002988 <clDeleteMesh@plt>:
    2988:	jmp    *0x10c(%ebx)
    298e:	push   $0x200
    2993:	jmp    2578 <.plt>

00002998 <glTexParameteri@plt>:
    2998:	jmp    *0x110(%ebx)
    299e:	push   $0x208
    29a3:	jmp    2578 <.plt>

000029a8 <clDeleteModel@plt>:
    29a8:	jmp    *0x114(%ebx)
    29ae:	push   $0x210
    29b3:	jmp    2578 <.plt>

000029b8 <clNewModel@plt>:
    29b8:	jmp    *0x118(%ebx)
    29be:	push   $0x218
    29c3:	jmp    2578 <.plt>

000029c8 <glGenLists@plt>:
    29c8:	jmp    *0x11c(%ebx)
    29ce:	push   $0x220
    29d3:	jmp    2578 <.plt>

000029d8 <clDeleteLight@plt>:
    29d8:	jmp    *0x120(%ebx)
    29de:	push   $0x228
    29e3:	jmp    2578 <.plt>

000029e8 <glCallList@plt>:
    29e8:	jmp    *0x124(%ebx)
    29ee:	push   $0x230
    29f3:	jmp    2578 <.plt>

000029f8 <glLightfv@plt>:
    29f8:	jmp    *0x128(%ebx)
    29fe:	push   $0x238
    2a03:	jmp    2578 <.plt>

00002a08 <clCopyLight@plt>:
    2a08:	jmp    *0x12c(%ebx)
    2a0e:	push   $0x240
    2a13:	jmp    2578 <.plt>

00002a18 <glPushAttrib@plt>:
    2a18:	jmp    *0x130(%ebx)
    2a1e:	push   $0x248
    2a23:	jmp    2578 <.plt>

00002a28 <clPrintVertex@plt>:
    2a28:	jmp    *0x134(%ebx)
    2a2e:	push   $0x250
    2a33:	jmp    2578 <.plt>

00002a38 <clCopyEdgeFlag@plt>:
    2a38:	jmp    *0x138(%ebx)
    2a3e:	push   $0x258
    2a43:	jmp    2578 <.plt>

00002a48 <clLoadMaterial@plt>:
    2a48:	jmp    *0x13c(%ebx)
    2a4e:	push   $0x260
    2a53:	jmp    2578 <.plt>

00002a58 <clNewColour@plt>:
    2a58:	jmp    *0x140(%ebx)
    2a5e:	push   $0x268
    2a63:	jmp    2578 <.plt>

00002a68 <glVertexPointer@plt>:
    2a68:	jmp    *0x144(%ebx)
    2a6e:	push   $0x270
    2a73:	jmp    2578 <.plt>

00002a78 <clInitModel@plt>:
    2a78:	jmp    *0x148(%ebx)
    2a7e:	push   $0x278
    2a83:	jmp    2578 <.plt>

00002a88 <clNewContext@plt>:
    2a88:	jmp    *0x14c(%ebx)
    2a8e:	push   $0x280
    2a93:	jmp    2578 <.plt>

00002a98 <clReadTexture@plt>:
    2a98:	jmp    *0x150(%ebx)
    2a9e:	push   $0x288
    2aa3:	jmp    2578 <.plt>

00002aa8 <clReadLight@plt>:
    2aa8:	jmp    *0x154(%ebx)
    2aae:	push   $0x290
    2ab3:	jmp    2578 <.plt>

00002ab8 <realloc@plt>:
    2ab8:	jmp    *0x158(%ebx)
    2abe:	push   $0x298
    2ac3:	jmp    2578 <.plt>

00002ac8 <clDeleteMaterial@plt>:
    2ac8:	jmp    *0x15c(%ebx)
    2ace:	push   $0x2a0
    2ad3:	jmp    2578 <.plt>

00002ad8 <printf@plt>:
    2ad8:	jmp    *0x160(%ebx)
    2ade:	push   $0x2a8
    2ae3:	jmp    2578 <.plt>

00002ae8 <memcpy@plt>:
    2ae8:	jmp    *0x164(%ebx)
    2aee:	push   $0x2b0
    2af3:	jmp    2578 <.plt>

00002af8 <clCopyTexCoord@plt>:
    2af8:	jmp    *0x168(%ebx)
    2afe:	push   $0x2b8
    2b03:	jmp    2578 <.plt>

00002b08 <glEndList@plt>:
    2b08:	jmp    *0x16c(%ebx)
    2b0e:	push   $0x2c0
    2b13:	jmp    2578 <.plt>

00002b18 <glMaterialf@plt>:
    2b18:	jmp    *0x170(%ebx)
    2b1e:	push   $0x2c8
    2b23:	jmp    2578 <.plt>

00002b28 <clImageNumPixels@plt>:
    2b28:	jmp    *0x174(%ebx)
    2b2e:	push   $0x2d0
    2b33:	jmp    2578 <.plt>

00002b38 <clNewTexture@plt>:
    2b38:	jmp    *0x178(%ebx)
    2b3e:	push   $0x2d8
    2b43:	jmp    2578 <.plt>

00002b48 <glTexEnvf@plt>:
    2b48:	jmp    *0x17c(%ebx)
    2b4e:	push   $0x2e0
    2b53:	jmp    2578 <.plt>

00002b58 <__cxa_finalize@plt>:
    2b58:	jmp    *0x180(%ebx)
    2b5e:	push   $0x2e8
    2b63:	jmp    2578 <.plt>

00002b68 <glBindTexture@plt>:
    2b68:	jmp    *0x184(%ebx)
    2b6e:	push   $0x2f0
    2b73:	jmp    2578 <.plt>

00002b78 <clReadColour@plt>:
    2b78:	jmp    *0x188(%ebx)
    2b7e:	push   $0x2f8
    2b83:	jmp    2578 <.plt>

00002b88 <clPrintTexCoord@plt>:
    2b88:	jmp    *0x18c(%ebx)
    2b8e:	push   $0x300
    2b93:	jmp    2578 <.plt>

00002b98 <clPrintEdgeFlag@plt>:
    2b98:	jmp    *0x190(%ebx)
    2b9e:	push   $0x308
    2ba3:	jmp    2578 <.plt>

00002ba8 <clPrintTexture@plt>:
    2ba8:	jmp    *0x194(%ebx)
    2bae:	push   $0x310
    2bb3:	jmp    2578 <.plt>

00002bb8 <glDisableClientState@plt>:
    2bb8:	jmp    *0x198(%ebx)
    2bbe:	push   $0x318
    2bc3:	jmp    2578 <.plt>

00002bc8 <free@plt>:
    2bc8:	jmp    *0x19c(%ebx)
    2bce:	push   $0x320
    2bd3:	jmp    2578 <.plt>

00002bd8 <clDefaultEdgeFlag@plt>:
    2bd8:	jmp    *0x1a0(%ebx)
    2bde:	push   $0x328
    2be3:	jmp    2578 <.plt>

00002be8 <clPrintMesh@plt>:
    2be8:	jmp    *0x1a4(%ebx)
    2bee:	push   $0x330
    2bf3:	jmp    2578 <.plt>

00002bf8 <clWriteTexture@plt>:
    2bf8:	jmp    *0x1a8(%ebx)
    2bfe:	push   $0x338
    2c03:	jmp    2578 <.plt>

00002c08 <clInitMesh@plt>:
    2c08:	jmp    *0x1ac(%ebx)
    2c0e:	push   $0x340
    2c13:	jmp    2578 <.plt>

00002c18 <clCopyMesh@plt>:
    2c18:	jmp    *0x1b0(%ebx)
    2c1e:	push   $0x348
    2c23:	jmp    2578 <.plt>

00002c28 <glMaterialfv@plt>:
    2c28:	jmp    *0x1b4(%ebx)
    2c2e:	push   $0x350
    2c33:	jmp    2578 <.plt>

00002c38 <glColorPointer@plt>:
    2c38:	jmp    *0x1b8(%ebx)
    2c3e:	push   $0x358
    2c43:	jmp    2578 <.plt>

00002c48 <clUpdateMesh@plt>:
    2c48:	jmp    *0x1bc(%ebx)
    2c4e:	push   $0x360
    2c53:	jmp    2578 <.plt>

00002c58 <clDefaultTexCoord@plt>:
    2c58:	jmp    *0x1c0(%ebx)
    2c5e:	push   $0x368
    2c63:	jmp    2578 <.plt>

00002c68 <glNormalPointer@plt>:
    2c68:	jmp    *0x1c4(%ebx)
    2c6e:	push   $0x370
    2c73:	jmp    2578 <.plt>

00002c78 <clUpdateMaterial@plt>:
    2c78:	jmp    *0x1c8(%ebx)
    2c7e:	push   $0x378
    2c83:	jmp    2578 <.plt>

00002c88 <clImageDataSize@plt>:
    2c88:	jmp    *0x1cc(%ebx)
    2c8e:	push   $0x380
    2c93:	jmp    2578 <.plt>

00002c98 <clClearContext@plt>:
    2c98:	jmp    *0x1d0(%ebx)
    2c9e:	push   $0x388
    2ca3:	jmp    2578 <.plt>

00002ca8 <glDeleteTextures@plt>:
    2ca8:	jmp    *0x1d4(%ebx)
    2cae:	push   $0x390
    2cb3:	jmp    2578 <.plt>

00002cb8 <clReadPrimitiveSet@plt>:
    2cb8:	jmp    *0x1d8(%ebx)
    2cbe:	push   $0x398
    2cc3:	jmp    2578 <.plt>

00002cc8 <clImageNumElements@plt>:
    2cc8:	jmp    *0x1dc(%ebx)
    2cce:	push   $0x3a0
    2cd3:	jmp    2578 <.plt>

00002cd8 <fwrite@plt>:
    2cd8:	jmp    *0x1e0(%ebx)
    2cde:	push   $0x3a8
    2ce3:	jmp    2578 <.plt>

00002ce8 <clDefaultNormal@plt>:
    2ce8:	jmp    *0x1e4(%ebx)
    2cee:	push   $0x3b0
    2cf3:	jmp    2578 <.plt>

00002cf8 <clCopyPrimitiveSet@plt>:
    2cf8:	jmp    *0x1e8(%ebx)
    2cfe:	push   $0x3b8
    2d03:	jmp    2578 <.plt>

00002d08 <clDefaultColour@plt>:
    2d08:	jmp    *0x1ec(%ebx)
    2d0e:	push   $0x3c0
    2d13:	jmp    2578 <.plt>

00002d18 <clInitTexture@plt>:
    2d18:	jmp    *0x1f0(%ebx)
    2d1e:	push   $0x3c8
    2d23:	jmp    2578 <.plt>

00002d28 <glDeleteLists@plt>:
    2d28:	jmp    *0x1f4(%ebx)
    2d2e:	push   $0x3d0
    2d33:	jmp    2578 <.plt>

00002d38 <clReadMaterial@plt>:
    2d38:	jmp    *0x1f8(%ebx)
    2d3e:	push   $0x3d8
    2d43:	jmp    2578 <.plt>

00002d48 <clCopyTexture@plt>:
    2d48:	jmp    *0x1fc(%ebx)
    2d4e:	push   $0x3e0
    2d53:	jmp    2578 <.plt>

00002d58 <clWriteLight@plt>:
    2d58:	jmp    *0x200(%ebx)
    2d5e:	push   $0x3e8
    2d63:	jmp    2578 <.plt>

00002d68 <clReadModel@plt>:
    2d68:	jmp    *0x204(%ebx)
    2d6e:	push   $0x3f0
    2d73:	jmp    2578 <.plt>

Disassembly of section .text:

00002d78 <call_gmon_start>:
    2d78:	push   %ebp
    2d79:	mov    %esp,%ebp
    2d7b:	push   %ebx
    2d7c:	call   2d81 <call_gmon_start+0x9>
    2d81:	pop    %ebx
    2d82:	add    $0x6fcf,%ebx
    2d88:	push   %edx
    2d89:	mov    -0x4(%ebx),%eax
    2d8f:	test   %eax,%eax
    2d91:	je     2d95 <call_gmon_start+0x1d>
    2d93:	call   *%eax
    2d95:	pop    %eax
    2d96:	pop    %ebx
    2d97:	leave
    2d98:	ret
    2d99:	nop
    2d9a:	nop
    2d9b:	nop

00002d9c <__do_global_dtors_aux>:
    2d9c:	push   %ebp
    2d9d:	mov    %esp,%ebp
    2d9f:	push   %ebx
    2da0:	call   2da5 <__do_global_dtors_aux+0x9>
    2da5:	pop    %ebx
    2da6:	add    $0x6fab,%ebx
    2dac:	push   %edx
    2dad:	cmpb   $0x0,0x214(%ebx)
    2db4:	jne    2df2 <__do_global_dtors_aux+0x56>
    2db6:	mov    -0xc(%ebx),%eax
    2dbc:	test   %eax,%eax
    2dbe:	je     2ddf <__do_global_dtors_aux+0x43>
    2dc0:	sub    $0xc,%esp
    2dc3:	push   0x208(%ebx)
    2dc9:	call   2b58 <__cxa_finalize@plt>
    2dce:	add    $0x10,%esp
    2dd1:	jmp    2ddf <__do_global_dtors_aux+0x43>
    2dd3:	nop
    2dd4:	add    $0x4,%eax
    2dd7:	mov    %eax,0x20c(%ebx)
    2ddd:	call   *%edx
    2ddf:	mov    0x20c(%ebx),%eax
    2de5:	mov    (%eax),%edx
    2de7:	test   %edx,%edx
    2de9:	jne    2dd4 <__do_global_dtors_aux+0x38>
    2deb:	movb   $0x1,0x214(%ebx)
    2df2:	mov    -0x4(%ebp),%ebx
    2df5:	leave
    2df6:	ret
    2df7:	nop

00002df8 <frame_dummy>:
    2df8:	push   %ebp
    2df9:	mov    %esp,%ebp
    2dfb:	push   %ebx
    2dfc:	call   2e01 <frame_dummy+0x9>
    2e01:	pop    %ebx
    2e02:	add    $0x6f4f,%ebx
    2e08:	push   %eax
    2e09:	mov    -0xd4(%ebx),%ecx
    2e0f:	test   %ecx,%ecx
    2e11:	je     2e2c <frame_dummy+0x34>
    2e13:	mov    -0x8(%ebx),%edx
    2e19:	test   %edx,%edx
    2e1b:	je     2e2c <frame_dummy+0x34>
    2e1d:	sub    $0xc,%esp
    2e20:	lea    -0xd4(%ebx),%eax
    2e26:	push   %eax
    2e27:	call   *%edx
    2e29:	add    $0x10,%esp
    2e2c:	mov    -0x4(%ebp),%ebx
    2e2f:	leave
    2e30:	ret
    2e31:	nop
    2e32:	nop
    2e33:	nop

00002e34 <clClearImage>:
    2e34:	push   %ebp
    2e35:	mov    %esp,%ebp
    2e37:	push   %esi
    2e38:	push   %ebx
    2e39:	mov    0x8(%ebp),%esi
    2e3c:	mov    0x10(%esi),%eax
    2e3f:	call   2e44 <clClearImage+0x10>
    2e44:	pop    %ebx
    2e45:	add    $0x6f0c,%ebx
    2e4b:	test   %eax,%eax
    2e4d:	jne    2e58 <clClearImage+0x24>
    2e4f:	lea    -0x8(%ebp),%esp
    2e52:	pop    %ebx
    2e53:	mov    %esi,%eax
    2e55:	pop    %esi
    2e56:	leave
    2e57:	ret
    2e58:	sub    $0xc,%esp
    2e5b:	push   %eax
    2e5c:	call   2bc8 <free@plt>
    2e61:	add    $0x10,%esp
    2e64:	lea    -0x8(%ebp),%esp
    2e67:	pop    %ebx
    2e68:	mov    %esi,%eax
    2e6a:	pop    %esi
    2e6b:	leave
    2e6c:	ret
    2e6d:	lea    0x0(%esi),%esi

00002e70 <clClearLight>:
    2e70:	push   %ebp
    2e71:	mov    %esp,%ebp
    2e73:	push   %esi
    2e74:	push   %ebx
    2e75:	sub    $0x8,%esp
    2e78:	mov    0x8(%ebp),%esi
    2e7b:	push   $0x1
    2e7d:	push   0x64(%esi)
    2e80:	call   2e85 <clClearLight+0x15>
    2e85:	pop    %ebx
    2e86:	add    $0x6ecb,%ebx
    2e8c:	call   2d28 <glDeleteLists@plt>
    2e91:	lea    -0x8(%ebp),%esp
    2e94:	pop    %ebx
    2e95:	mov    %esi,%eax
    2e97:	pop    %esi
    2e98:	leave
    2e99:	ret
    2e9a:	mov    %esi,%esi

00002e9c <clClearMaterial>:
    2e9c:	push   %ebp
    2e9d:	mov    %esp,%ebp
    2e9f:	push   %esi
    2ea0:	push   %ebx
    2ea1:	mov    0x8(%ebp),%esi
    2ea4:	mov    0x48(%esi),%eax
    2ea7:	call   2eac <clClearMaterial+0x10>
    2eac:	pop    %ebx
    2ead:	add    $0x6ea4,%ebx
    2eb3:	test   %eax,%eax
    2eb5:	jne    2ec0 <clClearMaterial+0x24>
    2eb7:	lea    -0x8(%ebp),%esp
    2eba:	pop    %ebx
    2ebb:	mov    %esi,%eax
    2ebd:	pop    %esi
    2ebe:	leave
    2ebf:	ret
    2ec0:	sub    $0x8,%esp
    2ec3:	push   $0x1
    2ec5:	push   %eax
    2ec6:	call   2d28 <glDeleteLists@plt>
    2ecb:	add    $0x10,%esp
    2ece:	lea    -0x8(%ebp),%esp
    2ed1:	pop    %ebx
    2ed2:	mov    %esi,%eax
    2ed4:	pop    %esi
    2ed5:	leave
    2ed6:	ret
    2ed7:	nop

00002ed8 <clClearTexture>:
    2ed8:	push   %ebp
    2ed9:	mov    %esp,%ebp
    2edb:	push   %esi
    2edc:	push   %ebx
    2edd:	sub    $0xc,%esp
    2ee0:	mov    0x8(%ebp),%esi
    2ee3:	call   2ee8 <clClearTexture+0x10>
    2ee8:	pop    %ebx
    2ee9:	add    $0x6e68,%ebx
    2eef:	push   %esi
    2ef0:	call   2758 <clClearImage@plt>
    2ef5:	mov    0x24(%esi),%eax
    2ef8:	add    $0x10,%esp
    2efb:	test   %eax,%eax
    2efd:	jne    2f08 <clClearTexture+0x30>
    2eff:	lea    -0x8(%ebp),%esp
    2f02:	pop    %ebx
    2f03:	mov    %esi,%eax
    2f05:	pop    %esi
    2f06:	leave
    2f07:	ret
    2f08:	sub    $0x8,%esp
    2f0b:	lea    0x24(%esi),%edx
    2f0e:	push   %edx
    2f0f:	push   $0x1
    2f11:	call   2ca8 <glDeleteTextures@plt>
    2f16:	add    $0x10,%esp
    2f19:	lea    -0x8(%ebp),%esp
    2f1c:	pop    %ebx
    2f1d:	mov    %esi,%eax
    2f1f:	pop    %esi
    2f20:	leave
    2f21:	ret
    2f22:	mov    %esi,%esi

00002f24 <clClearPrimitiveSet>:
    2f24:	push   %ebp
    2f25:	mov    %esp,%ebp
    2f27:	push   %esi
    2f28:	push   %ebx
    2f29:	mov    0x8(%ebp),%esi
    2f2c:	sub    $0xc,%esp
    2f2f:	push   0x8(%esi)
    2f32:	call   2f37 <clClearPrimitiveSet+0x13>
    2f37:	pop    %ebx
    2f38:	add    $0x6e19,%ebx
    2f3e:	call   2bc8 <free@plt>
    2f43:	lea    -0x8(%ebp),%esp
    2f46:	pop    %ebx
    2f47:	mov    %esi,%eax
    2f49:	pop    %esi
    2f4a:	leave
    2f4b:	ret

00002f4c <clClearMesh>:
    2f4c:	push   %ebp
    2f4d:	mov    %esp,%ebp
    2f4f:	push   %edi
    2f50:	push   %esi
    2f51:	push   %ebx
    2f52:	sub    $0x18,%esp
    2f55:	mov    0x8(%ebp),%edi
    2f58:	call   2f5d <clClearMesh+0x11>
    2f5d:	pop    %ebx
    2f5e:	add    $0x6df3,%ebx
    2f64:	push   0x4(%edi)
    2f67:	call   2bc8 <free@plt>
    2f6c:	pop    %eax
    2f6d:	push   0x18(%edi)
    2f70:	call   2bc8 <free@plt>
    2f75:	pop    %eax
    2f76:	push   0x1c(%edi)
    2f79:	call   2bc8 <free@plt>
    2f7e:	pop    %eax
    2f7f:	push   0x20(%edi)
    2f82:	call   2bc8 <free@plt>
    2f87:	pop    %esi
    2f88:	push   0x24(%edi)
    2f8b:	call   2bc8 <free@plt>
    2f90:	pop    %ecx
    2f91:	push   0x28(%edi)
    2f94:	call   2bc8 <free@plt>
    2f99:	mov    0x2c(%edi),%edx
    2f9c:	xor    %esi,%esi
    2f9e:	add    $0x10,%esp
    2fa1:	test   %edx,%edx
    2fa3:	jne    2fc4 <clClearMesh+0x78>
    2fa5:	sub    $0xc,%esp
    2fa8:	push   0x30(%edi)
    2fab:	call   2bc8 <free@plt>
    2fb0:	mov    0x34(%edi),%eax
    2fb3:	add    $0x10,%esp
    2fb6:	test   %eax,%eax
    2fb8:	jne    2ff4 <clClearMesh+0xa8>
    2fba:	lea    -0xc(%ebp),%esp
    2fbd:	pop    %ebx
    2fbe:	pop    %esi
    2fbf:	mov    %edi,%eax
    2fc1:	pop    %edi
    2fc2:	leave
    2fc3:	ret
    2fc4:	sub    $0xc,%esp
    2fc7:	mov    0x30(%edi),%eax
    2fca:	push   (%eax,%esi,4)
    2fcd:	inc    %esi
    2fce:	call   2778 <clDeletePrimitiveSet@plt>
    2fd3:	add    $0x10,%esp
    2fd6:	cmp    %esi,0x2c(%edi)
    2fd9:	jbe    2fa5 <clClearMesh+0x59>
    2fdb:	sub    $0xc,%esp
    2fde:	mov    0x30(%edi),%eax
    2fe1:	push   (%eax,%esi,4)
    2fe4:	inc    %esi
    2fe5:	call   2778 <clDeletePrimitiveSet@plt>
    2fea:	add    $0x10,%esp
    2fed:	cmp    %esi,0x2c(%edi)
    2ff0:	ja     2fc4 <clClearMesh+0x78>
    2ff2:	jmp    2fa5 <clClearMesh+0x59>
    2ff4:	sub    $0x8,%esp
    2ff7:	push   $0x1
    2ff9:	push   %eax
    2ffa:	call   2d28 <glDeleteLists@plt>
    2fff:	add    $0x10,%esp
    3002:	lea    -0xc(%ebp),%esp
    3005:	pop    %ebx
    3006:	pop    %esi
    3007:	mov    %edi,%eax
    3009:	pop    %edi
    300a:	leave
    300b:	ret

0000300c <clClearContext>:
    300c:	push   %ebp
    300d:	mov    %esp,%ebp
    300f:	push   %edi
    3010:	push   %esi
    3011:	push   %ebx
    3012:	sub    $0xc,%esp
    3015:	mov    0x8(%ebp),%esi
    3018:	mov    (%esi),%edx
    301a:	call   301f <clClearContext+0x13>
    301f:	pop    %ebx
    3020:	add    $0x6d31,%ebx
    3026:	xor    %edi,%edi
    3028:	test   %edx,%edx
    302a:	jne    3094 <clClearContext+0x88>
    302c:	sub    $0xc,%esp
    302f:	push   0x4(%esi)
    3032:	call   2bc8 <free@plt>
    3037:	mov    0x8(%esi),%ecx
    303a:	xor    %edi,%edi
    303c:	add    $0x10,%esp
    303f:	test   %ecx,%ecx
    3041:	jne    30c8 <clClearContext+0xbc>
    3047:	sub    $0xc,%esp
    304a:	push   0xc(%esi)
    304d:	call   2bc8 <free@plt>
    3052:	mov    0x10(%esi),%eax
    3055:	xor    %edi,%edi
    3057:	add    $0x10,%esp
    305a:	test   %eax,%eax
    305c:	jne    3100 <clClearContext+0xf4>
    3062:	sub    $0xc,%esp
    3065:	push   0x14(%esi)
    3068:	call   2bc8 <free@plt>
    306d:	mov    0x18(%esi),%edx
    3070:	xor    %edi,%edi
    3072:	add    $0x10,%esp
    3075:	test   %edx,%edx
    3077:	jne    3138 <clClearContext+0x12c>
    307d:	sub    $0xc,%esp
    3080:	push   0x1c(%esi)
    3083:	call   2bc8 <free@plt>
    3088:	lea    -0xc(%ebp),%esp
    308b:	pop    %ebx
    308c:	mov    %esi,%eax
    308e:	pop    %esi
    308f:	pop    %edi
    3090:	leave
    3091:	ret
    3092:	mov    %esi,%esi
    3094:	sub    $0xc,%esp
    3097:	mov    0x4(%esi),%eax
    309a:	push   (%eax,%edi,4)
    309d:	inc    %edi
    309e:	call   2ac8 <clDeleteMaterial@plt>
    30a3:	add    $0x10,%esp
    30a6:	cmp    %edi,(%esi)
    30a8:	jbe    302c <clClearContext+0x20>
    30aa:	sub    $0xc,%esp
    30ad:	mov    0x4(%esi),%eax
    30b0:	push   (%eax,%edi,4)
    30b3:	inc    %edi
    30b4:	call   2ac8 <clDeleteMaterial@plt>
    30b9:	add    $0x10,%esp
    30bc:	cmp    %edi,(%esi)
    30be:	ja     3094 <clClearContext+0x88>
    30c0:	jmp    302c <clClearContext+0x20>
    30c5:	lea    0x0(%esi),%esi
    30c8:	sub    $0xc,%esp
    30cb:	mov    0xc(%esi),%edx
    30ce:	push   (%edx,%edi,4)
    30d1:	inc    %edi
    30d2:	call   2838 <clDeleteTexture@plt>
    30d7:	add    $0x10,%esp
    30da:	cmp    %edi,0x8(%esi)
    30dd:	jbe    3047 <clClearContext+0x3b>
    30e3:	sub    $0xc,%esp
    30e6:	mov    0xc(%esi),%edx
    30e9:	push   (%edx,%edi,4)
    30ec:	inc    %edi
    30ed:	call   2838 <clDeleteTexture@plt>
    30f2:	add    $0x10,%esp
    30f5:	cmp    %edi,0x8(%esi)
    30f8:	ja     30c8 <clClearContext+0xbc>
    30fa:	jmp    3047 <clClearContext+0x3b>
    30ff:	nop
    3100:	sub    $0xc,%esp
    3103:	mov    0x14(%esi),%ecx
    3106:	push   (%ecx,%edi,4)
    3109:	inc    %edi
    310a:	call   29d8 <clDeleteLight@plt>
    310f:	add    $0x10,%esp
    3112:	cmp    %edi,0x10(%esi)
    3115:	jbe    3062 <clClearContext+0x56>
    311b:	sub    $0xc,%esp
    311e:	mov    0x14(%esi),%ecx
    3121:	push   (%ecx,%edi,4)
    3124:	inc    %edi
    3125:	call   29d8 <clDeleteLight@plt>
    312a:	add    $0x10,%esp
    312d:	cmp    %edi,0x10(%esi)
    3130:	ja     3100 <clClearContext+0xf4>
    3132:	jmp    3062 <clClearContext+0x56>
    3137:	nop
    3138:	sub    $0xc,%esp
    313b:	mov    0x1c(%esi),%eax
    313e:	push   (%eax,%edi,4)
    3141:	inc    %edi
    3142:	call   29a8 <clDeleteModel@plt>
    3147:	add    $0x10,%esp
    314a:	cmp    %edi,0x18(%esi)
    314d:	jbe    307d <clClearContext+0x71>
    3153:	sub    $0xc,%esp
    3156:	mov    0x1c(%esi),%eax
    3159:	push   (%eax,%edi,4)
    315c:	inc    %edi
    315d:	call   29a8 <clDeleteModel@plt>
    3162:	add    $0x10,%esp
    3165:	cmp    %edi,0x18(%esi)
    3168:	ja     3138 <clClearContext+0x12c>
    316a:	jmp    307d <clClearContext+0x71>
    316f:	nop

00003170 <clClearModel>:
    3170:	push   %ebp
    3171:	mov    %esp,%ebp
    3173:	push   %edi
    3174:	push   %esi
    3175:	push   %ebx
    3176:	sub    $0xc,%esp
    3179:	mov    0x8(%ebp),%esi
    317c:	mov    0x4(%esi),%ecx
    317f:	call   3184 <clClearModel+0x14>
    3184:	pop    %ebx
    3185:	add    $0x6bcc,%ebx
    318b:	xor    %edi,%edi
    318d:	test   %ecx,%ecx
    318f:	jne    31a8 <clClearModel+0x38>
    3191:	sub    $0xc,%esp
    3194:	push   0x8(%esi)
    3197:	call   2bc8 <free@plt>
    319c:	lea    -0xc(%ebp),%esp
    319f:	pop    %ebx
    31a0:	mov    %esi,%eax
    31a2:	pop    %esi
    31a3:	pop    %edi
    31a4:	leave
    31a5:	ret
    31a6:	mov    %esi,%esi
    31a8:	sub    $0xc,%esp
    31ab:	mov    0x8(%esi),%eax
    31ae:	push   (%eax,%edi,4)
    31b1:	inc    %edi
    31b2:	call   2988 <clDeleteMesh@plt>
    31b7:	add    $0x10,%esp
    31ba:	cmp    %edi,0x4(%esi)
    31bd:	jbe    3191 <clClearModel+0x21>
    31bf:	sub    $0xc,%esp
    31c2:	mov    0x8(%esi),%eax
    31c5:	push   (%eax,%edi,4)
    31c8:	inc    %edi
    31c9:	call   2988 <clDeleteMesh@plt>
    31ce:	add    $0x10,%esp
    31d1:	cmp    %edi,0x4(%esi)
    31d4:	ja     31a8 <clClearModel+0x38>
    31d6:	jmp    3191 <clClearModel+0x21>

000031d8 <clContextAddMaterial>:
    31d8:	push   %ebp
    31d9:	mov    %esp,%ebp
    31db:	push   %edi
    31dc:	push   %esi
    31dd:	push   %ebx
    31de:	sub    $0xc,%esp
    31e1:	mov    0x8(%ebp),%esi
    31e4:	call   31e9 <clContextAddMaterial+0x11>
    31e9:	pop    %ebx
    31ea:	add    $0x6b67,%ebx
    31f0:	test   %esi,%esi
    31f2:	mov    0xc(%ebp),%edi
    31f5:	je     323a <clContextAddMaterial+0x62>
    31f7:	test   %edi,%edi
    31f9:	je     323a <clContextAddMaterial+0x62>
    31fb:	mov    (%esi),%edx
    31fd:	xor    %eax,%eax
    31ff:	cmp    $0x0,%edx
    3202:	jbe    3212 <clContextAddMaterial+0x3a>
    3204:	mov    0x4(%esi),%ecx
    3207:	nop
    3208:	cmp    %edi,(%ecx,%eax,4)
    320b:	je     3232 <clContextAddMaterial+0x5a>
    320d:	inc    %eax
    320e:	cmp    %eax,%edx
    3210:	ja     3208 <clContextAddMaterial+0x30>
    3212:	lea    0x1(%edx),%eax
    3215:	mov    %eax,(%esi)
    3217:	sub    $0x8,%esp
    321a:	shl    $0x2,%eax
    321d:	push   %eax
    321e:	push   0x4(%esi)
    3221:	call   2ab8 <realloc@plt>
    3226:	mov    (%esi),%edx
    3228:	mov    %eax,0x4(%esi)
    322b:	mov    %edi,-0x4(%eax,%edx,4)
    322f:	lea    -0x1(%edx),%eax
    3232:	lea    -0xc(%ebp),%esp
    3235:	pop    %ebx
    3236:	pop    %esi
    3237:	pop    %edi
    3238:	leave
    3239:	ret
    323a:	lea    -0xc(%ebp),%esp
    323d:	pop    %ebx
    323e:	pop    %esi
    323f:	mov    $0xffffffff,%eax
    3244:	pop    %edi
    3245:	leave
    3246:	ret
    3247:	nop

00003248 <clContextAddTexture>:
    3248:	push   %ebp
    3249:	mov    %esp,%ebp
    324b:	push   %edi
    324c:	push   %esi
    324d:	push   %ebx
    324e:	sub    $0xc,%esp
    3251:	mov    0x8(%ebp),%esi
    3254:	call   3259 <clContextAddTexture+0x11>
    3259:	pop    %ebx
    325a:	add    $0x6af7,%ebx
    3260:	test   %esi,%esi
    3262:	mov    0xc(%ebp),%edi
    3265:	je     32ac <clContextAddTexture+0x64>
    3267:	test   %edi,%edi
    3269:	je     32ac <clContextAddTexture+0x64>
    326b:	mov    0x8(%esi),%edx
    326e:	xor    %eax,%eax
    3270:	cmp    $0x0,%edx
    3273:	jbe    3282 <clContextAddTexture+0x3a>
    3275:	mov    0xc(%esi),%ecx
    3278:	cmp    %edi,(%ecx,%eax,4)
    327b:	je     32a4 <clContextAddTexture+0x5c>
    327d:	inc    %eax
    327e:	cmp    %eax,%edx
    3280:	ja     3278 <clContextAddTexture+0x30>
    3282:	lea    0x1(%edx),%eax
    3285:	mov    %eax,0x8(%esi)
    3288:	sub    $0x8,%esp
    328b:	shl    $0x2,%eax
    328e:	push   %eax
    328f:	push   0xc(%esi)
    3292:	call   2ab8 <realloc@plt>
    3297:	mov    0x8(%esi),%edx
    329a:	mov    %eax,0xc(%esi)
    329d:	mov    %edi,-0x4(%eax,%edx,4)
    32a1:	lea    -0x1(%edx),%eax
    32a4:	lea    -0xc(%ebp),%esp
    32a7:	pop    %ebx
    32a8:	pop    %esi
    32a9:	pop    %edi
    32aa:	leave
    32ab:	ret
    32ac:	lea    -0xc(%ebp),%esp
    32af:	pop    %ebx
    32b0:	pop    %esi
    32b1:	mov    $0xffffffff,%eax
    32b6:	pop    %edi
    32b7:	leave
    32b8:	ret
    32b9:	lea    0x0(%esi),%esi

000032bc <clContextAddLight>:
    32bc:	push   %ebp
    32bd:	mov    %esp,%ebp
    32bf:	push   %edi
    32c0:	push   %esi
    32c1:	push   %ebx
    32c2:	sub    $0xc,%esp
    32c5:	mov    0x8(%ebp),%esi
    32c8:	call   32cd <clContextAddLight+0x11>
    32cd:	pop    %ebx
    32ce:	add    $0x6a83,%ebx
    32d4:	test   %esi,%esi
    32d6:	mov    0xc(%ebp),%edi
    32d9:	je     3320 <clContextAddLight+0x64>
    32db:	test   %edi,%edi
    32dd:	je     3320 <clContextAddLight+0x64>
    32df:	mov    0x10(%esi),%edx
    32e2:	xor    %eax,%eax
    32e4:	cmp    $0x0,%edx
    32e7:	jbe    32f6 <clContextAddLight+0x3a>
    32e9:	mov    0x14(%esi),%ecx
    32ec:	cmp    %edi,(%ecx,%eax,4)
    32ef:	je     3318 <clContextAddLight+0x5c>
    32f1:	inc    %eax
    32f2:	cmp    %eax,%edx
    32f4:	ja     32ec <clContextAddLight+0x30>
    32f6:	lea    0x1(%edx),%eax
    32f9:	mov    %eax,0x10(%esi)
    32fc:	sub    $0x8,%esp
    32ff:	shl    $0x2,%eax
    3302:	push   %eax
    3303:	push   0x14(%esi)
    3306:	call   2ab8 <realloc@plt>
    330b:	mov    0x10(%esi),%edx
    330e:	mov    %eax,0x14(%esi)
    3311:	mov    %edi,-0x4(%eax,%edx,4)
    3315:	lea    -0x1(%edx),%eax
    3318:	lea    -0xc(%ebp),%esp
    331b:	pop    %ebx
    331c:	pop    %esi
    331d:	pop    %edi
    331e:	leave
    331f:	ret
    3320:	lea    -0xc(%ebp),%esp
    3323:	pop    %ebx
    3324:	pop    %esi
    3325:	mov    $0xffffffff,%eax
    332a:	pop    %edi
    332b:	leave
    332c:	ret
    332d:	lea    0x0(%esi),%esi

00003330 <clContextAddModel>:
    3330:	push   %ebp
    3331:	mov    %esp,%ebp
    3333:	push   %edi
    3334:	push   %esi
    3335:	push   %ebx
    3336:	sub    $0xc,%esp
    3339:	mov    0x8(%ebp),%edi
    333c:	call   3341 <clContextAddModel+0x11>
    3341:	pop    %ebx
    3342:	add    $0x6a0f,%ebx
    3348:	test   %edi,%edi
    334a:	je     33be <clContextAddModel+0x8e>
    334c:	mov    0xc(%ebp),%eax
    334f:	test   %eax,%eax
    3351:	je     33be <clContextAddModel+0x8e>
    3353:	mov    0x18(%edi),%edx
    3356:	xor    %eax,%eax
    3358:	cmp    $0x0,%edx
    335b:	jbe    336d <clContextAddModel+0x3d>
    335d:	mov    0x1c(%edi),%ecx
    3360:	mov    0xc(%ebp),%esi
    3363:	cmp    %esi,(%ecx,%eax,4)
    3366:	je     33b6 <clContextAddModel+0x86>
    3368:	inc    %eax
    3369:	cmp    %eax,%edx
    336b:	ja     3360 <clContextAddModel+0x30>
    336d:	lea    0x1(%edx),%eax
    3370:	sub    $0x8,%esp
    3373:	mov    %eax,0x18(%edi)
    3376:	shl    $0x2,%eax
    3379:	push   %eax
    337a:	push   0x1c(%edi)
    337d:	call   2ab8 <realloc@plt>
    3382:	mov    0xc(%ebp),%ecx
    3385:	mov    0x18(%edi),%edx
    3388:	mov    0x4(%ecx),%esi
    338b:	mov    %edx,-0x10(%ebp)
    338e:	mov    %ecx,-0x4(%eax,%edx,4)
    3392:	add    $0x10,%esp
    3395:	xor    %edx,%edx
    3397:	cmp    $0x0,%esi
    339a:	mov    %eax,0x1c(%edi)
    339d:	mov    %edi,(%ecx)
    339f:	jbe    33b2 <clContextAddModel+0x82>
    33a1:	mov    0xc(%ebp),%eax
    33a4:	mov    0x8(%eax),%ecx
    33a7:	nop
    33a8:	mov    (%ecx,%edx,4),%eax
    33ab:	inc    %edx
    33ac:	cmp    %edx,%esi
    33ae:	mov    %edi,(%eax)
    33b0:	ja     33a8 <clContextAddModel+0x78>
    33b2:	mov    -0x10(%ebp),%eax
    33b5:	dec    %eax
    33b6:	lea    -0xc(%ebp),%esp
    33b9:	pop    %ebx
    33ba:	pop    %esi
    33bb:	pop    %edi
    33bc:	leave
    33bd:	ret
    33be:	lea    -0xc(%ebp),%esp
    33c1:	pop    %ebx
    33c2:	pop    %esi
    33c3:	mov    $0xffffffff,%eax
    33c8:	pop    %edi
    33c9:	leave
    33ca:	ret
    33cb:	nop

000033cc <clCopyColour>:
    33cc:	push   %ebp
    33cd:	mov    %esp,%ebp
    33cf:	mov    0x8(%ebp),%edx
    33d2:	test   %edx,%edx
    33d4:	mov    0xc(%ebp),%ecx
    33d7:	je     33f8 <clCopyColour+0x2c>
    33d9:	test   %ecx,%ecx
    33db:	je     33f8 <clCopyColour+0x2c>
    33dd:	mov    (%ecx),%eax
    33df:	mov    %eax,(%edx)
    33e1:	mov    0x4(%ecx),%eax
    33e4:	mov    %eax,0x4(%edx)
    33e7:	mov    0x8(%ecx),%eax
    33ea:	mov    %eax,0x8(%edx)
    33ed:	mov    0xc(%ecx),%eax
    33f0:	mov    %eax,0xc(%edx)
    33f3:	leave
    33f4:	mov    %edx,%eax
    33f6:	ret
    33f7:	nop
    33f8:	xor    %eax,%eax
    33fa:	leave
    33fb:	ret

000033fc <clCopyVertex>:
    33fc:	push   %ebp
    33fd:	mov    %esp,%ebp
    33ff:	mov    0x8(%ebp),%edx
    3402:	test   %edx,%edx
    3404:	mov    0xc(%ebp),%ecx
    3407:	je     3424 <clCopyVertex+0x28>
    3409:	test   %ecx,%ecx
    340b:	je     3424 <clCopyVertex+0x28>
    340d:	mov    (%ecx),%eax
    340f:	mov    %eax,(%edx)
    3411:	mov    0x4(%ecx),%eax
    3414:	mov    %eax,0x4(%edx)
    3417:	mov    0x8(%ecx),%eax
    341a:	mov    %eax,0x8(%edx)
    341d:	leave
    341e:	mov    %edx,%eax
    3420:	ret
    3421:	lea    0x0(%esi),%esi
    3424:	xor    %eax,%eax
    3426:	leave
    3427:	ret

00003428 <clCopyNormal>:
    3428:	push   %ebp
    3429:	mov    %esp,%ebp
    342b:	mov    0x8(%ebp),%edx
    342e:	test   %edx,%edx
    3430:	mov    0xc(%ebp),%ecx
    3433:	je     3450 <clCopyNormal+0x28>
    3435:	test   %ecx,%ecx
    3437:	je     3450 <clCopyNormal+0x28>
    3439:	mov    (%ecx),%eax
    343b:	mov    %eax,(%edx)
    343d:	mov    0x4(%ecx),%eax
    3440:	mov    %eax,0x4(%edx)
    3443:	mov    0x8(%ecx),%eax
    3446:	mov    %eax,0x8(%edx)
    3449:	leave
    344a:	mov    %edx,%eax
    344c:	ret
    344d:	lea    0x0(%esi),%esi
    3450:	xor    %eax,%eax
    3452:	leave
    3453:	ret

00003454 <clCopyTexCoord>:
    3454:	push   %ebp
    3455:	mov    %esp,%ebp
    3457:	mov    0x8(%ebp),%edx
    345a:	test   %edx,%edx
    345c:	mov    0xc(%ebp),%ecx
    345f:	je     3474 <clCopyTexCoord+0x20>
    3461:	test   %ecx,%ecx
    3463:	je     3474 <clCopyTexCoord+0x20>
    3465:	mov    (%ecx),%eax
    3467:	mov    %eax,(%edx)
    3469:	mov    0x4(%ecx),%eax
    346c:	mov    %eax,0x4(%edx)
    346f:	leave
    3470:	mov    %edx,%eax
    3472:	ret
    3473:	nop
    3474:	xor    %eax,%eax
    3476:	leave
    3477:	ret

00003478 <clCopyEdgeFlag>:
    3478:	push   %ebp
    3479:	mov    %esp,%ebp
    347b:	mov    0x8(%ebp),%edx
    347e:	test   %edx,%edx
    3480:	mov    0xc(%ebp),%eax
    3483:	je     3494 <clCopyEdgeFlag+0x1c>
    3485:	test   %eax,%eax
    3487:	je     3494 <clCopyEdgeFlag+0x1c>
    3489:	mov    (%eax),%al
    348b:	mov    %al,(%edx)
    348d:	leave
    348e:	mov    %edx,%eax
    3490:	ret
    3491:	lea    0x0(%esi),%esi
    3494:	xor    %eax,%eax
    3496:	leave
    3497:	ret

00003498 <clCopyMatrix>:
    3498:	push   %ebp
    3499:	mov    %esp,%ebp
    349b:	push   %edi
    349c:	push   %esi
    349d:	mov    0x8(%ebp),%eax
    34a0:	test   %eax,%eax
    34a2:	mov    0xc(%ebp),%esi
    34a5:	je     34bc <clCopyMatrix+0x24>
    34a7:	test   %esi,%esi
    34a9:	je     34bc <clCopyMatrix+0x24>
    34ab:	cld
    34ac:	mov    $0x10,%ecx
    34b1:	mov    %eax,%edi
    34b3:	rep movsl %ds:(%esi),%es:(%edi)
    34b5:	pop    %esi
    34b6:	pop    %edi
    34b7:	leave
    34b8:	ret
    34b9:	lea    0x0(%esi),%esi
    34bc:	pop    %esi
    34bd:	xor    %eax,%eax
    34bf:	pop    %edi
    34c0:	leave
    34c1:	ret
    34c2:	mov    %esi,%esi

000034c4 <clCopyImage>:
    34c4:	push   %ebp
    34c5:	mov    %esp,%ebp
    34c7:	push   %edi
    34c8:	push   %esi
    34c9:	push   %ebx
    34ca:	sub    $0xc,%esp
    34cd:	mov    0x8(%ebp),%eax
    34d0:	call   34d5 <clCopyImage+0x11>
    34d5:	pop    %ebx
    34d6:	add    $0x687b,%ebx
    34dc:	test   %eax,%eax
    34de:	je     3524 <clCopyImage+0x60>
    34e0:	mov    0xc(%ebp),%edi
    34e3:	test   %edi,%edi
    34e5:	je     3524 <clCopyImage+0x60>
    34e7:	sub    $0xc,%esp
    34ea:	push   0x8(%ebp)
    34ed:	call   2758 <clClearImage@plt>
    34f2:	mov    0x8(%ebp),%edi
    34f5:	mov    0xc(%ebp),%esi
    34f8:	cld
    34f9:	mov    $0x5,%ecx
    34fe:	rep movsl %ds:(%esi),%es:(%edi)
    3500:	pop    %esi
    3501:	push   0x8(%ebp)
    3504:	call   2c88 <clImageDataSize@plt>
    3509:	add    $0x10,%esp
    350c:	test   %eax,%eax
    350e:	mov    %eax,%esi
    3510:	jne    3530 <clCopyImage+0x6c>
    3512:	xor    %eax,%eax
    3514:	mov    0x8(%ebp),%edi
    3517:	mov    %eax,0x10(%edi)
    351a:	lea    -0xc(%ebp),%esp
    351d:	pop    %ebx
    351e:	pop    %esi
    351f:	mov    %edi,%eax
    3521:	pop    %edi
    3522:	leave
    3523:	ret
    3524:	lea    -0xc(%ebp),%esp
    3527:	pop    %ebx
    3528:	pop    %esi
    3529:	xor    %eax,%eax
    352b:	pop    %edi
    352c:	leave
    352d:	ret
    352e:	mov    %esi,%esi
    3530:	sub    $0xc,%esp
    3533:	push   %eax
    3534:	call   2888 <malloc@plt>
    3539:	add    $0x10,%esp
    353c:	test   %eax,%eax
    353e:	je     3512 <clCopyImage+0x4e>
    3540:	mov    0x8(%ebp),%edx
    3543:	mov    %eax,0x10(%edx)
    3546:	mov    0xc(%ebp),%ecx
    3549:	mov    0x10(%ecx),%edx
    354c:	test   %edx,%edx
    354e:	je     3512 <clCopyImage+0x4e>
    3550:	push   %ecx
    3551:	push   %esi
    3552:	push   %edx
    3553:	push   %eax
    3554:	call   2ae8 <memcpy@plt>
    3559:	add    $0x10,%esp
    355c:	jmp    3514 <clCopyImage+0x50>
    355e:	mov    %esi,%esi

00003560 <clCopyLight>:
    3560:	push   %ebp
    3561:	mov    %esp,%ebp
    3563:	push   %edi
    3564:	push   %esi
    3565:	push   %ebx
    3566:	sub    $0xc,%esp
    3569:	mov    0x8(%ebp),%esi
    356c:	call   3571 <clCopyLight+0x11>
    3571:	pop    %ebx
    3572:	add    $0x67df,%ebx
    3578:	test   %esi,%esi
    357a:	mov    0xc(%ebp),%edi
    357d:	je     35a8 <clCopyLight+0x48>
    357f:	test   %edi,%edi
    3581:	je     35a8 <clCopyLight+0x48>
    3583:	sub    $0xc,%esp
    3586:	push   %esi
    3587:	call   2788 <clClearLight@plt>
    358c:	add    $0xc,%esp
    358f:	push   $0x68
    3591:	push   %edi
    3592:	push   %esi
    3593:	call   2ae8 <memcpy@plt>
    3598:	movl   $0x0,0x64(%eax)
    359f:	lea    -0xc(%ebp),%esp
    35a2:	pop    %ebx
    35a3:	pop    %esi
    35a4:	pop    %edi
    35a5:	leave
    35a6:	ret
    35a7:	nop
    35a8:	lea    -0xc(%ebp),%esp
    35ab:	pop    %ebx
    35ac:	pop    %esi
    35ad:	xor    %eax,%eax
    35af:	pop    %edi
    35b0:	leave
    35b1:	ret
    35b2:	mov    %esi,%esi

000035b4 <clCopyMaterial>:
    35b4:	push   %ebp
    35b5:	mov    %esp,%ebp
    35b7:	push   %edi
    35b8:	push   %esi
    35b9:	push   %ebx
    35ba:	sub    $0xc,%esp
    35bd:	mov    0x8(%ebp),%esi
    35c0:	call   35c5 <clCopyMaterial+0x11>
    35c5:	pop    %ebx
    35c6:	add    $0x678b,%ebx
    35cc:	test   %esi,%esi
    35ce:	mov    0xc(%ebp),%edi
    35d1:	je     35fc <clCopyMaterial+0x48>
    35d3:	test   %edi,%edi
    35d5:	je     35fc <clCopyMaterial+0x48>
    35d7:	sub    $0xc,%esp
    35da:	push   %esi
    35db:	call   25d8 <clClearMaterial@plt>
    35e0:	add    $0xc,%esp
    35e3:	push   $0x4c
    35e5:	push   %edi
    35e6:	push   %esi
    35e7:	call   2ae8 <memcpy@plt>
    35ec:	movl   $0x0,0x48(%eax)
    35f3:	lea    -0xc(%ebp),%esp
    35f6:	pop    %ebx
    35f7:	pop    %esi
    35f8:	pop    %edi
    35f9:	leave
    35fa:	ret
    35fb:	nop
    35fc:	lea    -0xc(%ebp),%esp
    35ff:	pop    %ebx
    3600:	pop    %esi
    3601:	xor    %eax,%eax
    3603:	pop    %edi
    3604:	leave
    3605:	ret
    3606:	mov    %esi,%esi

00003608 <clCopyTexture>:
    3608:	push   %ebp
    3609:	mov    %esp,%ebp
    360b:	push   %edi
    360c:	push   %esi
    360d:	push   %ebx
    360e:	sub    $0xc,%esp
    3611:	mov    0x8(%ebp),%esi
    3614:	call   3619 <clCopyTexture+0x11>
    3619:	pop    %ebx
    361a:	add    $0x6737,%ebx
    3620:	test   %esi,%esi
    3622:	je     3664 <clCopyTexture+0x5c>
    3624:	mov    0xc(%ebp),%ecx
    3627:	test   %ecx,%ecx
    3629:	je     3664 <clCopyTexture+0x5c>
    362b:	sub    $0xc,%esp
    362e:	push   0x8(%ebp)
    3631:	call   28b8 <clClearTexture@plt>
    3636:	mov    0x8(%ebp),%edi
    3639:	mov    0xc(%ebp),%esi
    363c:	cld
    363d:	mov    $0xa,%ecx
    3642:	rep movsl %ds:(%esi),%es:(%edi)
    3644:	pop    %eax
    3645:	pop    %edx
    3646:	push   0xc(%ebp)
    3649:	push   0x8(%ebp)
    364c:	call   2808 <clCopyImage@plt>
    3651:	mov    0x8(%ebp),%eax
    3654:	movl   $0x0,0x24(%eax)
    365b:	lea    -0xc(%ebp),%esp
    365e:	pop    %ebx
    365f:	pop    %esi
    3660:	pop    %edi
    3661:	leave
    3662:	ret
    3663:	nop
    3664:	lea    -0xc(%ebp),%esp
    3667:	pop    %ebx
    3668:	pop    %esi
    3669:	xor    %eax,%eax
    366b:	pop    %edi
    366c:	leave
    366d:	ret
    366e:	mov    %esi,%esi

00003670 <clCopyPrimitiveSet>:
    3670:	push   %ebp
    3671:	mov    %esp,%ebp
    3673:	push   %edi
    3674:	push   %esi
    3675:	push   %ebx
    3676:	sub    $0xc,%esp
    3679:	mov    0x8(%ebp),%edi
    367c:	call   3681 <clCopyPrimitiveSet+0x11>
    3681:	pop    %ebx
    3682:	add    $0x66cf,%ebx
    3688:	test   %edi,%edi
    368a:	mov    0xc(%ebp),%esi
    368d:	je     36d0 <clCopyPrimitiveSet+0x60>
    368f:	test   %esi,%esi
    3691:	je     36d0 <clCopyPrimitiveSet+0x60>
    3693:	sub    $0xc,%esp
    3696:	push   0x8(%ebp)
    3699:	call   2878 <clClearPrimitiveSet@plt>
    369e:	mov    (%esi),%edx
    36a0:	mov    0x8(%ebp),%edi
    36a3:	mov    %edx,(%edi)
    36a5:	mov    0x4(%esi),%edx
    36a8:	mov    0x8(%ebp),%ecx
    36ab:	mov    %edx,0x4(%ecx)
    36ae:	mov    0x8(%esi),%eax
    36b1:	mov    %eax,0x8(%ecx)
    36b4:	mov    %edx,%eax
    36b6:	add    $0x10,%esp
    36b9:	shl    $0x2,%eax
    36bc:	jne    36dc <clCopyPrimitiveSet+0x6c>
    36be:	xor    %eax,%eax
    36c0:	mov    0x8(%ebp),%esi
    36c3:	mov    %eax,0x8(%esi)
    36c6:	lea    -0xc(%ebp),%esp
    36c9:	pop    %ebx
    36ca:	mov    %esi,%eax
    36cc:	pop    %esi
    36cd:	pop    %edi
    36ce:	leave
    36cf:	ret
    36d0:	lea    -0xc(%ebp),%esp
    36d3:	pop    %ebx
    36d4:	pop    %esi
    36d5:	xor    %eax,%eax
    36d7:	pop    %edi
    36d8:	leave
    36d9:	ret
    36da:	mov    %esi,%esi
    36dc:	sub    $0xc,%esp
    36df:	push   %eax
    36e0:	call   2888 <malloc@plt>
    36e5:	add    $0x10,%esp
    36e8:	test   %eax,%eax
    36ea:	mov    %eax,%edx
    36ec:	je     36be <clCopyPrimitiveSet+0x4e>
    36ee:	mov    0x8(%ebp),%edi
    36f1:	mov    %eax,0x8(%edi)
    36f4:	mov    0x8(%esi),%esi
    36f7:	test   %esi,%esi
    36f9:	je     36be <clCopyPrimitiveSet+0x4e>
    36fb:	mov    0x4(%edi),%eax
    36fe:	mov    %eax,%ecx
    3700:	shl    $0x2,%ecx
    3703:	je     36be <clCopyPrimitiveSet+0x4e>
    3705:	cld
    3706:	shr    $0x2,%ecx
    3709:	mov    %edx,%edi
    370b:	rep movsl %ds:(%esi),%es:(%edi)
    370d:	mov    %edx,%eax
    370f:	jmp    36c0 <clCopyPrimitiveSet+0x50>
    3711:	lea    0x0(%esi),%esi

00003714 <clCopyMesh>:
    3714:	push   %ebp
    3715:	mov    %esp,%ebp
    3717:	push   %edi
    3718:	push   %esi
    3719:	push   %ebx
    371a:	sub    $0xc,%esp
    371d:	mov    0x8(%ebp),%eax
    3720:	call   3725 <clCopyMesh+0x11>
    3725:	pop    %ebx
    3726:	add    $0x662b,%ebx
    372c:	test   %eax,%eax
    372e:	je     3828 <clCopyMesh+0x114>
    3734:	mov    0xc(%ebp),%edx
    3737:	test   %edx,%edx
    3739:	je     3828 <clCopyMesh+0x114>
    373f:	sub    $0xc,%esp
    3742:	push   0x8(%ebp)
    3745:	call   2768 <clClearMesh@plt>
    374a:	cld
    374b:	mov    $0xe,%ecx
    3750:	mov    0x8(%ebp),%edi
    3753:	mov    0xc(%ebp),%esi
    3756:	rep movsl %ds:(%esi),%es:(%edi)
    3758:	mov    0xc(%ebp),%ecx
    375b:	mov    0x4(%ecx),%eax
    375e:	add    $0x10,%esp
    3761:	test   %eax,%eax
    3763:	jne    39a8 <clCopyMesh+0x294>
    3769:	mov    0x8(%ebp),%esi
    376c:	mov    0x14(%esi),%edx
    376f:	lea    (%edx,%edx,2),%eax
    3772:	shl    $0x2,%eax
    3775:	jne    3958 <clCopyMesh+0x244>
    377b:	xor    %eax,%eax
    377d:	mov    0x8(%ebp),%esi
    3780:	mov    %eax,0x18(%esi)
    3783:	mov    %edx,%eax
    3785:	shl    $0x4,%eax
    3788:	jne    3912 <clCopyMesh+0x1fe>
    378e:	xor    %eax,%eax
    3790:	mov    0x8(%ebp),%ecx
    3793:	mov    %eax,0x1c(%ecx)
    3796:	lea    (%edx,%edx,2),%eax
    3799:	shl    $0x2,%eax
    379c:	jne    38bf <clCopyMesh+0x1ab>
    37a2:	xor    %eax,%eax
    37a4:	mov    0x8(%ebp),%esi
    37a7:	mov    %eax,0x20(%esi)
    37aa:	mov    %edx,%eax
    37ac:	shl    $0x3,%eax
    37af:	jne    3879 <clCopyMesh+0x165>
    37b5:	xor    %eax,%eax
    37b7:	mov    0x8(%ebp),%ecx
    37ba:	test   %edx,%edx
    37bc:	mov    %eax,0x24(%ecx)
    37bf:	jne    3832 <clCopyMesh+0x11e>
    37c1:	xor    %eax,%eax
    37c3:	mov    0x8(%ebp),%edx
    37c6:	mov    %eax,0x28(%edx)
    37c9:	mov    0x2c(%edx),%edx
    37cc:	mov    %edx,%ecx
    37ce:	xor    %eax,%eax
    37d0:	shl    $0x2,%ecx
    37d3:	jne    39d7 <clCopyMesh+0x2c3>
    37d9:	mov    0x8(%ebp),%ecx
    37dc:	xor    %esi,%esi
    37de:	cmp    $0x0,%edx
    37e1:	mov    %eax,0x30(%ecx)
    37e4:	jbe    3814 <clCopyMesh+0x100>
    37e6:	mov    %esi,%esi
    37e8:	mov    0xc(%ebp),%ecx
    37eb:	sub    $0x8,%esp
    37ee:	mov    0x30(%ecx),%eax
    37f1:	push   (%eax,%esi,4)
    37f4:	push   %eax
    37f5:	call   2648 <clNewPrimitiveSet@plt>
    37fa:	mov    %eax,(%esp)
    37fd:	call   2cf8 <clCopyPrimitiveSet@plt>
    3802:	mov    0x8(%ebp),%edi
    3805:	mov    0x30(%edi),%edx
    3808:	mov    %eax,(%edx,%esi,4)
    380b:	inc    %esi
    380c:	add    $0x10,%esp
    380f:	cmp    %esi,0x2c(%edi)
    3812:	ja     37e8 <clCopyMesh+0xd4>
    3814:	mov    0x8(%ebp),%esi
    3817:	movl   $0x0,0x34(%esi)
    381e:	lea    -0xc(%ebp),%esp
    3821:	pop    %ebx
    3822:	mov    %esi,%eax
    3824:	pop    %esi
    3825:	pop    %edi
    3826:	leave
    3827:	ret
    3828:	lea    -0xc(%ebp),%esp
    382b:	pop    %ebx
    382c:	pop    %esi
    382d:	xor    %eax,%eax
    382f:	pop    %edi
    3830:	leave
    3831:	ret
    3832:	sub    $0xc,%esp
    3835:	push   %edx
    3836:	call   2888 <malloc@plt>
    383b:	add    $0x10,%esp
    383e:	test   %eax,%eax
    3840:	mov    %eax,%edx
    3842:	je     37c1 <clCopyMesh+0xad>
    3848:	mov    0x8(%ebp),%esi
    384b:	mov    %eax,0x28(%esi)
    384e:	mov    0xc(%ebp),%eax
    3851:	mov    0x28(%eax),%ecx
    3854:	test   %ecx,%ecx
    3856:	je     37c1 <clCopyMesh+0xad>
    385c:	mov    0x14(%esi),%eax
    385f:	shl    $0x4,%eax
    3862:	je     37c1 <clCopyMesh+0xad>
    3868:	push   %esi
    3869:	push   %eax
    386a:	push   %ecx
    386b:	push   %edx
    386c:	call   2ae8 <memcpy@plt>
    3871:	add    $0x10,%esp
    3874:	jmp    37c3 <clCopyMesh+0xaf>
    3879:	sub    $0xc,%esp
    387c:	push   %eax
    387d:	call   2888 <malloc@plt>
    3882:	add    $0x10,%esp
    3885:	test   %eax,%eax
    3887:	mov    0x14(%esi),%edx
    388a:	je     37b5 <clCopyMesh+0xa1>
    3890:	mov    %eax,0x24(%esi)
    3893:	mov    0xc(%ebp),%ecx
    3896:	mov    0x24(%ecx),%esi
    3899:	test   %esi,%esi
    389b:	je     37b5 <clCopyMesh+0xa1>
    38a1:	mov    %edx,%ecx
    38a3:	shl    $0x3,%ecx
    38a6:	je     37b5 <clCopyMesh+0xa1>
    38ac:	cld
    38ad:	shr    $0x2,%ecx
    38b0:	mov    %eax,%edi
    38b2:	rep movsl %ds:(%esi),%es:(%edi)
    38b4:	mov    0x8(%ebp),%esi
    38b7:	mov    0x14(%esi),%edx
    38ba:	jmp    37b7 <clCopyMesh+0xa3>
    38bf:	sub    $0xc,%esp
    38c2:	push   %eax
    38c3:	call   2888 <malloc@plt>
    38c8:	add    $0x10,%esp
    38cb:	mov    0x8(%ebp),%esi
    38ce:	test   %eax,%eax
    38d0:	mov    %eax,-0x14(%ebp)
    38d3:	mov    0x14(%esi),%edx
    38d6:	je     37a2 <clCopyMesh+0x8e>
    38dc:	mov    %eax,0x20(%esi)
    38df:	mov    0xc(%ebp),%eax
    38e2:	mov    0x20(%eax),%esi
    38e5:	test   %esi,%esi
    38e7:	je     37a2 <clCopyMesh+0x8e>
    38ed:	lea    (%edx,%edx,2),%edi
    38f0:	mov    %edi,%ecx
    38f2:	shl    $0x2,%ecx
    38f5:	je     37a2 <clCopyMesh+0x8e>
    38fb:	cld
    38fc:	shr    $0x2,%ecx
    38ff:	mov    -0x14(%ebp),%edi
    3902:	rep movsl %ds:(%esi),%es:(%edi)
    3904:	mov    0x8(%ebp),%esi
    3907:	mov    -0x14(%ebp),%eax
    390a:	mov    0x14(%esi),%edx
    390d:	jmp    37a4 <clCopyMesh+0x90>
    3912:	sub    $0xc,%esp
    3915:	push   %eax
    3916:	call   2888 <malloc@plt>
    391b:	add    $0x10,%esp
    391e:	test   %eax,%eax
    3920:	mov    0x14(%esi),%edx
    3923:	je     378e <clCopyMesh+0x7a>
    3929:	mov    %eax,0x1c(%esi)
    392c:	mov    0xc(%ebp),%ecx
    392f:	mov    0x1c(%ecx),%esi
    3932:	test   %esi,%esi
    3934:	je     378e <clCopyMesh+0x7a>
    393a:	mov    %edx,%ecx
    393c:	shl    $0x4,%ecx
    393f:	je     378e <clCopyMesh+0x7a>
    3945:	cld
    3946:	shr    $0x2,%ecx
    3949:	mov    %eax,%edi
    394b:	rep movsl %ds:(%esi),%es:(%edi)
    394d:	mov    0x8(%ebp),%esi
    3950:	mov    0x14(%esi),%edx
    3953:	jmp    3790 <clCopyMesh+0x7c>
    3958:	sub    $0xc,%esp
    395b:	push   %eax
    395c:	call   2888 <malloc@plt>
    3961:	add    $0x10,%esp
    3964:	test   %eax,%eax
    3966:	mov    %eax,-0x10(%ebp)
    3969:	mov    0x14(%esi),%edx
    396c:	je     377b <clCopyMesh+0x67>
    3972:	mov    %eax,0x18(%esi)
    3975:	mov    0xc(%ebp),%eax
    3978:	mov    0x18(%eax),%esi
    397b:	test   %esi,%esi
    397d:	je     377b <clCopyMesh+0x67>
    3983:	lea    (%edx,%edx,2),%edi
    3986:	mov    %edi,%ecx
    3988:	shl    $0x2,%ecx
    398b:	je     377b <clCopyMesh+0x67>
    3991:	cld
    3992:	shr    $0x2,%ecx
    3995:	mov    -0x10(%ebp),%edi
    3998:	rep movsl %ds:(%esi),%es:(%edi)
    399a:	mov    0x8(%ebp),%ecx
    399d:	mov    -0x10(%ebp),%eax
    39a0:	mov    0x14(%ecx),%edx
    39a3:	jmp    377d <clCopyMesh+0x69>
    39a8:	sub    $0x8,%esp
    39ab:	push   %eax
    39ac:	push   %edi
    39ad:	call   2a58 <clNewColour@plt>
    39b2:	mov    %eax,(%esp)
    39b5:	call   25f8 <clCopyColour@plt>
    39ba:	mov    0x8(%ebp),%edx
    39bd:	mov    0x8(%ebp),%esi
    39c0:	mov    %eax,0x4(%edx)
    39c3:	mov    0x14(%esi),%edx
    39c6:	lea    (%edx,%edx,2),%eax
    39c9:	add    $0x10,%esp
    39cc:	shl    $0x2,%eax
    39cf:	je     377b <clCopyMesh+0x67>
    39d5:	jmp    3958 <clCopyMesh+0x244>
    39d7:	sub    $0xc,%esp
    39da:	push   %ecx
    39db:	call   2888 <malloc@plt>
    39e0:	mov    0x8(%ebp),%edi
    39e3:	add    $0x10,%esp
    39e6:	mov    0x2c(%edi),%edx
    39e9:	jmp    37d9 <clCopyMesh+0xc5>
    39ee:	mov    %esi,%esi

000039f0 <clCopyModel>:
    39f0:	push   %ebp
    39f1:	mov    %esp,%ebp
    39f3:	push   %edi
    39f4:	push   %esi
    39f5:	push   %ebx
    39f6:	sub    $0xc,%esp
    39f9:	mov    0x8(%ebp),%esi
    39fc:	call   3a01 <clCopyModel+0x11>
    3a01:	pop    %ebx
    3a02:	add    $0x634f,%ebx
    3a08:	test   %esi,%esi
    3a0a:	je     3a80 <clCopyModel+0x90>
    3a0c:	mov    0xc(%ebp),%eax
    3a0f:	test   %eax,%eax
    3a11:	je     3a80 <clCopyModel+0x90>
    3a13:	sub    $0xc,%esp
    3a16:	push   %esi
    3a17:	call   2898 <clClearModel@plt>
    3a1c:	mov    0xc(%ebp),%edx
    3a1f:	mov    (%edx),%eax
    3a21:	mov    %eax,(%esi)
    3a23:	mov    0xc(%ebp),%ecx
    3a26:	mov    0x4(%ecx),%edx
    3a29:	mov    %edx,0x4(%esi)
    3a2c:	mov    0x8(%ecx),%edi
    3a2f:	add    $0x10,%esp
    3a32:	xor    %eax,%eax
    3a34:	shl    $0x2,%edx
    3a37:	mov    %edi,0x8(%esi)
    3a3a:	jne    3a8a <clCopyModel+0x9a>
    3a3c:	mov    0x4(%esi),%ecx
    3a3f:	xor    %edi,%edi
    3a41:	test   %ecx,%ecx
    3a43:	mov    %eax,0x8(%esi)
    3a46:	jne    3a54 <clCopyModel+0x64>
    3a48:	lea    -0xc(%ebp),%esp
    3a4b:	pop    %ebx
    3a4c:	mov    %esi,%eax
    3a4e:	pop    %esi
    3a4f:	pop    %edi
    3a50:	leave
    3a51:	ret
    3a52:	mov    %esi,%esi
    3a54:	mov    0xc(%ebp),%ecx
    3a57:	sub    $0x8,%esp
    3a5a:	mov    0x8(%ecx),%eax
    3a5d:	push   (%eax,%edi,4)
    3a60:	push   %eax
    3a61:	call   2848 <clNewMesh@plt>
    3a66:	mov    %eax,(%esp)
    3a69:	call   2c18 <clCopyMesh@plt>
    3a6e:	mov    0x8(%esi),%edx
    3a71:	mov    %eax,(%edx,%edi,4)
    3a74:	inc    %edi
    3a75:	add    $0x10,%esp
    3a78:	cmp    %edi,0x4(%esi)
    3a7b:	ja     3a54 <clCopyModel+0x64>
    3a7d:	jmp    3a48 <clCopyModel+0x58>
    3a7f:	nop
    3a80:	lea    -0xc(%ebp),%esp
    3a83:	pop    %ebx
    3a84:	pop    %esi
    3a85:	xor    %eax,%eax
    3a87:	pop    %edi
    3a88:	leave
    3a89:	ret
    3a8a:	sub    $0xc,%esp
    3a8d:	push   %edx
    3a8e:	call   2888 <malloc@plt>
    3a93:	mov    0x4(%esi),%ecx
    3a96:	add    $0x10,%esp
    3a99:	xor    %edi,%edi
    3a9b:	test   %ecx,%ecx
    3a9d:	mov    %eax,0x8(%esi)
    3aa0:	je     3a48 <clCopyModel+0x58>
    3aa2:	jmp    3a54 <clCopyModel+0x64>

00003aa4 <clCopyContext>:
    3aa4:	push   %ebp
    3aa5:	mov    %esp,%ebp
    3aa7:	push   %edi
    3aa8:	push   %esi
    3aa9:	push   %ebx
    3aaa:	sub    $0xc,%esp
    3aad:	mov    0x8(%ebp),%eax
    3ab0:	call   3ab5 <clCopyContext+0x11>
    3ab5:	pop    %ebx
    3ab6:	add    $0x629b,%ebx
    3abc:	test   %eax,%eax
    3abe:	je     3c10 <clCopyContext+0x16c>
    3ac4:	mov    0xc(%ebp),%edx
    3ac7:	test   %edx,%edx
    3ac9:	je     3c10 <clCopyContext+0x16c>
    3acf:	sub    $0xc,%esp
    3ad2:	push   %eax
    3ad3:	call   2c98 <clClearContext@plt>
    3ad8:	call   2a88 <clNewContext@plt>
    3add:	mov    %eax,%esi
    3adf:	mov    0xc(%ebp),%eax
    3ae2:	mov    (%eax),%edx
    3ae4:	mov    %edx,%ecx
    3ae6:	add    $0x10,%esp
    3ae9:	xor    %eax,%eax
    3aeb:	shl    $0x2,%ecx
    3aee:	mov    %edx,(%esi)
    3af0:	jne    3c1a <clCopyContext+0x176>
    3af6:	xor    %edi,%edi
    3af8:	cmp    $0x0,%edx
    3afb:	mov    %eax,0x4(%esi)
    3afe:	jbe    3b28 <clCopyContext+0x84>
    3b00:	mov    0xc(%ebp),%edx
    3b03:	sub    $0x8,%esp
    3b06:	mov    0x4(%edx),%eax
    3b09:	push   (%eax,%edi,4)
    3b0c:	push   %eax
    3b0d:	call   2748 <clNewMaterial@plt>
    3b12:	mov    %eax,(%esp)
    3b15:	call   27f8 <clCopyMaterial@plt>
    3b1a:	mov    0x4(%esi),%ecx
    3b1d:	mov    %eax,(%ecx,%edi,4)
    3b20:	inc    %edi
    3b21:	add    $0x10,%esp
    3b24:	cmp    %edi,(%esi)
    3b26:	ja     3b00 <clCopyContext+0x5c>
    3b28:	mov    0xc(%ebp),%edi
    3b2b:	mov    0x8(%edi),%edx
    3b2e:	mov    %edx,%ecx
    3b30:	xor    %eax,%eax
    3b32:	shl    $0x2,%ecx
    3b35:	mov    %edx,0x8(%esi)
    3b38:	jne    3c52 <clCopyContext+0x1ae>
    3b3e:	xor    %edi,%edi
    3b40:	cmp    $0x0,%edx
    3b43:	mov    %eax,0xc(%esi)
    3b46:	jbe    3b71 <clCopyContext+0xcd>
    3b48:	mov    0xc(%ebp),%edx
    3b4b:	sub    $0x8,%esp
    3b4e:	mov    0xc(%edx),%eax
    3b51:	push   (%eax,%edi,4)
    3b54:	push   %ecx
    3b55:	call   2b38 <clNewTexture@plt>
    3b5a:	mov    %eax,(%esp)
    3b5d:	call   2d48 <clCopyTexture@plt>
    3b62:	mov    0xc(%esi),%ecx
    3b65:	mov    %eax,(%ecx,%edi,4)
    3b68:	inc    %edi
    3b69:	add    $0x10,%esp
    3b6c:	cmp    %edi,0x8(%esi)
    3b6f:	ja     3b48 <clCopyContext+0xa4>
    3b71:	mov    0xc(%ebp),%edi
    3b74:	mov    0x10(%edi),%edx
    3b77:	mov    %edx,%ecx
    3b79:	xor    %eax,%eax
    3b7b:	shl    $0x2,%ecx
    3b7e:	mov    %edx,0x10(%esi)
    3b81:	jne    3c3e <clCopyContext+0x19a>
    3b87:	xor    %edi,%edi
    3b89:	cmp    $0x0,%edx
    3b8c:	mov    %eax,0x14(%esi)
    3b8f:	jbe    3bbd <clCopyContext+0x119>
    3b91:	lea    0x0(%esi),%esi
    3b94:	mov    0xc(%ebp),%edx
    3b97:	sub    $0x8,%esp
    3b9a:	mov    0x14(%edx),%eax
    3b9d:	push   (%eax,%edi,4)
    3ba0:	push   %edx
    3ba1:	call   27b8 <clNewLight@plt>
    3ba6:	mov    %eax,(%esp)
    3ba9:	call   2a08 <clCopyLight@plt>
    3bae:	mov    0x14(%esi),%ecx
    3bb1:	mov    %eax,(%ecx,%edi,4)
    3bb4:	inc    %edi
    3bb5:	add    $0x10,%esp
    3bb8:	cmp    %edi,0x10(%esi)
    3bbb:	ja     3b94 <clCopyContext+0xf0>
    3bbd:	mov    0xc(%ebp),%edi
    3bc0:	mov    0x18(%edi),%edx
    3bc3:	mov    %edx,%ecx
    3bc5:	xor    %eax,%eax
    3bc7:	shl    $0x2,%ecx
    3bca:	mov    %edx,0x18(%esi)
    3bcd:	jne    3c2d <clCopyContext+0x189>
    3bcf:	xor    %edi,%edi
    3bd1:	cmp    $0x0,%edx
    3bd4:	mov    %eax,0x1c(%esi)
    3bd7:	jbe    3c05 <clCopyContext+0x161>
    3bd9:	lea    0x0(%esi),%esi
    3bdc:	mov    0xc(%ebp),%edx
    3bdf:	sub    $0x8,%esp
    3be2:	mov    0x1c(%edx),%eax
    3be5:	push   (%eax,%edi,4)
    3be8:	push   %eax
    3be9:	call   29b8 <clNewModel@plt>
    3bee:	mov    %eax,(%esp)
    3bf1:	call   2938 <clCopyModel@plt>
    3bf6:	mov    0x1c(%esi),%ecx
    3bf9:	mov    %eax,(%ecx,%edi,4)
    3bfc:	inc    %edi
    3bfd:	add    $0x10,%esp
    3c00:	cmp    %edi,0x18(%esi)
    3c03:	ja     3bdc <clCopyContext+0x138>
    3c05:	lea    -0xc(%ebp),%esp
    3c08:	pop    %ebx
    3c09:	mov    %esi,%eax
    3c0b:	pop    %esi
    3c0c:	pop    %edi
    3c0d:	leave
    3c0e:	ret
    3c0f:	nop
    3c10:	lea    -0xc(%ebp),%esp
    3c13:	pop    %ebx
    3c14:	pop    %esi
    3c15:	xor    %eax,%eax
    3c17:	pop    %edi
    3c18:	leave
    3c19:	ret
    3c1a:	sub    $0xc,%esp
    3c1d:	push   %ecx
    3c1e:	call   2888 <malloc@plt>
    3c23:	add    $0x10,%esp
    3c26:	mov    (%esi),%edx
    3c28:	jmp    3af6 <clCopyContext+0x52>
    3c2d:	sub    $0xc,%esp
    3c30:	push   %ecx
    3c31:	call   2888 <malloc@plt>
    3c36:	add    $0x10,%esp
    3c39:	mov    0x18(%esi),%edx
    3c3c:	jmp    3bcf <clCopyContext+0x12b>
    3c3e:	sub    $0xc,%esp
    3c41:	push   %ecx
    3c42:	call   2888 <malloc@plt>
    3c47:	add    $0x10,%esp
    3c4a:	mov    0x10(%esi),%edx
    3c4d:	jmp    3b87 <clCopyContext+0xe3>
    3c52:	sub    $0xc,%esp
    3c55:	push   %ecx
    3c56:	call   2888 <malloc@plt>
    3c5b:	add    $0x10,%esp
    3c5e:	mov    0x8(%esi),%edx
    3c61:	jmp    3b3e <clCopyContext+0x9a>
    3c66:	nop
    3c67:	nop

00003c68 <clDefaultColour>:
    3c68:	push   %ebp
    3c69:	mov    %esp,%ebp
    3c6b:	mov    0x8(%ebp),%edx
    3c6e:	call   3c73 <clDefaultColour+0xb>
    3c73:	pop    %ecx
    3c74:	add    $0x60dd,%ecx
    3c7a:	xor    %eax,%eax
    3c7c:	test   %edx,%edx
    3c7e:	je     3c93 <clDefaultColour+0x2b>
    3c80:	mov    -0x188c(%ecx),%eax
    3c86:	mov    %eax,(%edx)
    3c88:	mov    %eax,0x4(%edx)
    3c8b:	mov    %eax,0x8(%edx)
    3c8e:	mov    %eax,0xc(%edx)
    3c91:	mov    %edx,%eax
    3c93:	leave
    3c94:	ret
    3c95:	lea    0x0(%esi),%esi

00003c98 <clDefaultVertex>:
    3c98:	push   %ebp
    3c99:	mov    %esp,%ebp
    3c9b:	mov    0x8(%ebp),%edx
    3c9e:	call   3ca3 <clDefaultVertex+0xb>
    3ca3:	pop    %ecx
    3ca4:	add    $0x60ad,%ecx
    3caa:	xor    %eax,%eax
    3cac:	test   %edx,%edx
    3cae:	je     3cc0 <clDefaultVertex+0x28>
    3cb0:	mov    -0x1888(%ecx),%eax
    3cb6:	mov    %eax,(%edx)
    3cb8:	mov    %eax,0x4(%edx)
    3cbb:	mov    %eax,0x8(%edx)
    3cbe:	mov    %edx,%eax
    3cc0:	leave
    3cc1:	ret
    3cc2:	mov    %esi,%esi

00003cc4 <clDefaultNormal>:
    3cc4:	push   %ebp
    3cc5:	mov    %esp,%ebp
    3cc7:	mov    0x8(%ebp),%edx
    3cca:	call   3ccf <clDefaultNormal+0xb>
    3ccf:	pop    %ecx
    3cd0:	add    $0x6081,%ecx
    3cd6:	xor    %eax,%eax
    3cd8:	test   %edx,%edx
    3cda:	je     3cf2 <clDefaultNormal+0x2e>
    3cdc:	mov    -0x1888(%ecx),%eax
    3ce2:	mov    %eax,(%edx)
    3ce4:	mov    %eax,0x4(%edx)
    3ce7:	mov    -0x188c(%ecx),%eax
    3ced:	mov    %eax,0x8(%edx)
    3cf0:	mov    %edx,%eax
    3cf2:	leave
    3cf3:	ret

00003cf4 <clDefaultTexCoord>:
    3cf4:	push   %ebp
    3cf5:	mov    %esp,%ebp
    3cf7:	mov    0x8(%ebp),%edx
    3cfa:	call   3cff <clDefaultTexCoord+0xb>
    3cff:	pop    %ecx
    3d00:	add    $0x6051,%ecx
    3d06:	xor    %eax,%eax
    3d08:	test   %edx,%edx
    3d0a:	je     3d19 <clDefaultTexCoord+0x25>
    3d0c:	mov    -0x1888(%ecx),%eax
    3d12:	mov    %eax,(%edx)
    3d14:	mov    %eax,0x4(%edx)
    3d17:	mov    %edx,%eax
    3d19:	leave
    3d1a:	ret
    3d1b:	nop

00003d1c <clDefaultEdgeFlag>:
    3d1c:	push   %ebp
    3d1d:	mov    %esp,%ebp
    3d1f:	mov    0x8(%ebp),%eax
    3d22:	xor    %edx,%edx
    3d24:	test   %eax,%eax
    3d26:	je     3d2d <clDefaultEdgeFlag+0x11>
    3d28:	movb   $0x0,(%eax)
    3d2b:	mov    %eax,%edx
    3d2d:	mov    %edx,%eax
    3d2f:	leave
    3d30:	ret
    3d31:	lea    0x0(%esi),%esi

00003d34 <clDefaultMatrix>:
    3d34:	push   %ebp
    3d35:	mov    %esp,%ebp
    3d37:	mov    0x8(%ebp),%ecx
    3d3a:	push   %ebx
    3d3b:	xor    %eax,%eax
    3d3d:	call   3d42 <clDefaultMatrix+0xe>
    3d42:	pop    %ebx
    3d43:	add    $0x600e,%ebx
    3d49:	test   %ecx,%ecx
    3d4b:	je     3d8a <clDefaultMatrix+0x56>
    3d4d:	mov    -0x1888(%ebx),%eax
    3d53:	mov    -0x188c(%ebx),%edx
    3d59:	mov    %eax,0x4(%ecx)
    3d5c:	mov    %eax,0x8(%ecx)
    3d5f:	mov    %eax,0xc(%ecx)
    3d62:	mov    %eax,0x10(%ecx)
    3d65:	mov    %eax,0x18(%ecx)
    3d68:	mov    %eax,0x1c(%ecx)
    3d6b:	mov    %eax,0x20(%ecx)
    3d6e:	mov    %eax,0x24(%ecx)
    3d71:	mov    %eax,0x2c(%ecx)
    3d74:	mov    %eax,0x30(%ecx)
    3d77:	mov    %eax,0x34(%ecx)
    3d7a:	mov    %eax,0x38(%ecx)
    3d7d:	mov    %edx,(%ecx)
    3d7f:	mov    %edx,0x14(%ecx)
    3d82:	mov    %edx,0x28(%ecx)
    3d85:	mov    %edx,0x3c(%ecx)
    3d88:	mov    %ecx,%eax
    3d8a:	pop    %ebx
    3d8b:	leave
    3d8c:	ret
    3d8d:	lea    0x0(%esi),%esi

00003d90 <clDefaultImage>:
    3d90:	push   %ebp
    3d91:	mov    %esp,%ebp
    3d93:	push   %esi
    3d94:	push   %ebx
    3d95:	sub    $0x10,%esp
    3d98:	mov    0x8(%ebp),%esi
    3d9b:	call   3da0 <clDefaultImage+0x10>
    3da0:	pop    %ebx
    3da1:	add    $0x5fb0,%ebx
    3da7:	xor    %eax,%eax
    3da9:	test   %esi,%esi
    3dab:	je     3e4a <clDefaultImage+0xba>
    3db1:	sub    $0xc,%esp
    3db4:	push   %esi
    3db5:	call   2758 <clClearImage@plt>
    3dba:	movl   $0x2,(%esi)
    3dc0:	movl   $0x2,0x4(%esi)
    3dc7:	movl   $0x1908,0x8(%esi)
    3dce:	movl   $0x1401,0xc(%esi)
    3dd5:	movl   $0x10,(%esp)
    3ddc:	movb   $0xff,-0x18(%ebp)
    3de0:	movb   $0xff,-0x17(%ebp)
    3de4:	movb   $0xff,-0x16(%ebp)
    3de8:	movb   $0xff,-0x15(%ebp)
    3dec:	movb   $0xff,-0x14(%ebp)
    3df0:	movb   $0x0,-0x13(%ebp)
    3df4:	movb   $0x0,-0x12(%ebp)
    3df8:	movb   $0xff,-0x11(%ebp)
    3dfc:	movb   $0x0,-0x10(%ebp)
    3e00:	movb   $0xff,-0xf(%ebp)
    3e04:	movb   $0x0,-0xe(%ebp)
    3e08:	movb   $0xff,-0xd(%ebp)
    3e0c:	movb   $0x0,-0xc(%ebp)
    3e10:	movb   $0x0,-0xb(%ebp)
    3e14:	movb   $0xff,-0xa(%ebp)
    3e18:	movb   $0xff,-0x9(%ebp)
    3e1c:	call   2888 <malloc@plt>
    3e21:	mov    %eax,%edx
    3e23:	add    $0x10,%esp
    3e26:	xor    %eax,%eax
    3e28:	test   %edx,%edx
    3e2a:	je     3e45 <clDefaultImage+0xb5>
    3e2c:	mov    -0x18(%ebp),%ecx
    3e2f:	mov    -0x14(%ebp),%eax
    3e32:	mov    %ecx,(%edx)
    3e34:	mov    %eax,0x4(%edx)
    3e37:	mov    -0x10(%ebp),%ecx
    3e3a:	mov    -0xc(%ebp),%eax
    3e3d:	mov    %eax,0xc(%edx)
    3e40:	mov    %ecx,0x8(%edx)
    3e43:	mov    %edx,%eax
    3e45:	mov    %eax,0x10(%esi)
    3e48:	mov    %esi,%eax
    3e4a:	lea    -0x8(%ebp),%esp
    3e4d:	pop    %ebx
    3e4e:	pop    %esi
    3e4f:	leave
    3e50:	ret
    3e51:	lea    0x0(%esi),%esi

00003e54 <clDefaultLight>:
    3e54:	push   %ebp
    3e55:	mov    %esp,%ebp
    3e57:	push   %esi
    3e58:	mov    0x8(%ebp),%esi
    3e5b:	push   %ebx
    3e5c:	xor    %eax,%eax
    3e5e:	call   3e63 <clDefaultLight+0xf>
    3e63:	pop    %ebx
    3e64:	add    $0x5eed,%ebx
    3e6a:	test   %esi,%esi
    3e6c:	je     3ee6 <clDefaultLight+0x92>
    3e6e:	sub    $0xc,%esp
    3e71:	push   %esi
    3e72:	call   2788 <clClearLight@plt>
    3e77:	mov    -0x1884(%ebx),%eax
    3e7d:	mov    -0x1888(%ebx),%ecx
    3e83:	mov    -0x188c(%ebx),%edx
    3e89:	mov    %eax,0x4c(%esi)
    3e8c:	mov    -0x1880(%ebx),%eax
    3e92:	mov    %eax,0x54(%esi)
    3e95:	movl   $0x4000,(%esi)
    3e9b:	mov    %ecx,0x4(%esi)
    3e9e:	mov    %ecx,0x8(%esi)
    3ea1:	mov    %ecx,0xc(%esi)
    3ea4:	mov    %edx,0x10(%esi)
    3ea7:	mov    %edx,0x14(%esi)
    3eaa:	mov    %edx,0x18(%esi)
    3ead:	mov    %edx,0x1c(%esi)
    3eb0:	mov    %edx,0x20(%esi)
    3eb3:	mov    %edx,0x24(%esi)
    3eb6:	mov    %edx,0x28(%esi)
    3eb9:	mov    %edx,0x2c(%esi)
    3ebc:	mov    %edx,0x30(%esi)
    3ebf:	mov    %ecx,0x34(%esi)
    3ec2:	mov    %ecx,0x38(%esi)
    3ec5:	mov    %edx,0x3c(%esi)
    3ec8:	mov    %ecx,0x40(%esi)
    3ecb:	mov    %ecx,0x44(%esi)
    3ece:	mov    %ecx,0x48(%esi)
    3ed1:	mov    %ecx,0x50(%esi)
    3ed4:	mov    %edx,0x58(%esi)
    3ed7:	mov    %ecx,0x5c(%esi)
    3eda:	mov    %ecx,0x60(%esi)
    3edd:	movl   $0x0,0x64(%esi)
    3ee4:	mov    %esi,%eax
    3ee6:	lea    -0x8(%ebp),%esp
    3ee9:	pop    %ebx
    3eea:	pop    %esi
    3eeb:	leave
    3eec:	ret
    3eed:	lea    0x0(%esi),%esi

00003ef0 <clDefaultMaterial>:
    3ef0:	push   %ebp
    3ef1:	mov    %esp,%ebp
    3ef3:	push   %esi
    3ef4:	mov    0x8(%ebp),%esi
    3ef7:	push   %ebx
    3ef8:	xor    %eax,%eax
    3efa:	call   3eff <clDefaultMaterial+0xf>
    3eff:	pop    %ebx
    3f00:	add    $0x5e51,%ebx
    3f06:	test   %esi,%esi
    3f08:	je     3f6d <clDefaultMaterial+0x7d>
    3f0a:	sub    $0xc,%esp
    3f0d:	push   %esi
    3f0e:	call   25d8 <clClearMaterial@plt>
    3f13:	mov    -0x187c(%ebx),%eax
    3f19:	mov    -0x188c(%ebx),%edx
    3f1f:	mov    -0x1878(%ebx),%ecx
    3f25:	mov    %eax,0x4(%esi)
    3f28:	mov    %eax,0x8(%esi)
    3f2b:	mov    %eax,0xc(%esi)
    3f2e:	mov    -0x1888(%ebx),%eax
    3f34:	mov    %eax,0x24(%esi)
    3f37:	mov    %eax,0x28(%esi)
    3f3a:	mov    %eax,0x2c(%esi)
    3f3d:	mov    %eax,0x34(%esi)
    3f40:	mov    %eax,0x38(%esi)
    3f43:	mov    %eax,0x3c(%esi)
    3f46:	mov    %eax,0x44(%esi)
    3f49:	movl   $0x404,(%esi)
    3f4f:	mov    %edx,0x10(%esi)
    3f52:	mov    %ecx,0x14(%esi)
    3f55:	mov    %ecx,0x18(%esi)
    3f58:	mov    %ecx,0x1c(%esi)
    3f5b:	mov    %edx,0x20(%esi)
    3f5e:	mov    %edx,0x30(%esi)
    3f61:	mov    %edx,0x40(%esi)
    3f64:	movl   $0x0,0x48(%esi)
    3f6b:	mov    %esi,%eax
    3f6d:	lea    -0x8(%ebp),%esp
    3f70:	pop    %ebx
    3f71:	pop    %esi
    3f72:	leave
    3f73:	ret

00003f74 <clDefaultTexture>:
    3f74:	push   %ebp
    3f75:	mov    %esp,%ebp
    3f77:	push   %esi
    3f78:	mov    0x8(%ebp),%esi
    3f7b:	push   %ebx
    3f7c:	xor    %eax,%eax
    3f7e:	call   3f83 <clDefaultTexture+0xf>
    3f83:	pop    %ebx
    3f84:	add    $0x5dcd,%ebx
    3f8a:	test   %esi,%esi
    3f8c:	je     3fc4 <clDefaultTexture+0x50>
    3f8e:	sub    $0xc,%esp
    3f91:	push   %esi
    3f92:	call   28b8 <clClearTexture@plt>
    3f97:	mov    %esi,(%esp)
    3f9a:	call   2708 <clDefaultImage@plt>
    3f9f:	movl   $0x2600,0x14(%esi)
    3fa6:	movl   $0x2600,0x18(%esi)
    3fad:	movl   $0x2901,0x1c(%esi)
    3fb4:	movl   $0x2901,0x20(%esi)
    3fbb:	movl   $0x0,0x24(%esi)
    3fc2:	mov    %esi,%eax
    3fc4:	lea    -0x8(%ebp),%esp
    3fc7:	pop    %ebx
    3fc8:	pop    %esi
    3fc9:	leave
    3fca:	ret
    3fcb:	nop

00003fcc <clDefaultPrimitiveSet>:
    3fcc:	push   %ebp
    3fcd:	mov    %esp,%ebp
    3fcf:	push   %esi
    3fd0:	mov    0x8(%ebp),%esi
    3fd3:	push   %ebx
    3fd4:	xor    %eax,%eax
    3fd6:	call   3fdb <clDefaultPrimitiveSet+0xf>
    3fdb:	pop    %ebx
    3fdc:	add    $0x5d75,%ebx
    3fe2:	test   %esi,%esi
    3fe4:	je     4005 <clDefaultPrimitiveSet+0x39>
    3fe6:	sub    $0xc,%esp
    3fe9:	push   %esi
    3fea:	call   2878 <clClearPrimitiveSet@plt>
    3fef:	movl   $0x4,(%esi)
    3ff5:	movl   $0x0,0x4(%esi)
    3ffc:	movl   $0x0,0x8(%esi)
    4003:	mov    %esi,%eax
    4005:	lea    -0x8(%ebp),%esp
    4008:	pop    %ebx
    4009:	pop    %esi
    400a:	leave
    400b:	ret

0000400c <clDefaultMesh>:
    400c:	push   %ebp
    400d:	mov    %esp,%ebp
    400f:	push   %esi
    4010:	mov    0x8(%ebp),%esi
    4013:	push   %ebx
    4014:	xor    %eax,%eax
    4016:	call   401b <clDefaultMesh+0xf>
    401b:	pop    %ebx
    401c:	add    $0x5d35,%ebx
    4022:	test   %esi,%esi
    4024:	je     4092 <clDefaultMesh+0x86>
    4026:	sub    $0xc,%esp
    4029:	push   %esi
    402a:	call   2768 <clClearMesh@plt>
    402f:	movl   $0x0,(%esi)
    4035:	movl   $0x0,0x4(%esi)
    403c:	movl   $0xffffffff,0x8(%esi)
    4043:	movl   $0xffffffff,0xc(%esi)
    404a:	movl   $0x2100,0x10(%esi)
    4051:	movl   $0x0,0x14(%esi)
    4058:	movl   $0x0,0x18(%esi)
    405f:	movl   $0x0,0x1c(%esi)
    4066:	movl   $0x0,0x20(%esi)
    406d:	movl   $0x0,0x24(%esi)
    4074:	movl   $0x0,0x28(%esi)
    407b:	movl   $0x0,0x2c(%esi)
    4082:	movl   $0x0,0x30(%esi)
    4089:	movl   $0x0,0x34(%esi)
    4090:	mov    %esi,%eax
    4092:	lea    -0x8(%ebp),%esp
    4095:	pop    %ebx
    4096:	pop    %esi
    4097:	leave
    4098:	ret
    4099:	lea    0x0(%esi),%esi

0000409c <clDefaultContext>:
    409c:	push   %ebp
    409d:	mov    %esp,%ebp
    409f:	push   %esi
    40a0:	mov    0x8(%ebp),%esi
    40a3:	push   %ebx
    40a4:	xor    %eax,%eax
    40a6:	call   40ab <clDefaultContext+0xf>
    40ab:	pop    %ebx
    40ac:	add    $0x5ca5,%ebx
    40b2:	test   %esi,%esi
    40b4:	je     40f8 <clDefaultContext+0x5c>
    40b6:	sub    $0xc,%esp
    40b9:	push   %esi
    40ba:	call   2c98 <clClearContext@plt>
    40bf:	movl   $0x0,(%esi)
    40c5:	movl   $0x0,0x4(%esi)
    40cc:	movl   $0x0,0x10(%esi)
    40d3:	movl   $0x0,0x14(%esi)
    40da:	movl   $0x0,0x8(%esi)
    40e1:	movl   $0x0,0xc(%esi)
    40e8:	movl   $0x0,0x18(%esi)
    40ef:	movl   $0x0,0x1c(%esi)
    40f6:	mov    %esi,%eax
    40f8:	lea    -0x8(%ebp),%esp
    40fb:	pop    %ebx
    40fc:	pop    %esi
    40fd:	leave
    40fe:	ret
    40ff:	nop

00004100 <clDefaultModel>:
    4100:	push   %ebp
    4101:	mov    %esp,%ebp
    4103:	push   %esi
    4104:	mov    0x8(%ebp),%esi
    4107:	push   %ebx
    4108:	xor    %eax,%eax
    410a:	call   410f <clDefaultModel+0xf>
    410f:	pop    %ebx
    4110:	add    $0x5c41,%ebx
    4116:	test   %esi,%esi
    4118:	je     4139 <clDefaultModel+0x39>
    411a:	sub    $0xc,%esp
    411d:	push   %esi
    411e:	call   2898 <clClearModel@plt>
    4123:	movl   $0x0,(%esi)
    4129:	movl   $0x0,0x4(%esi)
    4130:	movl   $0x0,0x8(%esi)
    4137:	mov    %esi,%eax
    4139:	lea    -0x8(%ebp),%esp
    413c:	pop    %ebx
    413d:	pop    %esi
    413e:	leave
    413f:	ret

00004140 <clDeleteColour>:
    4140:	push   %ebp
    4141:	mov    %esp,%ebp
    4143:	push   %ebx
    4144:	sub    $0x10,%esp
    4147:	call   414c <clDeleteColour+0xc>
    414c:	pop    %ebx
    414d:	add    $0x5c04,%ebx
    4153:	push   0x8(%ebp)
    4156:	call   2bc8 <free@plt>
    415b:	mov    -0x4(%ebp),%ebx
    415e:	leave
    415f:	ret

00004160 <clDeleteVertex>:
    4160:	push   %ebp
    4161:	mov    %esp,%ebp
    4163:	push   %ebx
    4164:	sub    $0x10,%esp
    4167:	call   416c <clDeleteVertex+0xc>
    416c:	pop    %ebx
    416d:	add    $0x5be4,%ebx
    4173:	push   0x8(%ebp)
    4176:	call   2bc8 <free@plt>
    417b:	mov    -0x4(%ebp),%ebx
    417e:	leave
    417f:	ret

00004180 <clDeleteNormal>:
    4180:	push   %ebp
    4181:	mov    %esp,%ebp
    4183:	push   %ebx
    4184:	sub    $0x10,%esp
    4187:	call   418c <clDeleteNormal+0xc>
    418c:	pop    %ebx
    418d:	add    $0x5bc4,%ebx
    4193:	push   0x8(%ebp)
    4196:	call   2bc8 <free@plt>
    419b:	mov    -0x4(%ebp),%ebx
    419e:	leave
    419f:	ret

000041a0 <clDeleteTexCoord>:
    41a0:	push   %ebp
    41a1:	mov    %esp,%ebp
    41a3:	push   %ebx
    41a4:	sub    $0x10,%esp
    41a7:	call   41ac <clDeleteTexCoord+0xc>
    41ac:	pop    %ebx
    41ad:	add    $0x5ba4,%ebx
    41b3:	push   0x8(%ebp)
    41b6:	call   2bc8 <free@plt>
    41bb:	mov    -0x4(%ebp),%ebx
    41be:	leave
    41bf:	ret

000041c0 <clDeleteEdgeFlag>:
    41c0:	push   %ebp
    41c1:	mov    %esp,%ebp
    41c3:	push   %ebx
    41c4:	sub    $0x10,%esp
    41c7:	call   41cc <clDeleteEdgeFlag+0xc>
    41cc:	pop    %ebx
    41cd:	add    $0x5b84,%ebx
    41d3:	push   0x8(%ebp)
    41d6:	call   2bc8 <free@plt>
    41db:	mov    -0x4(%ebp),%ebx
    41de:	leave
    41df:	ret

000041e0 <clDeleteMatrix>:
    41e0:	push   %ebp
    41e1:	mov    %esp,%ebp
    41e3:	push   %ebx
    41e4:	sub    $0x10,%esp
    41e7:	call   41ec <clDeleteMatrix+0xc>
    41ec:	pop    %ebx
    41ed:	add    $0x5b64,%ebx
    41f3:	push   0x8(%ebp)
    41f6:	call   2bc8 <free@plt>
    41fb:	mov    -0x4(%ebp),%ebx
    41fe:	leave
    41ff:	ret

00004200 <clDeleteImage>:
    4200:	push   %ebp
    4201:	mov    %esp,%ebp
    4203:	push   %esi
    4204:	mov    0x8(%ebp),%esi
    4207:	push   %ebx
    4208:	call   420d <clDeleteImage+0xd>
    420d:	pop    %ebx
    420e:	add    $0x5b43,%ebx
    4214:	test   %esi,%esi
    4216:	je     4229 <clDeleteImage+0x29>
    4218:	sub    $0xc,%esp
    421b:	push   %esi
    421c:	call   2758 <clClearImage@plt>
    4221:	mov    %esi,(%esp)
    4224:	call   2bc8 <free@plt>
    4229:	lea    -0x8(%ebp),%esp
    422c:	pop    %ebx
    422d:	pop    %esi
    422e:	leave
    422f:	ret

00004230 <clDeleteLight>:
    4230:	push   %ebp
    4231:	mov    %esp,%ebp
    4233:	push   %esi
    4234:	mov    0x8(%ebp),%esi
    4237:	push   %ebx
    4238:	call   423d <clDeleteLight+0xd>
    423d:	pop    %ebx
    423e:	add    $0x5b13,%ebx
    4244:	test   %esi,%esi
    4246:	je     4259 <clDeleteLight+0x29>
    4248:	sub    $0xc,%esp
    424b:	push   %esi
    424c:	call   2788 <clClearLight@plt>
    4251:	mov    %esi,(%esp)
    4254:	call   2bc8 <free@plt>
    4259:	lea    -0x8(%ebp),%esp
    425c:	pop    %ebx
    425d:	pop    %esi
    425e:	leave
    425f:	ret

00004260 <clDeleteMaterial>:
    4260:	push   %ebp
    4261:	mov    %esp,%ebp
    4263:	push   %esi
    4264:	mov    0x8(%ebp),%esi
    4267:	push   %ebx
    4268:	call   426d <clDeleteMaterial+0xd>
    426d:	pop    %ebx
    426e:	add    $0x5ae3,%ebx
    4274:	test   %esi,%esi
    4276:	je     4289 <clDeleteMaterial+0x29>
    4278:	sub    $0xc,%esp
    427b:	push   %esi
    427c:	call   25d8 <clClearMaterial@plt>
    4281:	mov    %esi,(%esp)
    4284:	call   2bc8 <free@plt>
    4289:	lea    -0x8(%ebp),%esp
    428c:	pop    %ebx
    428d:	pop    %esi
    428e:	leave
    428f:	ret

00004290 <clDeleteTexture>:
    4290:	push   %ebp
    4291:	mov    %esp,%ebp
    4293:	push   %esi
    4294:	mov    0x8(%ebp),%esi
    4297:	push   %ebx
    4298:	call   429d <clDeleteTexture+0xd>
    429d:	pop    %ebx
    429e:	add    $0x5ab3,%ebx
    42a4:	test   %esi,%esi
    42a6:	je     42b9 <clDeleteTexture+0x29>
    42a8:	sub    $0xc,%esp
    42ab:	push   %esi
    42ac:	call   28b8 <clClearTexture@plt>
    42b1:	mov    %esi,(%esp)
    42b4:	call   2bc8 <free@plt>
    42b9:	lea    -0x8(%ebp),%esp
    42bc:	pop    %ebx
    42bd:	pop    %esi
    42be:	leave
    42bf:	ret

000042c0 <clDeletePrimitiveSet>:
    42c0:	push   %ebp
    42c1:	mov    %esp,%ebp
    42c3:	push   %esi
    42c4:	mov    0x8(%ebp),%esi
    42c7:	push   %ebx
    42c8:	call   42cd <clDeletePrimitiveSet+0xd>
    42cd:	pop    %ebx
    42ce:	add    $0x5a83,%ebx
    42d4:	test   %esi,%esi
    42d6:	je     42e9 <clDeletePrimitiveSet+0x29>
    42d8:	sub    $0xc,%esp
    42db:	push   %esi
    42dc:	call   2878 <clClearPrimitiveSet@plt>
    42e1:	mov    %esi,(%esp)
    42e4:	call   2bc8 <free@plt>
    42e9:	lea    -0x8(%ebp),%esp
    42ec:	pop    %ebx
    42ed:	pop    %esi
    42ee:	leave
    42ef:	ret

000042f0 <clDeleteMesh>:
    42f0:	push   %ebp
    42f1:	mov    %esp,%ebp
    42f3:	push   %esi
    42f4:	mov    0x8(%ebp),%esi
    42f7:	push   %ebx
    42f8:	call   42fd <clDeleteMesh+0xd>
    42fd:	pop    %ebx
    42fe:	add    $0x5a53,%ebx
    4304:	test   %esi,%esi
    4306:	je     4319 <clDeleteMesh+0x29>
    4308:	sub    $0xc,%esp
    430b:	push   %esi
    430c:	call   2768 <clClearMesh@plt>
    4311:	mov    %esi,(%esp)
    4314:	call   2bc8 <free@plt>
    4319:	lea    -0x8(%ebp),%esp
    431c:	pop    %ebx
    431d:	pop    %esi
    431e:	leave
    431f:	ret

00004320 <clDeleteContext>:
    4320:	push   %ebp
    4321:	mov    %esp,%ebp
    4323:	push   %esi
    4324:	mov    0x8(%ebp),%esi
    4327:	push   %ebx
    4328:	call   432d <clDeleteContext+0xd>
    432d:	pop    %ebx
    432e:	add    $0x5a23,%ebx
    4334:	test   %esi,%esi
    4336:	je     4349 <clDeleteContext+0x29>
    4338:	sub    $0xc,%esp
    433b:	push   %esi
    433c:	call   2c98 <clClearContext@plt>
    4341:	mov    %esi,(%esp)
    4344:	call   2bc8 <free@plt>
    4349:	lea    -0x8(%ebp),%esp
    434c:	pop    %ebx
    434d:	pop    %esi
    434e:	leave
    434f:	ret

00004350 <clDeleteModel>:
    4350:	push   %ebp
    4351:	mov    %esp,%ebp
    4353:	push   %esi
    4354:	mov    0x8(%ebp),%esi
    4357:	push   %ebx
    4358:	call   435d <clDeleteModel+0xd>
    435d:	pop    %ebx
    435e:	add    $0x59f3,%ebx
    4364:	test   %esi,%esi
    4366:	je     4379 <clDeleteModel+0x29>
    4368:	sub    $0xc,%esp
    436b:	push   %esi
    436c:	call   2898 <clClearModel@plt>
    4371:	mov    %esi,(%esp)
    4374:	call   2bc8 <free@plt>
    4379:	lea    -0x8(%ebp),%esp
    437c:	pop    %ebx
    437d:	pop    %esi
    437e:	leave
    437f:	ret

00004380 <clImageNumPixels>:
    4380:	push   %ebp
    4381:	mov    %esp,%ebp
    4383:	mov    0x8(%ebp),%edx
    4386:	mov    0x4(%edx),%eax
    4389:	imul   (%edx),%eax
    438c:	leave
    438d:	ret
    438e:	mov    %esi,%esi

00004390 <clImagePixelSize>:
    4390:	push   %ebp
    4391:	mov    %esp,%ebp
    4393:	push   %esi
    4394:	push   %ebx
    4395:	mov    0x8(%ebp),%eax
    4398:	mov    0x8(%eax),%edx
    439b:	call   43a0 <clImagePixelSize+0x10>
    43a0:	pop    %ebx
    43a1:	add    $0x59b0,%ebx
    43a7:	cmp    $0x1905,%edx
    43ad:	mov    $0x1,%eax
    43b2:	je     4424 <clImagePixelSize+0x94>
    43b4:	ja     442c <clImagePixelSize+0x9c>
    43b6:	cmp    $0x1902,%edx
    43bc:	je     4424 <clImagePixelSize+0x94>
    43be:	jbe    4454 <clImagePixelSize+0xc4>
    43c4:	cmp    $0x1903,%edx
    43ca:	mov    $0x1,%eax
    43cf:	je     4424 <clImagePixelSize+0x94>
    43d1:	cmp    $0x1904,%edx
    43d7:	je     448a <clImagePixelSize+0xfa>
    43dd:	sub    $0xc,%esp
    43e0:	lea    -0x1874(%ebx),%edx
    43e6:	push   %edx
    43e7:	push   $0x44
    43e9:	lea    -0x1850(%ebx),%eax
    43ef:	push   %eax
    43f0:	lea    -0x1846(%ebx),%ecx
    43f6:	push   %ecx
    43f7:	mov    -0x10(%ebx),%esi
    43fd:	push   (%esi)
    43ff:	call   2718 <fprintf@plt>
    4404:	add    $0x20,%esp
    4407:	push   (%esi)
    4409:	push   $0x15
    440b:	push   $0x1
    440d:	lea    -0x1830(%ebx),%edx
    4413:	push   %edx
    4414:	call   2cd8 <fwrite@plt>
    4419:	mov    $0xffffffff,%eax
    441e:	add    $0x10,%esp
    4421:	lea    0x0(%esi),%esi
    4424:	lea    -0x8(%ebp),%esp
    4427:	pop    %ebx
    4428:	pop    %esi
    4429:	leave
    442a:	ret
    442b:	nop
    442c:	cmp    $0x1908,%edx
    4432:	mov    $0x4,%eax
    4437:	je     4424 <clImagePixelSize+0x94>
    4439:	ja     4468 <clImagePixelSize+0xd8>
    443b:	cmp    $0x1906,%edx
    4441:	mov    $0x1,%al
    4443:	je     4424 <clImagePixelSize+0x94>
    4445:	cmp    $0x1907,%edx
    444b:	jne    43dd <clImagePixelSize+0x4d>
    444d:	mov    $0x3,%eax
    4452:	jmp    4424 <clImagePixelSize+0x94>
    4454:	cmp    $0x1900,%edx
    445a:	je     4424 <clImagePixelSize+0x94>
    445c:	cmp    $0x1901,%edx
    4462:	jmp    43d7 <clImagePixelSize+0x47>
    4467:	nop
    4468:	cmp    $0x190a,%edx
    446e:	mov    $0x2,%eax
    4473:	je     4424 <clImagePixelSize+0x94>
    4475:	jb     448a <clImagePixelSize+0xfa>
    4477:	cmp    $0x1a00,%edx
    447d:	mov    $0xffffffff,%eax
    4482:	jne    43dd <clImagePixelSize+0x4d>
    4488:	jmp    4424 <clImagePixelSize+0x94>
    448a:	mov    $0x1,%eax
    448f:	jmp    4424 <clImagePixelSize+0x94>
    4491:	lea    0x0(%esi),%esi

00004494 <clImageNumElements>:
    4494:	push   %ebp
    4495:	mov    %esp,%ebp
    4497:	push   %edi
    4498:	push   %esi
    4499:	push   %ebx
    449a:	sub    $0x18,%esp
    449d:	mov    0x8(%ebp),%edi
    44a0:	call   44a5 <clImageNumElements+0x11>
    44a5:	pop    %ebx
    44a6:	add    $0x58ab,%ebx
    44ac:	push   %edi
    44ad:	call   2b28 <clImageNumPixels@plt>
    44b2:	add    $0x10,%esp
    44b5:	cmpl   $0x1a00,0xc(%edi)
    44bc:	mov    %eax,%esi
    44be:	je     44d8 <clImageNumElements+0x44>
    44c0:	sub    $0xc,%esp
    44c3:	push   %edi
    44c4:	call   2948 <clImagePixelSize@plt>
    44c9:	imul   %esi,%eax
    44cc:	add    $0x10,%esp
    44cf:	lea    -0xc(%ebp),%esp
    44d2:	pop    %ebx
    44d3:	pop    %esi
    44d4:	pop    %edi
    44d5:	leave
    44d6:	ret
    44d7:	nop
    44d8:	shr    $0x3,%eax
    44db:	and    $0x7,%esi
    44de:	je     44cf <clImageNumElements+0x3b>
    44e0:	lea    -0xc(%ebp),%esp
    44e3:	pop    %ebx
    44e4:	pop    %esi
    44e5:	inc    %eax
    44e6:	pop    %edi
    44e7:	leave
    44e8:	ret
    44e9:	lea    0x0(%esi),%esi

000044ec <clImageElementSize>:
    44ec:	push   %ebp
    44ed:	mov    %esp,%ebp
    44ef:	push   %esi
    44f0:	push   %ebx
    44f1:	mov    0x8(%ebp),%eax
    44f4:	mov    0xc(%eax),%edx
    44f7:	call   44fc <clImageElementSize+0x10>
    44fc:	pop    %ebx
    44fd:	add    $0x5854,%ebx
    4503:	cmp    $0x1403,%edx
    4509:	mov    $0x1,%eax
    450e:	je     4570 <clImageElementSize+0x84>
    4510:	ja     4578 <clImageElementSize+0x8c>
    4512:	cmp    $0x1401,%edx
    4518:	je     4570 <clImageElementSize+0x84>
    451a:	ja     4598 <clImageElementSize+0xac>
    451c:	cmp    $0x1400,%edx
    4522:	je     45b0 <clImageElementSize+0xc4>
    4528:	sub    $0xc,%esp
    452b:	lea    -0x1863(%ebx),%edx
    4531:	push   %edx
    4532:	push   $0x8a
    4537:	lea    -0x1850(%ebx),%eax
    453d:	push   %eax
    453e:	lea    -0x1846(%ebx),%ecx
    4544:	push   %ecx
    4545:	mov    -0x10(%ebx),%esi
    454b:	push   (%esi)
    454d:	call   2718 <fprintf@plt>
    4552:	add    $0x20,%esp
    4555:	push   (%esi)
    4557:	push   $0x13
    4559:	push   $0x1
    455b:	lea    -0x181a(%ebx),%edx
    4561:	push   %edx
    4562:	call   2cd8 <fwrite@plt>
    4567:	mov    $0xffffffff,%eax
    456c:	add    $0x10,%esp
    456f:	nop
    4570:	lea    -0x8(%ebp),%esp
    4573:	pop    %ebx
    4574:	pop    %esi
    4575:	leave
    4576:	ret
    4577:	nop
    4578:	cmp    $0x1405,%edx
    457e:	mov    $0x4,%eax
    4583:	je     4570 <clImageElementSize+0x84>
    4585:	jb     45a4 <clImageElementSize+0xb8>
    4587:	cmp    $0x1406,%edx
    458d:	je     4570 <clImageElementSize+0x84>
    458f:	cmp    $0x1a00,%edx
    4595:	jmp    4522 <clImageElementSize+0x36>
    4597:	nop
    4598:	lea    -0x8(%ebp),%esp
    459b:	pop    %ebx
    459c:	mov    $0x2,%eax
    45a1:	pop    %esi
    45a2:	leave
    45a3:	ret
    45a4:	lea    -0x8(%ebp),%esp
    45a7:	pop    %ebx
    45a8:	mov    $0x4,%eax
    45ad:	pop    %esi
    45ae:	leave
    45af:	ret
    45b0:	mov    $0x1,%eax
    45b5:	jmp    4570 <clImageElementSize+0x84>
    45b7:	nop

000045b8 <clImageDataSize>:
    45b8:	push   %ebp
    45b9:	mov    %esp,%ebp
    45bb:	push   %edi
    45bc:	push   %esi
    45bd:	push   %ebx
    45be:	sub    $0x18,%esp
    45c1:	mov    0x8(%ebp),%edi
    45c4:	push   %edi
    45c5:	call   45ca <clImageDataSize+0x12>
    45ca:	pop    %ebx
    45cb:	add    $0x5786,%ebx
    45d1:	call   2cc8 <clImageNumElements@plt>
    45d6:	mov    %eax,%esi
    45d8:	mov    %edi,(%esp)
    45db:	call   27d8 <clImageElementSize@plt>
    45e0:	lea    -0xc(%ebp),%esp
    45e3:	imul   %eax,%esi
    45e6:	pop    %ebx
    45e7:	mov    %esi,%eax
    45e9:	pop    %esi
    45ea:	pop    %edi
    45eb:	leave
    45ec:	ret
    45ed:	nop
    45ee:	nop
    45ef:	nop

000045f0 <clInitImage>:
    45f0:	push   %ebp
    45f1:	mov    %esp,%ebp
    45f3:	mov    0x8(%ebp),%eax
    45f6:	movl   $0x0,(%eax)
    45fc:	movl   $0x0,0x4(%eax)
    4603:	movl   $0x0,0x10(%eax)
    460a:	leave
    460b:	ret

0000460c <clInitLight>:
    460c:	push   %ebp
    460d:	mov    %esp,%ebp
    460f:	mov    0x8(%ebp),%eax
    4612:	movl   $0x0,0x64(%eax)
    4619:	leave
    461a:	ret
    461b:	nop

0000461c <clInitMaterial>:
    461c:	push   %ebp
    461d:	mov    %esp,%ebp
    461f:	mov    0x8(%ebp),%eax
    4622:	movl   $0x0,0x48(%eax)
    4629:	leave
    462a:	ret
    462b:	nop

0000462c <clInitTexture>:
    462c:	push   %ebp
    462d:	mov    %esp,%ebp
    462f:	push   %esi
    4630:	push   %ebx
    4631:	mov    0x8(%ebp),%esi
    4634:	sub    $0xc,%esp
    4637:	push   %esi
    4638:	call   463d <clInitTexture+0x11>
    463d:	pop    %ebx
    463e:	add    $0x5713,%ebx
    4644:	call   2678 <clInitImage@plt>
    4649:	movl   $0x0,0x24(%esi)
    4650:	lea    -0x8(%ebp),%esp
    4653:	pop    %ebx
    4654:	mov    %esi,%eax
    4656:	pop    %esi
    4657:	leave
    4658:	ret
    4659:	lea    0x0(%esi),%esi

0000465c <clInitPrimitiveSet>:
    465c:	push   %ebp
    465d:	mov    %esp,%ebp
    465f:	mov    0x8(%ebp),%eax
    4662:	movl   $0x0,0x4(%eax)
    4669:	movl   $0x0,0x8(%eax)
    4670:	leave
    4671:	ret
    4672:	mov    %esi,%esi

00004674 <clInitMesh>:
    4674:	push   %ebp
    4675:	mov    %esp,%ebp
    4677:	mov    0x8(%ebp),%eax
    467a:	movl   $0x0,(%eax)
    4680:	movl   $0x0,0x4(%eax)
    4687:	movl   $0xffffffff,0x8(%eax)
    468e:	movl   $0xffffffff,0xc(%eax)
    4695:	movl   $0x0,0x14(%eax)
    469c:	movl   $0x0,0x18(%eax)
    46a3:	movl   $0x0,0x1c(%eax)
    46aa:	movl   $0x0,0x20(%eax)
    46b1:	movl   $0x0,0x24(%eax)
    46b8:	movl   $0x0,0x28(%eax)
    46bf:	movl   $0x0,0x2c(%eax)
    46c6:	movl   $0x0,0x30(%eax)
    46cd:	movl   $0x0,0x34(%eax)
    46d4:	leave
    46d5:	ret
    46d6:	mov    %esi,%esi

000046d8 <clInitContext>:
    46d8:	push   %ebp
    46d9:	mov    %esp,%ebp
    46db:	mov    0x8(%ebp),%eax
    46de:	movl   $0x0,(%eax)
    46e4:	movl   $0x0,0x4(%eax)
    46eb:	movl   $0x0,0x8(%eax)
    46f2:	movl   $0x0,0xc(%eax)
    46f9:	movl   $0x0,0x10(%eax)
    4700:	movl   $0x0,0x14(%eax)
    4707:	movl   $0x0,0x18(%eax)
    470e:	movl   $0x0,0x1c(%eax)
    4715:	leave
    4716:	ret
    4717:	nop

00004718 <clInitModel>:
    4718:	push   %ebp
    4719:	mov    %esp,%ebp
    471b:	mov    0x8(%ebp),%eax
    471e:	movl   $0x0,(%eax)
    4724:	movl   $0x0,0x4(%eax)
    472b:	movl   $0x0,0x8(%eax)
    4732:	leave
    4733:	ret

00004734 <clMeshOpaque>:
    4734:	push   %ebp
    4735:	mov    %esp,%ebp
    4737:	push   %edi
    4738:	push   %esi
    4739:	push   %ebx
    473a:	sub    $0x18,%esp
    473d:	call   4742 <clMeshOpaque+0xe>
    4742:	pop    %ebx
    4743:	add    $0x560e,%ebx
    4749:	mov    0x8(%ebp),%esi
    474c:	push   $0x20
    474e:	call   25b8 <clIsEnabled@plt>
    4753:	add    $0x10,%esp
    4756:	test   %al,%al
    4758:	mov    $0x1,%edi
    475d:	je     4774 <clMeshOpaque+0x40>
    475f:	cmpl   $0xffffffff,0xc(%esi)
    4763:	je     4774 <clMeshOpaque+0x40>
    4765:	lea    -0xc(%ebp),%esp
    4768:	pop    %ebx
    4769:	mov    %edi,%edx
    476b:	pop    %esi
    476c:	movzbl %dl,%eax
    476f:	pop    %edi
    4770:	leave
    4771:	ret
    4772:	mov    %esi,%esi
    4774:	sub    $0xc,%esp
    4777:	push   $0x10
    4779:	call   25b8 <clIsEnabled@plt>
    477e:	add    $0x10,%esp
    4781:	test   %al,%al
    4783:	je     47bc <clMeshOpaque+0x88>
    4785:	mov    0x8(%esi),%edx
    4788:	cmp    $0xffffffff,%edx
    478b:	je     47bc <clMeshOpaque+0x88>
    478d:	mov    (%esi),%eax
    478f:	mov    0x4(%eax),%ecx
    4792:	mov    (%ecx,%edx,4),%eax
    4795:	flds   0x20(%eax)
    4798:	flds   -0x188c(%ebx)
    479e:	fxch   %st(1)
    47a0:	fucompp
    47a2:	fnstsw %ax
    47a4:	and    $0x45,%ah
    47a7:	cmp    $0x40,%ah
    47aa:	je     4765 <clMeshOpaque+0x31>
    47ac:	lea    -0xc(%ebp),%esp
    47af:	xor    %edi,%edi
    47b1:	pop    %ebx
    47b2:	mov    %edi,%edx
    47b4:	pop    %esi
    47b5:	movzbl %dl,%eax
    47b8:	pop    %edi
    47b9:	leave
    47ba:	ret
    47bb:	nop
    47bc:	sub    $0xc,%esp
    47bf:	push   $0x8
    47c1:	call   25b8 <clIsEnabled@plt>
    47c6:	add    $0x10,%esp
    47c9:	test   %al,%al
    47cb:	je     4765 <clMeshOpaque+0x31>
    47cd:	mov    0x4(%esi),%eax
    47d0:	test   %eax,%eax
    47d2:	je     4765 <clMeshOpaque+0x31>
    47d4:	flds   0xc(%eax)
    47d7:	jmp    4798 <clMeshOpaque+0x64>
    47d9:	lea    0x0(%esi),%esi

000047dc <clMeshTranslucent>:
    47dc:	push   %ebp
    47dd:	mov    %esp,%ebp
    47df:	push   %edi
    47e0:	push   %esi
    47e1:	push   %ebx
    47e2:	sub    $0x18,%esp
    47e5:	call   47ea <clMeshTranslucent+0xe>
    47ea:	pop    %ebx
    47eb:	add    $0x5566,%ebx
    47f1:	mov    0x8(%ebp),%esi
    47f4:	push   $0x20
    47f6:	call   25b8 <clIsEnabled@plt>
    47fb:	xor    %edi,%edi
    47fd:	add    $0x10,%esp
    4800:	test   %al,%al
    4802:	je     481c <clMeshTranslucent+0x40>
    4804:	cmpl   $0xffffffff,0xc(%esi)
    4808:	je     481c <clMeshTranslucent+0x40>
    480a:	mov    $0x1,%edi
    480f:	lea    -0xc(%ebp),%esp
    4812:	pop    %ebx
    4813:	mov    %edi,%edx
    4815:	pop    %esi
    4816:	movzbl %dl,%eax
    4819:	pop    %edi
    481a:	leave
    481b:	ret
    481c:	sub    $0xc,%esp
    481f:	push   $0x10
    4821:	call   25b8 <clIsEnabled@plt>
    4826:	add    $0x10,%esp
    4829:	test   %al,%al
    482b:	je     4864 <clMeshTranslucent+0x88>
    482d:	mov    0x8(%esi),%edx
    4830:	cmp    $0xffffffff,%edx
    4833:	je     4864 <clMeshTranslucent+0x88>
    4835:	mov    (%esi),%eax
    4837:	mov    0x4(%eax),%ecx
    483a:	mov    (%ecx,%edx,4),%eax
    483d:	flds   0x20(%eax)
    4840:	flds   -0x188c(%ebx)
    4846:	fxch   %st(1)
    4848:	fucompp
    484a:	fnstsw %ax
    484c:	and    $0x45,%ah
    484f:	cmp    $0x40,%ah
    4852:	jne    480a <clMeshTranslucent+0x2e>
    4854:	lea    -0xc(%ebp),%esp
    4857:	pop    %ebx
    4858:	mov    %edi,%edx
    485a:	pop    %esi
    485b:	movzbl %dl,%eax
    485e:	pop    %edi
    485f:	leave
    4860:	ret
    4861:	lea    0x0(%esi),%esi
    4864:	sub    $0xc,%esp
    4867:	push   $0x8
    4869:	call   25b8 <clIsEnabled@plt>
    486e:	add    $0x10,%esp
    4871:	test   %al,%al
    4873:	je     480f <clMeshTranslucent+0x33>
    4875:	mov    0x4(%esi),%eax
    4878:	test   %eax,%eax
    487a:	je     480f <clMeshTranslucent+0x33>
    487c:	flds   0xc(%eax)
    487f:	jmp    4840 <clMeshTranslucent+0x64>
    4881:	lea    0x0(%esi),%esi

00004884 <clMeshAddVertex>:
    4884:	push   %ebp
    4885:	mov    %esp,%ebp
    4887:	push   %edi
    4888:	push   %esi
    4889:	push   %ebx
    488a:	sub    $0x14,%esp
    488d:	mov    0x8(%ebp),%esi
    4890:	mov    0x14(%esi),%edi
    4893:	lea    0x1(%edi),%edx
    4896:	lea    (%edx,%edx,2),%eax
    4899:	shl    $0x2,%eax
    489c:	mov    %edx,0x14(%esi)
    489f:	push   %eax
    48a0:	call   48a5 <clMeshAddVertex+0x21>
    48a5:	pop    %ebx
    48a6:	add    $0x54ab,%ebx
    48ac:	push   0x18(%esi)
    48af:	call   2ab8 <realloc@plt>
    48b4:	mov    %eax,0x18(%esi)
    48b7:	pop    %edx
    48b8:	pop    %ecx
    48b9:	lea    (%edi,%edi,2),%ecx
    48bc:	push   0xc(%ebp)
    48bf:	lea    (%eax,%ecx,4),%edx
    48c2:	push   %edx
    48c3:	call   26a8 <clCopyVertex@plt>
    48c8:	mov    0x14(%esi),%eax
    48cb:	add    $0x10,%esp
    48ce:	cmp    $0x1,%eax
    48d1:	je     4a04 <clMeshAddVertex+0x180>
    48d7:	mov    0x1c(%esi),%edx
    48da:	test   %edx,%edx
    48dc:	jne    4908 <clMeshAddVertex+0x84>
    48de:	mov    0x20(%esi),%edx
    48e1:	test   %edx,%edx
    48e3:	jne    4948 <clMeshAddVertex+0xc4>
    48e5:	mov    0x24(%esi),%edx
    48e8:	test   %edx,%edx
    48ea:	jne    498c <clMeshAddVertex+0x108>
    48f0:	mov    0x28(%esi),%eax
    48f3:	test   %eax,%eax
    48f5:	jne    49cc <clMeshAddVertex+0x148>
    48fb:	lea    -0xc(%ebp),%esp
    48fe:	pop    %ebx
    48ff:	pop    %esi
    4900:	mov    %edi,%eax
    4902:	pop    %edi
    4903:	leave
    4904:	ret
    4905:	lea    0x0(%esi),%esi
    4908:	sub    $0x8,%esp
    490b:	shl    $0x4,%eax
    490e:	push   %eax
    490f:	push   %edx
    4910:	call   2ab8 <realloc@plt>
    4915:	mov    %eax,%edx
    4917:	mov    %eax,0x1c(%esi)
    491a:	mov    0x10(%ebp),%eax
    491d:	add    $0x10,%esp
    4920:	test   %eax,%eax
    4922:	je     4ada <clMeshAddVertex+0x256>
    4928:	mov    %edi,%eax
    492a:	sub    $0x8,%esp
    492d:	shl    $0x4,%eax
    4930:	push   0x10(%ebp)
    4933:	lea    (%edx,%eax,1),%ecx
    4936:	push   %ecx
    4937:	call   25f8 <clCopyColour@plt>
    493c:	add    $0x10,%esp
    493f:	mov    0x20(%esi),%edx
    4942:	test   %edx,%edx
    4944:	je     48e5 <clMeshAddVertex+0x61>
    4946:	mov    %esi,%esi
    4948:	mov    0x14(%esi),%ecx
    494b:	lea    (%ecx,%ecx,2),%eax
    494e:	sub    $0x8,%esp
    4951:	shl    $0x2,%eax
    4954:	push   %eax
    4955:	push   %edx
    4956:	call   2ab8 <realloc@plt>
    495b:	mov    0x14(%ebp),%ecx
    495e:	add    $0x10,%esp
    4961:	test   %ecx,%ecx
    4963:	mov    %eax,0x20(%esi)
    4966:	je     4ac3 <clMeshAddVertex+0x23f>
    496c:	sub    $0x8,%esp
    496f:	lea    (%edi,%edi,2),%ecx
    4972:	push   0x14(%ebp)
    4975:	lea    (%eax,%ecx,4),%eax
    4978:	push   %eax
    4979:	call   2868 <clCopyNormal@plt>
    497e:	add    $0x10,%esp
    4981:	mov    0x24(%esi),%edx
    4984:	test   %edx,%edx
    4986:	je     48f0 <clMeshAddVertex+0x6c>
    498c:	mov    0x14(%esi),%eax
    498f:	sub    $0x8,%esp
    4992:	shl    $0x3,%eax
    4995:	push   %eax
    4996:	push   %edx
    4997:	call   2ab8 <realloc@plt>
    499c:	mov    0x18(%ebp),%edx
    499f:	add    $0x10,%esp
    49a2:	test   %edx,%edx
    49a4:	mov    %eax,0x24(%esi)
    49a7:	je     4aaf <clMeshAddVertex+0x22b>
    49ad:	sub    $0x8,%esp
    49b0:	push   0x18(%ebp)
    49b3:	lea    (%eax,%edi,8),%ecx
    49b6:	push   %ecx
    49b7:	call   2af8 <clCopyTexCoord@plt>
    49bc:	add    $0x10,%esp
    49bf:	mov    0x28(%esi),%eax
    49c2:	test   %eax,%eax
    49c4:	je     48fb <clMeshAddVertex+0x77>
    49ca:	mov    %esi,%esi
    49cc:	sub    $0x8,%esp
    49cf:	push   0x14(%esi)
    49d2:	push   %eax
    49d3:	call   2ab8 <realloc@plt>
    49d8:	mov    %eax,0x28(%esi)
    49db:	mov    0x1c(%ebp),%esi
    49de:	add    $0x10,%esp
    49e1:	test   %esi,%esi
    49e3:	je     4af3 <clMeshAddVertex+0x26f>
    49e9:	sub    $0x8,%esp
    49ec:	push   0x1c(%ebp)
    49ef:	add    %edi,%eax
    49f1:	push   %eax
    49f2:	call   2a38 <clCopyEdgeFlag@plt>
    49f7:	add    $0x10,%esp
    49fa:	lea    -0xc(%ebp),%esp
    49fd:	pop    %ebx
    49fe:	pop    %esi
    49ff:	mov    %edi,%eax
    4a01:	pop    %edi
    4a02:	leave
    4a03:	ret
    4a04:	mov    0x10(%ebp),%ecx
    4a07:	test   %ecx,%ecx
    4a09:	je     4a29 <clMeshAddVertex+0x1a5>
    4a0b:	sub    $0x8,%esp
    4a0e:	push   $0x10
    4a10:	push   0x1c(%esi)
    4a13:	call   2ab8 <realloc@plt>
    4a18:	mov    %eax,0x1c(%esi)
    4a1b:	pop    %edx
    4a1c:	pop    %ecx
    4a1d:	push   0x10(%ebp)
    4a20:	push   %eax
    4a21:	call   25f8 <clCopyColour@plt>
    4a26:	add    $0x10,%esp
    4a29:	mov    0x14(%ebp),%eax
    4a2c:	test   %eax,%eax
    4a2e:	je     4a56 <clMeshAddVertex+0x1d2>
    4a30:	mov    0x14(%esi),%ecx
    4a33:	lea    (%ecx,%ecx,2),%edx
    4a36:	sub    $0x8,%esp
    4a39:	shl    $0x2,%edx
    4a3c:	push   %edx
    4a3d:	push   0x20(%esi)
    4a40:	call   2ab8 <realloc@plt>
    4a45:	mov    %eax,0x20(%esi)
    4a48:	pop    %edx
    4a49:	pop    %ecx
    4a4a:	push   0x14(%ebp)
    4a4d:	push   %eax
    4a4e:	call   2868 <clCopyNormal@plt>
    4a53:	add    $0x10,%esp
    4a56:	mov    0x18(%ebp),%eax
    4a59:	test   %eax,%eax
    4a5b:	je     4a80 <clMeshAddVertex+0x1fc>
    4a5d:	mov    0x14(%esi),%edx
    4a60:	sub    $0x8,%esp
    4a63:	shl    $0x3,%edx
    4a66:	push   %edx
    4a67:	push   0x24(%esi)
    4a6a:	call   2ab8 <realloc@plt>
    4a6f:	mov    %eax,0x24(%esi)
    4a72:	pop    %edx
    4a73:	pop    %ecx
    4a74:	push   0x18(%ebp)
    4a77:	push   %eax
    4a78:	call   2af8 <clCopyTexCoord@plt>
    4a7d:	add    $0x10,%esp
    4a80:	mov    0x1c(%ebp),%ecx
    4a83:	test   %ecx,%ecx
    4a85:	je     48fb <clMeshAddVertex+0x77>
    4a8b:	sub    $0x8,%esp
    4a8e:	push   0x14(%esi)
    4a91:	push   0x28(%esi)
    4a94:	call   2ab8 <realloc@plt>
    4a99:	mov    %eax,0x28(%esi)
    4a9c:	pop    %edx
    4a9d:	pop    %ecx
    4a9e:	push   0x1c(%ebp)
    4aa1:	push   %eax
    4aa2:	call   2a38 <clCopyEdgeFlag@plt>
    4aa7:	add    $0x10,%esp
    4aaa:	jmp    49fa <clMeshAddVertex+0x176>
    4aaf:	sub    $0xc,%esp
    4ab2:	lea    (%eax,%edi,8),%edx
    4ab5:	push   %edx
    4ab6:	call   2c58 <clDefaultTexCoord@plt>
    4abb:	add    $0x10,%esp
    4abe:	jmp    49bf <clMeshAddVertex+0x13b>
    4ac3:	lea    (%edi,%edi,2),%ecx
    4ac6:	sub    $0xc,%esp
    4ac9:	lea    (%eax,%ecx,4),%eax
    4acc:	push   %eax
    4acd:	call   2ce8 <clDefaultNormal@plt>
    4ad2:	add    $0x10,%esp
    4ad5:	jmp    4981 <clMeshAddVertex+0xfd>
    4ada:	mov    %edi,%eax
    4adc:	shl    $0x4,%eax
    4adf:	sub    $0xc,%esp
    4ae2:	lea    (%edx,%eax,1),%ecx
    4ae5:	push   %ecx
    4ae6:	call   2d08 <clDefaultColour@plt>
    4aeb:	add    $0x10,%esp
    4aee:	jmp    493f <clMeshAddVertex+0xbb>
    4af3:	sub    $0xc,%esp
    4af6:	add    %edi,%eax
    4af8:	push   %eax
    4af9:	call   2bd8 <clDefaultEdgeFlag@plt>
    4afe:	add    $0x10,%esp
    4b01:	jmp    49fa <clMeshAddVertex+0x176>
    4b06:	mov    %esi,%esi

00004b08 <clMeshAddPrimitiveSet>:
    4b08:	push   %ebp
    4b09:	mov    %esp,%ebp
    4b0b:	push   %edi
    4b0c:	push   %esi
    4b0d:	push   %ebx
    4b0e:	sub    $0xc,%esp
    4b11:	mov    0x8(%ebp),%esi
    4b14:	call   4b19 <clMeshAddPrimitiveSet+0x11>
    4b19:	pop    %ebx
    4b1a:	add    $0x5237,%ebx
    4b20:	test   %esi,%esi
    4b22:	mov    0xc(%ebp),%edi
    4b25:	je     4b6c <clMeshAddPrimitiveSet+0x64>
    4b27:	test   %edi,%edi
    4b29:	je     4b6c <clMeshAddPrimitiveSet+0x64>
    4b2b:	mov    0x2c(%esi),%edx
    4b2e:	xor    %eax,%eax
    4b30:	cmp    $0x0,%edx
    4b33:	jbe    4b42 <clMeshAddPrimitiveSet+0x3a>
    4b35:	mov    0x30(%esi),%ecx
    4b38:	cmp    %edi,(%ecx,%eax,4)
    4b3b:	je     4b64 <clMeshAddPrimitiveSet+0x5c>
    4b3d:	inc    %eax
    4b3e:	cmp    %eax,%edx
    4b40:	ja     4b38 <clMeshAddPrimitiveSet+0x30>
    4b42:	lea    0x1(%edx),%eax
    4b45:	mov    %eax,0x2c(%esi)
    4b48:	sub    $0x8,%esp
    4b4b:	shl    $0x2,%eax
    4b4e:	push   %eax
    4b4f:	push   0x30(%esi)
    4b52:	call   2ab8 <realloc@plt>
    4b57:	mov    0x2c(%esi),%edx
    4b5a:	mov    %eax,0x30(%esi)
    4b5d:	mov    %edi,-0x4(%eax,%edx,4)
    4b61:	lea    -0x1(%edx),%eax
    4b64:	lea    -0xc(%ebp),%esp
    4b67:	pop    %ebx
    4b68:	pop    %esi
    4b69:	pop    %edi
    4b6a:	leave
    4b6b:	ret
    4b6c:	lea    -0xc(%ebp),%esp
    4b6f:	pop    %ebx
    4b70:	pop    %esi
    4b71:	mov    $0xffffffff,%eax
    4b76:	pop    %edi
    4b77:	leave
    4b78:	ret
    4b79:	lea    0x0(%esi),%esi

00004b7c <clMeshRemoveVertex>:
    4b7c:	push   %ebp
    4b7d:	mov    %esp,%ebp
    4b7f:	push   %edi
    4b80:	push   %esi
    4b81:	push   %ebx
    4b82:	sub    $0xc,%esp
    4b85:	mov    0x8(%ebp),%eax
    4b88:	mov    0xc(%ebp),%edi
    4b8b:	mov    0x14(%eax),%ecx
    4b8e:	call   4b93 <clMeshRemoveVertex+0x17>
    4b93:	pop    %ebx
    4b94:	add    $0x51bd,%ebx
    4b9a:	cmp    %edi,%ecx
    4b9c:	jbe    4bce <clMeshRemoveVertex+0x52>
    4b9e:	lea    (%edi,%edi,2),%edx
    4ba1:	lea    0x0(,%edx,4),%esi
    4ba8:	mov    0x8(%ebp),%eax
    4bab:	mov    0x18(%eax),%edx
    4bae:	add    %esi,%edx
    4bb0:	sub    $0x8,%esp
    4bb3:	lea    0xc(%edx),%ecx
    4bb6:	push   %ecx
    4bb7:	push   %edx
    4bb8:	call   26a8 <clCopyVertex@plt>
    4bbd:	mov    0x8(%ebp),%eax
    4bc0:	inc    %edi
    4bc1:	mov    0x14(%eax),%ecx
    4bc4:	add    $0x10,%esp
    4bc7:	add    $0xc,%esi
    4bca:	cmp    %edi,%ecx
    4bcc:	ja     4ba8 <clMeshRemoveVertex+0x2c>
    4bce:	mov    0x8(%ebp),%esi
    4bd1:	mov    0x1c(%esi),%eax
    4bd4:	test   %eax,%eax
    4bd6:	je     4c10 <clMeshRemoveVertex+0x94>
    4bd8:	mov    0xc(%ebp),%edi
    4bdb:	cmp    %edi,%ecx
    4bdd:	jbe    4c10 <clMeshRemoveVertex+0x94>
    4bdf:	mov    %edi,%esi
    4be1:	shl    $0x4,%esi
    4be4:	jmp    4bee <clMeshRemoveVertex+0x72>
    4be6:	mov    %esi,%esi
    4be8:	mov    0x8(%ebp),%edx
    4beb:	mov    0x1c(%edx),%eax
    4bee:	lea    (%eax,%esi,1),%ecx
    4bf1:	sub    $0x8,%esp
    4bf4:	lea    0x10(%ecx),%edx
    4bf7:	push   %edx
    4bf8:	push   %ecx
    4bf9:	call   25f8 <clCopyColour@plt>
    4bfe:	mov    0x8(%ebp),%eax
    4c01:	inc    %edi
    4c02:	mov    0x14(%eax),%ecx
    4c05:	add    $0x10,%esp
    4c08:	add    $0x10,%esi
    4c0b:	cmp    %edi,%ecx
    4c0d:	ja     4be8 <clMeshRemoveVertex+0x6c>
    4c0f:	nop
    4c10:	mov    0x8(%ebp),%edi
    4c13:	mov    0x20(%edi),%edx
    4c16:	test   %edx,%edx
    4c18:	je     4c58 <clMeshRemoveVertex+0xdc>
    4c1a:	mov    0xc(%ebp),%edi
    4c1d:	cmp    %edi,%ecx
    4c1f:	jbe    4c58 <clMeshRemoveVertex+0xdc>
    4c21:	lea    (%edi,%edi,2),%eax
    4c24:	lea    0x0(,%eax,4),%esi
    4c2b:	jmp    4c36 <clMeshRemoveVertex+0xba>
    4c2d:	lea    0x0(%esi),%esi
    4c30:	mov    0x8(%ebp),%ecx
    4c33:	mov    0x20(%ecx),%edx
    4c36:	add    %esi,%edx
    4c38:	sub    $0x8,%esp
    4c3b:	lea    0xc(%edx),%eax
    4c3e:	push   %eax
    4c3f:	push   %edx
    4c40:	call   2868 <clCopyNormal@plt>
    4c45:	mov    0x8(%ebp),%edx
    4c48:	inc    %edi
    4c49:	mov    0x14(%edx),%ecx
    4c4c:	add    $0x10,%esp
    4c4f:	add    $0xc,%esi
    4c52:	cmp    %edi,%ecx
    4c54:	ja     4c30 <clMeshRemoveVertex+0xb4>
    4c56:	mov    %esi,%esi
    4c58:	mov    0x8(%ebp),%esi
    4c5b:	mov    0x24(%esi),%eax
    4c5e:	test   %eax,%eax
    4c60:	je     4c90 <clMeshRemoveVertex+0x114>
    4c62:	mov    0xc(%ebp),%esi
    4c65:	cmp    %esi,%ecx
    4c67:	ja     4c72 <clMeshRemoveVertex+0xf6>
    4c69:	jmp    4c90 <clMeshRemoveVertex+0x114>
    4c6b:	nop
    4c6c:	mov    0x8(%ebp),%edi
    4c6f:	mov    0x24(%edi),%eax
    4c72:	lea    (%eax,%esi,8),%ecx
    4c75:	sub    $0x8,%esp
    4c78:	lea    0x8(%ecx),%eax
    4c7b:	push   %eax
    4c7c:	push   %ecx
    4c7d:	call   2af8 <clCopyTexCoord@plt>
    4c82:	mov    0x8(%ebp),%edx
    4c85:	inc    %esi
    4c86:	mov    0x14(%edx),%ecx
    4c89:	add    $0x10,%esp
    4c8c:	cmp    %esi,%ecx
    4c8e:	ja     4c6c <clMeshRemoveVertex+0xf0>
    4c90:	mov    0x8(%ebp),%edi
    4c93:	mov    0x28(%edi),%esi
    4c96:	test   %esi,%esi
    4c98:	je     4cac <clMeshRemoveVertex+0x130>
    4c9a:	mov    0xc(%ebp),%edx
    4c9d:	jmp    4ca8 <clMeshRemoveVertex+0x12c>
    4c9f:	nop
    4ca0:	mov    0x1(%esi,%edx,1),%al
    4ca4:	mov    %al,(%esi,%edx,1)
    4ca7:	inc    %edx
    4ca8:	cmp    %edx,%ecx
    4caa:	ja     4ca0 <clMeshRemoveVertex+0x124>
    4cac:	lea    -0x1(%ecx),%edi
    4caf:	lea    (%edi,%edi,2),%ecx
    4cb2:	mov    0x8(%ebp),%edx
    4cb5:	sub    $0x8,%esp
    4cb8:	shl    $0x2,%ecx
    4cbb:	mov    %edi,0x14(%edx)
    4cbe:	push   %ecx
    4cbf:	push   0x18(%edx)
    4cc2:	call   2ab8 <realloc@plt>
    4cc7:	mov    0x8(%ebp),%esi
    4cca:	mov    0x1c(%esi),%edx
    4ccd:	add    $0x10,%esp
    4cd0:	test   %edx,%edx
    4cd2:	mov    %eax,0x18(%esi)
    4cd5:	jne    4d02 <clMeshRemoveVertex+0x186>
    4cd7:	mov    0x8(%ebp),%ecx
    4cda:	mov    0x20(%ecx),%edx
    4cdd:	test   %edx,%edx
    4cdf:	jne    4d25 <clMeshRemoveVertex+0x1a9>
    4ce1:	mov    0x8(%ebp),%ecx
    4ce4:	mov    0x24(%ecx),%edx
    4ce7:	test   %edx,%edx
    4ce9:	jne    4d4b <clMeshRemoveVertex+0x1cf>
    4ceb:	mov    0x8(%ebp),%ecx
    4cee:	mov    0x28(%ecx),%eax
    4cf1:	test   %eax,%eax
    4cf3:	jne    4d6e <clMeshRemoveVertex+0x1f2>
    4cf5:	lea    -0xc(%ebp),%esp
    4cf8:	pop    %ebx
    4cf9:	pop    %esi
    4cfa:	mov    $0x1,%eax
    4cff:	pop    %edi
    4d00:	leave
    4d01:	ret
    4d02:	mov    0x14(%esi),%eax
    4d05:	sub    $0x8,%esp
    4d08:	shl    $0x4,%eax
    4d0b:	push   %eax
    4d0c:	push   %edx
    4d0d:	call   2ab8 <realloc@plt>
    4d12:	mov    0x8(%ebp),%ecx
    4d15:	mov    0x20(%ecx),%edx
    4d18:	mov    0x8(%ebp),%esi
    4d1b:	add    $0x10,%esp
    4d1e:	test   %edx,%edx
    4d20:	mov    %eax,0x1c(%esi)
    4d23:	je     4ce1 <clMeshRemoveVertex+0x165>
    4d25:	mov    0x14(%ecx),%edi
    4d28:	lea    (%edi,%edi,2),%ecx
    4d2b:	sub    $0x8,%esp
    4d2e:	shl    $0x2,%ecx
    4d31:	push   %ecx
    4d32:	push   %edx
    4d33:	call   2ab8 <realloc@plt>
    4d38:	mov    0x8(%ebp),%edx
    4d3b:	mov    0x8(%ebp),%ecx
    4d3e:	mov    %eax,0x20(%edx)
    4d41:	mov    0x24(%ecx),%edx
    4d44:	add    $0x10,%esp
    4d47:	test   %edx,%edx
    4d49:	je     4ceb <clMeshRemoveVertex+0x16f>
    4d4b:	mov    0x14(%ecx),%eax
    4d4e:	sub    $0x8,%esp
    4d51:	shl    $0x3,%eax
    4d54:	push   %eax
    4d55:	push   %edx
    4d56:	call   2ab8 <realloc@plt>
    4d5b:	mov    0x8(%ebp),%esi
    4d5e:	mov    0x8(%ebp),%ecx
    4d61:	mov    %eax,0x24(%esi)
    4d64:	mov    0x28(%ecx),%eax
    4d67:	add    $0x10,%esp
    4d6a:	test   %eax,%eax
    4d6c:	je     4cf5 <clMeshRemoveVertex+0x179>
    4d6e:	sub    $0x8,%esp
    4d71:	push   0x14(%ecx)
    4d74:	push   %eax
    4d75:	call   2ab8 <realloc@plt>
    4d7a:	mov    0x8(%ebp),%edx
    4d7d:	mov    %eax,0x28(%edx)
    4d80:	add    $0x10,%esp
    4d83:	lea    -0xc(%ebp),%esp
    4d86:	pop    %ebx
    4d87:	pop    %esi
    4d88:	mov    $0x1,%eax
    4d8d:	pop    %edi
    4d8e:	leave
    4d8f:	ret

00004d90 <clMeshRemovePrimitiveSet>:
    4d90:	push   %ebp
    4d91:	mov    %esp,%ebp
    4d93:	push   %edi
    4d94:	push   %esi
    4d95:	push   %ebx
    4d96:	sub    $0xc,%esp
    4d99:	mov    0x8(%ebp),%edi
    4d9c:	mov    0xc(%ebp),%edx
    4d9f:	mov    0x2c(%edi),%esi
    4da2:	call   4da7 <clMeshRemovePrimitiveSet+0x17>
    4da7:	pop    %ebx
    4da8:	add    $0x4fa9,%ebx
    4dae:	cmp    %edx,%esi
    4db0:	jbe    4dc4 <clMeshRemovePrimitiveSet+0x34>
    4db2:	mov    0x30(%edi),%ecx
    4db5:	lea    0x0(%esi),%esi
    4db8:	mov    0x4(%ecx,%edx,4),%eax
    4dbc:	mov    %eax,(%ecx,%edx,4)
    4dbf:	inc    %edx
    4dc0:	cmp    %edx,%esi
    4dc2:	ja     4db8 <clMeshRemovePrimitiveSet+0x28>
    4dc4:	lea    -0x1(%esi),%edx
    4dc7:	mov    %edx,0x2c(%edi)
    4dca:	sub    $0x8,%esp
    4dcd:	shl    $0x2,%edx
    4dd0:	push   %edx
    4dd1:	push   0x30(%edi)
    4dd4:	call   2ab8 <realloc@plt>
    4dd9:	mov    %eax,0x30(%edi)
    4ddc:	lea    -0xc(%ebp),%esp
    4ddf:	pop    %ebx
    4de0:	pop    %esi
    4de1:	mov    $0x1,%eax
    4de6:	pop    %edi
    4de7:	leave
    4de8:	ret
    4de9:	nop
    4dea:	nop
    4deb:	nop

00004dec <clModelAddMesh>:
    4dec:	push   %ebp
    4ded:	mov    %esp,%ebp
    4def:	push   %edi
    4df0:	push   %esi
    4df1:	push   %ebx
    4df2:	sub    $0xc,%esp
    4df5:	mov    0x8(%ebp),%esi
    4df8:	call   4dfd <clModelAddMesh+0x11>
    4dfd:	pop    %ebx
    4dfe:	add    $0x4f53,%ebx
    4e04:	test   %esi,%esi
    4e06:	mov    0xc(%ebp),%edi
    4e09:	je     4e50 <clModelAddMesh+0x64>
    4e0b:	test   %edi,%edi
    4e0d:	je     4e50 <clModelAddMesh+0x64>
    4e0f:	mov    0x4(%esi),%edx
    4e12:	xor    %eax,%eax
    4e14:	cmp    $0x0,%edx
    4e17:	jbe    4e26 <clModelAddMesh+0x3a>
    4e19:	mov    0x8(%esi),%ecx
    4e1c:	cmp    %edi,(%ecx,%eax,4)
    4e1f:	je     4e48 <clModelAddMesh+0x5c>
    4e21:	inc    %eax
    4e22:	cmp    %eax,%edx
    4e24:	ja     4e1c <clModelAddMesh+0x30>
    4e26:	lea    0x1(%edx),%eax
    4e29:	mov    %eax,0x4(%esi)
    4e2c:	sub    $0x8,%esp
    4e2f:	shl    $0x2,%eax
    4e32:	push   %eax
    4e33:	push   0x8(%esi)
    4e36:	call   2ab8 <realloc@plt>
    4e3b:	mov    0x4(%esi),%edx
    4e3e:	mov    %eax,0x8(%esi)
    4e41:	mov    %edi,-0x4(%eax,%edx,4)
    4e45:	lea    -0x1(%edx),%eax
    4e48:	lea    -0xc(%ebp),%esp
    4e4b:	pop    %ebx
    4e4c:	pop    %esi
    4e4d:	pop    %edi
    4e4e:	leave
    4e4f:	ret
    4e50:	lea    -0xc(%ebp),%esp
    4e53:	pop    %ebx
    4e54:	pop    %esi
    4e55:	mov    $0xffffffff,%eax
    4e5a:	pop    %edi
    4e5b:	leave
    4e5c:	ret
    4e5d:	nop
    4e5e:	nop
    4e5f:	nop

00004e60 <clNewColour>:
    4e60:	push   %ebp
    4e61:	mov    %esp,%ebp
    4e63:	push   %ebx
    4e64:	sub    $0x10,%esp
    4e67:	call   4e6c <clNewColour+0xc>
    4e6c:	pop    %ebx
    4e6d:	add    $0x4ee4,%ebx
    4e73:	push   $0x10
    4e75:	call   2888 <malloc@plt>
    4e7a:	mov    -0x4(%ebp),%ebx
    4e7d:	leave
    4e7e:	ret
    4e7f:	nop

00004e80 <clNewVertex>:
    4e80:	push   %ebp
    4e81:	mov    %esp,%ebp
    4e83:	push   %ebx
    4e84:	sub    $0x10,%esp
    4e87:	call   4e8c <clNewVertex+0xc>
    4e8c:	pop    %ebx
    4e8d:	add    $0x4ec4,%ebx
    4e93:	push   $0xc
    4e95:	call   2888 <malloc@plt>
    4e9a:	mov    -0x4(%ebp),%ebx
    4e9d:	leave
    4e9e:	ret
    4e9f:	nop

00004ea0 <clNewNormal>:
    4ea0:	push   %ebp
    4ea1:	mov    %esp,%ebp
    4ea3:	push   %ebx
    4ea4:	sub    $0x10,%esp
    4ea7:	call   4eac <clNewNormal+0xc>
    4eac:	pop    %ebx
    4ead:	add    $0x4ea4,%ebx
    4eb3:	push   $0xc
    4eb5:	call   2888 <malloc@plt>
    4eba:	mov    -0x4(%ebp),%ebx
    4ebd:	leave
    4ebe:	ret
    4ebf:	nop

00004ec0 <clNewTexCoord>:
    4ec0:	push   %ebp
    4ec1:	mov    %esp,%ebp
    4ec3:	push   %ebx
    4ec4:	sub    $0x10,%esp
    4ec7:	call   4ecc <clNewTexCoord+0xc>
    4ecc:	pop    %ebx
    4ecd:	add    $0x4e84,%ebx
    4ed3:	push   $0x8
    4ed5:	call   2888 <malloc@plt>
    4eda:	mov    -0x4(%ebp),%ebx
    4edd:	leave
    4ede:	ret
    4edf:	nop

00004ee0 <clNewEdgeFlag>:
    4ee0:	push   %ebp
    4ee1:	mov    %esp,%ebp
    4ee3:	push   %ebx
    4ee4:	sub    $0x10,%esp
    4ee7:	call   4eec <clNewEdgeFlag+0xc>
    4eec:	pop    %ebx
    4eed:	add    $0x4e64,%ebx
    4ef3:	push   $0x1
    4ef5:	call   2888 <malloc@plt>
    4efa:	mov    -0x4(%ebp),%ebx
    4efd:	leave
    4efe:	ret
    4eff:	nop

00004f00 <clNewMatrix>:
    4f00:	push   %ebp
    4f01:	mov    %esp,%ebp
    4f03:	push   %ebx
    4f04:	sub    $0x10,%esp
    4f07:	call   4f0c <clNewMatrix+0xc>
    4f0c:	pop    %ebx
    4f0d:	add    $0x4e44,%ebx
    4f13:	push   $0x40
    4f15:	call   2888 <malloc@plt>
    4f1a:	mov    -0x4(%ebp),%ebx
    4f1d:	leave
    4f1e:	ret
    4f1f:	nop

00004f20 <clNewImage>:
    4f20:	push   %ebp
    4f21:	mov    %esp,%ebp
    4f23:	push   %esi
    4f24:	push   %ebx
    4f25:	sub    $0xc,%esp
    4f28:	call   4f2d <clNewImage+0xd>
    4f2d:	pop    %ebx
    4f2e:	add    $0x4e23,%ebx
    4f34:	push   $0x14
    4f36:	call   2888 <malloc@plt>
    4f3b:	mov    %eax,%esi
    4f3d:	add    $0x10,%esp
    4f40:	xor    %eax,%eax
    4f42:	test   %esi,%esi
    4f44:	je     4f51 <clNewImage+0x31>
    4f46:	sub    $0xc,%esp
    4f49:	push   %esi
    4f4a:	call   2678 <clInitImage@plt>
    4f4f:	mov    %esi,%eax
    4f51:	lea    -0x8(%ebp),%esp
    4f54:	pop    %ebx
    4f55:	pop    %esi
    4f56:	leave
    4f57:	ret

00004f58 <clNewLight>:
    4f58:	push   %ebp
    4f59:	mov    %esp,%ebp
    4f5b:	push   %esi
    4f5c:	push   %ebx
    4f5d:	sub    $0xc,%esp
    4f60:	call   4f65 <clNewLight+0xd>
    4f65:	pop    %ebx
    4f66:	add    $0x4deb,%ebx
    4f6c:	push   $0x68
    4f6e:	call   2888 <malloc@plt>
    4f73:	mov    %eax,%esi
    4f75:	add    $0x10,%esp
    4f78:	xor    %eax,%eax
    4f7a:	test   %esi,%esi
    4f7c:	je     4f89 <clNewLight+0x31>
    4f7e:	sub    $0xc,%esp
    4f81:	push   %esi
    4f82:	call   2798 <clInitLight@plt>
    4f87:	mov    %esi,%eax
    4f89:	lea    -0x8(%ebp),%esp
    4f8c:	pop    %ebx
    4f8d:	pop    %esi
    4f8e:	leave
    4f8f:	ret

00004f90 <clNewMaterial>:
    4f90:	push   %ebp
    4f91:	mov    %esp,%ebp
    4f93:	push   %esi
    4f94:	push   %ebx
    4f95:	sub    $0xc,%esp
    4f98:	call   4f9d <clNewMaterial+0xd>
    4f9d:	pop    %ebx
    4f9e:	add    $0x4db3,%ebx
    4fa4:	push   $0x4c
    4fa6:	call   2888 <malloc@plt>
    4fab:	mov    %eax,%esi
    4fad:	add    $0x10,%esp
    4fb0:	xor    %eax,%eax
    4fb2:	test   %esi,%esi
    4fb4:	je     4fc1 <clNewMaterial+0x31>
    4fb6:	sub    $0xc,%esp
    4fb9:	push   %esi
    4fba:	call   2608 <clInitMaterial@plt>
    4fbf:	mov    %esi,%eax
    4fc1:	lea    -0x8(%ebp),%esp
    4fc4:	pop    %ebx
    4fc5:	pop    %esi
    4fc6:	leave
    4fc7:	ret

00004fc8 <clNewTexture>:
    4fc8:	push   %ebp
    4fc9:	mov    %esp,%ebp
    4fcb:	push   %esi
    4fcc:	push   %ebx
    4fcd:	sub    $0xc,%esp
    4fd0:	call   4fd5 <clNewTexture+0xd>
    4fd5:	pop    %ebx
    4fd6:	add    $0x4d7b,%ebx
    4fdc:	push   $0x28
    4fde:	call   2888 <malloc@plt>
    4fe3:	mov    %eax,%esi
    4fe5:	add    $0x10,%esp
    4fe8:	xor    %eax,%eax
    4fea:	test   %esi,%esi
    4fec:	je     4ff9 <clNewTexture+0x31>
    4fee:	sub    $0xc,%esp
    4ff1:	push   %esi
    4ff2:	call   2d18 <clInitTexture@plt>
    4ff7:	mov    %esi,%eax
    4ff9:	lea    -0x8(%ebp),%esp
    4ffc:	pop    %ebx
    4ffd:	pop    %esi
    4ffe:	leave
    4fff:	ret

00005000 <clNewPrimitiveSet>:
    5000:	push   %ebp
    5001:	mov    %esp,%ebp
    5003:	push   %esi
    5004:	push   %ebx
    5005:	sub    $0xc,%esp
    5008:	call   500d <clNewPrimitiveSet+0xd>
    500d:	pop    %ebx
    500e:	add    $0x4d43,%ebx
    5014:	push   $0xc
    5016:	call   2888 <malloc@plt>
    501b:	mov    %eax,%esi
    501d:	add    $0x10,%esp
    5020:	xor    %eax,%eax
    5022:	test   %esi,%esi
    5024:	je     5031 <clNewPrimitiveSet+0x31>
    5026:	sub    $0xc,%esp
    5029:	push   %esi
    502a:	call   26c8 <clInitPrimitiveSet@plt>
    502f:	mov    %esi,%eax
    5031:	lea    -0x8(%ebp),%esp
    5034:	pop    %ebx
    5035:	pop    %esi
    5036:	leave
    5037:	ret

00005038 <clNewMesh>:
    5038:	push   %ebp
    5039:	mov    %esp,%ebp
    503b:	push   %esi
    503c:	push   %ebx
    503d:	sub    $0xc,%esp
    5040:	call   5045 <clNewMesh+0xd>
    5045:	pop    %ebx
    5046:	add    $0x4d0b,%ebx
    504c:	push   $0x38
    504e:	call   2888 <malloc@plt>
    5053:	mov    %eax,%esi
    5055:	add    $0x10,%esp
    5058:	xor    %eax,%eax
    505a:	test   %esi,%esi
    505c:	je     5069 <clNewMesh+0x31>
    505e:	sub    $0xc,%esp
    5061:	push   %esi
    5062:	call   2c08 <clInitMesh@plt>
    5067:	mov    %esi,%eax
    5069:	lea    -0x8(%ebp),%esp
    506c:	pop    %ebx
    506d:	pop    %esi
    506e:	leave
    506f:	ret

00005070 <clNewContext>:
    5070:	push   %ebp
    5071:	mov    %esp,%ebp
    5073:	push   %esi
    5074:	push   %ebx
    5075:	sub    $0xc,%esp
    5078:	call   507d <clNewContext+0xd>
    507d:	pop    %ebx
    507e:	add    $0x4cd3,%ebx
    5084:	push   $0x20
    5086:	call   2888 <malloc@plt>
    508b:	mov    %eax,%esi
    508d:	add    $0x10,%esp
    5090:	xor    %eax,%eax
    5092:	test   %esi,%esi
    5094:	je     50a1 <clNewContext+0x31>
    5096:	sub    $0xc,%esp
    5099:	push   %esi
    509a:	call   26e8 <clInitContext@plt>
    509f:	mov    %esi,%eax
    50a1:	lea    -0x8(%ebp),%esp
    50a4:	pop    %ebx
    50a5:	pop    %esi
    50a6:	leave
    50a7:	ret

000050a8 <clNewModel>:
    50a8:	push   %ebp
    50a9:	mov    %esp,%ebp
    50ab:	push   %esi
    50ac:	push   %ebx
    50ad:	sub    $0xc,%esp
    50b0:	call   50b5 <clNewModel+0xd>
    50b5:	pop    %ebx
    50b6:	add    $0x4c9b,%ebx
    50bc:	push   $0xc
    50be:	call   2888 <malloc@plt>
    50c3:	mov    %eax,%esi
    50c5:	add    $0x10,%esp
    50c8:	xor    %eax,%eax
    50ca:	test   %esi,%esi
    50cc:	je     50d9 <clNewModel+0x31>
    50ce:	sub    $0xc,%esp
    50d1:	push   %esi
    50d2:	call   2a78 <clInitModel@plt>
    50d7:	mov    %esi,%eax
    50d9:	lea    -0x8(%ebp),%esp
    50dc:	pop    %ebx
    50dd:	pop    %esi
    50de:	leave
    50df:	ret

000050e0 <clPrintEnum>:
    50e0:	push   %ebp
    50e1:	mov    %esp,%ebp
    50e3:	push   %edi
    50e4:	push   %esi
    50e5:	push   %ebx
    50e6:	call   50eb <clPrintEnum+0xb>
    50eb:	pop    %ebx
    50ec:	add    $0x4c65,%ebx
    50f2:	lea    -0x1806(%ebx),%eax
    50f8:	sub    $0xc,%esp
    50fb:	xor    %edi,%edi
    50fd:	mov    %eax,-0x10(%ebp)
    5100:	sub    $0x8,%esp
    5103:	push   %edi
    5104:	push   -0x10(%ebp)
    5107:	call   2ad8 <printf@plt>
    510c:	xor    %esi,%esi
    510e:	add    $0x10,%esp
    5111:	jmp    5127 <clPrintEnum+0x47>
    5113:	nop
    5114:	sub    $0xc,%esp
    5117:	push   $0x31
    5119:	inc    %esi
    511a:	call   27e8 <putchar@plt>
    511f:	add    $0x10,%esp
    5122:	cmp    $0x7,%esi
    5125:	ja     5148 <clPrintEnum+0x68>
    5127:	mov    0x8(%ebp),%edx
    512a:	movsbl (%edx),%eax
    512d:	mov    %esi,%ecx
    512f:	sar    %cl,%eax
    5131:	test   $0x1,%al
    5133:	jne    5114 <clPrintEnum+0x34>
    5135:	sub    $0xc,%esp
    5138:	push   $0x30
    513a:	inc    %esi
    513b:	call   27e8 <putchar@plt>
    5140:	add    $0x10,%esp
    5143:	cmp    $0x7,%esi
    5146:	jbe    5127 <clPrintEnum+0x47>
    5148:	sub    $0xc,%esp
    514b:	push   $0x9
    514d:	inc    %edi
    514e:	call   27e8 <putchar@plt>
    5153:	add    $0x10,%esp
    5156:	cmp    $0x3,%edi
    5159:	jbe    5100 <clPrintEnum+0x20>
    515b:	sub    $0xc,%esp
    515e:	push   $0xa
    5160:	call   27e8 <putchar@plt>
    5165:	lea    -0xc(%ebp),%esp
    5168:	pop    %ebx
    5169:	pop    %esi
    516a:	mov    $0x1,%eax
    516f:	pop    %edi
    5170:	leave
    5171:	ret
    5172:	mov    %esi,%esi

00005174 <clPrintColour>:
    5174:	push   %ebp
    5175:	mov    %esp,%ebp
    5177:	push   %ebx
    5178:	sub    $0x30,%esp
    517b:	mov    0x8(%ebp),%edx
    517e:	flds   0xc(%edx)
    5181:	fstpl  0x18(%esp)
    5185:	flds   0x8(%edx)
    5188:	fstpl  0x10(%esp)
    518c:	flds   0x4(%edx)
    518f:	fstpl  0x8(%esp)
    5193:	call   5198 <clPrintColour+0x24>
    5198:	pop    %ebx
    5199:	add    $0x4bb8,%ebx
    519f:	flds   (%edx)
    51a1:	lea    -0x12c0(%ebx),%eax
    51a7:	fstpl  (%esp)
    51aa:	push   %eax
    51ab:	call   2ad8 <printf@plt>
    51b0:	not    %eax
    51b2:	add    $0x30,%esp
    51b5:	shr    $0x1f,%eax
    51b8:	mov    -0x4(%ebp),%ebx
    51bb:	leave
    51bc:	ret
    51bd:	lea    0x0(%esi),%esi

000051c0 <clPrintVertex>:
    51c0:	push   %ebp
    51c1:	mov    %esp,%ebp
    51c3:	push   %ebx
    51c4:	sub    $0x20,%esp
    51c7:	mov    0x8(%ebp),%edx
    51ca:	flds   0x8(%edx)
    51cd:	fstpl  0x10(%esp)
    51d1:	flds   0x4(%edx)
    51d4:	fstpl  0x8(%esp)
    51d8:	call   51dd <clPrintVertex+0x1d>
    51dd:	pop    %ebx
    51de:	add    $0x4b73,%ebx
    51e4:	flds   (%edx)
    51e6:	lea    -0x1294(%ebx),%eax
    51ec:	fstpl  (%esp)
    51ef:	push   %eax
    51f0:	call   2ad8 <printf@plt>
    51f5:	not    %eax
    51f7:	add    $0x20,%esp
    51fa:	shr    $0x1f,%eax
    51fd:	mov    -0x4(%ebp),%ebx
    5200:	leave
    5201:	ret
    5202:	mov    %esi,%esi

00005204 <clPrintNormal>:
    5204:	push   %ebp
    5205:	mov    %esp,%ebp
    5207:	push   %ebx
    5208:	sub    $0x20,%esp
    520b:	mov    0x8(%ebp),%edx
    520e:	flds   0x8(%edx)
    5211:	fstpl  0x10(%esp)
    5215:	flds   0x4(%edx)
    5218:	fstpl  0x8(%esp)
    521c:	call   5221 <clPrintNormal+0x1d>
    5221:	pop    %ebx
    5222:	add    $0x4b2f,%ebx
    5228:	flds   (%edx)
    522a:	lea    -0x1270(%ebx),%eax
    5230:	fstpl  (%esp)
    5233:	push   %eax
    5234:	call   2ad8 <printf@plt>
    5239:	not    %eax
    523b:	add    $0x20,%esp
    523e:	shr    $0x1f,%eax
    5241:	mov    -0x4(%ebp),%ebx
    5244:	leave
    5245:	ret
    5246:	mov    %esi,%esi

00005248 <clPrintTexCoord>:
    5248:	push   %ebp
    5249:	mov    %esp,%ebp
    524b:	push   %ebx
    524c:	sub    $0x20,%esp
    524f:	mov    0x8(%ebp),%edx
    5252:	flds   0x4(%edx)
    5255:	fstpl  0x8(%esp)
    5259:	call   525e <clPrintTexCoord+0x16>
    525e:	pop    %ebx
    525f:	add    $0x4af2,%ebx
    5265:	flds   (%edx)
    5267:	lea    -0x1802(%ebx),%eax
    526d:	fstpl  (%esp)
    5270:	push   %eax
    5271:	call   2ad8 <printf@plt>
    5276:	not    %eax
    5278:	add    $0x20,%esp
    527b:	shr    $0x1f,%eax
    527e:	mov    -0x4(%ebp),%ebx
    5281:	leave
    5282:	ret
    5283:	nop

00005284 <clPrintEdgeFlag>:
    5284:	push   %ebp
    5285:	mov    %esp,%ebp
    5287:	push   %ebx
    5288:	sub    $0xc,%esp
    528b:	mov    0x8(%ebp),%ecx
    528e:	call   5293 <clPrintEdgeFlag+0xf>
    5293:	pop    %ebx
    5294:	add    $0x4abd,%ebx
    529a:	movzbl (%ecx),%edx
    529d:	push   %edx
    529e:	lea    -0x17e6(%ebx),%eax
    52a4:	push   %eax
    52a5:	call   2ad8 <printf@plt>
    52aa:	not    %eax
    52ac:	add    $0x10,%esp
    52af:	shr    $0x1f,%eax
    52b2:	mov    -0x4(%ebp),%ebx
    52b5:	leave
    52b6:	ret
    52b7:	nop

000052b8 <clPrintMatrix>:
    52b8:	push   %ebp
    52b9:	mov    %esp,%ebp
    52bb:	push   %esi
    52bc:	push   %ebx
    52bd:	mov    0x8(%ebp),%esi
    52c0:	sub    $0x2c,%esp
    52c3:	flds   0x30(%esi)
    52c6:	fstpl  0x18(%esp)
    52ca:	flds   0x20(%esi)
    52cd:	fstpl  0x10(%esp)
    52d1:	flds   0x10(%esi)
    52d4:	fstpl  0x8(%esp)
    52d8:	call   52dd <clPrintMatrix+0x25>
    52dd:	pop    %ebx
    52de:	add    $0x4a73,%ebx
    52e4:	flds   (%esi)
    52e6:	lea    -0x124c(%ebx),%eax
    52ec:	fstpl  (%esp)
    52ef:	push   %eax
    52f0:	call   2ad8 <printf@plt>
    52f5:	add    $0x30,%esp
    52f8:	xor    %edx,%edx
    52fa:	test   %eax,%eax
    52fc:	js     539c <clPrintMatrix+0xe4>
    5302:	sub    $0x2c,%esp
    5305:	flds   0x34(%esi)
    5308:	fstpl  0x18(%esp)
    530c:	flds   0x24(%esi)
    530f:	fstpl  0x10(%esp)
    5313:	flds   0x14(%esi)
    5316:	fstpl  0x8(%esp)
    531a:	flds   0x4(%esi)
    531d:	lea    -0x1218(%ebx),%edx
    5323:	fstpl  (%esp)
    5326:	push   %edx
    5327:	call   2ad8 <printf@plt>
    532c:	add    $0x30,%esp
    532f:	xor    %edx,%edx
    5331:	test   %eax,%eax
    5333:	js     539c <clPrintMatrix+0xe4>
    5335:	sub    $0x2c,%esp
    5338:	flds   0x38(%esi)
    533b:	fstpl  0x18(%esp)
    533f:	flds   0x28(%esi)
    5342:	fstpl  0x10(%esp)
    5346:	flds   0x18(%esi)
    5349:	fstpl  0x8(%esp)
    534d:	flds   0x8(%esi)
    5350:	lea    -0x11e4(%ebx),%ecx
    5356:	fstpl  (%esp)
    5359:	push   %ecx
    535a:	call   2ad8 <printf@plt>
    535f:	add    $0x30,%esp
    5362:	xor    %edx,%edx
    5364:	test   %eax,%eax
    5366:	js     539c <clPrintMatrix+0xe4>
    5368:	flds   0x3c(%esi)
    536b:	sub    $0x2c,%esp
    536e:	fstpl  0x18(%esp)
    5372:	flds   0x2c(%esi)
    5375:	fstpl  0x10(%esp)
    5379:	flds   0x1c(%esi)
    537c:	fstpl  0x8(%esp)
    5380:	flds   0xc(%esi)
    5383:	lea    -0x11b0(%ebx),%esi
    5389:	fstpl  (%esp)
    538c:	push   %esi
    538d:	call   2ad8 <printf@plt>
    5392:	mov    %eax,%edx
    5394:	not    %edx
    5396:	add    $0x30,%esp
    5399:	shr    $0x1f,%edx
    539c:	lea    -0x8(%ebp),%esp
    539f:	pop    %ebx
    53a0:	mov    %edx,%eax
    53a2:	pop    %esi
    53a3:	leave
    53a4:	ret
    53a5:	lea    0x0(%esi),%esi

000053a8 <clPrintImage>:
    53a8:	push   %ebp
    53a9:	mov    %esp,%ebp
    53ab:	push   %esi
    53ac:	push   %ebx
    53ad:	call   53b2 <clPrintImage+0xa>
    53b2:	pop    %ebx
    53b3:	add    $0x499e,%ebx
    53b9:	sub    $0xc,%esp
    53bc:	lea    -0x17d6(%ebx),%eax
    53c2:	push   %eax
    53c3:	mov    0x8(%ebp),%esi
    53c6:	call   2ad8 <printf@plt>
    53cb:	add    $0x10,%esp
    53ce:	xor    %edx,%edx
    53d0:	test   %eax,%eax
    53d2:	js     545c <clPrintImage+0xb4>
    53d8:	sub    $0x8,%esp
    53db:	push   (%esi)
    53dd:	lea    -0x17cb(%ebx),%edx
    53e3:	push   %edx
    53e4:	call   2ad8 <printf@plt>
    53e9:	add    $0x10,%esp
    53ec:	xor    %edx,%edx
    53ee:	test   %eax,%eax
    53f0:	js     545c <clPrintImage+0xb4>
    53f2:	sub    $0x8,%esp
    53f5:	push   0x4(%esi)
    53f8:	lea    -0x17bf(%ebx),%ecx
    53fe:	push   %ecx
    53ff:	call   2ad8 <printf@plt>
    5404:	add    $0x10,%esp
    5407:	xor    %edx,%edx
    5409:	test   %eax,%eax
    540b:	js     545c <clPrintImage+0xb4>
    540d:	sub    $0x8,%esp
    5410:	push   0x8(%esi)
    5413:	lea    -0x17b1(%ebx),%eax
    5419:	push   %eax
    541a:	call   2ad8 <printf@plt>
    541f:	add    $0x10,%esp
    5422:	xor    %edx,%edx
    5424:	test   %eax,%eax
    5426:	js     545c <clPrintImage+0xb4>
    5428:	sub    $0x8,%esp
    542b:	push   0xc(%esi)
    542e:	lea    -0x17a1(%ebx),%esi
    5434:	push   %esi
    5435:	call   2ad8 <printf@plt>
    543a:	add    $0x10,%esp
    543d:	xor    %edx,%edx
    543f:	test   %eax,%eax
    5441:	js     545c <clPrintImage+0xb4>
    5443:	sub    $0xc,%esp
    5446:	lea    -0x1793(%ebx),%edx
    544c:	push   %edx
    544d:	call   2ad8 <printf@plt>
    5452:	mov    %eax,%edx
    5454:	not    %edx
    5456:	add    $0x10,%esp
    5459:	shr    $0x1f,%edx
    545c:	lea    -0x8(%ebp),%esp
    545f:	pop    %ebx
    5460:	mov    %edx,%eax
    5462:	pop    %esi
    5463:	leave
    5464:	ret
    5465:	lea    0x0(%esi),%esi

00005468 <clPrintLight>:
    5468:	push   %ebp
    5469:	mov    %esp,%ebp
    546b:	push   %esi
    546c:	push   %ebx
    546d:	call   5472 <clPrintLight+0xa>
    5472:	pop    %ebx
    5473:	add    $0x48de,%ebx
    5479:	sub    $0xc,%esp
    547c:	lea    -0x177c(%ebx),%eax
    5482:	push   %eax
    5483:	mov    0x8(%ebp),%esi
    5486:	call   2ad8 <printf@plt>
    548b:	add    $0x10,%esp
    548e:	xor    %edx,%edx
    5490:	test   %eax,%eax
    5492:	js     5640 <clPrintLight+0x1d8>
    5498:	sub    $0x8,%esp
    549b:	push   (%esi)
    549d:	lea    -0x1772(%ebx),%edx
    54a3:	push   %edx
    54a4:	call   2ad8 <printf@plt>
    54a9:	add    $0x10,%esp
    54ac:	xor    %edx,%edx
    54ae:	test   %eax,%eax
    54b0:	js     5640 <clPrintLight+0x1d8>
    54b6:	sub    $0xc,%esp
    54b9:	lea    -0x1769(%ebx),%ecx
    54bf:	push   %ecx
    54c0:	call   2ad8 <printf@plt>
    54c5:	add    $0x10,%esp
    54c8:	xor    %edx,%edx
    54ca:	test   %eax,%eax
    54cc:	js     5640 <clPrintLight+0x1d8>
    54d2:	sub    $0xc,%esp
    54d5:	lea    0x4(%esi),%edx
    54d8:	push   %edx
    54d9:	call   2818 <clPrintColour@plt>
    54de:	lea    -0x175e(%ebx),%eax
    54e4:	mov    %eax,(%esp)
    54e7:	call   2ad8 <printf@plt>
    54ec:	add    $0x10,%esp
    54ef:	xor    %edx,%edx
    54f1:	test   %eax,%eax
    54f3:	js     5640 <clPrintLight+0x1d8>
    54f9:	sub    $0xc,%esp
    54fc:	lea    0x14(%esi),%eax
    54ff:	push   %eax
    5500:	call   2818 <clPrintColour@plt>
    5505:	lea    -0x1753(%ebx),%ecx
    550b:	mov    %ecx,(%esp)
    550e:	call   2ad8 <printf@plt>
    5513:	add    $0x10,%esp
    5516:	xor    %edx,%edx
    5518:	test   %eax,%eax
    551a:	js     5640 <clPrintLight+0x1d8>
    5520:	sub    $0xc,%esp
    5523:	lea    0x24(%esi),%ecx
    5526:	push   %ecx
    5527:	call   2818 <clPrintColour@plt>
    552c:	sub    $0x1c,%esp
    552f:	flds   0x40(%esi)
    5532:	fstpl  0x18(%esp)
    5536:	flds   0x3c(%esi)
    5539:	fstpl  0x10(%esp)
    553d:	flds   0x38(%esi)
    5540:	fstpl  0x8(%esp)
    5544:	flds   0x34(%esi)
    5547:	lea    -0x1747(%ebx),%edx
    554d:	fstpl  (%esp)
    5550:	push   %edx
    5551:	call   2ad8 <printf@plt>
    5556:	add    $0x30,%esp
    5559:	xor    %edx,%edx
    555b:	test   %eax,%eax
    555d:	js     5640 <clPrintLight+0x1d8>
    5563:	sub    $0xc,%esp
    5566:	lea    -0x172d(%ebx),%eax
    556c:	push   %eax
    556d:	call   2ad8 <printf@plt>
    5572:	add    $0x10,%esp
    5575:	xor    %edx,%edx
    5577:	test   %eax,%eax
    5579:	js     5640 <clPrintLight+0x1d8>
    557f:	sub    $0xc,%esp
    5582:	lea    0x44(%esi),%ecx
    5585:	push   %ecx
    5586:	call   25e8 <clPrintNormal@plt>
    558b:	pop    %eax
    558c:	flds   0x50(%esi)
    558f:	lea    -0x171b(%ebx),%edx
    5595:	fstpl  (%esp)
    5598:	push   %edx
    5599:	call   2ad8 <printf@plt>
    559e:	add    $0x10,%esp
    55a1:	xor    %edx,%edx
    55a3:	test   %eax,%eax
    55a5:	js     5640 <clPrintLight+0x1d8>
    55ab:	sub    $0xc,%esp
    55ae:	flds   0x54(%esi)
    55b1:	lea    -0x1707(%ebx),%eax
    55b7:	fstpl  (%esp)
    55ba:	push   %eax
    55bb:	call   2ad8 <printf@plt>
    55c0:	add    $0x10,%esp
    55c3:	xor    %edx,%edx
    55c5:	test   %eax,%eax
    55c7:	js     5640 <clPrintLight+0x1d8>
    55c9:	sub    $0xc,%esp
    55cc:	flds   0x58(%esi)
    55cf:	lea    -0x16f5(%ebx),%edx
    55d5:	fstpl  (%esp)
    55d8:	push   %edx
    55d9:	call   2ad8 <printf@plt>
    55de:	add    $0x10,%esp
    55e1:	xor    %edx,%edx
    55e3:	test   %eax,%eax
    55e5:	js     5640 <clPrintLight+0x1d8>
    55e7:	sub    $0xc,%esp
    55ea:	flds   0x5c(%esi)
    55ed:	lea    -0x16da(%ebx),%ecx
    55f3:	fstpl  (%esp)
    55f6:	push   %ecx
    55f7:	call   2ad8 <printf@plt>
    55fc:	add    $0x10,%esp
    55ff:	xor    %edx,%edx
    5601:	test   %eax,%eax
    5603:	js     5640 <clPrintLight+0x1d8>
    5605:	sub    $0xc,%esp
    5608:	flds   0x60(%esi)
    560b:	lea    -0x16c1(%ebx),%eax
    5611:	fstpl  (%esp)
    5614:	push   %eax
    5615:	call   2ad8 <printf@plt>
    561a:	add    $0x10,%esp
    561d:	xor    %edx,%edx
    561f:	test   %eax,%eax
    5621:	js     5640 <clPrintLight+0x1d8>
    5623:	sub    $0x8,%esp
    5626:	push   0x64(%esi)
    5629:	lea    -0x16a5(%ebx),%esi
    562f:	push   %esi
    5630:	call   2ad8 <printf@plt>
    5635:	mov    %eax,%edx
    5637:	not    %edx
    5639:	add    $0x10,%esp
    563c:	shr    $0x1f,%edx
    563f:	nop
    5640:	lea    -0x8(%ebp),%esp
    5643:	pop    %ebx
    5644:	mov    %edx,%eax
    5646:	pop    %esi
    5647:	leave
    5648:	ret
    5649:	lea    0x0(%esi),%esi

0000564c <clPrintMaterial>:
    564c:	push   %ebp
    564d:	mov    %esp,%ebp
    564f:	push   %esi
    5650:	push   %ebx
    5651:	call   5656 <clPrintMaterial+0xa>
    5656:	pop    %ebx
    5657:	add    $0x46fa,%ebx
    565d:	sub    $0xc,%esp
    5660:	lea    -0x1690(%ebx),%eax
    5666:	push   %eax
    5667:	mov    0x8(%ebp),%esi
    566a:	call   2ad8 <printf@plt>
    566f:	add    $0x10,%esp
    5672:	xor    %edx,%edx
    5674:	test   %eax,%eax
    5676:	js     5768 <clPrintMaterial+0x11c>
    567c:	sub    $0x8,%esp
    567f:	push   (%esi)
    5681:	lea    -0x1683(%ebx),%edx
    5687:	push   %edx
    5688:	call   2ad8 <printf@plt>
    568d:	add    $0x10,%esp
    5690:	xor    %edx,%edx
    5692:	test   %eax,%eax
    5694:	js     5768 <clPrintMaterial+0x11c>
    569a:	sub    $0xc,%esp
    569d:	lea    -0x1769(%ebx),%ecx
    56a3:	push   %ecx
    56a4:	call   2ad8 <printf@plt>
    56a9:	add    $0x10,%esp
    56ac:	xor    %edx,%edx
    56ae:	test   %eax,%eax
    56b0:	js     5768 <clPrintMaterial+0x11c>
    56b6:	sub    $0xc,%esp
    56b9:	lea    0x4(%esi),%edx
    56bc:	push   %edx
    56bd:	call   2818 <clPrintColour@plt>
    56c2:	lea    -0x175e(%ebx),%eax
    56c8:	mov    %eax,(%esp)
    56cb:	call   2ad8 <printf@plt>
    56d0:	add    $0x10,%esp
    56d3:	xor    %edx,%edx
    56d5:	test   %eax,%eax
    56d7:	js     5768 <clPrintMaterial+0x11c>
    56dd:	sub    $0xc,%esp
    56e0:	lea    0x14(%esi),%eax
    56e3:	push   %eax
    56e4:	call   2818 <clPrintColour@plt>
    56e9:	lea    -0x1753(%ebx),%ecx
    56ef:	mov    %ecx,(%esp)
    56f2:	call   2ad8 <printf@plt>
    56f7:	add    $0x10,%esp
    56fa:	xor    %edx,%edx
    56fc:	test   %eax,%eax
    56fe:	js     5768 <clPrintMaterial+0x11c>
    5700:	sub    $0xc,%esp
    5703:	lea    0x24(%esi),%ecx
    5706:	push   %ecx
    5707:	call   2818 <clPrintColour@plt>
    570c:	lea    -0x1678(%ebx),%edx
    5712:	mov    %edx,(%esp)
    5715:	call   2ad8 <printf@plt>
    571a:	add    $0x10,%esp
    571d:	xor    %edx,%edx
    571f:	test   %eax,%eax
    5721:	js     5768 <clPrintMaterial+0x11c>
    5723:	sub    $0xc,%esp
    5726:	lea    0x34(%esi),%edx
    5729:	push   %edx
    572a:	call   2818 <clPrintColour@plt>
    572f:	pop    %edx
    5730:	flds   0x44(%esi)
    5733:	lea    -0x166c(%ebx),%eax
    5739:	fstpl  (%esp)
    573c:	push   %eax
    573d:	call   2ad8 <printf@plt>
    5742:	add    $0x10,%esp
    5745:	xor    %edx,%edx
    5747:	test   %eax,%eax
    5749:	js     5768 <clPrintMaterial+0x11c>
    574b:	sub    $0x8,%esp
    574e:	push   0x48(%esi)
    5751:	lea    -0x16a5(%ebx),%esi
    5757:	push   %esi
    5758:	call   2ad8 <printf@plt>
    575d:	mov    %eax,%edx
    575f:	not    %edx
    5761:	add    $0x10,%esp
    5764:	shr    $0x1f,%edx
    5767:	nop
    5768:	lea    -0x8(%ebp),%esp
    576b:	pop    %ebx
    576c:	mov    %edx,%eax
    576e:	pop    %esi
    576f:	leave
    5770:	ret
    5771:	lea    0x0(%esi),%esi

00005774 <clPrintTexture>:
    5774:	push   %ebp
    5775:	mov    %esp,%ebp
    5777:	push   %esi
    5778:	push   %ebx
    5779:	call   577e <clPrintTexture+0xa>
    577e:	pop    %ebx
    577f:	add    $0x45d2,%ebx
    5785:	sub    $0xc,%esp
    5788:	lea    -0x165c(%ebx),%eax
    578e:	push   %eax
    578f:	mov    0x8(%ebp),%esi
    5792:	call   2ad8 <printf@plt>
    5797:	add    $0x10,%esp
    579a:	xor    %edx,%edx
    579c:	test   %eax,%eax
    579e:	js     5850 <clPrintTexture+0xdc>
    57a4:	sub    $0xc,%esp
    57a7:	lea    -0x1650(%ebx),%edx
    57ad:	push   %edx
    57ae:	call   2ad8 <printf@plt>
    57b3:	add    $0x10,%esp
    57b6:	xor    %edx,%edx
    57b8:	test   %eax,%eax
    57ba:	js     5850 <clPrintTexture+0xdc>
    57c0:	sub    $0xc,%esp
    57c3:	push   %esi
    57c4:	call   2738 <clPrintImage@plt>
    57c9:	pop    %ecx
    57ca:	pop    %eax
    57cb:	push   0x14(%esi)
    57ce:	lea    -0x1647(%ebx),%ecx
    57d4:	push   %ecx
    57d5:	call   2ad8 <printf@plt>
    57da:	add    $0x10,%esp
    57dd:	xor    %edx,%edx
    57df:	test   %eax,%eax
    57e1:	js     5850 <clPrintTexture+0xdc>
    57e3:	sub    $0x8,%esp
    57e6:	push   0x18(%esi)
    57e9:	lea    -0x1634(%ebx),%eax
    57ef:	push   %eax
    57f0:	call   2ad8 <printf@plt>
    57f5:	add    $0x10,%esp
    57f8:	xor    %edx,%edx
    57fa:	test   %eax,%eax
    57fc:	js     5850 <clPrintTexture+0xdc>
    57fe:	sub    $0x8,%esp
    5801:	push   0x1c(%esi)
    5804:	lea    -0x1621(%ebx),%edx
    580a:	push   %edx
    580b:	call   2ad8 <printf@plt>
    5810:	add    $0x10,%esp
    5813:	xor    %edx,%edx
    5815:	test   %eax,%eax
    5817:	js     5850 <clPrintTexture+0xdc>
    5819:	sub    $0x8,%esp
    581c:	push   0x20(%esi)
    581f:	lea    -0x1612(%ebx),%ecx
    5825:	push   %ecx
    5826:	call   2ad8 <printf@plt>
    582b:	add    $0x10,%esp
    582e:	xor    %edx,%edx
    5830:	test   %eax,%eax
    5832:	js     5850 <clPrintTexture+0xdc>
    5834:	sub    $0x8,%esp
    5837:	push   0x24(%esi)
    583a:	lea    -0x1603(%ebx),%esi
    5840:	push   %esi
    5841:	call   2ad8 <printf@plt>
    5846:	mov    %eax,%edx
    5848:	not    %edx
    584a:	add    $0x10,%esp
    584d:	shr    $0x1f,%edx
    5850:	lea    -0x8(%ebp),%esp
    5853:	pop    %ebx
    5854:	mov    %edx,%eax
    5856:	pop    %esi
    5857:	leave
    5858:	ret
    5859:	lea    0x0(%esi),%esi

0000585c <clPrintPrimitiveSet>:
    585c:	push   %ebp
    585d:	mov    %esp,%ebp
    585f:	push   %edi
    5860:	push   %esi
    5861:	push   %ebx
    5862:	call   5867 <clPrintPrimitiveSet+0xb>
    5867:	pop    %ebx
    5868:	add    $0x44e9,%ebx
    586e:	sub    $0x18,%esp
    5871:	lea    -0x15ec(%ebx),%eax
    5877:	push   %eax
    5878:	mov    0x8(%ebp),%edi
    587b:	call   2ad8 <printf@plt>
    5880:	add    $0x10,%esp
    5883:	xor    %edx,%edx
    5885:	test   %eax,%eax
    5887:	js     5960 <clPrintPrimitiveSet+0x104>
    588d:	sub    $0x8,%esp
    5890:	push   (%edi)
    5892:	lea    -0x153f(%ebx),%edx
    5898:	push   %edx
    5899:	call   2ad8 <printf@plt>
    589e:	add    $0x10,%esp
    58a1:	xor    %edx,%edx
    58a3:	test   %eax,%eax
    58a5:	js     5960 <clPrintPrimitiveSet+0x104>
    58ab:	sub    $0x8,%esp
    58ae:	push   0x4(%edi)
    58b1:	lea    -0x15db(%ebx),%ecx
    58b7:	push   %ecx
    58b8:	call   2ad8 <printf@plt>
    58bd:	add    $0x10,%esp
    58c0:	xor    %edx,%edx
    58c2:	test   %eax,%eax
    58c4:	js     5960 <clPrintPrimitiveSet+0x104>
    58ca:	mov    0x4(%edi),%esi
    58cd:	test   %esi,%esi
    58cf:	je     5940 <clPrintPrimitiveSet+0xe4>
    58d1:	sub    $0x8,%esp
    58d4:	mov    0x8(%edi),%edx
    58d7:	push   (%edx)
    58d9:	lea    -0x15c9(%ebx),%eax
    58df:	push   %eax
    58e0:	call   2ad8 <printf@plt>
    58e5:	add    $0x10,%esp
    58e8:	xor    %edx,%edx
    58ea:	test   %eax,%eax
    58ec:	js     5960 <clPrintPrimitiveSet+0x104>
    58ee:	mov    0x4(%edi),%edx
    58f1:	lea    -0x1(%edx),%ecx
    58f4:	cmp    $0x1,%ecx
    58f7:	mov    $0x1,%esi
    58fc:	jbe    592b <clPrintPrimitiveSet+0xcf>
    58fe:	lea    -0x15be(%ebx),%eax
    5904:	mov    %eax,-0x10(%ebp)
    5907:	nop
    5908:	sub    $0x8,%esp
    590b:	mov    0x8(%edi),%edx
    590e:	push   (%edx,%esi,4)
    5911:	push   -0x10(%ebp)
    5914:	call   2ad8 <printf@plt>
    5919:	add    $0x10,%esp
    591c:	test   %eax,%eax
    591e:	js     596a <clPrintPrimitiveSet+0x10e>
    5920:	mov    0x4(%edi),%edx
    5923:	inc    %esi
    5924:	lea    -0x1(%edx),%ecx
    5927:	cmp    %esi,%ecx
    5929:	ja     5908 <clPrintPrimitiveSet+0xac>
    592b:	sub    $0x8,%esp
    592e:	mov    0x8(%edi),%esi
    5931:	push   -0x4(%esi,%edx,4)
    5935:	lea    -0x15b9(%ebx),%eax
    593b:	jmp    5949 <clPrintPrimitiveSet+0xed>
    593d:	lea    0x0(%esi),%esi
    5940:	sub    $0xc,%esp
    5943:	lea    -0x15b4(%ebx),%eax
    5949:	push   %eax
    594a:	call   2ad8 <printf@plt>
    594f:	add    $0x10,%esp
    5952:	xor    %edx,%edx
    5954:	test   %eax,%eax
    5956:	js     5960 <clPrintPrimitiveSet+0x104>
    5958:	mov    $0x1,%edx
    595d:	lea    0x0(%esi),%esi
    5960:	lea    -0xc(%ebp),%esp
    5963:	pop    %ebx
    5964:	pop    %esi
    5965:	mov    %edx,%eax
    5967:	pop    %edi
    5968:	leave
    5969:	ret
    596a:	xor    %edx,%edx
    596c:	jmp    5960 <clPrintPrimitiveSet+0x104>
    596e:	mov    %esi,%esi

00005970 <clPrintMesh>:
    5970:	push   %ebp
    5971:	mov    %esp,%ebp
    5973:	push   %edi
    5974:	push   %esi
    5975:	push   %ebx
    5976:	call   597b <clPrintMesh+0xb>
    597b:	pop    %ebx
    597c:	add    $0x43d5,%ebx
    5982:	sub    $0x38,%esp
    5985:	lea    -0x159f(%ebx),%eax
    598b:	push   %eax
    598c:	mov    0x8(%ebp),%esi
    598f:	call   2ad8 <printf@plt>
    5994:	add    $0x10,%esp
    5997:	test   %eax,%eax
    5999:	movl   $0x0,-0x10(%ebp)
    59a0:	js     5ba0 <clPrintMesh+0x230>
    59a6:	sub    $0x8,%esp
    59a9:	push   (%esi)
    59ab:	lea    -0x1596(%ebx),%edx
    59b1:	push   %edx
    59b2:	call   2ad8 <printf@plt>
    59b7:	add    $0x10,%esp
    59ba:	test   %eax,%eax
    59bc:	movl   $0x0,-0x10(%ebp)
    59c3:	js     5ba0 <clPrintMesh+0x230>
    59c9:	mov    0x4(%esi),%edi
    59cc:	test   %edi,%edi
    59ce:	jne    5bac <clPrintMesh+0x23c>
    59d4:	sub    $0xc,%esp
    59d7:	lea    -0x1588(%ebx),%ecx
    59dd:	push   %ecx
    59de:	call   2ad8 <printf@plt>
    59e3:	add    $0x10,%esp
    59e6:	test   %eax,%eax
    59e8:	movl   $0x0,-0x10(%ebp)
    59ef:	js     5ba0 <clPrintMesh+0x230>
    59f5:	sub    $0x8,%esp
    59f8:	push   0x8(%esi)
    59fb:	lea    -0x1574(%ebx),%edx
    5a01:	push   %edx
    5a02:	call   2ad8 <printf@plt>
    5a07:	add    $0x10,%esp
    5a0a:	test   %eax,%eax
    5a0c:	movl   $0x0,-0x10(%ebp)
    5a13:	js     5ba0 <clPrintMesh+0x230>
    5a19:	sub    $0x8,%esp
    5a1c:	push   0xc(%esi)
    5a1f:	lea    -0x155f(%ebx),%edi
    5a25:	push   %edi
    5a26:	call   2ad8 <printf@plt>
    5a2b:	add    $0x10,%esp
    5a2e:	test   %eax,%eax
    5a30:	movl   $0x0,-0x10(%ebp)
    5a37:	js     5ba0 <clPrintMesh+0x230>
    5a3d:	sub    $0x8,%esp
    5a40:	push   0x10(%esi)
    5a43:	lea    -0x154b(%ebx),%ecx
    5a49:	push   %ecx
    5a4a:	call   2ad8 <printf@plt>
    5a4f:	add    $0x10,%esp
    5a52:	test   %eax,%eax
    5a54:	movl   $0x0,-0x10(%ebp)
    5a5b:	js     5ba0 <clPrintMesh+0x230>
    5a61:	sub    $0x8,%esp
    5a64:	push   0x14(%esi)
    5a67:	lea    -0x1534(%ebx),%eax
    5a6d:	push   %eax
    5a6e:	call   2ad8 <printf@plt>
    5a73:	add    $0x10,%esp
    5a76:	test   %eax,%eax
    5a78:	movl   $0x0,-0x10(%ebp)
    5a7f:	js     5ba0 <clPrintMesh+0x230>
    5a85:	mov    0x14(%esi),%edx
    5a88:	test   %edx,%edx
    5a8a:	jne    5bdc <clPrintMesh+0x26c>
    5a90:	sub    $0xc,%esp
    5a93:	lea    -0x1521(%ebx),%edi
    5a99:	push   %edi
    5a9a:	call   2ad8 <printf@plt>
    5a9f:	add    $0x10,%esp
    5aa2:	test   %eax,%eax
    5aa4:	movl   $0x0,-0x10(%ebp)
    5aab:	js     5ba0 <clPrintMesh+0x230>
    5ab1:	sub    $0xc,%esp
    5ab4:	lea    -0x150b(%ebx),%ecx
    5aba:	push   %ecx
    5abb:	call   2ad8 <printf@plt>
    5ac0:	add    $0x10,%esp
    5ac3:	test   %eax,%eax
    5ac5:	movl   $0x0,-0x10(%ebp)
    5acc:	js     5ba0 <clPrintMesh+0x230>
    5ad2:	sub    $0xc,%esp
    5ad5:	lea    -0x14f6(%ebx),%eax
    5adb:	push   %eax
    5adc:	call   2ad8 <printf@plt>
    5ae1:	add    $0x10,%esp
    5ae4:	test   %eax,%eax
    5ae6:	movl   $0x0,-0x10(%ebp)
    5aed:	js     5ba0 <clPrintMesh+0x230>
    5af3:	sub    $0xc,%esp
    5af6:	lea    -0x14e1(%ebx),%edx
    5afc:	push   %edx
    5afd:	call   2ad8 <printf@plt>
    5b02:	add    $0x10,%esp
    5b05:	test   %eax,%eax
    5b07:	movl   $0x0,-0x10(%ebp)
    5b0e:	js     5ba0 <clPrintMesh+0x230>
    5b14:	sub    $0xc,%esp
    5b17:	lea    -0x14ca(%ebx),%eax
    5b1d:	push   %eax
    5b1e:	call   2ad8 <printf@plt>
    5b23:	add    $0x10,%esp
    5b26:	test   %eax,%eax
    5b28:	movl   $0x0,-0x10(%ebp)
    5b2f:	js     5ba0 <clPrintMesh+0x230>
    5b31:	sub    $0x8,%esp
    5b34:	push   0x2c(%esi)
    5b37:	lea    -0x14b3(%ebx),%edi
    5b3d:	push   %edi
    5b3e:	call   2ad8 <printf@plt>
    5b43:	add    $0x10,%esp
    5b46:	test   %eax,%eax
    5b48:	movl   $0x0,-0x10(%ebp)
    5b4f:	js     5ba0 <clPrintMesh+0x230>
    5b51:	mov    0x2c(%esi),%ecx
    5b54:	test   %ecx,%ecx
    5b56:	jne    5ea2 <clPrintMesh+0x532>
    5b5c:	sub    $0xc,%esp
    5b5f:	lea    -0x149b(%ebx),%eax
    5b65:	push   %eax
    5b66:	call   2ad8 <printf@plt>
    5b6b:	add    $0x10,%esp
    5b6e:	test   %eax,%eax
    5b70:	movl   $0x0,-0x10(%ebp)
    5b77:	js     5ba0 <clPrintMesh+0x230>
    5b79:	sub    $0x8,%esp
    5b7c:	push   0x34(%esi)
    5b7f:	lea    -0x16a5(%ebx),%esi
    5b85:	push   %esi
    5b86:	call   2ad8 <printf@plt>
    5b8b:	add    $0x10,%esp
    5b8e:	test   %eax,%eax
    5b90:	movl   $0x0,-0x10(%ebp)
    5b97:	js     5ba0 <clPrintMesh+0x230>
    5b99:	movl   $0x1,-0x10(%ebp)
    5ba0:	mov    -0x10(%ebp),%eax
    5ba3:	lea    -0xc(%ebp),%esp
    5ba6:	pop    %ebx
    5ba7:	pop    %esi
    5ba8:	pop    %edi
    5ba9:	leave
    5baa:	ret
    5bab:	nop
    5bac:	sub    $0xc,%esp
    5baf:	lea    -0x1480(%ebx),%eax
    5bb5:	push   %eax
    5bb6:	call   2ad8 <printf@plt>
    5bbb:	add    $0x10,%esp
    5bbe:	test   %eax,%eax
    5bc0:	movl   $0x0,-0x10(%ebp)
    5bc7:	js     5ba0 <clPrintMesh+0x230>
    5bc9:	sub    $0xc,%esp
    5bcc:	push   0x4(%esi)
    5bcf:	call   2818 <clPrintColour@plt>
    5bd4:	add    $0x10,%esp
    5bd7:	jmp    59f5 <clPrintMesh+0x85>
    5bdc:	sub    $0xc,%esp
    5bdf:	lea    -0x1476(%ebx),%edi
    5be5:	push   %edi
    5be6:	call   2ad8 <printf@plt>
    5beb:	add    $0x10,%esp
    5bee:	test   %eax,%eax
    5bf0:	movl   $0x0,-0x10(%ebp)
    5bf7:	js     5ba0 <clPrintMesh+0x230>
    5bf9:	sub    $0xc,%esp
    5bfc:	push   0x18(%esi)
    5bff:	call   2a28 <clPrintVertex@plt>
    5c04:	add    $0x10,%esp
    5c07:	cmpl   $0x1,0x14(%esi)
    5c0b:	movl   $0x1,-0x14(%ebp)
    5c12:	jbe    5c59 <clPrintMesh+0x2e9>
    5c14:	lea    -0x15bc(%ebx),%ecx
    5c1a:	mov    %ecx,-0x18(%ebp)
    5c1d:	mov    $0xc,%edi
    5c22:	mov    %esi,%esi
    5c24:	sub    $0xc,%esp
    5c27:	push   -0x18(%ebp)
    5c2a:	call   2ad8 <printf@plt>
    5c2f:	add    $0x10,%esp
    5c32:	test   %eax,%eax
    5c34:	js     5e10 <clPrintMesh+0x4a0>
    5c3a:	mov    0x18(%esi),%edx
    5c3d:	sub    $0xc,%esp
    5c40:	add    %edi,%edx
    5c42:	push   %edx
    5c43:	call   2a28 <clPrintVertex@plt>
    5c48:	incl   -0x14(%ebp)
    5c4b:	mov    -0x14(%ebp),%eax
    5c4e:	add    $0x10,%esp
    5c51:	add    $0xc,%edi
    5c54:	cmp    %eax,0x14(%esi)
    5c57:	ja     5c24 <clPrintMesh+0x2b4>
    5c59:	sub    $0xc,%esp
    5c5c:	lea    -0x1577(%ebx),%edi
    5c62:	push   %edi
    5c63:	mov    %edi,-0x1c(%ebp)
    5c66:	call   2ad8 <printf@plt>
    5c6b:	add    $0x10,%esp
    5c6e:	test   %eax,%eax
    5c70:	movl   $0x0,-0x10(%ebp)
    5c77:	js     5ba0 <clPrintMesh+0x230>
    5c7d:	sub    $0xc,%esp
    5c80:	lea    -0x1467(%ebx),%ecx
    5c86:	push   %ecx
    5c87:	call   2ad8 <printf@plt>
    5c8c:	add    $0x10,%esp
    5c8f:	test   %eax,%eax
    5c91:	movl   $0x0,-0x10(%ebp)
    5c98:	js     5ba0 <clPrintMesh+0x230>
    5c9e:	mov    0x1c(%esi),%eax
    5ca1:	test   %eax,%eax
    5ca3:	jne    5e1c <clPrintMesh+0x4ac>
    5ca9:	sub    $0xc,%esp
    5cac:	lea    -0x157f(%ebx),%edx
    5cb2:	push   %edx
    5cb3:	call   2ad8 <printf@plt>
    5cb8:	add    $0x10,%esp
    5cbb:	test   %eax,%eax
    5cbd:	movl   $0x0,-0x10(%ebp)
    5cc4:	js     5ba0 <clPrintMesh+0x230>
    5cca:	sub    $0xc,%esp
    5ccd:	lea    -0x145c(%ebx),%edi
    5cd3:	push   %edi
    5cd4:	call   2ad8 <printf@plt>
    5cd9:	add    $0x10,%esp
    5cdc:	test   %eax,%eax
    5cde:	movl   $0x0,-0x10(%ebp)
    5ce5:	js     5ba0 <clPrintMesh+0x230>
    5ceb:	mov    0x20(%esi),%ecx
    5cee:	test   %ecx,%ecx
    5cf0:	jne    5f22 <clPrintMesh+0x5b2>
    5cf6:	sub    $0xc,%esp
    5cf9:	lea    -0x157f(%ebx),%eax
    5cff:	push   %eax
    5d00:	call   2ad8 <printf@plt>
    5d05:	add    $0x10,%esp
    5d08:	test   %eax,%eax
    5d0a:	movl   $0x0,-0x10(%ebp)
    5d11:	js     5ba0 <clPrintMesh+0x230>
    5d17:	sub    $0xc,%esp
    5d1a:	lea    -0x1451(%ebx),%edx
    5d20:	push   %edx
    5d21:	call   2ad8 <printf@plt>
    5d26:	add    $0x10,%esp
    5d29:	test   %eax,%eax
    5d2b:	movl   $0x0,-0x10(%ebp)
    5d32:	js     5ba0 <clPrintMesh+0x230>
    5d38:	mov    0x24(%esi),%edi
    5d3b:	test   %edi,%edi
    5d3d:	jne    5fac <clPrintMesh+0x63c>
    5d43:	sub    $0xc,%esp
    5d46:	lea    -0x157f(%ebx),%ecx
    5d4c:	push   %ecx
    5d4d:	call   2ad8 <printf@plt>
    5d52:	add    $0x10,%esp
    5d55:	test   %eax,%eax
    5d57:	movl   $0x0,-0x10(%ebp)
    5d5e:	js     5ba0 <clPrintMesh+0x230>
    5d64:	sub    $0xc,%esp
    5d67:	lea    -0x1444(%ebx),%edi
    5d6d:	push   %edi
    5d6e:	call   2ad8 <printf@plt>
    5d73:	add    $0x10,%esp
    5d76:	test   %eax,%eax
    5d78:	movl   $0x0,-0x10(%ebp)
    5d7f:	js     5ba0 <clPrintMesh+0x230>
    5d85:	mov    0x28(%esi),%edx
    5d88:	test   %edx,%edx
    5d8a:	jne    5d9a <clPrintMesh+0x42a>
    5d8c:	sub    $0xc,%esp
    5d8f:	lea    -0x157f(%ebx),%eax
    5d95:	jmp    5b1d <clPrintMesh+0x1ad>
    5d9a:	sub    $0xc,%esp
    5d9d:	lea    -0x13ff(%ebx),%ecx
    5da3:	push   %ecx
    5da4:	call   2ad8 <printf@plt>
    5da9:	add    $0x10,%esp
    5dac:	test   %eax,%eax
    5dae:	movl   $0x0,-0x10(%ebp)
    5db5:	js     5ba0 <clPrintMesh+0x230>
    5dbb:	sub    $0xc,%esp
    5dbe:	push   0x28(%esi)
    5dc1:	call   2b98 <clPrintEdgeFlag@plt>
    5dc6:	add    $0x10,%esp
    5dc9:	cmpl   $0x1,0x14(%esi)
    5dcd:	mov    $0x1,%edi
    5dd2:	jbe    6028 <clPrintMesh+0x6b8>
    5dd8:	lea    -0x15bc(%ebx),%eax
    5dde:	mov    %eax,-0x34(%ebp)
    5de1:	jmp    5dfe <clPrintMesh+0x48e>
    5de3:	mov    0x28(%esi),%edx
    5de6:	sub    $0xc,%esp
    5de9:	add    %edi,%edx
    5deb:	push   %edx
    5dec:	inc    %edi
    5ded:	call   2b98 <clPrintEdgeFlag@plt>
    5df2:	add    $0x10,%esp
    5df5:	cmp    %edi,0x14(%esi)
    5df8:	jbe    6028 <clPrintMesh+0x6b8>
    5dfe:	sub    $0xc,%esp
    5e01:	push   -0x34(%ebp)
    5e04:	call   2ad8 <printf@plt>
    5e09:	add    $0x10,%esp
    5e0c:	test   %eax,%eax
    5e0e:	jns    5de3 <clPrintMesh+0x473>
    5e10:	movl   $0x0,-0x10(%ebp)
    5e17:	jmp    5ba0 <clPrintMesh+0x230>
    5e1c:	sub    $0xc,%esp
    5e1f:	lea    -0x13ff(%ebx),%edi
    5e25:	push   %edi
    5e26:	call   2ad8 <printf@plt>
    5e2b:	add    $0x10,%esp
    5e2e:	test   %eax,%eax
    5e30:	movl   $0x0,-0x10(%ebp)
    5e37:	js     5ba0 <clPrintMesh+0x230>
    5e3d:	sub    $0xc,%esp
    5e40:	push   0x1c(%esi)
    5e43:	call   2818 <clPrintColour@plt>
    5e48:	add    $0x10,%esp
    5e4b:	cmpl   $0x1,0x14(%esi)
    5e4f:	movl   $0x1,-0x24(%ebp)
    5e56:	jbe    5e97 <clPrintMesh+0x527>
    5e58:	lea    -0x15bc(%ebx),%ecx
    5e5e:	mov    %ecx,-0x20(%ebp)
    5e61:	mov    $0x10,%edi
    5e66:	sub    $0xc,%esp
    5e69:	push   -0x20(%ebp)
    5e6c:	call   2ad8 <printf@plt>
    5e71:	add    $0x10,%esp
    5e74:	test   %eax,%eax
    5e76:	js     5e10 <clPrintMesh+0x4a0>
    5e78:	mov    0x1c(%esi),%edx
    5e7b:	sub    $0xc,%esp
    5e7e:	add    %edi,%edx
    5e80:	push   %edx
    5e81:	call   2818 <clPrintColour@plt>
    5e86:	incl   -0x24(%ebp)
    5e89:	mov    -0x24(%ebp),%eax
    5e8c:	add    $0x10,%esp
    5e8f:	add    $0x10,%edi
    5e92:	cmp    %eax,0x14(%esi)
    5e95:	ja     5e66 <clPrintMesh+0x4f6>
    5e97:	sub    $0xc,%esp
    5e9a:	push   -0x1c(%ebp)
    5e9d:	jmp    5cb3 <clPrintMesh+0x343>
    5ea2:	sub    $0xc,%esp
    5ea5:	lea    -0x1437(%ebx),%eax
    5eab:	push   %eax
    5eac:	call   2ad8 <printf@plt>
    5eb1:	add    $0x10,%esp
    5eb4:	test   %eax,%eax
    5eb6:	movl   $0x0,-0x10(%ebp)
    5ebd:	js     5ba0 <clPrintMesh+0x230>
    5ec3:	sub    $0xc,%esp
    5ec6:	mov    0x30(%esi),%edx
    5ec9:	push   (%edx)
    5ecb:	call   2918 <clPrintPrimitiveSet@plt>
    5ed0:	add    $0x10,%esp
    5ed3:	cmpl   $0x1,0x2c(%esi)
    5ed7:	mov    $0x1,%edi
    5edc:	jbe    5f14 <clPrintMesh+0x5a4>
    5ede:	lea    -0x15bc(%ebx),%ecx
    5ee4:	mov    %ecx,-0x38(%ebp)
    5ee7:	sub    $0xc,%esp
    5eea:	push   -0x38(%ebp)
    5eed:	call   2ad8 <printf@plt>
    5ef2:	add    $0x10,%esp
    5ef5:	test   %eax,%eax
    5ef7:	js     5e10 <clPrintMesh+0x4a0>
    5efd:	sub    $0xc,%esp
    5f00:	mov    0x30(%esi),%eax
    5f03:	push   (%eax,%edi,4)
    5f06:	inc    %edi
    5f07:	call   2918 <clPrintPrimitiveSet@plt>
    5f0c:	add    $0x10,%esp
    5f0f:	cmp    %edi,0x2c(%esi)
    5f12:	ja     5ee7 <clPrintMesh+0x577>
    5f14:	sub    $0xc,%esp
    5f17:	lea    -0x1577(%ebx),%eax
    5f1d:	jmp    5b65 <clPrintMesh+0x1f5>
    5f22:	sub    $0xc,%esp
    5f25:	lea    -0x13ff(%ebx),%edx
    5f2b:	push   %edx
    5f2c:	call   2ad8 <printf@plt>
    5f31:	add    $0x10,%esp
    5f34:	test   %eax,%eax
    5f36:	movl   $0x0,-0x10(%ebp)
    5f3d:	js     5ba0 <clPrintMesh+0x230>
    5f43:	sub    $0xc,%esp
    5f46:	push   0x20(%esi)
    5f49:	call   25e8 <clPrintNormal@plt>
    5f4e:	add    $0x10,%esp
    5f51:	cmpl   $0x1,0x14(%esi)
    5f55:	movl   $0x1,-0x2c(%ebp)
    5f5c:	jbe    5fa1 <clPrintMesh+0x631>
    5f5e:	lea    -0x15bc(%ebx),%edi
    5f64:	mov    %edi,-0x28(%ebp)
    5f67:	mov    $0xc,%edi
    5f6c:	sub    $0xc,%esp
    5f6f:	push   -0x28(%ebp)
    5f72:	call   2ad8 <printf@plt>
    5f77:	add    $0x10,%esp
    5f7a:	test   %eax,%eax
    5f7c:	js     5e10 <clPrintMesh+0x4a0>
    5f82:	mov    0x20(%esi),%eax
    5f85:	sub    $0xc,%esp
    5f88:	add    %edi,%eax
    5f8a:	push   %eax
    5f8b:	call   25e8 <clPrintNormal@plt>
    5f90:	incl   -0x2c(%ebp)
    5f93:	mov    -0x2c(%ebp),%ecx
    5f96:	add    $0x10,%esp
    5f99:	add    $0xc,%edi
    5f9c:	cmp    %ecx,0x14(%esi)
    5f9f:	ja     5f6c <clPrintMesh+0x5fc>
    5fa1:	sub    $0xc,%esp
    5fa4:	push   -0x1c(%ebp)
    5fa7:	jmp    5d00 <clPrintMesh+0x390>
    5fac:	sub    $0xc,%esp
    5faf:	lea    -0x13ff(%ebx),%eax
    5fb5:	push   %eax
    5fb6:	call   2ad8 <printf@plt>
    5fbb:	add    $0x10,%esp
    5fbe:	test   %eax,%eax
    5fc0:	movl   $0x0,-0x10(%ebp)
    5fc7:	js     5ba0 <clPrintMesh+0x230>
    5fcd:	sub    $0xc,%esp
    5fd0:	push   0x24(%esi)
    5fd3:	call   2b88 <clPrintTexCoord@plt>
    5fd8:	add    $0x10,%esp
    5fdb:	cmpl   $0x1,0x14(%esi)
    5fdf:	mov    $0x1,%edi
    5fe4:	jbe    601d <clPrintMesh+0x6ad>
    5fe6:	lea    -0x15bc(%ebx),%edx
    5fec:	mov    %edx,-0x30(%ebp)
    5fef:	sub    $0xc,%esp
    5ff2:	push   -0x30(%ebp)
    5ff5:	call   2ad8 <printf@plt>
    5ffa:	add    $0x10,%esp
    5ffd:	test   %eax,%eax
    5fff:	js     5e10 <clPrintMesh+0x4a0>
    6005:	mov    0x24(%esi),%eax
    6008:	sub    $0xc,%esp
    600b:	lea    (%eax,%edi,8),%ecx
    600e:	push   %ecx
    600f:	inc    %edi
    6010:	call   2b88 <clPrintTexCoord@plt>
    6015:	add    $0x10,%esp
    6018:	cmp    %edi,0x14(%esi)
    601b:	ja     5fef <clPrintMesh+0x67f>
    601d:	sub    $0xc,%esp
    6020:	push   -0x1c(%ebp)
    6023:	jmp    5d4d <clPrintMesh+0x3dd>
    6028:	sub    $0xc,%esp
    602b:	push   -0x1c(%ebp)
    602e:	jmp    5b1e <clPrintMesh+0x1ae>
    6033:	nop

00006034 <clPrintModel>:
    6034:	push   %ebp
    6035:	mov    %esp,%ebp
    6037:	push   %edi
    6038:	push   %esi
    6039:	push   %ebx
    603a:	call   603f <clPrintModel+0xb>
    603f:	pop    %ebx
    6040:	add    $0x3d11,%ebx
    6046:	sub    $0x18,%esp
    6049:	lea    -0x1423(%ebx),%eax
    604f:	push   %eax
    6050:	mov    0x8(%ebp),%edi
    6053:	call   2ad8 <printf@plt>
    6058:	add    $0x10,%esp
    605b:	xor    %edx,%edx
    605d:	test   %eax,%eax
    605f:	js     613c <clPrintModel+0x108>
    6065:	sub    $0x8,%esp
    6068:	push   (%edi)
    606a:	lea    -0x1596(%ebx),%edx
    6070:	push   %edx
    6071:	call   2ad8 <printf@plt>
    6076:	add    $0x10,%esp
    6079:	xor    %edx,%edx
    607b:	test   %eax,%eax
    607d:	js     613c <clPrintModel+0x108>
    6083:	sub    $0x8,%esp
    6086:	push   0x4(%edi)
    6089:	lea    -0x1419(%ebx),%ecx
    608f:	push   %ecx
    6090:	call   2ad8 <printf@plt>
    6095:	add    $0x10,%esp
    6098:	xor    %edx,%edx
    609a:	test   %eax,%eax
    609c:	js     613c <clPrintModel+0x108>
    60a2:	mov    0x4(%edi),%esi
    60a5:	test   %esi,%esi
    60a7:	je     611c <clPrintModel+0xe8>
    60a9:	sub    $0xc,%esp
    60ac:	lea    -0x1408(%ebx),%eax
    60b2:	push   %eax
    60b3:	call   2ad8 <printf@plt>
    60b8:	add    $0x10,%esp
    60bb:	xor    %edx,%edx
    60bd:	test   %eax,%eax
    60bf:	js     613c <clPrintModel+0x108>
    60c1:	sub    $0xc,%esp
    60c4:	mov    0x8(%edi),%edx
    60c7:	push   (%edx)
    60c9:	call   2be8 <clPrintMesh@plt>
    60ce:	add    $0x10,%esp
    60d1:	cmpl   $0x1,0x4(%edi)
    60d5:	mov    $0x1,%esi
    60da:	jbe    6111 <clPrintModel+0xdd>
    60dc:	lea    -0x15bc(%ebx),%ecx
    60e2:	mov    %ecx,-0x10(%ebp)
    60e5:	lea    0x0(%esi),%esi
    60e8:	sub    $0xc,%esp
    60eb:	push   -0x10(%ebp)
    60ee:	call   2ad8 <printf@plt>
    60f3:	add    $0x10,%esp
    60f6:	test   %eax,%eax
    60f8:	js     6146 <clPrintModel+0x112>
    60fa:	sub    $0xc,%esp
    60fd:	mov    0x8(%edi),%eax
    6100:	push   (%eax,%esi,4)
    6103:	inc    %esi
    6104:	call   2be8 <clPrintMesh@plt>
    6109:	add    $0x10,%esp
    610c:	cmp    %esi,0x4(%edi)
    610f:	ja     60e8 <clPrintModel+0xb4>
    6111:	sub    $0xc,%esp
    6114:	lea    -0x133f(%ebx),%eax
    611a:	jmp    6125 <clPrintModel+0xf1>
    611c:	sub    $0xc,%esp
    611f:	lea    -0x13fa(%ebx),%eax
    6125:	push   %eax
    6126:	call   2ad8 <printf@plt>
    612b:	add    $0x10,%esp
    612e:	xor    %edx,%edx
    6130:	test   %eax,%eax
    6132:	js     613c <clPrintModel+0x108>
    6134:	mov    $0x1,%edx
    6139:	lea    0x0(%esi),%esi
    613c:	lea    -0xc(%ebp),%esp
    613f:	pop    %ebx
    6140:	pop    %esi
    6141:	mov    %edx,%eax
    6143:	pop    %edi
    6144:	leave
    6145:	ret
    6146:	xor    %edx,%edx
    6148:	jmp    613c <clPrintModel+0x108>
    614a:	mov    %esi,%esi

0000614c <clPrintContext>:
    614c:	push   %ebp
    614d:	mov    %esp,%ebp
    614f:	push   %edi
    6150:	push   %esi
    6151:	push   %ebx
    6152:	call   6157 <clPrintContext+0xb>
    6157:	pop    %ebx
    6158:	add    $0x3bf9,%ebx
    615e:	sub    $0x28,%esp
    6161:	lea    -0x13e6(%ebx),%eax
    6167:	push   %eax
    6168:	mov    0x8(%ebp),%edi
    616b:	call   2ad8 <printf@plt>
    6170:	add    $0x10,%esp
    6173:	xor    %edx,%edx
    6175:	test   %eax,%eax
    6177:	js     6288 <clPrintContext+0x13c>
    617d:	sub    $0x8,%esp
    6180:	push   (%edi)
    6182:	lea    -0x13da(%ebx),%edx
    6188:	push   %edx
    6189:	call   2ad8 <printf@plt>
    618e:	add    $0x10,%esp
    6191:	xor    %edx,%edx
    6193:	test   %eax,%eax
    6195:	js     6288 <clPrintContext+0x13c>
    619b:	mov    (%edi),%ecx
    619d:	test   %ecx,%ecx
    619f:	jne    6294 <clPrintContext+0x148>
    61a5:	sub    $0xc,%esp
    61a8:	lea    -0x13c6(%ebx),%eax
    61ae:	push   %eax
    61af:	call   2ad8 <printf@plt>
    61b4:	add    $0x10,%esp
    61b7:	xor    %edx,%edx
    61b9:	test   %eax,%eax
    61bb:	js     6288 <clPrintContext+0x13c>
    61c1:	sub    $0x8,%esp
    61c4:	push   0x8(%edi)
    61c7:	lea    -0x13af(%ebx),%esi
    61cd:	push   %esi
    61ce:	call   2ad8 <printf@plt>
    61d3:	add    $0x10,%esp
    61d6:	xor    %edx,%edx
    61d8:	test   %eax,%eax
    61da:	js     6288 <clPrintContext+0x13c>
    61e0:	mov    0x8(%edi),%eax
    61e3:	test   %eax,%eax
    61e5:	jne    630c <clPrintContext+0x1c0>
    61eb:	sub    $0xc,%esp
    61ee:	lea    -0x139c(%ebx),%eax
    61f4:	push   %eax
    61f5:	call   2ad8 <printf@plt>
    61fa:	add    $0x10,%esp
    61fd:	xor    %edx,%edx
    61ff:	test   %eax,%eax
    6201:	js     6288 <clPrintContext+0x13c>
    6207:	sub    $0x8,%esp
    620a:	push   0x10(%edi)
    620d:	lea    -0x1386(%ebx),%esi
    6213:	push   %esi
    6214:	call   2ad8 <printf@plt>
    6219:	add    $0x10,%esp
    621c:	xor    %edx,%edx
    621e:	test   %eax,%eax
    6220:	js     6288 <clPrintContext+0x13c>
    6222:	mov    0x10(%edi),%ecx
    6225:	test   %ecx,%ecx
    6227:	jne    6387 <clPrintContext+0x23b>
    622d:	sub    $0xc,%esp
    6230:	lea    -0x1375(%ebx),%eax
    6236:	push   %eax
    6237:	call   2ad8 <printf@plt>
    623c:	add    $0x10,%esp
    623f:	xor    %edx,%edx
    6241:	test   %eax,%eax
    6243:	js     6288 <clPrintContext+0x13c>
    6245:	sub    $0x8,%esp
    6248:	push   0x18(%edi)
    624b:	lea    -0x1361(%ebx),%esi
    6251:	push   %esi
    6252:	call   2ad8 <printf@plt>
    6257:	add    $0x10,%esp
    625a:	xor    %edx,%edx
    625c:	test   %eax,%eax
    625e:	js     6288 <clPrintContext+0x13c>
    6260:	mov    0x18(%edi),%edx
    6263:	test   %edx,%edx
    6265:	jne    6406 <clPrintContext+0x2ba>
    626b:	sub    $0xc,%esp
    626e:	lea    -0x1350(%ebx),%eax
    6274:	push   %eax
    6275:	call   2ad8 <printf@plt>
    627a:	add    $0x10,%esp
    627d:	xor    %edx,%edx
    627f:	test   %eax,%eax
    6281:	js     6288 <clPrintContext+0x13c>
    6283:	mov    $0x1,%edx
    6288:	lea    -0xc(%ebp),%esp
    628b:	pop    %ebx
    628c:	pop    %esi
    628d:	mov    %edx,%eax
    628f:	pop    %edi
    6290:	leave
    6291:	ret
    6292:	mov    %esi,%esi
    6294:	sub    $0xc,%esp
    6297:	lea    -0x133a(%ebx),%esi
    629d:	push   %esi
    629e:	call   2ad8 <printf@plt>
    62a3:	add    $0x10,%esp
    62a6:	xor    %edx,%edx
    62a8:	test   %eax,%eax
    62aa:	js     6288 <clPrintContext+0x13c>
    62ac:	sub    $0xc,%esp
    62af:	mov    0x4(%edi),%eax
    62b2:	push   (%eax)
    62b4:	call   2958 <clPrintMaterial@plt>
    62b9:	add    $0x10,%esp
    62bc:	cmpl   $0x1,(%edi)
    62bf:	mov    $0x1,%esi
    62c4:	jbe    62fc <clPrintContext+0x1b0>
    62c6:	lea    -0x15bc(%ebx),%edx
    62cc:	mov    %edx,-0x10(%ebp)
    62cf:	nop
    62d0:	sub    $0xc,%esp
    62d3:	push   -0x10(%ebp)
    62d6:	call   2ad8 <printf@plt>
    62db:	add    $0x10,%esp
    62de:	test   %eax,%eax
    62e0:	js     63ff <clPrintContext+0x2b3>
    62e6:	sub    $0xc,%esp
    62e9:	mov    0x4(%edi),%ecx
    62ec:	push   (%ecx,%esi,4)
    62ef:	inc    %esi
    62f0:	call   2958 <clPrintMaterial@plt>
    62f5:	add    $0x10,%esp
    62f8:	cmp    %esi,(%edi)
    62fa:	ja     62d0 <clPrintContext+0x184>
    62fc:	sub    $0xc,%esp
    62ff:	lea    -0x1577(%ebx),%eax
    6305:	jmp    61ae <clPrintContext+0x62>
    630a:	mov    %esi,%esi
    630c:	sub    $0xc,%esp
    630f:	lea    -0x132a(%ebx),%edx
    6315:	push   %edx
    6316:	call   2ad8 <printf@plt>
    631b:	add    $0x10,%esp
    631e:	xor    %edx,%edx
    6320:	test   %eax,%eax
    6322:	js     6288 <clPrintContext+0x13c>
    6328:	sub    $0xc,%esp
    632b:	mov    0xc(%edi),%ecx
    632e:	push   (%ecx)
    6330:	call   2ba8 <clPrintTexture@plt>
    6335:	add    $0x10,%esp
    6338:	cmpl   $0x1,0x8(%edi)
    633c:	mov    $0x1,%esi
    6341:	jbe    6379 <clPrintContext+0x22d>
    6343:	lea    -0x15bc(%ebx),%eax
    6349:	mov    %eax,-0x14(%ebp)
    634c:	sub    $0xc,%esp
    634f:	push   -0x14(%ebp)
    6352:	call   2ad8 <printf@plt>
    6357:	add    $0x10,%esp
    635a:	test   %eax,%eax
    635c:	js     63ff <clPrintContext+0x2b3>
    6362:	sub    $0xc,%esp
    6365:	mov    0xc(%edi),%edx
    6368:	push   (%edx,%esi,4)
    636b:	inc    %esi
    636c:	call   2ba8 <clPrintTexture@plt>
    6371:	add    $0x10,%esp
    6374:	cmp    %esi,0x8(%edi)
    6377:	ja     634c <clPrintContext+0x200>
    6379:	sub    $0xc,%esp
    637c:	lea    -0x1577(%ebx),%eax
    6382:	jmp    61f4 <clPrintContext+0xa8>
    6387:	sub    $0xc,%esp
    638a:	lea    -0x131b(%ebx),%eax
    6390:	push   %eax
    6391:	call   2ad8 <printf@plt>
    6396:	add    $0x10,%esp
    6399:	xor    %edx,%edx
    639b:	test   %eax,%eax
    639d:	js     6288 <clPrintContext+0x13c>
    63a3:	sub    $0xc,%esp
    63a6:	mov    0x14(%edi),%edx
    63a9:	push   (%edx)
    63ab:	call   2908 <clPrintLight@plt>
    63b0:	add    $0x10,%esp
    63b3:	cmpl   $0x1,0x10(%edi)
    63b7:	mov    $0x1,%esi
    63bc:	jbe    63f1 <clPrintContext+0x2a5>
    63be:	lea    -0x15bc(%ebx),%ecx
    63c4:	mov    %ecx,-0x18(%ebp)
    63c7:	nop
    63c8:	sub    $0xc,%esp
    63cb:	push   -0x18(%ebp)
    63ce:	call   2ad8 <printf@plt>
    63d3:	add    $0x10,%esp
    63d6:	test   %eax,%eax
    63d8:	js     63ff <clPrintContext+0x2b3>
    63da:	sub    $0xc,%esp
    63dd:	mov    0x14(%edi),%eax
    63e0:	push   (%eax,%esi,4)
    63e3:	inc    %esi
    63e4:	call   2908 <clPrintLight@plt>
    63e9:	add    $0x10,%esp
    63ec:	cmp    %esi,0x10(%edi)
    63ef:	ja     63c8 <clPrintContext+0x27c>
    63f1:	sub    $0xc,%esp
    63f4:	lea    -0x1577(%ebx),%eax
    63fa:	jmp    6236 <clPrintContext+0xea>
    63ff:	xor    %edx,%edx
    6401:	jmp    6288 <clPrintContext+0x13c>
    6406:	sub    $0xc,%esp
    6409:	lea    -0x130e(%ebx),%ecx
    640f:	push   %ecx
    6410:	call   2ad8 <printf@plt>
    6415:	add    $0x10,%esp
    6418:	xor    %edx,%edx
    641a:	test   %eax,%eax
    641c:	js     6288 <clPrintContext+0x13c>
    6422:	sub    $0xc,%esp
    6425:	mov    0x1c(%edi),%eax
    6428:	push   (%eax)
    642a:	call   26f8 <clPrintModel@plt>
    642f:	add    $0x10,%esp
    6432:	cmpl   $0x1,0x18(%edi)
    6436:	mov    $0x1,%esi
    643b:	jbe    646f <clPrintContext+0x323>
    643d:	lea    -0x15bc(%ebx),%edx
    6443:	mov    %edx,-0x1c(%ebp)
    6446:	sub    $0xc,%esp
    6449:	push   -0x1c(%ebp)
    644c:	call   2ad8 <printf@plt>
    6451:	add    $0x10,%esp
    6454:	test   %eax,%eax
    6456:	js     63ff <clPrintContext+0x2b3>
    6458:	sub    $0xc,%esp
    645b:	mov    0x1c(%edi),%ecx
    645e:	push   (%ecx,%esi,4)
    6461:	inc    %esi
    6462:	call   26f8 <clPrintModel@plt>
    6467:	add    $0x10,%esp
    646a:	cmp    %esi,0x18(%edi)
    646d:	ja     6446 <clPrintContext+0x2fa>
    646f:	sub    $0xc,%esp
    6472:	lea    -0x133f(%ebx),%eax
    6478:	jmp    6274 <clPrintContext+0x128>
    647d:	lea    0x0(%esi),%esi

00006480 <clPrintModelSummary>:
    6480:	push   %ebp
    6481:	mov    %esp,%ebp
    6483:	push   %edi
    6484:	push   %esi
    6485:	push   %ebx
    6486:	call   648b <clPrintModelSummary+0xb>
    648b:	pop    %ebx
    648c:	add    $0x38c5,%ebx
    6492:	sub    $0x38,%esp
    6495:	lea    -0x1301(%ebx),%eax
    649b:	push   %eax
    649c:	call   2ad8 <printf@plt>
    64a1:	add    $0x10,%esp
    64a4:	xor    %edx,%edx
    64a6:	test   %eax,%eax
    64a8:	js     66ee <clPrintModelSummary+0x26e>
    64ae:	sub    $0x8,%esp
    64b1:	mov    0x8(%ebp),%ecx
    64b4:	push   (%ecx)
    64b6:	lea    -0x1596(%ebx),%edx
    64bc:	push   %edx
    64bd:	call   2ad8 <printf@plt>
    64c2:	add    $0x10,%esp
    64c5:	xor    %edx,%edx
    64c7:	test   %eax,%eax
    64c9:	js     66ee <clPrintModelSummary+0x26e>
    64cf:	sub    $0x8,%esp
    64d2:	mov    0x8(%ebp),%edi
    64d5:	push   0x4(%edi)
    64d8:	lea    -0x1419(%ebx),%esi
    64de:	push   %esi
    64df:	call   2ad8 <printf@plt>
    64e4:	add    $0x10,%esp
    64e7:	xor    %edx,%edx
    64e9:	test   %eax,%eax
    64eb:	js     66ee <clPrintModelSummary+0x26e>
    64f1:	mov    0x8(%ebp),%edx
    64f4:	mov    0x4(%edx),%eax
    64f7:	test   %eax,%eax
    64f9:	movl   $0x0,-0x10(%ebp)
    6500:	je     66e9 <clPrintModelSummary+0x269>
    6506:	lea    -0x117c(%ebx),%ecx
    650c:	mov    %ecx,-0x28(%ebp)
    650f:	nop
    6510:	mov    0x8(%ebp),%eax
    6513:	mov    0x8(%eax),%ecx
    6516:	mov    -0x10(%ebp),%edx
    6519:	mov    (%ecx,%edx,4),%eax
    651c:	mov    0x14(%eax),%edi
    651f:	xor    %esi,%esi
    6521:	test   %edi,%edi
    6523:	movl   $0x0,-0x14(%ebp)
    652a:	mov    %ecx,-0x24(%ebp)
    652d:	je     6581 <clPrintModelSummary+0x101>
    652f:	flds   -0x1888(%ebx)
    6535:	mov    %eax,%ecx
    6537:	xor    %edx,%edx
    6539:	lea    0x0(%esi),%esi
    653c:	mov    0x18(%eax),%edi
    653f:	flds   (%edx,%edi,1)
    6542:	fucomp %st(1)
    6544:	fnstsw %ax
    6546:	and    $0x45,%ah
    6549:	xor    $0x40,%ah
    654c:	jne    6574 <clPrintModelSummary+0xf4>
    654e:	flds   0x4(%edx,%edi,1)
    6552:	fucomp %st(1)
    6554:	fnstsw %ax
    6556:	and    $0x45,%ah
    6559:	xor    $0x40,%ah
    655c:	jne    6574 <clPrintModelSummary+0xf4>
    655e:	flds   0x8(%edx,%edi,1)
    6562:	fucomp %st(1)
    6564:	fnstsw %ax
    6566:	and    $0x45,%ah
    6569:	xor    $0x40,%ah
    656c:	jne    6574 <clPrintModelSummary+0xf4>
    656e:	incl   -0x14(%ebp)
    6571:	lea    0x0(%esi),%esi
    6574:	inc    %esi
    6575:	add    $0xc,%edx
    6578:	cmp    %esi,0x14(%ecx)
    657b:	mov    %ecx,%eax
    657d:	ja     653c <clPrintModelSummary+0xbc>
    657f:	fstp   %st(0)
    6581:	mov    -0x10(%ebp),%ecx
    6584:	mov    -0x24(%ebp),%edi
    6587:	mov    (%edi,%ecx,4),%eax
    658a:	mov    0x1c(%eax),%esi
    658d:	test   %esi,%esi
    658f:	movl   $0x0,-0x18(%ebp)
    6596:	je     659e <clPrintModelSummary+0x11e>
    6598:	mov    0x14(%eax),%edx
    659b:	mov    %edx,-0x18(%ebp)
    659e:	movl   $0x0,-0x1c(%ebp)
    65a5:	mov    -0x18(%ebp),%esi
    65a8:	cmp    %esi,-0x1c(%ebp)
    65ab:	jae    6610 <clPrintModelSummary+0x190>
    65ad:	mov    -0x24(%ebp),%ecx
    65b0:	mov    -0x10(%ebp),%edi
    65b3:	mov    (%ecx,%edi,4),%eax
    65b6:	flds   -0x1888(%ebx)
    65bc:	mov    0x1c(%eax),%ecx
    65bf:	xor    %edx,%edx
    65c1:	lea    0x0(%esi),%esi
    65c4:	flds   (%edx,%ecx,1)
    65c7:	fucomp %st(1)
    65c9:	fnstsw %ax
    65cb:	and    $0x45,%ah
    65ce:	xor    $0x40,%ah
    65d1:	jne    6608 <clPrintModelSummary+0x188>
    65d3:	flds   0x4(%edx,%ecx,1)
    65d7:	fucomp %st(1)
    65d9:	fnstsw %ax
    65db:	and    $0x45,%ah
    65de:	xor    $0x40,%ah
    65e1:	jne    6608 <clPrintModelSummary+0x188>
    65e3:	flds   0x8(%edx,%ecx,1)
    65e7:	fucomp %st(1)
    65e9:	fnstsw %ax
    65eb:	and    $0x45,%ah
    65ee:	xor    $0x40,%ah
    65f1:	jne    6608 <clPrintModelSummary+0x188>
    65f3:	flds   0xc(%edx,%ecx,1)
    65f7:	fucomp %st(1)
    65f9:	fnstsw %ax
    65fb:	and    $0x45,%ah
    65fe:	xor    $0x40,%ah
    6601:	jne    6608 <clPrintModelSummary+0x188>
    6603:	incl   -0x1c(%ebp)
    6606:	mov    %esi,%esi
    6608:	add    $0x10,%edx
    660b:	dec    %esi
    660c:	jne    65c4 <clPrintModelSummary+0x144>
    660e:	fstp   %st(0)
    6610:	mov    -0x10(%ebp),%edx
    6613:	mov    -0x24(%ebp),%ecx
    6616:	mov    (%ecx,%edx,4),%eax
    6619:	mov    0x20(%eax),%esi
    661c:	test   %esi,%esi
    661e:	movl   $0x0,-0x20(%ebp)
    6625:	je     662d <clPrintModelSummary+0x1ad>
    6627:	mov    0x14(%eax),%edi
    662a:	mov    %edi,-0x20(%ebp)
    662d:	xor    %ecx,%ecx
    662f:	cmp    -0x20(%ebp),%ecx
    6632:	jae    663c <clPrintModelSummary+0x1bc>
    6634:	mov    -0x20(%ebp),%eax
    6637:	nop
    6638:	inc    %ecx
    6639:	dec    %eax
    663a:	jne    6638 <clPrintModelSummary+0x1b8>
    663c:	mov    -0x10(%ebp),%esi
    663f:	mov    -0x24(%ebp),%edi
    6642:	mov    (%edi,%esi,4),%eax
    6645:	mov    0x24(%eax),%edx
    6648:	xor    %esi,%esi
    664a:	test   %edx,%edx
    664c:	je     6651 <clPrintModelSummary+0x1d1>
    664e:	mov    0x14(%eax),%esi
    6651:	xor    %edx,%edx
    6653:	cmp    %esi,%edx
    6655:	movl   $0x0,-0x2c(%ebp)
    665c:	jae    66a7 <clPrintModelSummary+0x227>
    665e:	mov    -0x24(%ebp),%edi
    6661:	mov    -0x10(%ebp),%eax
    6664:	mov    (%edi,%eax,4),%eax
    6667:	mov    0x24(%eax),%edi
    666a:	flds   -0x1888(%ebx)
    6670:	mov    %eax,-0x34(%ebp)
    6673:	mov    %edi,-0x30(%ebp)
    6676:	mov    %esi,%esi
    6678:	mov    -0x30(%ebp),%edi
    667b:	flds   (%edi,%edx,8)
    667e:	fucomp %st(1)
    6680:	fnstsw %ax
    6682:	and    $0x45,%ah
    6685:	xor    $0x40,%ah
    6688:	jne    66a0 <clPrintModelSummary+0x220>
    668a:	mov    -0x30(%ebp),%edi
    668d:	flds   0x4(%edi,%edx,8)
    6691:	fucomp %st(1)
    6693:	fnstsw %ax
    6695:	and    $0x45,%ah
    6698:	xor    $0x40,%ah
    669b:	jne    66a0 <clPrintModelSummary+0x220>
    669d:	incl   -0x2c(%ebp)
    66a0:	inc    %edx
    66a1:	cmp    %esi,%edx
    66a3:	jb     6678 <clPrintModelSummary+0x1f8>
    66a5:	fstp   %st(0)
    66a7:	mov    -0x10(%ebp),%edx
    66aa:	mov    -0x24(%ebp),%edi
    66ad:	push   %eax
    66ae:	mov    (%edi,%edx,4),%eax
    66b1:	push   0xc(%eax)
    66b4:	push   -0x2c(%ebp)
    66b7:	push   %esi
    66b8:	push   %ecx
    66b9:	push   -0x20(%ebp)
    66bc:	push   -0x1c(%ebp)
    66bf:	push   -0x18(%ebp)
    66c2:	push   -0x14(%ebp)
    66c5:	mov    (%edi,%edx,4),%esi
    66c8:	push   0x14(%esi)
    66cb:	push   %edx
    66cc:	push   -0x28(%ebp)
    66cf:	call   2ad8 <printf@plt>
    66d4:	incl   -0x10(%ebp)
    66d7:	mov    -0x10(%ebp),%ecx
    66da:	mov    0x8(%ebp),%edx
    66dd:	add    $0x30,%esp
    66e0:	cmp    %ecx,0x4(%edx)
    66e3:	ja     6510 <clPrintModelSummary+0x90>
    66e9:	mov    $0x1,%edx
    66ee:	lea    -0xc(%ebp),%esp
    66f1:	pop    %ebx
    66f2:	pop    %esi
    66f3:	mov    %edx,%eax
    66f5:	pop    %edi
    66f6:	leave
    66f7:	ret

000066f8 <clPrintContextSummary>:
    66f8:	push   %ebp
    66f9:	mov    %esp,%ebp
    66fb:	push   %edi
    66fc:	push   %esi
    66fd:	push   %ebx
    66fe:	sub    $0x14,%esp
    6701:	call   6706 <clPrintContextSummary+0xe>
    6706:	pop    %ebx
    6707:	add    $0x364a,%ebx
    670d:	mov    0x8(%ebp),%edi
    6710:	push   (%edi)
    6712:	lea    -0x12f2(%ebx),%edx
    6718:	push   %edx
    6719:	call   2ad8 <printf@plt>
    671e:	mov    (%edi),%eax
    6720:	xor    %esi,%esi
    6722:	add    $0x10,%esp
    6725:	test   %eax,%eax
    6727:	je     674c <clPrintContextSummary+0x54>
    6729:	lea    -0x12d8(%ebx),%ecx
    672f:	mov    %ecx,-0x10(%ebp)
    6732:	mov    %esi,%esi
    6734:	push   %eax
    6735:	mov    0x4(%edi),%eax
    6738:	push   (%eax,%esi,4)
    673b:	push   %esi
    673c:	push   -0x10(%ebp)
    673f:	inc    %esi
    6740:	call   2ad8 <printf@plt>
    6745:	add    $0x10,%esp
    6748:	cmp    %esi,(%edi)
    674a:	ja     6734 <clPrintContextSummary+0x3c>
    674c:	lea    -0xc(%ebp),%esp
    674f:	pop    %ebx
    6750:	pop    %esi
    6751:	mov    $0x1,%eax
    6756:	pop    %edi
    6757:	leave
    6758:	ret
    6759:	nop
    675a:	nop
    675b:	nop

0000675c <clReadColour>:
    675c:	push   %ebp
    675d:	mov    %esp,%ebp
    675f:	push   %ebx
    6760:	push   %eax
    6761:	mov    0x8(%ebp),%edx
    6764:	call   6769 <clReadColour+0xd>
    6769:	pop    %ebx
    676a:	add    $0x35e7,%ebx
    6770:	xor    %eax,%eax
    6772:	test   %edx,%edx
    6774:	je     6792 <clReadColour+0x36>
    6776:	push   0xc(%ebp)
    6779:	push   $0x1
    677b:	push   $0x10
    677d:	push   %edx
    677e:	call   28e8 <fread@plt>
    6783:	shl    $0x4,%eax
    6786:	add    $0x10,%esp
    6789:	cmp    $0xf,%eax
    678c:	seta   %al
    678f:	movzbl %al,%eax
    6792:	mov    -0x4(%ebp),%ebx
    6795:	leave
    6796:	ret
    6797:	nop

00006798 <clReadVertex>:
    6798:	push   %ebp
    6799:	mov    %esp,%ebp
    679b:	push   %ebx
    679c:	push   %edx
    679d:	mov    0x8(%ebp),%edx
    67a0:	call   67a5 <clReadVertex+0xd>
    67a5:	pop    %ebx
    67a6:	add    $0x35ab,%ebx
    67ac:	xor    %eax,%eax
    67ae:	test   %edx,%edx
    67b0:	je     67d1 <clReadVertex+0x39>
    67b2:	push   0xc(%ebp)
    67b5:	push   $0x1
    67b7:	push   $0xc
    67b9:	push   %edx
    67ba:	call   28e8 <fread@plt>
    67bf:	lea    (%eax,%eax,2),%edx
    67c2:	shl    $0x2,%edx
    67c5:	add    $0x10,%esp
    67c8:	cmp    $0xb,%edx
    67cb:	seta   %al
    67ce:	movzbl %al,%eax
    67d1:	mov    -0x4(%ebp),%ebx
    67d4:	leave
    67d5:	ret
    67d6:	mov    %esi,%esi

000067d8 <clReadNormal>:
    67d8:	push   %ebp
    67d9:	mov    %esp,%ebp
    67db:	push   %ebx
    67dc:	push   %ecx
    67dd:	mov    0x8(%ebp),%edx
    67e0:	call   67e5 <clReadNormal+0xd>
    67e5:	pop    %ebx
    67e6:	add    $0x356b,%ebx
    67ec:	xor    %eax,%eax
    67ee:	test   %edx,%edx
    67f0:	je     6811 <clReadNormal+0x39>
    67f2:	push   0xc(%ebp)
    67f5:	push   $0x1
    67f7:	push   $0xc
    67f9:	push   %edx
    67fa:	call   28e8 <fread@plt>
    67ff:	lea    (%eax,%eax,2),%edx
    6802:	shl    $0x2,%edx
    6805:	add    $0x10,%esp
    6808:	cmp    $0xb,%edx
    680b:	seta   %al
    680e:	movzbl %al,%eax
    6811:	mov    -0x4(%ebp),%ebx
    6814:	leave
    6815:	ret
    6816:	mov    %esi,%esi

00006818 <clReadTexCoord>:
    6818:	push   %ebp
    6819:	mov    %esp,%ebp
    681b:	push   %ebx
    681c:	push   %eax
    681d:	mov    0x8(%ebp),%edx
    6820:	call   6825 <clReadTexCoord+0xd>
    6825:	pop    %ebx
    6826:	add    $0x352b,%ebx
    682c:	xor    %eax,%eax
    682e:	test   %edx,%edx
    6830:	je     684e <clReadTexCoord+0x36>
    6832:	push   0xc(%ebp)
    6835:	push   $0x1
    6837:	push   $0x8
    6839:	push   %edx
    683a:	call   28e8 <fread@plt>
    683f:	shl    $0x3,%eax
    6842:	add    $0x10,%esp
    6845:	cmp    $0x7,%eax
    6848:	seta   %al
    684b:	movzbl %al,%eax
    684e:	mov    -0x4(%ebp),%ebx
    6851:	leave
    6852:	ret
    6853:	nop

00006854 <clReadEdgeFlag>:
    6854:	push   %ebp
    6855:	mov    %esp,%ebp
    6857:	push   %ebx
    6858:	push   %eax
    6859:	mov    0x8(%ebp),%edx
    685c:	call   6861 <clReadEdgeFlag+0xd>
    6861:	pop    %ebx
    6862:	add    $0x34ef,%ebx
    6868:	xor    %eax,%eax
    686a:	test   %edx,%edx
    686c:	je     6886 <clReadEdgeFlag+0x32>
    686e:	push   0xc(%ebp)
    6871:	push   $0x1
    6873:	push   $0x1
    6875:	push   %edx
    6876:	call   28e8 <fread@plt>
    687b:	add    $0x10,%esp
    687e:	test   %eax,%eax
    6880:	setne  %al
    6883:	movzbl %al,%eax
    6886:	mov    -0x4(%ebp),%ebx
    6889:	leave
    688a:	ret
    688b:	nop

0000688c <clReadMatrix>:
    688c:	push   %ebp
    688d:	mov    %esp,%ebp
    688f:	push   %ebx
    6890:	push   %eax
    6891:	mov    0x8(%ebp),%edx
    6894:	call   6899 <clReadMatrix+0xd>
    6899:	pop    %ebx
    689a:	add    $0x34b7,%ebx
    68a0:	xor    %eax,%eax
    68a2:	test   %edx,%edx
    68a4:	je     68c2 <clReadMatrix+0x36>
    68a6:	push   0xc(%ebp)
    68a9:	push   $0x1
    68ab:	push   $0x40
    68ad:	push   %edx
    68ae:	call   28e8 <fread@plt>
    68b3:	shl    $0x6,%eax
    68b6:	add    $0x10,%esp
    68b9:	cmp    $0x3f,%eax
    68bc:	seta   %al
    68bf:	movzbl %al,%eax
    68c2:	mov    -0x4(%ebp),%ebx
    68c5:	leave
    68c6:	ret
    68c7:	nop

000068c8 <clReadImage>:
    68c8:	push   %ebp
    68c9:	mov    %esp,%ebp
    68cb:	push   %edi
    68cc:	push   %esi
    68cd:	push   %ebx
    68ce:	sub    $0xc,%esp
    68d1:	mov    0x8(%ebp),%edi
    68d4:	call   68d9 <clReadImage+0x11>
    68d9:	pop    %ebx
    68da:	add    $0x3477,%ebx
    68e0:	xor    %edx,%edx
    68e2:	test   %edi,%edi
    68e4:	je     6903 <clReadImage+0x3b>
    68e6:	push   0xc(%ebp)
    68e9:	push   $0x1
    68eb:	push   $0x14
    68ed:	push   %edi
    68ee:	call   28e8 <fread@plt>
    68f3:	lea    (%eax,%eax,4),%eax
    68f6:	shl    $0x2,%eax
    68f9:	add    $0x10,%esp
    68fc:	xor    %edx,%edx
    68fe:	cmp    $0x13,%eax
    6901:	ja     6910 <clReadImage+0x48>
    6903:	lea    -0xc(%ebp),%esp
    6906:	pop    %ebx
    6907:	pop    %esi
    6908:	mov    %edx,%eax
    690a:	pop    %edi
    690b:	leave
    690c:	ret
    690d:	lea    0x0(%esi),%esi
    6910:	sub    $0xc,%esp
    6913:	push   %edi
    6914:	call   2c88 <clImageDataSize@plt>
    6919:	mov    %eax,%esi
    691b:	add    $0x10,%esp
    691e:	xor    %eax,%eax
    6920:	test   %esi,%esi
    6922:	jne    694a <clReadImage+0x82>
    6924:	mov    %eax,0x10(%edi)
    6927:	push   0xc(%ebp)
    692a:	push   $0x1
    692c:	push   %esi
    692d:	push   %eax
    692e:	call   28e8 <fread@plt>
    6933:	imul   %esi,%eax
    6936:	add    $0x10,%esp
    6939:	xor    %edx,%edx
    693b:	cmp    %esi,%eax
    693d:	setae  %dl
    6940:	lea    -0xc(%ebp),%esp
    6943:	pop    %ebx
    6944:	pop    %esi
    6945:	mov    %edx,%eax
    6947:	pop    %edi
    6948:	leave
    6949:	ret
    694a:	sub    $0xc,%esp
    694d:	push   %esi
    694e:	call   2888 <malloc@plt>
    6953:	add    $0x10,%esp
    6956:	jmp    6924 <clReadImage+0x5c>

00006958 <clReadLight>:
    6958:	push   %ebp
    6959:	mov    %esp,%ebp
    695b:	push   %esi
    695c:	mov    0x8(%ebp),%esi
    695f:	push   %ebx
    6960:	xor    %eax,%eax
    6962:	call   6967 <clReadLight+0xf>
    6967:	pop    %ebx
    6968:	add    $0x33e9,%ebx
    696e:	test   %esi,%esi
    6970:	je     699c <clReadLight+0x44>
    6972:	push   0xc(%ebp)
    6975:	push   $0x1
    6977:	push   $0x68
    6979:	push   %esi
    697a:	call   28e8 <fread@plt>
    697f:	lea    (%eax,%eax,2),%ecx
    6982:	lea    (%eax,%ecx,4),%edx
    6985:	shl    $0x3,%edx
    6988:	add    $0x10,%esp
    698b:	xor    %eax,%eax
    698d:	cmp    $0x67,%edx
    6990:	jbe    699c <clReadLight+0x44>
    6992:	movl   $0x0,0x64(%esi)
    6999:	mov    $0x1,%al
    699b:	nop
    699c:	lea    -0x8(%ebp),%esp
    699f:	pop    %ebx
    69a0:	pop    %esi
    69a1:	leave
    69a2:	ret
    69a3:	nop

000069a4 <clReadMaterial>:
    69a4:	push   %ebp
    69a5:	mov    %esp,%ebp
    69a7:	push   %esi
    69a8:	mov    0x8(%ebp),%esi
    69ab:	push   %ebx
    69ac:	xor    %eax,%eax
    69ae:	call   69b3 <clReadMaterial+0xf>
    69b3:	pop    %ebx
    69b4:	add    $0x339d,%ebx
    69ba:	test   %esi,%esi
    69bc:	je     69e8 <clReadMaterial+0x44>
    69be:	push   0xc(%ebp)
    69c1:	push   $0x1
    69c3:	push   $0x4c
    69c5:	push   %esi
    69c6:	call   28e8 <fread@plt>
    69cb:	lea    (%eax,%eax,8),%ecx
    69ce:	lea    (%eax,%ecx,2),%edx
    69d1:	shl    $0x2,%edx
    69d4:	add    $0x10,%esp
    69d7:	xor    %eax,%eax
    69d9:	cmp    $0x4b,%edx
    69dc:	jbe    69e8 <clReadMaterial+0x44>
    69de:	movl   $0x0,0x48(%esi)
    69e5:	mov    $0x1,%al
    69e7:	nop
    69e8:	lea    -0x8(%ebp),%esp
    69eb:	pop    %ebx
    69ec:	pop    %esi
    69ed:	leave
    69ee:	ret
    69ef:	nop

000069f0 <clReadTexture>:
    69f0:	push   %ebp
    69f1:	mov    %esp,%ebp
    69f3:	push   %edi
    69f4:	push   %esi
    69f5:	push   %ebx
    69f6:	sub    $0xc,%esp
    69f9:	mov    0x8(%ebp),%edi
    69fc:	call   6a01 <clReadTexture+0x11>
    6a01:	pop    %ebx
    6a02:	add    $0x334f,%ebx
    6a08:	xor    %edx,%edx
    6a0a:	test   %edi,%edi
    6a0c:	je     6a2b <clReadTexture+0x3b>
    6a0e:	push   0xc(%ebp)
    6a11:	push   $0x1
    6a13:	push   $0x28
    6a15:	push   %edi
    6a16:	call   28e8 <fread@plt>
    6a1b:	lea    (%eax,%eax,4),%eax
    6a1e:	shl    $0x3,%eax
    6a21:	add    $0x10,%esp
    6a24:	xor    %edx,%edx
    6a26:	cmp    $0x27,%eax
    6a29:	ja     6a38 <clReadTexture+0x48>
    6a2b:	lea    -0xc(%ebp),%esp
    6a2e:	pop    %ebx
    6a2f:	pop    %esi
    6a30:	mov    %edx,%eax
    6a32:	pop    %edi
    6a33:	leave
    6a34:	ret
    6a35:	lea    0x0(%esi),%esi
    6a38:	sub    $0xc,%esp
    6a3b:	push   %edi
    6a3c:	call   2c88 <clImageDataSize@plt>
    6a41:	mov    %eax,%esi
    6a43:	add    $0x10,%esp
    6a46:	xor    %eax,%eax
    6a48:	test   %esi,%esi
    6a4a:	jne    6a72 <clReadTexture+0x82>
    6a4c:	mov    %eax,0x10(%edi)
    6a4f:	push   0xc(%ebp)
    6a52:	push   $0x1
    6a54:	push   %esi
    6a55:	push   %eax
    6a56:	call   28e8 <fread@plt>
    6a5b:	imul   %esi,%eax
    6a5e:	add    $0x10,%esp
    6a61:	xor    %edx,%edx
    6a63:	cmp    %esi,%eax
    6a65:	jb     6a2b <clReadTexture+0x3b>
    6a67:	mov    $0x1,%dl
    6a69:	movl   $0x0,0x24(%edi)
    6a70:	jmp    6a2b <clReadTexture+0x3b>
    6a72:	sub    $0xc,%esp
    6a75:	push   %esi
    6a76:	call   2888 <malloc@plt>
    6a7b:	add    $0x10,%esp
    6a7e:	jmp    6a4c <clReadTexture+0x5c>

00006a80 <clReadPrimitiveSet>:
    6a80:	push   %ebp
    6a81:	mov    %esp,%ebp
    6a83:	push   %edi
    6a84:	push   %esi
    6a85:	push   %ebx
    6a86:	sub    $0xc,%esp
    6a89:	mov    0x8(%ebp),%esi
    6a8c:	call   6a91 <clReadPrimitiveSet+0x11>
    6a91:	pop    %ebx
    6a92:	add    $0x32bf,%ebx
    6a98:	xor    %edx,%edx
    6a9a:	test   %esi,%esi
    6a9c:	mov    0xc(%ebp),%edi
    6a9f:	je     6ae8 <clReadPrimitiveSet+0x68>
    6aa1:	push   %edi
    6aa2:	push   $0x1
    6aa4:	push   $0xc
    6aa6:	push   %esi
    6aa7:	call   28e8 <fread@plt>
    6aac:	lea    (%eax,%eax,2),%eax
    6aaf:	shl    $0x2,%eax
    6ab2:	add    $0x10,%esp
    6ab5:	xor    %edx,%edx
    6ab7:	cmp    $0xb,%eax
    6aba:	jbe    6ae8 <clReadPrimitiveSet+0x68>
    6abc:	mov    0x4(%esi),%eax
    6abf:	shl    $0x2,%eax
    6ac2:	jne    6af2 <clReadPrimitiveSet+0x72>
    6ac4:	mov    %edx,0x8(%esi)
    6ac7:	push   %edi
    6ac8:	push   0x4(%esi)
    6acb:	push   $0x4
    6acd:	push   %edx
    6ace:	call   28e8 <fread@plt>
    6ad3:	mov    0x4(%esi),%edx
    6ad6:	shl    $0x2,%edx
    6ad9:	shl    $0x2,%eax
    6adc:	add    $0x10,%esp
    6adf:	cmp    %edx,%eax
    6ae1:	setae  %cl
    6ae4:	movzbl %cl,%edx
    6ae7:	nop
    6ae8:	lea    -0xc(%ebp),%esp
    6aeb:	pop    %ebx
    6aec:	pop    %esi
    6aed:	mov    %edx,%eax
    6aef:	pop    %edi
    6af0:	leave
    6af1:	ret
    6af2:	sub    $0xc,%esp
    6af5:	push   %eax
    6af6:	call   2888 <malloc@plt>
    6afb:	mov    %eax,%edx
    6afd:	add    $0x10,%esp
    6b00:	jmp    6ac4 <clReadPrimitiveSet+0x44>
    6b02:	mov    %esi,%esi

00006b04 <clReadMesh>:
    6b04:	push   %ebp
    6b05:	mov    %esp,%ebp
    6b07:	push   %edi
    6b08:	push   %esi
    6b09:	push   %ebx
    6b0a:	sub    $0xc,%esp
    6b0d:	mov    0x8(%ebp),%esi
    6b10:	call   6b15 <clReadMesh+0x11>
    6b15:	pop    %ebx
    6b16:	add    $0x323b,%ebx
    6b1c:	xor    %edi,%edi
    6b1e:	test   %esi,%esi
    6b20:	je     6ca0 <clReadMesh+0x19c>
    6b26:	push   0xc(%ebp)
    6b29:	push   $0x1
    6b2b:	push   $0x38
    6b2d:	push   %esi
    6b2e:	call   28e8 <fread@plt>
    6b33:	lea    0x0(,%eax,8),%edx
    6b3a:	sub    %eax,%edx
    6b3c:	shl    $0x3,%edx
    6b3f:	add    $0x10,%esp
    6b42:	cmp    $0x37,%edx
    6b45:	jbe    6ca0 <clReadMesh+0x19c>
    6b4b:	mov    0x4(%esi),%ecx
    6b4e:	test   %ecx,%ecx
    6b50:	jne    6cbd <clReadMesh+0x1b9>
    6b56:	mov    0x14(%esi),%eax
    6b59:	lea    (%eax,%eax,2),%eax
    6b5c:	xor    %edx,%edx
    6b5e:	shl    $0x2,%eax
    6b61:	jne    6caa <clReadMesh+0x1a6>
    6b67:	mov    %edx,0x18(%esi)
    6b6a:	push   0xc(%ebp)
    6b6d:	push   0x14(%esi)
    6b70:	push   $0xc
    6b72:	push   %edx
    6b73:	call   28e8 <fread@plt>
    6b78:	mov    0x14(%esi),%ecx
    6b7b:	lea    (%eax,%eax,2),%eax
    6b7e:	lea    (%ecx,%ecx,2),%edx
    6b81:	shl    $0x2,%eax
    6b84:	shl    $0x2,%edx
    6b87:	add    $0x10,%esp
    6b8a:	xor    %edi,%edi
    6b8c:	cmp    %edx,%eax
    6b8e:	jb     6ca0 <clReadMesh+0x19c>
    6b94:	mov    0x1c(%esi),%edi
    6b97:	test   %edi,%edi
    6b99:	je     6bd1 <clReadMesh+0xcd>
    6b9b:	mov    %ecx,%edx
    6b9d:	xor    %eax,%eax
    6b9f:	shl    $0x4,%edx
    6ba2:	jne    6d21 <clReadMesh+0x21d>
    6ba8:	mov    %eax,0x1c(%esi)
    6bab:	push   0xc(%ebp)
    6bae:	push   0x14(%esi)
    6bb1:	push   $0x10
    6bb3:	push   %eax
    6bb4:	call   28e8 <fread@plt>
    6bb9:	mov    0x14(%esi),%ecx
    6bbc:	mov    %ecx,%edx
    6bbe:	shl    $0x4,%eax
    6bc1:	shl    $0x4,%edx
    6bc4:	add    $0x10,%esp
    6bc7:	xor    %edi,%edi
    6bc9:	cmp    %edx,%eax
    6bcb:	jb     6ca0 <clReadMesh+0x19c>
    6bd1:	mov    0x20(%esi),%eax
    6bd4:	test   %eax,%eax
    6bd6:	je     6c13 <clReadMesh+0x10f>
    6bd8:	lea    (%ecx,%ecx,2),%eax
    6bdb:	xor    %edx,%edx
    6bdd:	shl    $0x2,%eax
    6be0:	jne    6d0e <clReadMesh+0x20a>
    6be6:	mov    %edx,0x20(%esi)
    6be9:	push   0xc(%ebp)
    6bec:	push   0x14(%esi)
    6bef:	push   $0xc
    6bf1:	push   %edx
    6bf2:	call   28e8 <fread@plt>
    6bf7:	mov    0x14(%esi),%ecx
    6bfa:	lea    (%eax,%eax,2),%eax
    6bfd:	lea    (%ecx,%ecx,2),%edx
    6c00:	shl    $0x2,%eax
    6c03:	shl    $0x2,%edx
    6c06:	add    $0x10,%esp
    6c09:	xor    %edi,%edi
    6c0b:	cmp    %edx,%eax
    6c0d:	jb     6ca0 <clReadMesh+0x19c>
    6c13:	mov    0x24(%esi),%edi
    6c16:	test   %edi,%edi
    6c18:	jne    6cd9 <clReadMesh+0x1d5>
    6c1e:	mov    0x28(%esi),%eax
    6c21:	test   %eax,%eax
    6c23:	je     6c4a <clReadMesh+0x146>
    6c25:	xor    %eax,%eax
    6c27:	test   %ecx,%ecx
    6c29:	jne    6d54 <clReadMesh+0x250>
    6c2f:	mov    %eax,0x28(%esi)
    6c32:	push   0xc(%ebp)
    6c35:	push   0x14(%esi)
    6c38:	push   $0x1
    6c3a:	push   %eax
    6c3b:	call   28e8 <fread@plt>
    6c40:	xor    %edi,%edi
    6c42:	add    $0x10,%esp
    6c45:	cmp    0x14(%esi),%eax
    6c48:	jb     6ca0 <clReadMesh+0x19c>
    6c4a:	mov    0x2c(%esi),%edx
    6c4d:	mov    %edx,%ecx
    6c4f:	xor    %eax,%eax
    6c51:	shl    $0x2,%ecx
    6c54:	jne    6d32 <clReadMesh+0x22e>
    6c5a:	xor    %edi,%edi
    6c5c:	cmp    $0x0,%edx
    6c5f:	mov    %eax,0x30(%esi)
    6c62:	jbe    6c8c <clReadMesh+0x188>
    6c64:	call   2648 <clNewPrimitiveSet@plt>
    6c69:	sub    $0x8,%esp
    6c6c:	mov    0x30(%esi),%ecx
    6c6f:	mov    %eax,(%ecx,%edi,4)
    6c72:	push   0xc(%ebp)
    6c75:	push   %eax
    6c76:	call   2cb8 <clReadPrimitiveSet@plt>
    6c7b:	add    $0x10,%esp
    6c7e:	test   %al,%al
    6c80:	je     6d65 <clReadMesh+0x261>
    6c86:	inc    %edi
    6c87:	cmp    %edi,0x2c(%esi)
    6c8a:	ja     6c64 <clReadMesh+0x160>
    6c8c:	movl   $0x0,(%esi)
    6c92:	movl   $0x0,0x34(%esi)
    6c99:	mov    $0x1,%edi
    6c9e:	mov    %esi,%esi
    6ca0:	lea    -0xc(%ebp),%esp
    6ca3:	pop    %ebx
    6ca4:	pop    %esi
    6ca5:	mov    %edi,%eax
    6ca7:	pop    %edi
    6ca8:	leave
    6ca9:	ret
    6caa:	sub    $0xc,%esp
    6cad:	push   %eax
    6cae:	call   2888 <malloc@plt>
    6cb3:	mov    %eax,%edx
    6cb5:	add    $0x10,%esp
    6cb8:	jmp    6b67 <clReadMesh+0x63>
    6cbd:	call   2a58 <clNewColour@plt>
    6cc2:	sub    $0x8,%esp
    6cc5:	mov    %eax,0x4(%esi)
    6cc8:	push   0xc(%ebp)
    6ccb:	push   %eax
    6ccc:	call   2b78 <clReadColour@plt>
    6cd1:	add    $0x10,%esp
    6cd4:	jmp    6b56 <clReadMesh+0x52>
    6cd9:	mov    %ecx,%edx
    6cdb:	xor    %eax,%eax
    6cdd:	shl    $0x3,%edx
    6ce0:	jne    6d46 <clReadMesh+0x242>
    6ce2:	mov    %eax,0x24(%esi)
    6ce5:	push   0xc(%ebp)
    6ce8:	push   0x14(%esi)
    6ceb:	push   $0x8
    6ced:	push   %eax
    6cee:	call   28e8 <fread@plt>
    6cf3:	mov    0x14(%esi),%ecx
    6cf6:	shl    $0x3,%eax
    6cf9:	lea    0x0(,%ecx,8),%edx
    6d00:	add    $0x10,%esp
    6d03:	xor    %edi,%edi
    6d05:	cmp    %edx,%eax
    6d07:	jb     6ca0 <clReadMesh+0x19c>
    6d09:	jmp    6c1e <clReadMesh+0x11a>
    6d0e:	sub    $0xc,%esp
    6d11:	push   %eax
    6d12:	call   2888 <malloc@plt>
    6d17:	mov    %eax,%edx
    6d19:	add    $0x10,%esp
    6d1c:	jmp    6be6 <clReadMesh+0xe2>
    6d21:	sub    $0xc,%esp
    6d24:	push   %edx
    6d25:	call   2888 <malloc@plt>
    6d2a:	add    $0x10,%esp
    6d2d:	jmp    6ba8 <clReadMesh+0xa4>
    6d32:	sub    $0xc,%esp
    6d35:	push   %ecx
    6d36:	call   2888 <malloc@plt>
    6d3b:	add    $0x10,%esp
    6d3e:	mov    0x2c(%esi),%edx
    6d41:	jmp    6c5a <clReadMesh+0x156>
    6d46:	sub    $0xc,%esp
    6d49:	push   %edx
    6d4a:	call   2888 <malloc@plt>
    6d4f:	add    $0x10,%esp
    6d52:	jmp    6ce2 <clReadMesh+0x1de>
    6d54:	sub    $0xc,%esp
    6d57:	push   %ecx
    6d58:	call   2888 <malloc@plt>
    6d5d:	add    $0x10,%esp
    6d60:	jmp    6c2f <clReadMesh+0x12b>
    6d65:	xor    %edi,%edi
    6d67:	jmp    6ca0 <clReadMesh+0x19c>

00006d6c <clReadModel>:
    6d6c:	push   %ebp
    6d6d:	mov    %esp,%ebp
    6d6f:	push   %edi
    6d70:	push   %esi
    6d71:	push   %ebx
    6d72:	sub    $0xc,%esp
    6d75:	mov    0x8(%ebp),%edi
    6d78:	call   6d7d <clReadModel+0x11>
    6d7d:	pop    %ebx
    6d7e:	add    $0x2fd3,%ebx
    6d84:	xor    %edx,%edx
    6d86:	test   %edi,%edi
    6d88:	je     6df0 <clReadModel+0x84>
    6d8a:	push   0xc(%ebp)
    6d8d:	push   $0x1
    6d8f:	push   $0xc
    6d91:	push   %edi
    6d92:	call   28e8 <fread@plt>
    6d97:	lea    (%eax,%eax,2),%eax
    6d9a:	shl    $0x2,%eax
    6d9d:	add    $0x10,%esp
    6da0:	xor    %edx,%edx
    6da2:	cmp    $0xb,%eax
    6da5:	jbe    6df0 <clReadModel+0x84>
    6da7:	mov    0x4(%edi),%edx
    6daa:	mov    %edx,%ecx
    6dac:	xor    %eax,%eax
    6dae:	shl    $0x2,%ecx
    6db1:	jne    6dfa <clReadModel+0x8e>
    6db3:	xor    %esi,%esi
    6db5:	cmp    $0x0,%edx
    6db8:	mov    %eax,0x8(%edi)
    6dbb:	jbe    6de4 <clReadModel+0x78>
    6dbd:	lea    0x0(%esi),%esi
    6dc0:	call   2848 <clNewMesh@plt>
    6dc5:	sub    $0x8,%esp
    6dc8:	mov    0x8(%edi),%edx
    6dcb:	mov    %eax,(%edx,%esi,4)
    6dce:	push   0xc(%ebp)
    6dd1:	push   %eax
    6dd2:	call   2828 <clReadMesh@plt>
    6dd7:	add    $0x10,%esp
    6dda:	test   %al,%al
    6ddc:	je     6e0b <clReadModel+0x9f>
    6dde:	inc    %esi
    6ddf:	cmp    %esi,0x4(%edi)
    6de2:	ja     6dc0 <clReadModel+0x54>
    6de4:	movl   $0x0,(%edi)
    6dea:	mov    $0x1,%edx
    6def:	nop
    6df0:	lea    -0xc(%ebp),%esp
    6df3:	pop    %ebx
    6df4:	pop    %esi
    6df5:	mov    %edx,%eax
    6df7:	pop    %edi
    6df8:	leave
    6df9:	ret
    6dfa:	sub    $0xc,%esp
    6dfd:	push   %ecx
    6dfe:	call   2888 <malloc@plt>
    6e03:	add    $0x10,%esp
    6e06:	mov    0x4(%edi),%edx
    6e09:	jmp    6db3 <clReadModel+0x47>
    6e0b:	xor    %edx,%edx
    6e0d:	jmp    6df0 <clReadModel+0x84>
    6e0f:	nop

00006e10 <clReadContext>:
    6e10:	push   %ebp
    6e11:	mov    %esp,%ebp
    6e13:	push   %edi
    6e14:	push   %esi
    6e15:	push   %ebx
    6e16:	sub    $0xc,%esp
    6e19:	mov    0x8(%ebp),%edi
    6e1c:	call   6e21 <clReadContext+0x11>
    6e21:	pop    %ebx
    6e22:	add    $0x2f2f,%ebx
    6e28:	xor    %edx,%edx
    6e2a:	test   %edi,%edi
    6e2c:	je     6f94 <clReadContext+0x184>
    6e32:	push   0xc(%ebp)
    6e35:	push   $0x1
    6e37:	push   $0x20
    6e39:	push   %edi
    6e3a:	call   28e8 <fread@plt>
    6e3f:	shl    $0x5,%eax
    6e42:	add    $0x10,%esp
    6e45:	xor    %edx,%edx
    6e47:	cmp    $0x1f,%eax
    6e4a:	jbe    6f94 <clReadContext+0x184>
    6e50:	mov    (%edi),%edx
    6e52:	mov    %edx,%ecx
    6e54:	xor    %eax,%eax
    6e56:	shl    $0x2,%ecx
    6e59:	jne    6fbe <clReadContext+0x1ae>
    6e5f:	xor    %esi,%esi
    6e61:	cmp    $0x0,%edx
    6e64:	mov    %eax,0x4(%edi)
    6e67:	jbe    6e93 <clReadContext+0x83>
    6e69:	lea    0x0(%esi),%esi
    6e6c:	call   2748 <clNewMaterial@plt>
    6e71:	sub    $0x8,%esp
    6e74:	mov    0x4(%edi),%edx
    6e77:	mov    %eax,(%edx,%esi,4)
    6e7a:	push   0xc(%ebp)
    6e7d:	push   %eax
    6e7e:	call   2d38 <clReadMaterial@plt>
    6e83:	add    $0x10,%esp
    6e86:	test   %al,%al
    6e88:	je     6fb2 <clReadContext+0x1a2>
    6e8e:	inc    %esi
    6e8f:	cmp    %esi,(%edi)
    6e91:	ja     6e6c <clReadContext+0x5c>
    6e93:	mov    0x8(%edi),%edx
    6e96:	mov    %edx,%ecx
    6e98:	xor    %eax,%eax
    6e9a:	shl    $0x2,%ecx
    6e9d:	jne    6f9e <clReadContext+0x18e>
    6ea3:	xor    %esi,%esi
    6ea5:	cmp    $0x0,%edx
    6ea8:	mov    %eax,0xc(%edi)
    6eab:	jbe    6ed8 <clReadContext+0xc8>
    6ead:	lea    0x0(%esi),%esi
    6eb0:	call   2b38 <clNewTexture@plt>
    6eb5:	sub    $0x8,%esp
    6eb8:	mov    0xc(%edi),%ecx
    6ebb:	mov    %eax,(%ecx,%esi,4)
    6ebe:	push   0xc(%ebp)
    6ec1:	push   %eax
    6ec2:	call   2a98 <clReadTexture@plt>
    6ec7:	add    $0x10,%esp
    6eca:	test   %al,%al
    6ecc:	je     6fb2 <clReadContext+0x1a2>
    6ed2:	inc    %esi
    6ed3:	cmp    %esi,0x8(%edi)
    6ed6:	ja     6eb0 <clReadContext+0xa0>
    6ed8:	mov    0x10(%edi),%edx
    6edb:	mov    %edx,%ecx
    6edd:	xor    %eax,%eax
    6edf:	shl    $0x2,%ecx
    6ee2:	jne    6fd1 <clReadContext+0x1c1>
    6ee8:	xor    %esi,%esi
    6eea:	cmp    $0x0,%edx
    6eed:	mov    %eax,0x14(%edi)
    6ef0:	jbe    6f1c <clReadContext+0x10c>
    6ef2:	mov    %esi,%esi
    6ef4:	call   27b8 <clNewLight@plt>
    6ef9:	sub    $0x8,%esp
    6efc:	mov    0x14(%edi),%edx
    6eff:	mov    %eax,(%edx,%esi,4)
    6f02:	push   0xc(%ebp)
    6f05:	push   %eax
    6f06:	call   2aa8 <clReadLight@plt>
    6f0b:	add    $0x10,%esp
    6f0e:	test   %al,%al
    6f10:	je     6fb2 <clReadContext+0x1a2>
    6f16:	inc    %esi
    6f17:	cmp    %esi,0x10(%edi)
    6f1a:	ja     6ef4 <clReadContext+0xe4>
    6f1c:	mov    0x18(%edi),%edx
    6f1f:	mov    %edx,%ecx
    6f21:	xor    %eax,%eax
    6f23:	shl    $0x2,%ecx
    6f26:	jne    6fe5 <clReadContext+0x1d5>
    6f2c:	cmp    $0x0,%edx
    6f2f:	mov    %eax,0x1c(%edi)
    6f32:	movl   $0x0,-0x10(%ebp)
    6f39:	jbe    6f8d <clReadContext+0x17d>
    6f3b:	nop
    6f3c:	call   29b8 <clNewModel@plt>
    6f41:	sub    $0x8,%esp
    6f44:	mov    0x1c(%edi),%esi
    6f47:	mov    -0x10(%ebp),%ecx
    6f4a:	mov    %eax,(%esi,%ecx,4)
    6f4d:	push   0xc(%ebp)
    6f50:	push   (%esi,%ecx,4)
    6f53:	call   2d68 <clReadModel@plt>
    6f58:	add    $0x10,%esp
    6f5b:	test   %al,%al
    6f5d:	je     6fb2 <clReadContext+0x1a2>
    6f5f:	mov    -0x10(%ebp),%edx
    6f62:	mov    0x1c(%edi),%eax
    6f65:	mov    (%eax,%edx,4),%eax
    6f68:	mov    0x4(%eax),%ecx
    6f6b:	xor    %edx,%edx
    6f6d:	cmp    $0x0,%ecx
    6f70:	mov    %edi,(%eax)
    6f72:	jbe    6f82 <clReadContext+0x172>
    6f74:	mov    0x8(%eax),%esi
    6f77:	nop
    6f78:	mov    (%esi,%edx,4),%eax
    6f7b:	inc    %edx
    6f7c:	cmp    %edx,%ecx
    6f7e:	mov    %edi,(%eax)
    6f80:	ja     6f78 <clReadContext+0x168>
    6f82:	incl   -0x10(%ebp)
    6f85:	mov    -0x10(%ebp),%esi
    6f88:	cmp    %esi,0x18(%edi)
    6f8b:	ja     6f3c <clReadContext+0x12c>
    6f8d:	mov    $0x1,%edx
    6f92:	mov    %esi,%esi
    6f94:	lea    -0xc(%ebp),%esp
    6f97:	pop    %ebx
    6f98:	pop    %esi
    6f99:	mov    %edx,%eax
    6f9b:	pop    %edi
    6f9c:	leave
    6f9d:	ret
    6f9e:	sub    $0xc,%esp
    6fa1:	push   %ecx
    6fa2:	call   2888 <malloc@plt>
    6fa7:	add    $0x10,%esp
    6faa:	mov    0x8(%edi),%edx
    6fad:	jmp    6ea3 <clReadContext+0x93>
    6fb2:	lea    -0xc(%ebp),%esp
    6fb5:	pop    %ebx
    6fb6:	pop    %esi
    6fb7:	xor    %edx,%edx
    6fb9:	mov    %edx,%eax
    6fbb:	pop    %edi
    6fbc:	leave
    6fbd:	ret
    6fbe:	sub    $0xc,%esp
    6fc1:	push   %ecx
    6fc2:	call   2888 <malloc@plt>
    6fc7:	add    $0x10,%esp
    6fca:	mov    (%edi),%edx
    6fcc:	jmp    6e5f <clReadContext+0x4f>
    6fd1:	sub    $0xc,%esp
    6fd4:	push   %ecx
    6fd5:	call   2888 <malloc@plt>
    6fda:	add    $0x10,%esp
    6fdd:	mov    0x10(%edi),%edx
    6fe0:	jmp    6ee8 <clReadContext+0xd8>
    6fe5:	sub    $0xc,%esp
    6fe8:	push   %ecx
    6fe9:	call   2888 <malloc@plt>
    6fee:	add    $0x10,%esp
    6ff1:	mov    0x18(%edi),%edx
    6ff4:	jmp    6f2c <clReadContext+0x11c>
    6ff9:	nop
    6ffa:	nop
    6ffb:	nop

00006ffc <clRawLoadLight>:
    6ffc:	push   %ebp
    6ffd:	mov    %esp,%ebp
    6fff:	push   %esi
    7000:	push   %ebx
    7001:	mov    %eax,%esi
    7003:	push   %eax
    7004:	lea    0x4(%esi),%eax
    7007:	push   %eax
    7008:	push   $0x1200
    700d:	call   7012 <clRawLoadLight+0x16>
    7012:	pop    %ebx
    7013:	add    $0x2d3e,%ebx
    7019:	push   (%esi)
    701b:	call   29f8 <glLightfv@plt>
    7020:	lea    0x14(%esi),%ecx
    7023:	add    $0xc,%esp
    7026:	push   %ecx
    7027:	push   $0x1201
    702c:	push   (%esi)
    702e:	call   29f8 <glLightfv@plt>
    7033:	lea    0x24(%esi),%edx
    7036:	add    $0xc,%esp
    7039:	push   %edx
    703a:	push   $0x1202
    703f:	push   (%esi)
    7041:	call   29f8 <glLightfv@plt>
    7046:	lea    0x34(%esi),%eax
    7049:	add    $0xc,%esp
    704c:	push   %eax
    704d:	push   $0x1203
    7052:	push   (%esi)
    7054:	call   29f8 <glLightfv@plt>
    7059:	lea    0x44(%esi),%ecx
    705c:	add    $0xc,%esp
    705f:	push   %ecx
    7060:	push   $0x1204
    7065:	push   (%esi)
    7067:	call   29f8 <glLightfv@plt>
    706c:	lea    0x50(%esi),%edx
    706f:	add    $0xc,%esp
    7072:	push   %edx
    7073:	push   $0x1205
    7078:	push   (%esi)
    707a:	call   29f8 <glLightfv@plt>
    707f:	lea    0x54(%esi),%eax
    7082:	add    $0xc,%esp
    7085:	push   %eax
    7086:	push   $0x1206
    708b:	push   (%esi)
    708d:	call   29f8 <glLightfv@plt>
    7092:	add    $0xc,%esp
    7095:	lea    0x58(%esi),%ecx
    7098:	push   %ecx
    7099:	push   $0x1207
    709e:	push   (%esi)
    70a0:	call   29f8 <glLightfv@plt>
    70a5:	add    $0xc,%esp
    70a8:	lea    0x5c(%esi),%edx
    70ab:	push   %edx
    70ac:	push   $0x1208
    70b1:	push   (%esi)
    70b3:	call   29f8 <glLightfv@plt>
    70b8:	add    $0xc,%esp
    70bb:	lea    0x60(%esi),%eax
    70be:	push   %eax
    70bf:	push   $0x1209
    70c4:	push   (%esi)
    70c6:	call   29f8 <glLightfv@plt>
    70cb:	lea    -0x8(%ebp),%esp
    70ce:	pop    %ebx
    70cf:	pop    %esi
    70d0:	leave
    70d1:	ret
    70d2:	mov    %esi,%esi

000070d4 <clRawSetupMesh>:
    70d4:	push   %ebp
    70d5:	mov    %esp,%ebp
    70d7:	push   %esi
    70d8:	push   %ebx
    70d9:	sub    $0xc,%esp
    70dc:	call   70e1 <clRawSetupMesh+0xd>
    70e1:	pop    %ebx
    70e2:	add    $0x2c6f,%ebx
    70e8:	push   $0x80
    70ed:	mov    %eax,%esi
    70ef:	call   25b8 <clIsEnabled@plt>
    70f4:	add    $0x10,%esp
    70f7:	test   %al,%al
    70f9:	je     7106 <clRawSetupMesh+0x32>
    70fb:	mov    0x18(%esi),%eax
    70fe:	test   %eax,%eax
    7100:	jne    71d4 <clRawSetupMesh+0x100>
    7106:	sub    $0xc,%esp
    7109:	push   $0x8074
    710e:	call   2bb8 <glDisableClientState@plt>
    7113:	add    $0x10,%esp
    7116:	sub    $0xc,%esp
    7119:	push   $0x200
    711e:	call   25b8 <clIsEnabled@plt>
    7123:	add    $0x10,%esp
    7126:	test   %al,%al
    7128:	je     7135 <clRawSetupMesh+0x61>
    712a:	mov    0x1c(%esi),%edx
    712d:	test   %edx,%edx
    712f:	jne    7220 <clRawSetupMesh+0x14c>
    7135:	sub    $0xc,%esp
    7138:	push   $0x8076
    713d:	call   2bb8 <glDisableClientState@plt>
    7142:	add    $0x10,%esp
    7145:	sub    $0xc,%esp
    7148:	push   $0x100
    714d:	call   25b8 <clIsEnabled@plt>
    7152:	add    $0x10,%esp
    7155:	test   %al,%al
    7157:	je     7164 <clRawSetupMesh+0x90>
    7159:	mov    0x20(%esi),%ecx
    715c:	test   %ecx,%ecx
    715e:	jne    7248 <clRawSetupMesh+0x174>
    7164:	sub    $0xc,%esp
    7167:	push   $0x8075
    716c:	call   2bb8 <glDisableClientState@plt>
    7171:	movl   $0x400,(%esp)
    7178:	call   25b8 <clIsEnabled@plt>
    717d:	add    $0x10,%esp
    7180:	test   %al,%al
    7182:	je     718f <clRawSetupMesh+0xbb>
    7184:	mov    0x24(%esi),%eax
    7187:	test   %eax,%eax
    7189:	jne    726c <clRawSetupMesh+0x198>
    718f:	sub    $0xc,%esp
    7192:	push   $0x8078
    7197:	call   2bb8 <glDisableClientState@plt>
    719c:	add    $0x10,%esp
    719f:	sub    $0xc,%esp
    71a2:	push   $0x800
    71a7:	call   25b8 <clIsEnabled@plt>
    71ac:	add    $0x10,%esp
    71af:	test   %al,%al
    71b1:	je     71ba <clRawSetupMesh+0xe6>
    71b3:	mov    0x28(%esi),%edx
    71b6:	test   %edx,%edx
    71b8:	jne    71fc <clRawSetupMesh+0x128>
    71ba:	sub    $0xc,%esp
    71bd:	push   $0x8079
    71c2:	call   2bb8 <glDisableClientState@plt>
    71c7:	add    $0x10,%esp
    71ca:	lea    -0x8(%ebp),%esp
    71cd:	pop    %ebx
    71ce:	pop    %esi
    71cf:	leave
    71d0:	ret
    71d1:	lea    0x0(%esi),%esi
    71d4:	sub    $0xc,%esp
    71d7:	push   $0x8074
    71dc:	call   2728 <glEnableClientState@plt>
    71e1:	push   0x18(%esi)
    71e4:	push   $0x0
    71e6:	push   $0x1406
    71eb:	push   $0x3
    71ed:	call   2a68 <glVertexPointer@plt>
    71f2:	add    $0x20,%esp
    71f5:	jmp    7116 <clRawSetupMesh+0x42>
    71fa:	mov    %esi,%esi
    71fc:	sub    $0xc,%esp
    71ff:	push   $0x8079
    7204:	call   2728 <glEnableClientState@plt>
    7209:	pop    %edx
    720a:	pop    %ecx
    720b:	push   0x28(%esi)
    720e:	push   $0x0
    7210:	call   28d8 <glEdgeFlagPointer@plt>
    7215:	add    $0x10,%esp
    7218:	lea    -0x8(%ebp),%esp
    721b:	pop    %ebx
    721c:	pop    %esi
    721d:	leave
    721e:	ret
    721f:	nop
    7220:	sub    $0xc,%esp
    7223:	push   $0x8076
    7228:	call   2728 <glEnableClientState@plt>
    722d:	push   0x1c(%esi)
    7230:	push   $0x0
    7232:	push   $0x1406
    7237:	push   $0x4
    7239:	call   2c38 <glColorPointer@plt>
    723e:	add    $0x20,%esp
    7241:	jmp    7145 <clRawSetupMesh+0x71>
    7246:	mov    %esi,%esi
    7248:	sub    $0xc,%esp
    724b:	push   $0x8075
    7250:	call   2728 <glEnableClientState@plt>
    7255:	add    $0xc,%esp
    7258:	push   0x20(%esi)
    725b:	push   $0x0
    725d:	push   $0x1406
    7262:	call   2c68 <glNormalPointer@plt>
    7267:	jmp    7171 <clRawSetupMesh+0x9d>
    726c:	sub    $0xc,%esp
    726f:	push   $0x8078
    7274:	call   2728 <glEnableClientState@plt>
    7279:	push   0x24(%esi)
    727c:	push   $0x0
    727e:	push   $0x1406
    7283:	push   $0x2
    7285:	call   2598 <glTexCoordPointer@plt>
    728a:	add    $0x20,%esp
    728d:	jmp    719f <clRawSetupMesh+0xcb>
    7292:	mov    %esi,%esi

00007294 <clDrawImage>:
    7294:	push   %ebp
    7295:	mov    %esp,%ebp
    7297:	push   %ebx
    7298:	sub    $0x10,%esp
    729b:	mov    0x8(%ebp),%eax
    729e:	push   0x10(%eax)
    72a1:	push   0xc(%eax)
    72a4:	push   0x8(%eax)
    72a7:	push   0x4(%eax)
    72aa:	call   72af <clDrawImage+0x1b>
    72af:	pop    %ebx
    72b0:	add    $0x2aa1,%ebx
    72b6:	push   (%eax)
    72b8:	call   2668 <glDrawPixels@plt>
    72bd:	mov    -0x4(%ebp),%ebx
    72c0:	leave
    72c1:	ret
    72c2:	mov    %esi,%esi

000072c4 <clUpdateLight>:
    72c4:	push   %ebp
    72c5:	mov    %esp,%ebp
    72c7:	push   %esi
    72c8:	push   %ebx
    72c9:	sub    $0xc,%esp
    72cc:	call   72d1 <clUpdateLight+0xd>
    72d1:	pop    %ebx
    72d2:	add    $0x2a7f,%ebx
    72d8:	mov    0x8(%ebp),%esi
    72db:	push   $0x1
    72dd:	call   25b8 <clIsEnabled@plt>
    72e2:	add    $0x10,%esp
    72e5:	test   %al,%al
    72e7:	je     732c <clUpdateLight+0x68>
    72e9:	mov    0x64(%esi),%eax
    72ec:	test   %eax,%eax
    72ee:	je     7318 <clUpdateLight+0x54>
    72f0:	sub    $0x8,%esp
    72f3:	push   $0x1300
    72f8:	push   0x64(%esi)
    72fb:	call   2858 <glNewList@plt>
    7300:	mov    %esi,%eax
    7302:	call   6ffc <clRawLoadLight>
    7307:	call   2b08 <glEndList@plt>
    730c:	add    $0x10,%esp
    730f:	lea    -0x8(%ebp),%esp
    7312:	pop    %ebx
    7313:	pop    %esi
    7314:	leave
    7315:	ret
    7316:	mov    %esi,%esi
    7318:	sub    $0xc,%esp
    731b:	push   $0x1
    731d:	call   29c8 <glGenLists@plt>
    7322:	add    $0x10,%esp
    7325:	mov    %eax,0x64(%esi)
    7328:	jmp    72f0 <clUpdateLight+0x2c>
    732a:	mov    %esi,%esi
    732c:	sub    $0x8,%esp
    732f:	push   $0x1
    7331:	push   0x64(%esi)
    7334:	call   2d28 <glDeleteLists@plt>
    7339:	movl   $0x0,0x64(%esi)
    7340:	add    $0x10,%esp
    7343:	lea    -0x8(%ebp),%esp
    7346:	pop    %ebx
    7347:	pop    %esi
    7348:	leave
    7349:	ret
    734a:	mov    %esi,%esi

0000734c <clUpdateMaterial>:
    734c:	push   %ebp
    734d:	mov    %esp,%ebp
    734f:	push   %esi
    7350:	push   %ebx
    7351:	sub    $0xc,%esp
    7354:	call   7359 <clUpdateMaterial+0xd>
    7359:	pop    %ebx
    735a:	add    $0x29f7,%ebx
    7360:	mov    0x8(%ebp),%esi
    7363:	push   $0x2
    7365:	call   25b8 <clIsEnabled@plt>
    736a:	add    $0x10,%esp
    736d:	test   %al,%al
    736f:	je     7418 <clUpdateMaterial+0xcc>
    7375:	mov    0x48(%esi),%edx
    7378:	test   %edx,%edx
    737a:	je     7400 <clUpdateMaterial+0xb4>
    7380:	sub    $0x8,%esp
    7383:	push   $0x1300
    7388:	push   0x48(%esi)
    738b:	call   2858 <glNewList@plt>
    7390:	lea    0x4(%esi),%eax
    7393:	add    $0xc,%esp
    7396:	push   %eax
    7397:	push   $0x1200
    739c:	push   (%esi)
    739e:	call   2c28 <glMaterialfv@plt>
    73a3:	lea    0x14(%esi),%edx
    73a6:	add    $0xc,%esp
    73a9:	push   %edx
    73aa:	push   $0x1201
    73af:	push   (%esi)
    73b1:	call   2c28 <glMaterialfv@plt>
    73b6:	lea    0x24(%esi),%ecx
    73b9:	add    $0xc,%esp
    73bc:	push   %ecx
    73bd:	push   $0x1202
    73c2:	push   (%esi)
    73c4:	call   2c28 <glMaterialfv@plt>
    73c9:	add    $0xc,%esp
    73cc:	lea    0x34(%esi),%eax
    73cf:	push   %eax
    73d0:	push   $0x1600
    73d5:	push   (%esi)
    73d7:	call   2c28 <glMaterialfv@plt>
    73dc:	add    $0xc,%esp
    73df:	push   0x44(%esi)
    73e2:	push   $0x1601
    73e7:	push   (%esi)
    73e9:	call   2b18 <glMaterialf@plt>
    73ee:	add    $0x10,%esp
    73f1:	call   2b08 <glEndList@plt>
    73f6:	lea    -0x8(%ebp),%esp
    73f9:	pop    %ebx
    73fa:	pop    %esi
    73fb:	leave
    73fc:	ret
    73fd:	lea    0x0(%esi),%esi
    7400:	sub    $0xc,%esp
    7403:	push   $0x1
    7405:	call   29c8 <glGenLists@plt>
    740a:	add    $0x10,%esp
    740d:	mov    %eax,0x48(%esi)
    7410:	jmp    7380 <clUpdateMaterial+0x34>
    7415:	lea    0x0(%esi),%esi
    7418:	sub    $0x8,%esp
    741b:	push   $0x1
    741d:	push   0x48(%esi)
    7420:	call   2d28 <glDeleteLists@plt>
    7425:	movl   $0x0,0x48(%esi)
    742c:	add    $0x10,%esp
    742f:	lea    -0x8(%ebp),%esp
    7432:	pop    %ebx
    7433:	pop    %esi
    7434:	leave
    7435:	ret
    7436:	mov    %esi,%esi

00007438 <clLoadTexture>:
    7438:	push   %ebp
    7439:	mov    %esp,%ebp
    743b:	push   %esi
    743c:	push   %ebx
    743d:	mov    0x8(%ebp),%esi
    7440:	mov    0x24(%esi),%eax
    7443:	call   7448 <clLoadTexture+0x10>
    7448:	pop    %ebx
    7449:	add    $0x2908,%ebx
    744f:	test   %eax,%eax
    7451:	je     746c <clLoadTexture+0x34>
    7453:	sub    $0x8,%esp
    7456:	push   %eax
    7457:	push   $0xde1
    745c:	call   2b68 <glBindTexture@plt>
    7461:	add    $0x10,%esp
    7464:	lea    -0x8(%ebp),%esp
    7467:	pop    %ebx
    7468:	pop    %esi
    7469:	leave
    746a:	ret
    746b:	nop
    746c:	sub    $0x8,%esp
    746f:	push   $0x0
    7471:	push   $0xde1
    7476:	call   2b68 <glBindTexture@plt>
    747b:	movl   $0x1,(%esp)
    7482:	call   26d8 <glPushClientAttrib@plt>
    7487:	pop    %eax
    7488:	pop    %edx
    7489:	push   $0x1
    748b:	push   $0xcf5
    7490:	call   25c8 <glPixelStorei@plt>
    7495:	add    $0xc,%esp
    7498:	push   0x14(%esi)
    749b:	push   $0x2801
    74a0:	push   $0xde1
    74a5:	call   2998 <glTexParameteri@plt>
    74aa:	add    $0xc,%esp
    74ad:	push   0x18(%esi)
    74b0:	push   $0x2800
    74b5:	push   $0xde1
    74ba:	call   2998 <glTexParameteri@plt>
    74bf:	add    $0xc,%esp
    74c2:	push   0x1c(%esi)
    74c5:	push   $0x2802
    74ca:	push   $0xde1
    74cf:	call   2998 <glTexParameteri@plt>
    74d4:	add    $0xc,%esp
    74d7:	push   0x20(%esi)
    74da:	push   $0x2803
    74df:	push   $0xde1
    74e4:	call   2998 <glTexParameteri@plt>
    74e9:	mov    0x14(%esi),%eax
    74ec:	sub    $0x2600,%eax
    74f1:	add    $0x10,%esp
    74f4:	cmp    $0x1,%eax
    74f7:	ja     752c <clLoadTexture+0xf4>
    74f9:	sub    $0xc,%esp
    74fc:	push   0x10(%esi)
    74ff:	push   0xc(%esi)
    7502:	push   0x8(%esi)
    7505:	push   $0x0
    7507:	push   0x4(%esi)
    750a:	push   (%esi)
    750c:	push   $0x1908
    7511:	push   $0x0
    7513:	push   $0xde1
    7518:	call   2638 <glTexImage2D@plt>
    751d:	add    $0x30,%esp
    7520:	call   2628 <glPopClientAttrib@plt>
    7525:	lea    -0x8(%ebp),%esp
    7528:	pop    %ebx
    7529:	pop    %esi
    752a:	leave
    752b:	ret
    752c:	push   %ecx
    752d:	push   0x10(%esi)
    7530:	push   0xc(%esi)
    7533:	push   0x8(%esi)
    7536:	push   0x4(%esi)
    7539:	push   (%esi)
    753b:	push   $0x1908
    7540:	push   $0xde1
    7545:	call   28c8 <gluBuild2DMipmaps@plt>
    754a:	add    $0x20,%esp
    754d:	call   2628 <glPopClientAttrib@plt>
    7552:	jmp    7525 <clLoadTexture+0xed>

00007554 <clUpdateTexture>:
    7554:	push   %ebp
    7555:	mov    %esp,%ebp
    7557:	push   %esi
    7558:	push   %ebx
    7559:	sub    $0xc,%esp
    755c:	call   7561 <clUpdateTexture+0xd>
    7561:	pop    %ebx
    7562:	add    $0x27ef,%ebx
    7568:	mov    0x8(%ebp),%esi
    756b:	push   $0x4
    756d:	call   25b8 <clIsEnabled@plt>
    7572:	add    $0x10,%esp
    7575:	test   %al,%al
    7577:	je     7688 <clUpdateTexture+0x134>
    757d:	mov    0x24(%esi),%ecx
    7580:	test   %ecx,%ecx
    7582:	je     764c <clUpdateTexture+0xf8>
    7588:	sub    $0x8,%esp
    758b:	push   0x24(%esi)
    758e:	push   $0xde1
    7593:	call   2b68 <glBindTexture@plt>
    7598:	movl   $0x1,(%esp)
    759f:	call   26d8 <glPushClientAttrib@plt>
    75a4:	pop    %eax
    75a5:	pop    %edx
    75a6:	push   $0x1
    75a8:	push   $0xcf5
    75ad:	call   25c8 <glPixelStorei@plt>
    75b2:	add    $0xc,%esp
    75b5:	push   0x14(%esi)
    75b8:	push   $0x2801
    75bd:	push   $0xde1
    75c2:	call   2998 <glTexParameteri@plt>
    75c7:	add    $0xc,%esp
    75ca:	push   0x18(%esi)
    75cd:	push   $0x2800
    75d2:	push   $0xde1
    75d7:	call   2998 <glTexParameteri@plt>
    75dc:	add    $0xc,%esp
    75df:	push   0x1c(%esi)
    75e2:	push   $0x2802
    75e7:	push   $0xde1
    75ec:	call   2998 <glTexParameteri@plt>
    75f1:	add    $0xc,%esp
    75f4:	push   0x20(%esi)
    75f7:	push   $0x2803
    75fc:	push   $0xde1
    7601:	call   2998 <glTexParameteri@plt>
    7606:	mov    0x14(%esi),%edx
    7609:	sub    $0x2600,%edx
    760f:	add    $0x10,%esp
    7612:	cmp    $0x1,%edx
    7615:	ja     7664 <clUpdateTexture+0x110>
    7617:	sub    $0xc,%esp
    761a:	push   0x10(%esi)
    761d:	push   0xc(%esi)
    7620:	push   0x8(%esi)
    7623:	push   $0x0
    7625:	push   0x4(%esi)
    7628:	push   (%esi)
    762a:	push   $0x1908
    762f:	push   $0x0
    7631:	push   $0xde1
    7636:	call   2638 <glTexImage2D@plt>
    763b:	add    $0x30,%esp
    763e:	call   2628 <glPopClientAttrib@plt>
    7643:	lea    -0x8(%ebp),%esp
    7646:	pop    %ebx
    7647:	pop    %esi
    7648:	leave
    7649:	ret
    764a:	mov    %esi,%esi
    764c:	sub    $0x8,%esp
    764f:	lea    0x24(%esi),%eax
    7652:	push   %eax
    7653:	push   $0x1
    7655:	call   2698 <glGenTextures@plt>
    765a:	add    $0x10,%esp
    765d:	jmp    7588 <clUpdateTexture+0x34>
    7662:	mov    %esi,%esi
    7664:	push   %ecx
    7665:	push   0x10(%esi)
    7668:	push   0xc(%esi)
    766b:	push   0x8(%esi)
    766e:	push   0x4(%esi)
    7671:	push   (%esi)
    7673:	push   $0x1908
    7678:	push   $0xde1
    767d:	call   28c8 <gluBuild2DMipmaps@plt>
    7682:	add    $0x20,%esp
    7685:	jmp    763e <clUpdateTexture+0xea>
    7687:	nop
    7688:	sub    $0x8,%esp
    768b:	lea    0x24(%esi),%ecx
    768e:	push   %ecx
    768f:	push   $0x1
    7691:	call   2ca8 <glDeleteTextures@plt>
    7696:	movl   $0x0,0x24(%esi)
    769d:	add    $0x10,%esp
    76a0:	lea    -0x8(%ebp),%esp
    76a3:	pop    %ebx
    76a4:	pop    %esi
    76a5:	leave
    76a6:	ret
    76a7:	nop

000076a8 <clLoadMaterial>:
    76a8:	push   %ebp
    76a9:	mov    %esp,%ebp
    76ab:	push   %esi
    76ac:	push   %ebx
    76ad:	mov    0x8(%ebp),%esi
    76b0:	mov    0x48(%esi),%eax
    76b3:	call   76b8 <clLoadMaterial+0x10>
    76b8:	pop    %ebx
    76b9:	add    $0x2698,%ebx
    76bf:	test   %eax,%eax
    76c1:	je     76d8 <clLoadMaterial+0x30>
    76c3:	sub    $0xc,%esp
    76c6:	push   %eax
    76c7:	call   29e8 <glCallList@plt>
    76cc:	add    $0x10,%esp
    76cf:	lea    -0x8(%ebp),%esp
    76d2:	pop    %ebx
    76d3:	pop    %esi
    76d4:	leave
    76d5:	ret
    76d6:	mov    %esi,%esi
    76d8:	push   %eax
    76d9:	lea    0x4(%esi),%eax
    76dc:	push   %eax
    76dd:	push   $0x1200
    76e2:	push   (%esi)
    76e4:	call   2c28 <glMaterialfv@plt>
    76e9:	lea    0x14(%esi),%ecx
    76ec:	add    $0xc,%esp
    76ef:	push   %ecx
    76f0:	push   $0x1201
    76f5:	push   (%esi)
    76f7:	call   2c28 <glMaterialfv@plt>
    76fc:	add    $0xc,%esp
    76ff:	lea    0x24(%esi),%edx
    7702:	push   %edx
    7703:	push   $0x1202
    7708:	push   (%esi)
    770a:	call   2c28 <glMaterialfv@plt>
    770f:	add    $0xc,%esp
    7712:	lea    0x34(%esi),%eax
    7715:	push   %eax
    7716:	push   $0x1600
    771b:	push   (%esi)
    771d:	call   2c28 <glMaterialfv@plt>
    7722:	add    $0xc,%esp
    7725:	push   0x44(%esi)
    7728:	push   $0x1601
    772d:	push   (%esi)
    772f:	call   2b18 <glMaterialf@plt>
    7734:	add    $0x10,%esp
    7737:	lea    -0x8(%ebp),%esp
    773a:	pop    %ebx
    773b:	pop    %esi
    773c:	leave
    773d:	ret
    773e:	mov    %esi,%esi

00007740 <clRawRenderMesh>:
    7740:	push   %ebp
    7741:	mov    %esp,%ebp
    7743:	push   %edi
    7744:	push   %esi
    7745:	push   %ebx
    7746:	sub    $0x18,%esp
    7749:	push   $0x1
    774b:	call   7750 <clRawRenderMesh+0x10>
    7750:	pop    %ebx
    7751:	add    $0x2600,%ebx
    7757:	mov    %eax,%edi
    7759:	call   2a18 <glPushAttrib@plt>
    775e:	movl   $0x8,(%esp)
    7765:	call   25b8 <clIsEnabled@plt>
    776a:	add    $0x10,%esp
    776d:	test   %al,%al
    776f:	je     777c <clRawRenderMesh+0x3c>
    7771:	mov    0x4(%edi),%eax
    7774:	test   %eax,%eax
    7776:	jne    7865 <clRawRenderMesh+0x125>
    777c:	sub    $0xc,%esp
    777f:	push   $0x10
    7781:	call   25b8 <clIsEnabled@plt>
    7786:	add    $0x10,%esp
    7789:	test   %al,%al
    778b:	je     77a8 <clRawRenderMesh+0x68>
    778d:	mov    0x8(%edi),%edx
    7790:	cmp    $0xffffffff,%edx
    7793:	je     77a8 <clRawRenderMesh+0x68>
    7795:	mov    (%edi),%ecx
    7797:	sub    $0xc,%esp
    779a:	mov    0x4(%ecx),%eax
    779d:	push   (%eax,%edx,4)
    77a0:	call   2a48 <clLoadMaterial@plt>
    77a5:	add    $0x10,%esp
    77a8:	sub    $0xc,%esp
    77ab:	push   $0x20
    77ad:	call   25b8 <clIsEnabled@plt>
    77b2:	add    $0x10,%esp
    77b5:	test   %al,%al
    77b7:	je     77e5 <clRawRenderMesh+0xa5>
    77b9:	mov    0xc(%edi),%edx
    77bc:	cmp    $0xffffffff,%edx
    77bf:	je     77d4 <clRawRenderMesh+0x94>
    77c1:	mov    (%edi),%eax
    77c3:	sub    $0xc,%esp
    77c6:	mov    0xc(%eax),%esi
    77c9:	push   (%esi,%edx,4)
    77cc:	call   2978 <clLoadTexture@plt>
    77d1:	add    $0x10,%esp
    77d4:	sub    $0xc,%esp
    77d7:	push   $0x40
    77d9:	call   25b8 <clIsEnabled@plt>
    77de:	add    $0x10,%esp
    77e1:	test   %al,%al
    77e3:	jne    7840 <clRawRenderMesh+0x100>
    77e5:	mov    0x2c(%edi),%eax
    77e8:	xor    %esi,%esi
    77ea:	test   %eax,%eax
    77ec:	jne    77fc <clRawRenderMesh+0xbc>
    77ee:	call   2618 <glPopAttrib@plt>
    77f3:	lea    -0xc(%ebp),%esp
    77f6:	pop    %ebx
    77f7:	pop    %esi
    77f8:	pop    %edi
    77f9:	leave
    77fa:	ret
    77fb:	nop
    77fc:	mov    0x30(%edi),%edx
    77ff:	mov    (%edx,%esi,4),%ecx
    7802:	push   0x8(%ecx)
    7805:	push   $0x1405
    780a:	push   0x4(%ecx)
    780d:	push   (%ecx)
    780f:	inc    %esi
    7810:	call   2588 <glDrawElements@plt>
    7815:	add    $0x10,%esp
    7818:	cmp    %esi,0x2c(%edi)
    781b:	jbe    77ee <clRawRenderMesh+0xae>
    781d:	mov    0x30(%edi),%edx
    7820:	mov    (%edx,%esi,4),%ecx
    7823:	push   0x8(%ecx)
    7826:	push   $0x1405
    782b:	push   0x4(%ecx)
    782e:	push   (%ecx)
    7830:	inc    %esi
    7831:	call   2588 <glDrawElements@plt>
    7836:	add    $0x10,%esp
    7839:	cmp    %esi,0x2c(%edi)
    783c:	ja     77fc <clRawRenderMesh+0xbc>
    783e:	jmp    77ee <clRawRenderMesh+0xae>
    7840:	xor    %edx,%edx
    7842:	push   %eax
    7843:	push   %edx
    7844:	mov    0x10(%edi),%ecx
    7847:	push   %ecx
    7848:	fildll (%esp)
    784b:	add    $0x4,%esp
    784e:	fstps  (%esp)
    7851:	push   $0x2200
    7856:	push   $0x2300
    785b:	call   2b48 <glTexEnvf@plt>
    7860:	add    $0x10,%esp
    7863:	jmp    77e5 <clRawRenderMesh+0xa5>
    7865:	sub    $0xc,%esp
    7868:	push   %eax
    7869:	call   2928 <glColor4fv@plt>
    786e:	add    $0x10,%esp
    7871:	jmp    777c <clRawRenderMesh+0x3c>
    7876:	mov    %esi,%esi

00007878 <clUpdateMesh>:
    7878:	push   %ebp
    7879:	mov    %esp,%ebp
    787b:	push   %esi
    787c:	push   %ebx
    787d:	sub    $0xc,%esp
    7880:	call   7885 <clUpdateMesh+0xd>
    7885:	pop    %ebx
    7886:	add    $0x24cb,%ebx
    788c:	mov    0x8(%ebp),%esi
    788f:	push   $0x1000
    7894:	call   25b8 <clIsEnabled@plt>
    7899:	add    $0x10,%esp
    789c:	test   %al,%al
    789e:	je     78f8 <clUpdateMesh+0x80>
    78a0:	mov    0x34(%esi),%ecx
    78a3:	test   %ecx,%ecx
    78a5:	je     78e4 <clUpdateMesh+0x6c>
    78a7:	sub    $0xc,%esp
    78aa:	push   $0x2
    78ac:	call   26d8 <glPushClientAttrib@plt>
    78b1:	mov    %esi,%eax
    78b3:	call   70d4 <clRawSetupMesh>
    78b8:	pop    %eax
    78b9:	pop    %edx
    78ba:	push   $0x1300
    78bf:	push   0x34(%esi)
    78c2:	call   2858 <glNewList@plt>
    78c7:	mov    %esi,%eax
    78c9:	call   7740 <clRawRenderMesh>
    78ce:	call   2b08 <glEndList@plt>
    78d3:	call   2628 <glPopClientAttrib@plt>
    78d8:	add    $0x10,%esp
    78db:	lea    -0x8(%ebp),%esp
    78de:	pop    %ebx
    78df:	pop    %esi
    78e0:	leave
    78e1:	ret
    78e2:	mov    %esi,%esi
    78e4:	sub    $0xc,%esp
    78e7:	push   $0x1
    78e9:	call   29c8 <glGenLists@plt>
    78ee:	add    $0x10,%esp
    78f1:	mov    %eax,0x34(%esi)
    78f4:	jmp    78a7 <clUpdateMesh+0x2f>
    78f6:	mov    %esi,%esi
    78f8:	sub    $0x8,%esp
    78fb:	push   $0x1
    78fd:	push   0x34(%esi)
    7900:	call   2d28 <glDeleteLists@plt>
    7905:	movl   $0x0,0x34(%esi)
    790c:	add    $0x10,%esp
    790f:	lea    -0x8(%ebp),%esp
    7912:	pop    %ebx
    7913:	pop    %esi
    7914:	leave
    7915:	ret
    7916:	mov    %esi,%esi

00007918 <clUpdateModel>:
    7918:	push   %ebp
    7919:	mov    %esp,%ebp
    791b:	push   %edi
    791c:	push   %esi
    791d:	push   %ebx
    791e:	sub    $0xc,%esp
    7921:	mov    0x8(%ebp),%edi
    7924:	mov    0x4(%edi),%eax
    7927:	call   792c <clUpdateModel+0x14>
    792c:	pop    %ebx
    792d:	add    $0x2424,%ebx
    7933:	xor    %esi,%esi
    7935:	test   %eax,%eax
    7937:	jne    7944 <clUpdateModel+0x2c>
    7939:	lea    -0xc(%ebp),%esp
    793c:	pop    %ebx
    793d:	pop    %esi
    793e:	pop    %edi
    793f:	leave
    7940:	ret
    7941:	lea    0x0(%esi),%esi
    7944:	sub    $0xc,%esp
    7947:	mov    0x8(%edi),%edx
    794a:	push   (%edx,%esi,4)
    794d:	inc    %esi
    794e:	call   2c48 <clUpdateMesh@plt>
    7953:	add    $0x10,%esp
    7956:	cmp    %esi,0x4(%edi)
    7959:	jbe    7939 <clUpdateModel+0x21>
    795b:	sub    $0xc,%esp
    795e:	mov    0x8(%edi),%edx
    7961:	push   (%edx,%esi,4)
    7964:	inc    %esi
    7965:	call   2c48 <clUpdateMesh@plt>
    796a:	add    $0x10,%esp
    796d:	cmp    %esi,0x4(%edi)
    7970:	ja     7944 <clUpdateModel+0x2c>
    7972:	jmp    7939 <clUpdateModel+0x21>

00007974 <clUpdateContext>:
    7974:	push   %ebp
    7975:	mov    %esp,%ebp
    7977:	push   %edi
    7978:	push   %esi
    7979:	push   %ebx
    797a:	sub    $0xc,%esp
    797d:	mov    0x8(%ebp),%edi
    7980:	mov    (%edi),%eax
    7982:	call   7987 <clUpdateContext+0x13>
    7987:	pop    %ebx
    7988:	add    $0x23c9,%ebx
    798e:	xor    %esi,%esi
    7990:	test   %eax,%eax
    7992:	jne    79bc <clUpdateContext+0x48>
    7994:	mov    0x8(%edi),%ecx
    7997:	xor    %esi,%esi
    7999:	test   %ecx,%ecx
    799b:	jne    79ec <clUpdateContext+0x78>
    799d:	mov    0x10(%edi),%edx
    79a0:	xor    %esi,%esi
    79a2:	test   %edx,%edx
    79a4:	jne    7a1c <clUpdateContext+0xa8>
    79a6:	mov    0x18(%edi),%eax
    79a9:	xor    %esi,%esi
    79ab:	test   %eax,%eax
    79ad:	jne    7a54 <clUpdateContext+0xe0>
    79b3:	lea    -0xc(%ebp),%esp
    79b6:	pop    %ebx
    79b7:	pop    %esi
    79b8:	pop    %edi
    79b9:	leave
    79ba:	ret
    79bb:	nop
    79bc:	sub    $0xc,%esp
    79bf:	mov    0x4(%edi),%edx
    79c2:	push   (%edx,%esi,4)
    79c5:	inc    %esi
    79c6:	call   2c78 <clUpdateMaterial@plt>
    79cb:	add    $0x10,%esp
    79ce:	cmp    %esi,(%edi)
    79d0:	jbe    7994 <clUpdateContext+0x20>
    79d2:	sub    $0xc,%esp
    79d5:	mov    0x4(%edi),%edx
    79d8:	push   (%edx,%esi,4)
    79db:	inc    %esi
    79dc:	call   2c78 <clUpdateMaterial@plt>
    79e1:	add    $0x10,%esp
    79e4:	cmp    %esi,(%edi)
    79e6:	ja     79bc <clUpdateContext+0x48>
    79e8:	jmp    7994 <clUpdateContext+0x20>
    79ea:	mov    %esi,%esi
    79ec:	sub    $0xc,%esp
    79ef:	mov    0xc(%edi),%eax
    79f2:	push   (%eax,%esi,4)
    79f5:	inc    %esi
    79f6:	call   27a8 <clUpdateTexture@plt>
    79fb:	add    $0x10,%esp
    79fe:	cmp    %esi,0x8(%edi)
    7a01:	jbe    799d <clUpdateContext+0x29>
    7a03:	sub    $0xc,%esp
    7a06:	mov    0xc(%edi),%eax
    7a09:	push   (%eax,%esi,4)
    7a0c:	inc    %esi
    7a0d:	call   27a8 <clUpdateTexture@plt>
    7a12:	add    $0x10,%esp
    7a15:	cmp    %esi,0x8(%edi)
    7a18:	ja     79ec <clUpdateContext+0x78>
    7a1a:	jmp    799d <clUpdateContext+0x29>
    7a1c:	sub    $0xc,%esp
    7a1f:	mov    0x14(%edi),%ecx
    7a22:	push   (%ecx,%esi,4)
    7a25:	inc    %esi
    7a26:	call   25a8 <clUpdateLight@plt>
    7a2b:	add    $0x10,%esp
    7a2e:	cmp    %esi,0x10(%edi)
    7a31:	jbe    79a6 <clUpdateContext+0x32>
    7a37:	sub    $0xc,%esp
    7a3a:	mov    0x14(%edi),%ecx
    7a3d:	push   (%ecx,%esi,4)
    7a40:	inc    %esi
    7a41:	call   25a8 <clUpdateLight@plt>
    7a46:	add    $0x10,%esp
    7a49:	cmp    %esi,0x10(%edi)
    7a4c:	ja     7a1c <clUpdateContext+0xa8>
    7a4e:	jmp    79a6 <clUpdateContext+0x32>
    7a53:	nop
    7a54:	sub    $0xc,%esp
    7a57:	mov    0x1c(%edi),%edx
    7a5a:	push   (%edx,%esi,4)
    7a5d:	inc    %esi
    7a5e:	call   27c8 <clUpdateModel@plt>
    7a63:	add    $0x10,%esp
    7a66:	cmp    %esi,0x18(%edi)
    7a69:	jbe    79b3 <clUpdateContext+0x3f>
    7a6f:	sub    $0xc,%esp
    7a72:	mov    0x1c(%edi),%edx
    7a75:	push   (%edx,%esi,4)
    7a78:	inc    %esi
    7a79:	call   27c8 <clUpdateModel@plt>
    7a7e:	add    $0x10,%esp
    7a81:	cmp    %esi,0x18(%edi)
    7a84:	ja     7a54 <clUpdateContext+0xe0>
    7a86:	jmp    79b3 <clUpdateContext+0x3f>
    7a8b:	nop

00007a8c <clLoadLight>:
    7a8c:	push   %ebp
    7a8d:	mov    %esp,%ebp
    7a8f:	push   %ebx
    7a90:	push   %eax
    7a91:	mov    0x8(%ebp),%eax
    7a94:	mov    0x64(%eax),%edx
    7a97:	call   7a9c <clLoadLight+0x10>
    7a9c:	pop    %ebx
    7a9d:	add    $0x22b4,%ebx
    7aa3:	test   %edx,%edx
    7aa5:	jne    7ab0 <clLoadLight+0x24>
    7aa7:	mov    -0x4(%ebp),%ebx
    7aaa:	leave
    7aab:	jmp    6ffc <clRawLoadLight>
    7ab0:	sub    $0xc,%esp
    7ab3:	push   %edx
    7ab4:	call   29e8 <glCallList@plt>
    7ab9:	add    $0x10,%esp
    7abc:	mov    -0x4(%ebp),%ebx
    7abf:	leave
    7ac0:	ret
    7ac1:	lea    0x0(%esi),%esi

00007ac4 <clRenderMesh>:
    7ac4:	push   %ebp
    7ac5:	mov    %esp,%ebp
    7ac7:	push   %esi
    7ac8:	push   %ebx
    7ac9:	mov    0x8(%ebp),%esi
    7acc:	mov    0x34(%esi),%eax
    7acf:	call   7ad4 <clRenderMesh+0x10>
    7ad4:	pop    %ebx
    7ad5:	add    $0x227c,%ebx
    7adb:	test   %eax,%eax
    7add:	je     7af4 <clRenderMesh+0x30>
    7adf:	sub    $0xc,%esp
    7ae2:	push   %eax
    7ae3:	call   29e8 <glCallList@plt>
    7ae8:	add    $0x10,%esp
    7aeb:	lea    -0x8(%ebp),%esp
    7aee:	pop    %ebx
    7aef:	pop    %esi
    7af0:	leave
    7af1:	ret
    7af2:	mov    %esi,%esi
    7af4:	sub    $0xc,%esp
    7af7:	push   $0x2
    7af9:	call   26d8 <glPushClientAttrib@plt>
    7afe:	mov    %esi,%eax
    7b00:	call   70d4 <clRawSetupMesh>
    7b05:	mov    %esi,%eax
    7b07:	call   7740 <clRawRenderMesh>
    7b0c:	call   2628 <glPopClientAttrib@plt>
    7b11:	add    $0x10,%esp
    7b14:	lea    -0x8(%ebp),%esp
    7b17:	pop    %ebx
    7b18:	pop    %esi
    7b19:	leave
    7b1a:	ret
    7b1b:	nop

00007b1c <clRenderMeshVisible>:
    7b1c:	push   %ebp
    7b1d:	mov    %esp,%ebp
    7b1f:	push   %edi
    7b20:	push   %esi
    7b21:	push   %ebx
    7b22:	sub    $0x28,%esp
    7b25:	push   $0x2
    7b27:	call   7b2c <clRenderMeshVisible+0x10>
    7b2c:	pop    %ebx
    7b2d:	add    $0x2224,%ebx
    7b33:	call   26d8 <glPushClientAttrib@plt>
    7b38:	mov    0x8(%ebp),%eax
    7b3b:	call   70d4 <clRawSetupMesh>
    7b40:	movl   $0x1,(%esp)
    7b47:	call   2a18 <glPushAttrib@plt>
    7b4c:	movl   $0x8,(%esp)
    7b53:	call   25b8 <clIsEnabled@plt>
    7b58:	add    $0x10,%esp
    7b5b:	test   %al,%al
    7b5d:	je     7b6d <clRenderMeshVisible+0x51>
    7b5f:	mov    0x8(%ebp),%edx
    7b62:	mov    0x4(%edx),%eax
    7b65:	test   %eax,%eax
    7b67:	jne    7cef <.L164+0x2c>
    7b6d:	sub    $0xc,%esp
    7b70:	push   $0x10
    7b72:	call   25b8 <clIsEnabled@plt>
    7b77:	add    $0x10,%esp
    7b7a:	test   %al,%al
    7b7c:	je     7b9c <clRenderMeshVisible+0x80>
    7b7e:	mov    0x8(%ebp),%ecx
    7b81:	mov    0x8(%ecx),%edx
    7b84:	cmp    $0xffffffff,%edx
    7b87:	je     7b9c <clRenderMeshVisible+0x80>
    7b89:	mov    (%ecx),%esi
    7b8b:	sub    $0xc,%esp
    7b8e:	mov    0x4(%esi),%eax
    7b91:	push   (%eax,%edx,4)
    7b94:	call   2a48 <clLoadMaterial@plt>
    7b99:	add    $0x10,%esp
    7b9c:	sub    $0xc,%esp
    7b9f:	push   $0x20
    7ba1:	call   25b8 <clIsEnabled@plt>
    7ba6:	add    $0x10,%esp
    7ba9:	test   %al,%al
    7bab:	je     7be0 <clRenderMeshVisible+0xc4>
    7bad:	mov    0x8(%ebp),%eax
    7bb0:	mov    0xc(%eax),%edx
    7bb3:	cmp    $0xffffffff,%edx
    7bb6:	je     7bcb <clRenderMeshVisible+0xaf>
    7bb8:	mov    (%eax),%edi
    7bba:	sub    $0xc,%esp
    7bbd:	mov    0xc(%edi),%ecx
    7bc0:	push   (%ecx,%edx,4)
    7bc3:	call   2978 <clLoadTexture@plt>
    7bc8:	add    $0x10,%esp
    7bcb:	sub    $0xc,%esp
    7bce:	push   $0x40
    7bd0:	call   25b8 <clIsEnabled@plt>
    7bd5:	add    $0x10,%esp
    7bd8:	test   %al,%al
    7bda:	jne    7d00 <.L164+0x3d>
    7be0:	mov    0x8(%ebp),%edi
    7be3:	mov    0x2c(%edi),%ecx
    7be6:	cmp    $0x0,%ecx
    7be9:	movl   $0x0,-0x1c(%ebp)
    7bf0:	movl   $0x0,-0x20(%ebp)
    7bf7:	jbe    7c44 <clRenderMeshVisible+0x128>
    7bf9:	lea    0x0(%esi),%esi
    7bfc:	mov    0x8(%ebp),%edi
    7bff:	mov    0x30(%edi),%esi
    7c02:	mov    -0x1c(%ebp),%edx
    7c05:	mov    (%esi,%edx,4),%eax
    7c08:	mov    %eax,-0x10(%ebp)
    7c0b:	mov    0xc(%ebp),%edi
    7c0e:	mov    0x8(%eax),%esi
    7c11:	mov    (%edi,%edx,4),%eax
    7c14:	mov    -0x10(%ebp),%edx
    7c17:	mov    %eax,-0x14(%ebp)
    7c1a:	mov    (%edx),%eax
    7c1c:	cmp    $0x8,%eax
    7c1f:	ja     7c2c <clRenderMeshVisible+0x110>
    7c21:	mov    -0x110c(%ebx,%eax,4),%edx
    7c28:	add    %ebx,%edx
    7c2a:	jmp    *%edx
    7c2c:	mov    -0x14(%ebp),%eax
    7c2f:	mov    -0x20(%ebp),%edi
    7c32:	cmpb   $0x0,(%eax,%edi,1)
    7c36:	jne    7ccc <.L164+0x9>
    7c3c:	incl   -0x1c(%ebp)
    7c3f:	cmp    -0x1c(%ebp),%ecx
    7c42:	ja     7bfc <clRenderMeshVisible+0xe0>
    7c44:	call   2618 <glPopAttrib@plt>
    7c49:	call   2628 <glPopClientAttrib@plt>
    7c4e:	lea    -0xc(%ebp),%esp
    7c51:	pop    %ebx
    7c52:	pop    %esi
    7c53:	pop    %edi
    7c54:	leave
    7c55:	ret

00007c56 <.L171>:
    7c56:	movl   $0x1,-0x18(%ebp)
    7c5d:	mov    -0x10(%ebp),%edx
    7c60:	mov    0x4(%edx),%eax
    7c63:	xor    %edx,%edx
    7c65:	divl   -0x18(%ebp)
    7c68:	movl   $0x0,-0x20(%ebp)
    7c6f:	cmp    %eax,-0x20(%ebp)
    7c72:	mov    %eax,-0x24(%ebp)
    7c75:	jae    7c3c <clRenderMeshVisible+0x120>
    7c77:	mov    -0x18(%ebp),%edi
    7c7a:	shl    $0x2,%edi
    7c7d:	jmp    7c8d <.L171+0x37>
    7c7f:	nop
    7c80:	incl   -0x20(%ebp)
    7c83:	mov    -0x24(%ebp),%eax
    7c86:	add    %edi,%esi
    7c88:	cmp    %eax,-0x20(%ebp)
    7c8b:	jae    7ce4 <.L164+0x21>
    7c8d:	mov    -0x14(%ebp),%ecx
    7c90:	mov    -0x20(%ebp),%eax
    7c93:	cmpb   $0x0,(%ecx,%eax,1)
    7c97:	je     7c80 <.L171+0x2a>
    7c99:	push   %esi
    7c9a:	push   $0x1405
    7c9f:	push   -0x18(%ebp)
    7ca2:	mov    -0x10(%ebp),%edx
    7ca5:	push   (%edx)
    7ca7:	call   2588 <glDrawElements@plt>
    7cac:	add    $0x10,%esp
    7caf:	jmp    7c80 <.L171+0x2a>

00007cb1 <.L170>:
    7cb1:	movl   $0x4,-0x18(%ebp)
    7cb8:	jmp    7c5d <.L171+0x7>

00007cba <.L167>:
    7cba:	movl   $0x3,-0x18(%ebp)
    7cc1:	jmp    7c5d <.L171+0x7>

00007cc3 <.L164>:
    7cc3:	movl   $0x2,-0x18(%ebp)
    7cca:	jmp    7c5d <.L171+0x7>
    7ccc:	push   %esi
    7ccd:	push   $0x1405
    7cd2:	mov    -0x10(%ebp),%ecx
    7cd5:	push   0x4(%ecx)
    7cd8:	push   (%ecx)
    7cda:	call   2588 <glDrawElements@plt>
    7cdf:	add    $0x10,%esp
    7ce2:	mov    %esi,%esi
    7ce4:	mov    0x8(%ebp),%esi
    7ce7:	mov    0x2c(%esi),%ecx
    7cea:	jmp    7c3c <clRenderMeshVisible+0x120>
    7cef:	sub    $0xc,%esp
    7cf2:	push   %eax
    7cf3:	call   2928 <glColor4fv@plt>
    7cf8:	add    $0x10,%esp
    7cfb:	jmp    7b6d <clRenderMeshVisible+0x51>
    7d00:	mov    0x8(%ebp),%ecx
    7d03:	push   %edx
    7d04:	xor    %edx,%edx
    7d06:	mov    0x10(%ecx),%eax
    7d09:	push   %edx
    7d0a:	push   %eax
    7d0b:	fildll (%esp)
    7d0e:	add    $0x4,%esp
    7d11:	fstps  (%esp)
    7d14:	push   $0x2200
    7d19:	push   $0x2300
    7d1e:	call   2b48 <glTexEnvf@plt>
    7d23:	add    $0x10,%esp
    7d26:	jmp    7be0 <clRenderMeshVisible+0xc4>
    7d2b:	nop

00007d2c <clRenderModel>:
    7d2c:	push   %ebp
    7d2d:	mov    %esp,%ebp
    7d2f:	push   %edi
    7d30:	push   %esi
    7d31:	push   %ebx
    7d32:	sub    $0xc,%esp
    7d35:	mov    0x8(%ebp),%edi
    7d38:	mov    0x4(%edi),%ecx
    7d3b:	call   7d40 <clRenderModel+0x14>
    7d40:	pop    %ebx
    7d41:	add    $0x2010,%ebx
    7d47:	xor    %esi,%esi
    7d49:	test   %ecx,%ecx
    7d4b:	jne    7d58 <clRenderModel+0x2c>
    7d4d:	lea    -0xc(%ebp),%esp
    7d50:	pop    %ebx
    7d51:	pop    %esi
    7d52:	pop    %edi
    7d53:	leave
    7d54:	ret
    7d55:	lea    0x0(%esi),%esi
    7d58:	sub    $0xc,%esp
    7d5b:	mov    0x8(%edi),%eax
    7d5e:	push   (%eax,%esi,4)
    7d61:	inc    %esi
    7d62:	call   2658 <clRenderMesh@plt>
    7d67:	add    $0x10,%esp
    7d6a:	cmp    %esi,0x4(%edi)
    7d6d:	jbe    7d4d <clRenderModel+0x21>
    7d6f:	sub    $0xc,%esp
    7d72:	mov    0x8(%edi),%eax
    7d75:	push   (%eax,%esi,4)
    7d78:	inc    %esi
    7d79:	call   2658 <clRenderMesh@plt>
    7d7e:	add    $0x10,%esp
    7d81:	cmp    %esi,0x4(%edi)
    7d84:	ja     7d58 <clRenderModel+0x2c>
    7d86:	jmp    7d4d <clRenderModel+0x21>

00007d88 <clEnable>:
    7d88:	push   %ebp
    7d89:	call   7d8e <clEnable+0x6>
    7d8e:	pop    %ecx
    7d8f:	add    $0x1fc2,%ecx
    7d95:	mov    0x210(%ecx),%eax
    7d9b:	mov    %esp,%ebp
    7d9d:	or     0x8(%ebp),%eax
    7da0:	mov    %eax,0x210(%ecx)
    7da6:	leave
    7da7:	ret

00007da8 <clDisable>:
    7da8:	push   %ebp
    7da9:	mov    %esp,%ebp
    7dab:	mov    0x8(%ebp),%eax
    7dae:	call   7db3 <clDisable+0xb>
    7db3:	pop    %ecx
    7db4:	add    $0x1f9d,%ecx
    7dba:	not    %eax
    7dbc:	and    %eax,0x210(%ecx)
    7dc2:	leave
    7dc3:	ret

00007dc4 <clIsEnabled>:
    7dc4:	push   %ebp
    7dc5:	call   7dca <clIsEnabled+0x6>
    7dca:	pop    %ecx
    7dcb:	add    $0x1f86,%ecx
    7dd1:	mov    %esp,%ebp
    7dd3:	mov    0x210(%ecx),%edx
    7dd9:	test   %edx,0x8(%ebp)
    7ddc:	setne  %al
    7ddf:	movzbl %al,%eax
    7de2:	leave
    7de3:	ret

00007de4 <clWriteColour>:
    7de4:	push   %ebp
    7de5:	mov    %esp,%ebp
    7de7:	push   %ebx
    7de8:	push   %eax
    7de9:	mov    0x8(%ebp),%edx
    7dec:	call   7df1 <clWriteColour+0xd>
    7df1:	pop    %ebx
    7df2:	add    $0x1f5f,%ebx
    7df8:	xor    %eax,%eax
    7dfa:	test   %edx,%edx
    7dfc:	je     7e1a <clWriteColour+0x36>
    7dfe:	push   0xc(%ebp)
    7e01:	push   $0x1
    7e03:	push   $0x10
    7e05:	push   %edx
    7e06:	call   2cd8 <fwrite@plt>
    7e0b:	shl    $0x4,%eax
    7e0e:	add    $0x10,%esp
    7e11:	cmp    $0xf,%eax
    7e14:	seta   %al
    7e17:	movzbl %al,%eax
    7e1a:	mov    -0x4(%ebp),%ebx
    7e1d:	leave
    7e1e:	ret
    7e1f:	nop

00007e20 <clWriteVertex>:
    7e20:	push   %ebp
    7e21:	mov    %esp,%ebp
    7e23:	push   %ebx
    7e24:	push   %edx
    7e25:	mov    0x8(%ebp),%edx
    7e28:	call   7e2d <clWriteVertex+0xd>
    7e2d:	pop    %ebx
    7e2e:	add    $0x1f23,%ebx
    7e34:	xor    %eax,%eax
    7e36:	test   %edx,%edx
    7e38:	je     7e59 <clWriteVertex+0x39>
    7e3a:	push   0xc(%ebp)
    7e3d:	push   $0x1
    7e3f:	push   $0xc
    7e41:	push   %edx
    7e42:	call   2cd8 <fwrite@plt>
    7e47:	lea    (%eax,%eax,2),%edx
    7e4a:	shl    $0x2,%edx
    7e4d:	add    $0x10,%esp
    7e50:	cmp    $0xb,%edx
    7e53:	seta   %al
    7e56:	movzbl %al,%eax
    7e59:	mov    -0x4(%ebp),%ebx
    7e5c:	leave
    7e5d:	ret
    7e5e:	mov    %esi,%esi

00007e60 <clWriteNormal>:
    7e60:	push   %ebp
    7e61:	mov    %esp,%ebp
    7e63:	push   %ebx
    7e64:	push   %ecx
    7e65:	mov    0x8(%ebp),%edx
    7e68:	call   7e6d <clWriteNormal+0xd>
    7e6d:	pop    %ebx
    7e6e:	add    $0x1ee3,%ebx
    7e74:	xor    %eax,%eax
    7e76:	test   %edx,%edx
    7e78:	je     7e99 <clWriteNormal+0x39>
    7e7a:	push   0xc(%ebp)
    7e7d:	push   $0x1
    7e7f:	push   $0xc
    7e81:	push   %edx
    7e82:	call   2cd8 <fwrite@plt>
    7e87:	lea    (%eax,%eax,2),%edx
    7e8a:	shl    $0x2,%edx
    7e8d:	add    $0x10,%esp
    7e90:	cmp    $0xb,%edx
    7e93:	seta   %al
    7e96:	movzbl %al,%eax
    7e99:	mov    -0x4(%ebp),%ebx
    7e9c:	leave
    7e9d:	ret
    7e9e:	mov    %esi,%esi

00007ea0 <clWriteTexCoord>:
    7ea0:	push   %ebp
    7ea1:	mov    %esp,%ebp
    7ea3:	push   %ebx
    7ea4:	push   %eax
    7ea5:	mov    0x8(%ebp),%edx
    7ea8:	call   7ead <clWriteTexCoord+0xd>
    7ead:	pop    %ebx
    7eae:	add    $0x1ea3,%ebx
    7eb4:	xor    %eax,%eax
    7eb6:	test   %edx,%edx
    7eb8:	je     7ed6 <clWriteTexCoord+0x36>
    7eba:	push   0xc(%ebp)
    7ebd:	push   $0x1
    7ebf:	push   $0x8
    7ec1:	push   %edx
    7ec2:	call   2cd8 <fwrite@plt>
    7ec7:	shl    $0x3,%eax
    7eca:	add    $0x10,%esp
    7ecd:	cmp    $0x7,%eax
    7ed0:	seta   %al
    7ed3:	movzbl %al,%eax
    7ed6:	mov    -0x4(%ebp),%ebx
    7ed9:	leave
    7eda:	ret
    7edb:	nop

00007edc <clWriteEdgeFlag>:
    7edc:	push   %ebp
    7edd:	mov    %esp,%ebp
    7edf:	push   %ebx
    7ee0:	push   %eax
    7ee1:	mov    0x8(%ebp),%edx
    7ee4:	call   7ee9 <clWriteEdgeFlag+0xd>
    7ee9:	pop    %ebx
    7eea:	add    $0x1e67,%ebx
    7ef0:	xor    %eax,%eax
    7ef2:	test   %edx,%edx
    7ef4:	je     7f0e <clWriteEdgeFlag+0x32>
    7ef6:	push   0xc(%ebp)
    7ef9:	push   $0x1
    7efb:	push   $0x1
    7efd:	push   %edx
    7efe:	call   2cd8 <fwrite@plt>
    7f03:	add    $0x10,%esp
    7f06:	test   %eax,%eax
    7f08:	setne  %al
    7f0b:	movzbl %al,%eax
    7f0e:	mov    -0x4(%ebp),%ebx
    7f11:	leave
    7f12:	ret
    7f13:	nop

00007f14 <clWriteMatrix>:
    7f14:	push   %ebp
    7f15:	mov    %esp,%ebp
    7f17:	push   %ebx
    7f18:	push   %eax
    7f19:	mov    0x8(%ebp),%edx
    7f1c:	call   7f21 <clWriteMatrix+0xd>
    7f21:	pop    %ebx
    7f22:	add    $0x1e2f,%ebx
    7f28:	xor    %eax,%eax
    7f2a:	test   %edx,%edx
    7f2c:	je     7f4a <clWriteMatrix+0x36>
    7f2e:	push   0xc(%ebp)
    7f31:	push   $0x1
    7f33:	push   $0x40
    7f35:	push   %edx
    7f36:	call   2cd8 <fwrite@plt>
    7f3b:	shl    $0x6,%eax
    7f3e:	add    $0x10,%esp
    7f41:	cmp    $0x3f,%eax
    7f44:	seta   %al
    7f47:	movzbl %al,%eax
    7f4a:	mov    -0x4(%ebp),%ebx
    7f4d:	leave
    7f4e:	ret
    7f4f:	nop

00007f50 <clWriteImage>:
    7f50:	push   %ebp
    7f51:	mov    %esp,%ebp
    7f53:	push   %edi
    7f54:	push   %esi
    7f55:	push   %ebx
    7f56:	sub    $0xc,%esp
    7f59:	mov    0x8(%ebp),%edi
    7f5c:	call   7f61 <clWriteImage+0x11>
    7f61:	pop    %ebx
    7f62:	add    $0x1def,%ebx
    7f68:	xor    %edx,%edx
    7f6a:	test   %edi,%edi
    7f6c:	mov    0xc(%ebp),%esi
    7f6f:	je     7f8c <clWriteImage+0x3c>
    7f71:	push   %esi
    7f72:	push   $0x1
    7f74:	push   $0x14
    7f76:	push   %edi
    7f77:	call   2cd8 <fwrite@plt>
    7f7c:	lea    (%eax,%eax,4),%eax
    7f7f:	shl    $0x2,%eax
    7f82:	add    $0x10,%esp
    7f85:	xor    %edx,%edx
    7f87:	cmp    $0x13,%eax
    7f8a:	ja     7f98 <clWriteImage+0x48>
    7f8c:	lea    -0xc(%ebp),%esp
    7f8f:	pop    %ebx
    7f90:	pop    %esi
    7f91:	mov    %edx,%eax
    7f93:	pop    %edi
    7f94:	leave
    7f95:	ret
    7f96:	mov    %esi,%esi
    7f98:	push   %esi
    7f99:	push   $0x1
    7f9b:	push   %esi
    7f9c:	push   %edi
    7f9d:	call   2c88 <clImageDataSize@plt>
    7fa2:	pop    %edx
    7fa3:	pop    %ecx
    7fa4:	push   %eax
    7fa5:	push   0x10(%edi)
    7fa8:	call   2cd8 <fwrite@plt>
    7fad:	mov    %edi,(%esp)
    7fb0:	mov    %eax,%esi
    7fb2:	call   2c88 <clImageDataSize@plt>
    7fb7:	mov    %edi,(%esp)
    7fba:	imul   %eax,%esi
    7fbd:	call   2c88 <clImageDataSize@plt>
    7fc2:	add    $0x10,%esp
    7fc5:	xor    %edx,%edx
    7fc7:	cmp    %eax,%esi
    7fc9:	setae  %dl
    7fcc:	lea    -0xc(%ebp),%esp
    7fcf:	pop    %ebx
    7fd0:	pop    %esi
    7fd1:	mov    %edx,%eax
    7fd3:	pop    %edi
    7fd4:	leave
    7fd5:	ret
    7fd6:	mov    %esi,%esi

00007fd8 <clWriteLight>:
    7fd8:	push   %ebp
    7fd9:	mov    %esp,%ebp
    7fdb:	push   %ebx
    7fdc:	push   %eax
    7fdd:	mov    0x8(%ebp),%edx
    7fe0:	call   7fe5 <clWriteLight+0xd>
    7fe5:	pop    %ebx
    7fe6:	add    $0x1d6b,%ebx
    7fec:	xor    %eax,%eax
    7fee:	test   %edx,%edx
    7ff0:	je     8013 <clWriteLight+0x3b>
    7ff2:	push   0xc(%ebp)
    7ff5:	push   $0x1
    7ff7:	push   $0x68
    7ff9:	push   %edx
    7ffa:	call   2cd8 <fwrite@plt>
    7fff:	lea    (%eax,%eax,2),%ecx
    8002:	lea    (%eax,%ecx,4),%edx
    8005:	shl    $0x3,%edx
    8008:	xor    %eax,%eax
    800a:	add    $0x10,%esp
    800d:	cmp    $0x67,%edx
    8010:	seta   %al
    8013:	mov    -0x4(%ebp),%ebx
    8016:	leave
    8017:	ret

00008018 <clWriteMaterial>:
    8018:	push   %ebp
    8019:	mov    %esp,%ebp
    801b:	push   %ebx
    801c:	push   %eax
    801d:	mov    0x8(%ebp),%edx
    8020:	call   8025 <clWriteMaterial+0xd>
    8025:	pop    %ebx
    8026:	add    $0x1d2b,%ebx
    802c:	xor    %eax,%eax
    802e:	test   %edx,%edx
    8030:	je     8053 <clWriteMaterial+0x3b>
    8032:	push   0xc(%ebp)
    8035:	push   $0x1
    8037:	push   $0x4c
    8039:	push   %edx
    803a:	call   2cd8 <fwrite@plt>
    803f:	lea    (%eax,%eax,8),%ecx
    8042:	lea    (%eax,%ecx,2),%edx
    8045:	shl    $0x2,%edx
    8048:	xor    %eax,%eax
    804a:	add    $0x10,%esp
    804d:	cmp    $0x4b,%edx
    8050:	seta   %al
    8053:	mov    -0x4(%ebp),%ebx
    8056:	leave
    8057:	ret

00008058 <clWriteTexture>:
    8058:	push   %ebp
    8059:	mov    %esp,%ebp
    805b:	push   %edi
    805c:	push   %esi
    805d:	push   %ebx
    805e:	sub    $0xc,%esp
    8061:	mov    0x8(%ebp),%edi
    8064:	call   8069 <clWriteTexture+0x11>
    8069:	pop    %ebx
    806a:	add    $0x1ce7,%ebx
    8070:	xor    %edx,%edx
    8072:	test   %edi,%edi
    8074:	mov    0xc(%ebp),%esi
    8077:	je     8094 <clWriteTexture+0x3c>
    8079:	push   %esi
    807a:	push   $0x1
    807c:	push   $0x28
    807e:	push   %edi
    807f:	call   2cd8 <fwrite@plt>
    8084:	lea    (%eax,%eax,4),%eax
    8087:	shl    $0x3,%eax
    808a:	add    $0x10,%esp
    808d:	xor    %edx,%edx
    808f:	cmp    $0x27,%eax
    8092:	ja     80a0 <clWriteTexture+0x48>
    8094:	lea    -0xc(%ebp),%esp
    8097:	pop    %ebx
    8098:	pop    %esi
    8099:	mov    %edx,%eax
    809b:	pop    %edi
    809c:	leave
    809d:	ret
    809e:	mov    %esi,%esi
    80a0:	push   %esi
    80a1:	push   $0x1
    80a3:	push   %esi
    80a4:	push   %edi
    80a5:	call   2c88 <clImageDataSize@plt>
    80aa:	pop    %edx
    80ab:	pop    %ecx
    80ac:	push   %eax
    80ad:	push   0x10(%edi)
    80b0:	call   2cd8 <fwrite@plt>
    80b5:	mov    %edi,(%esp)
    80b8:	mov    %eax,%esi
    80ba:	call   2c88 <clImageDataSize@plt>
    80bf:	mov    %edi,(%esp)
    80c2:	imul   %eax,%esi
    80c5:	call   2c88 <clImageDataSize@plt>
    80ca:	add    $0x10,%esp
    80cd:	xor    %edx,%edx
    80cf:	cmp    %eax,%esi
    80d1:	setae  %dl
    80d4:	lea    -0xc(%ebp),%esp
    80d7:	pop    %ebx
    80d8:	pop    %esi
    80d9:	mov    %edx,%eax
    80db:	pop    %edi
    80dc:	leave
    80dd:	ret
    80de:	mov    %esi,%esi

000080e0 <clWritePrimitiveSet>:
    80e0:	push   %ebp
    80e1:	mov    %esp,%ebp
    80e3:	push   %edi
    80e4:	push   %esi
    80e5:	push   %ebx
    80e6:	sub    $0xc,%esp
    80e9:	mov    0x8(%ebp),%esi
    80ec:	call   80f1 <clWritePrimitiveSet+0x11>
    80f1:	pop    %ebx
    80f2:	add    $0x1c5f,%ebx
    80f8:	xor    %edx,%edx
    80fa:	test   %esi,%esi
    80fc:	mov    0xc(%ebp),%edi
    80ff:	je     811c <clWritePrimitiveSet+0x3c>
    8101:	push   %edi
    8102:	push   $0x1
    8104:	push   $0xc
    8106:	push   %esi
    8107:	call   2cd8 <fwrite@plt>
    810c:	lea    (%eax,%eax,2),%eax
    810f:	shl    $0x2,%eax
    8112:	add    $0x10,%esp
    8115:	xor    %edx,%edx
    8117:	cmp    $0xb,%eax
    811a:	ja     8128 <clWritePrimitiveSet+0x48>
    811c:	lea    -0xc(%ebp),%esp
    811f:	pop    %ebx
    8120:	pop    %esi
    8121:	mov    %edx,%eax
    8123:	pop    %edi
    8124:	leave
    8125:	ret
    8126:	mov    %esi,%esi
    8128:	push   %edi
    8129:	push   0x4(%esi)
    812c:	push   $0x4
    812e:	push   0x8(%esi)
    8131:	call   2cd8 <fwrite@plt>
    8136:	mov    0x4(%esi),%edx
    8139:	shl    $0x2,%eax
    813c:	shl    $0x2,%edx
    813f:	add    $0x10,%esp
    8142:	cmp    %edx,%eax
    8144:	setae  %cl
    8147:	lea    -0xc(%ebp),%esp
    814a:	pop    %ebx
    814b:	pop    %esi
    814c:	movzbl %cl,%edx
    814f:	mov    %edx,%eax
    8151:	pop    %edi
    8152:	leave
    8153:	ret

00008154 <clWriteMesh>:
    8154:	push   %ebp
    8155:	mov    %esp,%ebp
    8157:	push   %edi
    8158:	push   %esi
    8159:	push   %ebx
    815a:	sub    $0xc,%esp
    815d:	mov    0x8(%ebp),%esi
    8160:	call   8165 <clWriteMesh+0x11>
    8165:	pop    %ebx
    8166:	add    $0x1beb,%ebx
    816c:	xor    %edi,%edi
    816e:	test   %esi,%esi
    8170:	je     81fc <clWriteMesh+0xa8>
    8176:	push   0xc(%ebp)
    8179:	push   $0x1
    817b:	push   $0x38
    817d:	push   %esi
    817e:	call   2cd8 <fwrite@plt>
    8183:	lea    0x0(,%eax,8),%edx
    818a:	sub    %eax,%edx
    818c:	shl    $0x3,%edx
    818f:	add    $0x10,%esp
    8192:	cmp    $0x37,%edx
    8195:	jbe    81fc <clWriteMesh+0xa8>
    8197:	mov    0x4(%esi),%eax
    819a:	test   %eax,%eax
    819c:	jne    8208 <clWriteMesh+0xb4>
    819e:	push   0xc(%ebp)
    81a1:	push   0x14(%esi)
    81a4:	push   $0xc
    81a6:	push   0x18(%esi)
    81a9:	call   2cd8 <fwrite@plt>
    81ae:	mov    0x14(%esi),%ecx
    81b1:	lea    (%eax,%eax,2),%eax
    81b4:	lea    (%ecx,%ecx,2),%edx
    81b7:	shl    $0x2,%eax
    81ba:	shl    $0x2,%edx
    81bd:	add    $0x10,%esp
    81c0:	xor    %edi,%edi
    81c2:	cmp    %edx,%eax
    81c4:	jb     81fc <clWriteMesh+0xa8>
    81c6:	mov    0x1c(%esi),%eax
    81c9:	test   %eax,%eax
    81cb:	jne    8249 <clWriteMesh+0xf5>
    81cd:	mov    0x20(%esi),%eax
    81d0:	test   %eax,%eax
    81d2:	jne    826a <clWriteMesh+0x116>
    81d8:	mov    0x24(%esi),%eax
    81db:	test   %eax,%eax
    81dd:	jne    8299 <clWriteMesh+0x145>
    81e3:	mov    0x28(%esi),%eax
    81e6:	test   %eax,%eax
    81e8:	jne    82c2 <clWriteMesh+0x16e>
    81ee:	mov    0x2c(%esi),%edx
    81f1:	xor    %edi,%edi
    81f3:	test   %edx,%edx
    81f5:	jne    8220 <clWriteMesh+0xcc>
    81f7:	mov    $0x1,%edi
    81fc:	lea    -0xc(%ebp),%esp
    81ff:	pop    %ebx
    8200:	pop    %esi
    8201:	mov    %edi,%eax
    8203:	pop    %edi
    8204:	leave
    8205:	ret
    8206:	mov    %esi,%esi
    8208:	sub    $0x8,%esp
    820b:	push   0xc(%ebp)
    820e:	push   %eax
    820f:	call   28f8 <clWriteColour@plt>
    8214:	add    $0x10,%esp
    8217:	test   %al,%al
    8219:	je     81fc <clWriteMesh+0xa8>
    821b:	jmp    819e <clWriteMesh+0x4a>
    821d:	lea    0x0(%esi),%esi
    8220:	sub    $0x8,%esp
    8223:	push   0xc(%ebp)
    8226:	mov    0x30(%esi),%eax
    8229:	push   (%eax,%edi,4)
    822c:	call   2968 <clWritePrimitiveSet@plt>
    8231:	add    $0x10,%esp
    8234:	test   %al,%al
    8236:	je     82e3 <clWriteMesh+0x18f>
    823c:	inc    %edi
    823d:	cmp    %edi,0x2c(%esi)
    8240:	ja     8220 <clWriteMesh+0xcc>
    8242:	mov    $0x1,%edi
    8247:	jmp    81fc <clWriteMesh+0xa8>
    8249:	push   0xc(%ebp)
    824c:	push   %ecx
    824d:	push   $0x10
    824f:	push   %eax
    8250:	call   2cd8 <fwrite@plt>
    8255:	mov    0x14(%esi),%ecx
    8258:	shl    $0x4,%eax
    825b:	shl    $0x4,%ecx
    825e:	add    $0x10,%esp
    8261:	cmp    %ecx,%eax
    8263:	jb     81fc <clWriteMesh+0xa8>
    8265:	jmp    81cd <clWriteMesh+0x79>
    826a:	push   0xc(%ebp)
    826d:	push   0x14(%esi)
    8270:	push   $0xc
    8272:	push   %eax
    8273:	call   2cd8 <fwrite@plt>
    8278:	mov    0x14(%esi),%edi
    827b:	lea    (%edi,%edi,2),%edx
    827e:	lea    (%eax,%eax,2),%eax
    8281:	shl    $0x2,%eax
    8284:	shl    $0x2,%edx
    8287:	add    $0x10,%esp
    828a:	xor    %edi,%edi
    828c:	cmp    %edx,%eax
    828e:	jb     81fc <clWriteMesh+0xa8>
    8294:	jmp    81d8 <clWriteMesh+0x84>
    8299:	push   0xc(%ebp)
    829c:	push   0x14(%esi)
    829f:	push   $0x8
    82a1:	push   %eax
    82a2:	call   2cd8 <fwrite@plt>
    82a7:	mov    0x14(%esi),%ecx
    82aa:	shl    $0x3,%eax
    82ad:	shl    $0x3,%ecx
    82b0:	add    $0x10,%esp
    82b3:	xor    %edi,%edi
    82b5:	cmp    %ecx,%eax
    82b7:	jb     81fc <clWriteMesh+0xa8>
    82bd:	jmp    81e3 <clWriteMesh+0x8f>
    82c2:	push   0xc(%ebp)
    82c5:	push   0x14(%esi)
    82c8:	push   $0x1
    82ca:	push   %eax
    82cb:	call   2cd8 <fwrite@plt>
    82d0:	xor    %edi,%edi
    82d2:	add    $0x10,%esp
    82d5:	cmp    0x14(%esi),%eax
    82d8:	jb     81fc <clWriteMesh+0xa8>
    82de:	jmp    81ee <clWriteMesh+0x9a>
    82e3:	xor    %edi,%edi
    82e5:	jmp    81fc <clWriteMesh+0xa8>
    82ea:	mov    %esi,%esi

000082ec <clWriteModel>:
    82ec:	push   %ebp
    82ed:	mov    %esp,%ebp
    82ef:	push   %edi
    82f0:	push   %esi
    82f1:	push   %ebx
    82f2:	sub    $0xc,%esp
    82f5:	mov    0x8(%ebp),%edi
    82f8:	call   82fd <clWriteModel+0x11>
    82fd:	pop    %ebx
    82fe:	add    $0x1a53,%ebx
    8304:	xor    %edx,%edx
    8306:	test   %edi,%edi
    8308:	je     8338 <clWriteModel+0x4c>
    830a:	push   0xc(%ebp)
    830d:	push   $0x1
    830f:	push   $0xc
    8311:	push   %edi
    8312:	call   2cd8 <fwrite@plt>
    8317:	lea    (%eax,%eax,2),%eax
    831a:	shl    $0x2,%eax
    831d:	add    $0x10,%esp
    8320:	xor    %edx,%edx
    8322:	cmp    $0xb,%eax
    8325:	jbe    8338 <clWriteModel+0x4c>
    8327:	mov    0x4(%edi),%edx
    832a:	xor    %esi,%esi
    832c:	test   %edx,%edx
    832e:	jne    8344 <clWriteModel+0x58>
    8330:	mov    $0x1,%edx
    8335:	lea    0x0(%esi),%esi
    8338:	lea    -0xc(%ebp),%esp
    833b:	pop    %ebx
    833c:	pop    %esi
    833d:	mov    %edx,%eax
    833f:	pop    %edi
    8340:	leave
    8341:	ret
    8342:	mov    %esi,%esi
    8344:	sub    $0x8,%esp
    8347:	push   0xc(%ebp)
    834a:	mov    0x8(%edi),%ecx
    834d:	push   (%ecx,%esi,4)
    8350:	call   2688 <clWriteMesh@plt>
    8355:	add    $0x10,%esp
    8358:	test   %al,%al
    835a:	je     8369 <clWriteModel+0x7d>
    835c:	inc    %esi
    835d:	cmp    %esi,0x4(%edi)
    8360:	ja     8344 <clWriteModel+0x58>
    8362:	mov    $0x1,%edx
    8367:	jmp    8338 <clWriteModel+0x4c>
    8369:	xor    %edx,%edx
    836b:	jmp    8338 <clWriteModel+0x4c>
    836d:	lea    0x0(%esi),%esi

00008370 <clWriteContext>:
    8370:	push   %ebp
    8371:	mov    %esp,%ebp
    8373:	push   %edi
    8374:	push   %esi
    8375:	push   %ebx
    8376:	sub    $0xc,%esp
    8379:	mov    0x8(%ebp),%edi
    837c:	call   8381 <clWriteContext+0x11>
    8381:	pop    %ebx
    8382:	add    $0x19cf,%ebx
    8388:	xor    %edx,%edx
    838a:	test   %edi,%edi
    838c:	je     83d4 <clWriteContext+0x64>
    838e:	push   0xc(%ebp)
    8391:	push   $0x1
    8393:	push   $0x20
    8395:	push   %edi
    8396:	call   2cd8 <fwrite@plt>
    839b:	shl    $0x5,%eax
    839e:	add    $0x10,%esp
    83a1:	xor    %edx,%edx
    83a3:	cmp    $0x1f,%eax
    83a6:	jbe    83d4 <clWriteContext+0x64>
    83a8:	mov    (%edi),%eax
    83aa:	xor    %esi,%esi
    83ac:	test   %eax,%eax
    83ae:	jne    83e0 <clWriteContext+0x70>
    83b0:	mov    0x8(%edi),%ecx
    83b3:	xor    %esi,%esi
    83b5:	test   %ecx,%ecx
    83b7:	jne    8406 <clWriteContext+0x96>
    83b9:	mov    0x10(%edi),%edx
    83bc:	xor    %esi,%esi
    83be:	test   %edx,%edx
    83c0:	jne    8432 <clWriteContext+0xc2>
    83c2:	mov    0x18(%edi),%eax
    83c5:	xor    %esi,%esi
    83c7:	test   %eax,%eax
    83c9:	jne    8450 <clWriteContext+0xe0>
    83cf:	mov    $0x1,%edx
    83d4:	lea    -0xc(%ebp),%esp
    83d7:	pop    %ebx
    83d8:	pop    %esi
    83d9:	mov    %edx,%eax
    83db:	pop    %edi
    83dc:	leave
    83dd:	ret
    83de:	mov    %esi,%esi
    83e0:	sub    $0x8,%esp
    83e3:	push   0xc(%ebp)
    83e6:	mov    0x4(%edi),%edx
    83e9:	push   (%edx,%esi,4)
    83ec:	call   28a8 <clWriteMaterial@plt>
    83f1:	add    $0x10,%esp
    83f4:	test   %al,%al
    83f6:	je     841e <clWriteContext+0xae>
    83f8:	inc    %esi
    83f9:	cmp    %esi,(%edi)
    83fb:	ja     83e0 <clWriteContext+0x70>
    83fd:	jmp    83b0 <clWriteContext+0x40>
    83ff:	nop
    8400:	inc    %esi
    8401:	cmp    %esi,0x8(%edi)
    8404:	jbe    83b9 <clWriteContext+0x49>
    8406:	sub    $0x8,%esp
    8409:	push   0xc(%ebp)
    840c:	mov    0xc(%edi),%eax
    840f:	push   (%eax,%esi,4)
    8412:	call   2bf8 <clWriteTexture@plt>
    8417:	add    $0x10,%esp
    841a:	test   %al,%al
    841c:	jne    8400 <clWriteContext+0x90>
    841e:	xor    %edx,%edx
    8420:	lea    -0xc(%ebp),%esp
    8423:	pop    %ebx
    8424:	pop    %esi
    8425:	mov    %edx,%eax
    8427:	pop    %edi
    8428:	leave
    8429:	ret
    842a:	mov    %esi,%esi
    842c:	inc    %esi
    842d:	cmp    %esi,0x10(%edi)
    8430:	jbe    83c2 <clWriteContext+0x52>
    8432:	sub    $0x8,%esp
    8435:	push   0xc(%ebp)
    8438:	mov    0x14(%edi),%ecx
    843b:	push   (%ecx,%esi,4)
    843e:	call   2d58 <clWriteLight@plt>
    8443:	add    $0x10,%esp
    8446:	test   %al,%al
    8448:	jne    842c <clWriteContext+0xbc>
    844a:	xor    %edx,%edx
    844c:	jmp    8420 <clWriteContext+0xb0>
    844e:	mov    %esi,%esi
    8450:	sub    $0x8,%esp
    8453:	push   0xc(%ebp)
    8456:	mov    0x1c(%edi),%edx
    8459:	push   (%edx,%esi,4)
    845c:	call   26b8 <clWriteModel@plt>
    8461:	add    $0x10,%esp
    8464:	test   %al,%al
    8466:	je     841e <clWriteContext+0xae>
    8468:	inc    %esi
    8469:	cmp    %esi,0x18(%edi)
    846c:	ja     8450 <clWriteContext+0xe0>
    846e:	mov    $0x1,%edx
    8473:	jmp    83d4 <clWriteContext+0x64>

00008478 <__do_global_ctors_aux>:
    8478:	push   %ebp
    8479:	mov    %esp,%ebp
    847b:	push   %esi
    847c:	push   %ebx
    847d:	call   8482 <__do_global_ctors_aux+0xa>
    8482:	pop    %ebx
    8483:	add    $0x18ce,%ebx
    8489:	lea    -0xe0(%ebx),%eax
    848f:	lea    -0x4(%eax),%esi
    8492:	mov    -0x4(%eax),%eax
    8495:	jmp    849f <__do_global_ctors_aux+0x27>
    8497:	nop
    8498:	sub    $0x4,%esi
    849b:	call   *%eax
    849d:	mov    (%esi),%eax
    849f:	cmp    $0xffffffff,%eax
    84a2:	jne    8498 <__do_global_ctors_aux+0x20>
    84a4:	pop    %ebx
    84a5:	pop    %esi
    84a6:	leave
    84a7:	ret

Disassembly of section .fini:

000084a8 <_fini>:
    84a8:	push   %ebp
    84a9:	mov    %esp,%ebp
    84ab:	push   %ebx
    84ac:	call   84b1 <_fini+0x9>
    84b1:	pop    %ebx
    84b2:	add    $0x189f,%ebx
    84b8:	push   %eax
    84b9:	call   2d9c <__do_global_dtors_aux>
    84be:	pop    %ecx
    84bf:	pop    %ebx
    84c0:	leave
    84c1:	ret
