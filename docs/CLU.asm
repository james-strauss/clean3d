
/home/james/working/zf_new/libCLU.so:     file format elf32-i386


Disassembly of section .init:

000029b4 <_init>:
    29b4:	push   %ebp
    29b5:	mov    %esp,%ebp
    29b7:	sub    $0x8,%esp
    29ba:	call   303c <call_gmon_start>
    29bf:	call   30bc <frame_dummy>
    29c4:	call   85e8 <__do_global_ctors_aux>
    29c9:	leave
    29ca:	ret

Disassembly of section .plt:

000029cc <.plt>:
    29cc:	push   0x4(%ebx)
    29d2:	jmp    *0x8(%ebx)
    29d8:	add    %al,(%eax)
	...

000029dc <cluSetNormal@plt>:
    29dc:	jmp    *0xc(%ebx)
    29e2:	push   $0x0
    29e7:	jmp    29cc <.plt>

000029ec <log@plt>:
    29ec:	jmp    *0x10(%ebx)
    29f2:	push   $0x8
    29f7:	jmp    29cc <.plt>

000029fc <sqrt@plt>:
    29fc:	jmp    *0x14(%ebx)
    2a02:	push   $0x10
    2a07:	jmp    29cc <.plt>

00002a0c <cluSetNormalTriangle@plt>:
    2a0c:	jmp    *0x18(%ebx)
    2a12:	push   $0x18
    2a17:	jmp    29cc <.plt>

00002a1c <clIsEnabled@plt>:
    2a1c:	jmp    *0x1c(%ebx)
    2a22:	push   $0x20
    2a27:	jmp    29cc <.plt>

00002a2c <cluPlaneIntersectSphere@plt>:
    2a2c:	jmp    *0x20(%ebx)
    2a32:	push   $0x28
    2a37:	jmp    29cc <.plt>

00002a3c <clDefaultLight@plt>:
    2a3c:	jmp    *0x24(%ebx)
    2a42:	push   $0x30
    2a47:	jmp    29cc <.plt>

00002a4c <cluMeshLocalOrigin@plt>:
    2a4c:	jmp    *0x28(%ebx)
    2a52:	push   $0x38
    2a57:	jmp    29cc <.plt>

00002a5c <cluSetNormalQuaternionAxis@plt>:
    2a5c:	jmp    *0x2c(%ebx)
    2a62:	push   $0x40
    2a67:	jmp    29cc <.plt>

00002a6c <clPrintNormal@plt>:
    2a6c:	jmp    *0x30(%ebx)
    2a72:	push   $0x48
    2a77:	jmp    29cc <.plt>

00002a7c <cluPlaneDistance@plt>:
    2a7c:	jmp    *0x34(%ebx)
    2a82:	push   $0x50
    2a87:	jmp    29cc <.plt>

00002a8c <clCopyColour@plt>:
    2a8c:	jmp    *0x38(%ebx)
    2a92:	push   $0x58
    2a97:	jmp    29cc <.plt>

00002a9c <clCopyMatrix@plt>:
    2a9c:	jmp    *0x3c(%ebx)
    2aa2:	push   $0x60
    2aa7:	jmp    29cc <.plt>

00002aac <glPopAttrib@plt>:
    2aac:	jmp    *0x40(%ebx)
    2ab2:	push   $0x68
    2ab7:	jmp    29cc <.plt>

00002abc <clNewPrimitiveSet@plt>:
    2abc:	jmp    *0x44(%ebx)
    2ac2:	push   $0x70
    2ac7:	jmp    29cc <.plt>

00002acc <clRenderMesh@plt>:
    2acc:	jmp    *0x48(%ebx)
    2ad2:	push   $0x78
    2ad7:	jmp    29cc <.plt>

00002adc <glReadPixels@plt>:
    2adc:	jmp    *0x4c(%ebx)
    2ae2:	push   $0x80
    2ae7:	jmp    29cc <.plt>

00002aec <clCopyVertex@plt>:
    2aec:	jmp    *0x50(%ebx)
    2af2:	push   $0x88
    2af7:	jmp    29cc <.plt>

00002afc <cluSetConeSphereVertex@plt>:
    2afc:	jmp    *0x54(%ebx)
    2b02:	push   $0x90
    2b07:	jmp    29cc <.plt>

00002b0c <floor@plt>:
    2b0c:	jmp    *0x58(%ebx)
    2b12:	push   $0x98
    2b17:	jmp    29cc <.plt>

00002b1c <cluNormalNormalise@plt>:
    2b1c:	jmp    *0x5c(%ebx)
    2b22:	push   $0xa0
    2b27:	jmp    29cc <.plt>

00002b2c <cluVertexTransform@plt>:
    2b2c:	jmp    *0x60(%ebx)
    2b32:	push   $0xa8
    2b37:	jmp    29cc <.plt>

00002b3c <sqrtf@plt>:
    2b3c:	jmp    *0x64(%ebx)
    2b42:	push   $0xb0
    2b47:	jmp    29cc <.plt>

00002b4c <gluScaleImage@plt>:
    2b4c:	jmp    *0x68(%ebx)
    2b52:	push   $0xb8
    2b57:	jmp    29cc <.plt>

00002b5c <clDefaultVertex@plt>:
    2b5c:	jmp    *0x6c(%ebx)
    2b62:	push   $0xc0
    2b67:	jmp    29cc <.plt>

00002b6c <cluModelSetOrigin@plt>:
    2b6c:	jmp    *0x70(%ebx)
    2b72:	push   $0xc8
    2b77:	jmp    29cc <.plt>

00002b7c <cluVertexSubtract@plt>:
    2b7c:	jmp    *0x74(%ebx)
    2b82:	push   $0xd0
    2b87:	jmp    29cc <.plt>

00002b8c <clDefaultPrimitiveSet@plt>:
    2b8c:	jmp    *0x78(%ebx)
    2b92:	push   $0xd8
    2b97:	jmp    29cc <.plt>

00002b9c <clClearImage@plt>:
    2b9c:	jmp    *0x7c(%ebx)
    2ba2:	push   $0xe0
    2ba7:	jmp    29cc <.plt>

00002bac <clDeletePrimitiveSet@plt>:
    2bac:	jmp    *0x80(%ebx)
    2bb2:	push   $0xe8
    2bb7:	jmp    29cc <.plt>

00002bbc <cluSetMatrixOrientation@plt>:
    2bbc:	jmp    *0x84(%ebx)
    2bc2:	push   $0xf0
    2bc7:	jmp    29cc <.plt>

00002bcc <clDefaultMatrix@plt>:
    2bcc:	jmp    *0x88(%ebx)
    2bd2:	push   $0xf8
    2bd7:	jmp    29cc <.plt>

00002bdc <cluCopyQuaternion@plt>:
    2bdc:	jmp    *0x8c(%ebx)
    2be2:	push   $0x100
    2be7:	jmp    29cc <.plt>

00002bec <cluSetVertex@plt>:
    2bec:	jmp    *0x90(%ebx)
    2bf2:	push   $0x108
    2bf7:	jmp    29cc <.plt>

00002bfc <cluMeshResize@plt>:
    2bfc:	jmp    *0x94(%ebx)
    2c02:	push   $0x110
    2c07:	jmp    29cc <.plt>

00002c0c <cluQuaternionMagnitude@plt>:
    2c0c:	jmp    *0x98(%ebx)
    2c12:	push   $0x118
    2c17:	jmp    29cc <.plt>

00002c1c <cluDefaultQuaternion@plt>:
    2c1c:	jmp    *0x9c(%ebx)
    2c22:	push   $0x120
    2c27:	jmp    29cc <.plt>

00002c2c <cluSphereDistanceSphere@plt>:
    2c2c:	jmp    *0xa0(%ebx)
    2c32:	push   $0x128
    2c37:	jmp    29cc <.plt>

00002c3c <cluVertexAdd@plt>:
    2c3c:	jmp    *0xa4(%ebx)
    2c42:	push   $0x130
    2c47:	jmp    29cc <.plt>

00002c4c <cluQuaternionNormalise@plt>:
    2c4c:	jmp    *0xa8(%ebx)
    2c52:	push   $0x138
    2c57:	jmp    29cc <.plt>

00002c5c <cluVertexDistance@plt>:
    2c5c:	jmp    *0xac(%ebx)
    2c62:	push   $0x140
    2c67:	jmp    29cc <.plt>

00002c6c <clDefaultMesh@plt>:
    2c6c:	jmp    *0xb0(%ebx)
    2c72:	push   $0x148
    2c77:	jmp    29cc <.plt>

00002c7c <clNewMesh@plt>:
    2c7c:	jmp    *0xb4(%ebx)
    2c82:	push   $0x150
    2c87:	jmp    29cc <.plt>

00002c8c <cluRenderMesh@plt>:
    2c8c:	jmp    *0xb8(%ebx)
    2c92:	push   $0x158
    2c97:	jmp    29cc <.plt>

00002c9c <clCopyNormal@plt>:
    2c9c:	jmp    *0xbc(%ebx)
    2ca2:	push   $0x160
    2ca7:	jmp    29cc <.plt>

00002cac <puts@plt>:
    2cac:	jmp    *0xc0(%ebx)
    2cb2:	push   $0x168
    2cb7:	jmp    29cc <.plt>

00002cbc <cluNormalAdd@plt>:
    2cbc:	jmp    *0xc4(%ebx)
    2cc2:	push   $0x170
    2cc7:	jmp    29cc <.plt>

00002ccc <malloc@plt>:
    2ccc:	jmp    *0xc8(%ebx)
    2cd2:	push   $0x178
    2cd7:	jmp    29cc <.plt>

00002cdc <fread@plt>:
    2cdc:	jmp    *0xcc(%ebx)
    2ce2:	push   $0x180
    2ce7:	jmp    29cc <.plt>

00002cec <cluModelDepth@plt>:
    2cec:	jmp    *0xd0(%ebx)
    2cf2:	push   $0x188
    2cf7:	jmp    29cc <.plt>

00002cfc <glGetFloatv@plt>:
    2cfc:	jmp    *0xd4(%ebx)
    2d02:	push   $0x190
    2d07:	jmp    29cc <.plt>

00002d0c <cluMeshWidth@plt>:
    2d0c:	jmp    *0xd8(%ebx)
    2d12:	push   $0x198
    2d17:	jmp    29cc <.plt>

00002d1c <cluModelWidth@plt>:
    2d1c:	jmp    *0xdc(%ebx)
    2d22:	push   $0x1a0
    2d27:	jmp    29cc <.plt>

00002d2c <clDeleteMesh@plt>:
    2d2c:	jmp    *0xe0(%ebx)
    2d32:	push   $0x1a8
    2d37:	jmp    29cc <.plt>

00002d3c <cluQuaternionConjugate@plt>:
    2d3c:	jmp    *0xe4(%ebx)
    2d42:	push   $0x1b0
    2d47:	jmp    29cc <.plt>

00002d4c <cluMeshGenerateNormals@plt>:
    2d4c:	jmp    *0xe8(%ebx)
    2d52:	push   $0x1b8
    2d57:	jmp    29cc <.plt>

00002d5c <cos@plt>:
    2d5c:	jmp    *0xec(%ebx)
    2d62:	push   $0x1c0
    2d67:	jmp    29cc <.plt>

00002d6c <cluModelHeight@plt>:
    2d6c:	jmp    *0xf0(%ebx)
    2d72:	push   $0x1c8
    2d77:	jmp    29cc <.plt>

00002d7c <sin@plt>:
    2d7c:	jmp    *0xf4(%ebx)
    2d82:	push   $0x1d0
    2d87:	jmp    29cc <.plt>

00002d8c <atan2@plt>:
    2d8c:	jmp    *0xf8(%ebx)
    2d92:	push   $0x1d8
    2d97:	jmp    29cc <.plt>

00002d9c <cluQuaternionAngle@plt>:
    2d9c:	jmp    *0xfc(%ebx)
    2da2:	push   $0x1e0
    2da7:	jmp    29cc <.plt>

00002dac <cluModelScale@plt>:
    2dac:	jmp    *0x100(%ebx)
    2db2:	push   $0x1e8
    2db7:	jmp    29cc <.plt>

00002dbc <glGetIntegerv@plt>:
    2dbc:	jmp    *0x104(%ebx)
    2dc2:	push   $0x1f0
    2dc7:	jmp    29cc <.plt>

00002dcc <glPushAttrib@plt>:
    2dcc:	jmp    *0x108(%ebx)
    2dd2:	push   $0x1f8
    2dd7:	jmp    29cc <.plt>

00002ddc <cluNormalMagnitude@plt>:
    2ddc:	jmp    *0x10c(%ebx)
    2de2:	push   $0x200
    2de7:	jmp    29cc <.plt>

00002dec <clPrintVertex@plt>:
    2dec:	jmp    *0x110(%ebx)
    2df2:	push   $0x208
    2df7:	jmp    29cc <.plt>

00002dfc <cluSetPlaneVertexNormal@plt>:
    2dfc:	jmp    *0x114(%ebx)
    2e02:	push   $0x210
    2e07:	jmp    29cc <.plt>

00002e0c <clCopyEdgeFlag@plt>:
    2e0c:	jmp    *0x118(%ebx)
    2e12:	push   $0x218
    2e17:	jmp    29cc <.plt>

00002e1c <cluNormalTransform@plt>:
    2e1c:	jmp    *0x11c(%ebx)
    2e22:	push   $0x220
    2e27:	jmp    29cc <.plt>

00002e2c <cluNormalCrossProduct@plt>:
    2e2c:	jmp    *0x120(%ebx)
    2e32:	push   $0x228
    2e37:	jmp    29cc <.plt>

00002e3c <cluSetColour@plt>:
    2e3c:	jmp    *0x124(%ebx)
    2e42:	push   $0x230
    2e47:	jmp    29cc <.plt>

00002e4c <cluMeshDepth@plt>:
    2e4c:	jmp    *0x128(%ebx)
    2e52:	push   $0x238
    2e57:	jmp    29cc <.plt>

00002e5c <realloc@plt>:
    2e5c:	jmp    *0x12c(%ebx)
    2e62:	push   $0x240
    2e67:	jmp    29cc <.plt>

00002e6c <tan@plt>:
    2e6c:	jmp    *0x130(%ebx)
    2e72:	push   $0x248
    2e77:	jmp    29cc <.plt>

00002e7c <printf@plt>:
    2e7c:	jmp    *0x134(%ebx)
    2e82:	push   $0x250
    2e87:	jmp    29cc <.plt>

00002e8c <cluMeshRemoveVertex@plt>:
    2e8c:	jmp    *0x138(%ebx)
    2e92:	push   $0x258
    2e97:	jmp    29cc <.plt>

00002e9c <memcpy@plt>:
    2e9c:	jmp    *0x13c(%ebx)
    2ea2:	push   $0x260
    2ea7:	jmp    29cc <.plt>

00002eac <clCopyTexCoord@plt>:
    2eac:	jmp    *0x140(%ebx)
    2eb2:	push   $0x268
    2eb7:	jmp    29cc <.plt>

00002ebc <cluNormalScale@plt>:
    2ebc:	jmp    *0x144(%ebx)
    2ec2:	push   $0x270
    2ec7:	jmp    29cc <.plt>

00002ecc <__cxa_finalize@plt>:
    2ecc:	jmp    *0x148(%ebx)
    2ed2:	push   $0x278
    2ed7:	jmp    29cc <.plt>

00002edc <cluMeshScale@plt>:
    2edc:	jmp    *0x14c(%ebx)
    2ee2:	push   $0x280
    2ee7:	jmp    29cc <.plt>

00002eec <cluMeshSetOrigin@plt>:
    2eec:	jmp    *0x150(%ebx)
    2ef2:	push   $0x288
    2ef7:	jmp    29cc <.plt>

00002efc <cluMeshHeight@plt>:
    2efc:	jmp    *0x154(%ebx)
    2f02:	push   $0x290
    2f07:	jmp    29cc <.plt>

00002f0c <cluSetQuaternionAxisAngle@plt>:
    2f0c:	jmp    *0x158(%ebx)
    2f12:	push   $0x298
    2f17:	jmp    29cc <.plt>

00002f1c <free@plt>:
    2f1c:	jmp    *0x15c(%ebx)
    2f22:	push   $0x2a0
    2f27:	jmp    29cc <.plt>

00002f2c <cluNormalDotProduct@plt>:
    2f2c:	jmp    *0x160(%ebx)
    2f32:	push   $0x2a8
    2f37:	jmp    29cc <.plt>

00002f3c <cluMatrixTransform@plt>:
    2f3c:	jmp    *0x164(%ebx)
    2f42:	push   $0x2b0
    2f47:	jmp    29cc <.plt>

00002f4c <clDefaultEdgeFlag@plt>:
    2f4c:	jmp    *0x168(%ebx)
    2f52:	push   $0x2b8
    2f57:	jmp    29cc <.plt>

00002f5c <cluSphereDistance@plt>:
    2f5c:	jmp    *0x16c(%ebx)
    2f62:	push   $0x2c0
    2f67:	jmp    29cc <.plt>

00002f6c <cluPlaneIntersect@plt>:
    2f6c:	jmp    *0x170(%ebx)
    2f72:	push   $0x2c8
    2f77:	jmp    29cc <.plt>

00002f7c <clDefaultTexCoord@plt>:
    2f7c:	jmp    *0x174(%ebx)
    2f82:	push   $0x2d0
    2f87:	jmp    29cc <.plt>

00002f8c <cluMeshRemoveUnusedVertices@plt>:
    2f8c:	jmp    *0x178(%ebx)
    2f92:	push   $0x2d8
    2f97:	jmp    29cc <.plt>

00002f9c <clImageDataSize@plt>:
    2f9c:	jmp    *0x17c(%ebx)
    2fa2:	push   $0x2e0
    2fa7:	jmp    29cc <.plt>

00002fac <cluNormalDifference@plt>:
    2fac:	jmp    *0x180(%ebx)
    2fb2:	push   $0x2e8
    2fb7:	jmp    29cc <.plt>

00002fbc <fwrite@plt>:
    2fbc:	jmp    *0x184(%ebx)
    2fc2:	push   $0x2f0
    2fc7:	jmp    29cc <.plt>

00002fcc <cluModelGenerateNormals@plt>:
    2fcc:	jmp    *0x188(%ebx)
    2fd2:	push   $0x2f8
    2fd7:	jmp    29cc <.plt>

00002fdc <clDefaultNormal@plt>:
    2fdc:	jmp    *0x18c(%ebx)
    2fe2:	push   $0x300
    2fe7:	jmp    29cc <.plt>

00002fec <acos@plt>:
    2fec:	jmp    *0x190(%ebx)
    2ff2:	push   $0x308
    2ff7:	jmp    29cc <.plt>

00002ffc <cluCopyPlane@plt>:
    2ffc:	jmp    *0x194(%ebx)
    3002:	push   $0x310
    3007:	jmp    29cc <.plt>

0000300c <clDefaultColour@plt>:
    300c:	jmp    *0x198(%ebx)
    3012:	push   $0x318
    3017:	jmp    29cc <.plt>

0000301c <cluModelLocalOrigin@plt>:
    301c:	jmp    *0x19c(%ebx)
    3022:	push   $0x320
    3027:	jmp    29cc <.plt>

0000302c <cluPlaneNormalise@plt>:
    302c:	jmp    *0x1a0(%ebx)
    3032:	push   $0x328
    3037:	jmp    29cc <.plt>

Disassembly of section .text:

0000303c <call_gmon_start>:
    303c:	push   %ebp
    303d:	mov    %esp,%ebp
    303f:	push   %ebx
    3040:	call   3045 <call_gmon_start+0x9>
    3045:	pop    %ebx
    3046:	add    $0x689f,%ebx
    304c:	push   %edx
    304d:	mov    -0x4(%ebx),%eax
    3053:	test   %eax,%eax
    3055:	je     3059 <call_gmon_start+0x1d>
    3057:	call   *%eax
    3059:	pop    %eax
    305a:	pop    %ebx
    305b:	leave
    305c:	ret
    305d:	nop
    305e:	nop
    305f:	nop

00003060 <__do_global_dtors_aux>:
    3060:	push   %ebp
    3061:	mov    %esp,%ebp
    3063:	push   %ebx
    3064:	call   3069 <__do_global_dtors_aux+0x9>
    3069:	pop    %ebx
    306a:	add    $0x687b,%ebx
    3070:	push   %edx
    3071:	cmpb   $0x0,0x1ac(%ebx)
    3078:	jne    30b6 <__do_global_dtors_aux+0x56>
    307a:	mov    -0xc(%ebx),%eax
    3080:	test   %eax,%eax
    3082:	je     30a3 <__do_global_dtors_aux+0x43>
    3084:	sub    $0xc,%esp
    3087:	push   0x1a4(%ebx)
    308d:	call   2ecc <__cxa_finalize@plt>
    3092:	add    $0x10,%esp
    3095:	jmp    30a3 <__do_global_dtors_aux+0x43>
    3097:	nop
    3098:	add    $0x4,%eax
    309b:	mov    %eax,0x1a8(%ebx)
    30a1:	call   *%edx
    30a3:	mov    0x1a8(%ebx),%eax
    30a9:	mov    (%eax),%edx
    30ab:	test   %edx,%edx
    30ad:	jne    3098 <__do_global_dtors_aux+0x38>
    30af:	movb   $0x1,0x1ac(%ebx)
    30b6:	mov    -0x4(%ebp),%ebx
    30b9:	leave
    30ba:	ret
    30bb:	nop

000030bc <frame_dummy>:
    30bc:	push   %ebp
    30bd:	mov    %esp,%ebp
    30bf:	push   %ebx
    30c0:	call   30c5 <frame_dummy+0x9>
    30c5:	pop    %ebx
    30c6:	add    $0x681f,%ebx
    30cc:	push   %eax
    30cd:	mov    -0xd0(%ebx),%ecx
    30d3:	test   %ecx,%ecx
    30d5:	je     30f0 <frame_dummy+0x34>
    30d7:	mov    -0x8(%ebx),%edx
    30dd:	test   %edx,%edx
    30df:	je     30f0 <frame_dummy+0x34>
    30e1:	sub    $0xc,%esp
    30e4:	lea    -0xd0(%ebx),%eax
    30ea:	push   %eax
    30eb:	call   *%edx
    30ed:	add    $0x10,%esp
    30f0:	mov    -0x4(%ebp),%ebx
    30f3:	leave
    30f4:	ret
    30f5:	nop
    30f6:	nop
    30f7:	nop

000030f8 <cluColourGeneratePalette>:
    30f8:	push   %ebp
    30f9:	mov    %esp,%ebp
    30fb:	push   %edi
    30fc:	push   %esi
    30fd:	push   %ebx
    30fe:	sub    $0x3c,%esp
    3101:	call   3106 <cluColourGeneratePalette+0xe>
    3106:	pop    %ebx
    3107:	add    $0x67de,%ebx
    310d:	cmpl   $0x1,0x8(%ebp)
    3111:	ja     324c <cluColourGeneratePalette+0x154>
    3117:	flds   -0x12ac(%ebx)
    311d:	fsts   -0x14(%ebp)
    3120:	cmpl   $0x1,0xc(%ebp)
    3124:	fsts   -0x18(%ebp)
    3127:	jbe    313c <cluColourGeneratePalette+0x44>
    3129:	mov    0xc(%ebp),%ecx
    312c:	xor    %esi,%esi
    312e:	push   %esi
    312f:	dec    %ecx
    3130:	push   %ecx
    3131:	fildll (%esp)
    3134:	fdivr  %st(1),%st
    3136:	add    $0x8,%esp
    3139:	fstps  -0x18(%ebp)
    313c:	cmpl   $0x1,0x10(%ebp)
    3140:	fsts   -0x1c(%ebp)
    3143:	jbe    3245 <cluColourGeneratePalette+0x14d>
    3149:	mov    0x10(%ebp),%edi
    314c:	xor    %eax,%eax
    314e:	push   %eax
    314f:	dec    %edi
    3150:	push   %edi
    3151:	fildll (%esp)
    3154:	fdivrp %st,%st(1)
    3156:	add    $0x8,%esp
    3159:	fstps  -0x1c(%ebp)
    315c:	mov    0x8(%ebp),%edx
    315f:	imul   0x10(%ebp),%edx
    3163:	imul   0xc(%ebp),%edx
    3167:	sub    $0xc,%esp
    316a:	shl    $0x4,%edx
    316d:	push   %edx
    316e:	call   2ccc <malloc@plt>
    3173:	movl   $0x0,-0x20(%ebp)
    317a:	mov    0x8(%ebp),%ecx
    317d:	add    $0x10,%esp
    3180:	cmp    %ecx,-0x20(%ebp)
    3183:	mov    %eax,-0x2c(%ebp)
    3186:	movl   $0x0,-0x28(%ebp)
    318d:	jae    323a <cluColourGeneratePalette+0x142>
    3193:	movl   $0x0,-0x24(%ebp)
    319a:	mov    0xc(%ebp),%esi
    319d:	cmp    %esi,-0x24(%ebp)
    31a0:	jae    322b <cluColourGeneratePalette+0x133>
    31a6:	mov    -0x28(%ebp),%edi
    31a9:	mov    -0x20(%ebp),%eax
    31ac:	shl    $0x4,%edi
    31af:	mov    %eax,-0x40(%ebp)
    31b2:	movl   $0x0,-0x3c(%ebp)
    31b9:	mov    %edi,-0x44(%ebp)
    31bc:	xor    %edi,%edi
    31be:	cmp    0x10(%ebp),%edi
    31c1:	jae    3220 <cluColourGeneratePalette+0x128>
    31c3:	xor    %edx,%edx
    31c5:	push   %edx
    31c6:	mov    -0x24(%ebp),%ecx
    31c9:	push   %ecx
    31ca:	fildll (%esp)
    31cd:	fmuls  -0x18(%ebp)
    31d0:	fstps  -0x30(%ebp)
    31d3:	fildll -0x40(%ebp)
    31d6:	fmuls  -0x14(%ebp)
    31d9:	mov    -0x44(%ebp),%esi
    31dc:	add    $0x8,%esp
    31df:	fstps  -0x34(%ebp)
    31e2:	add    -0x2c(%ebp),%esi
    31e5:	lea    0x0(%esi),%esi
    31e8:	sub    $0xc,%esp
    31eb:	push   -0x12ac(%ebx)
    31f1:	xor    %ecx,%ecx
    31f3:	push   %ecx
    31f4:	push   %edi
    31f5:	fildll (%esp)
    31f8:	fmuls  -0x1c(%ebp)
    31fb:	add    $0x4,%esp
    31fe:	fstps  (%esp)
    3201:	push   -0x30(%ebp)
    3204:	push   -0x34(%ebp)
    3207:	push   %esi
    3208:	inc    %edi
    3209:	call   2e3c <cluSetColour@plt>
    320e:	add    $0x10,%esi
    3211:	incl   -0x28(%ebp)
    3214:	addl   $0x10,-0x44(%ebp)
    3218:	add    $0x20,%esp
    321b:	cmp    0x10(%ebp),%edi
    321e:	jb     31e8 <cluColourGeneratePalette+0xf0>
    3220:	incl   -0x24(%ebp)
    3223:	mov    0xc(%ebp),%esi
    3226:	cmp    %esi,-0x24(%ebp)
    3229:	jb     31bc <cluColourGeneratePalette+0xc4>
    322b:	incl   -0x20(%ebp)
    322e:	mov    0x8(%ebp),%ecx
    3231:	cmp    %ecx,-0x20(%ebp)
    3234:	jb     3193 <cluColourGeneratePalette+0x9b>
    323a:	mov    -0x2c(%ebp),%eax
    323d:	lea    -0xc(%ebp),%esp
    3240:	pop    %ebx
    3241:	pop    %esi
    3242:	pop    %edi
    3243:	leave
    3244:	ret
    3245:	fstp   %st(0)
    3247:	jmp    315c <cluColourGeneratePalette+0x64>
    324c:	mov    0x8(%ebp),%eax
    324f:	xor    %edx,%edx
    3251:	push   %edx
    3252:	dec    %eax
    3253:	push   %eax
    3254:	fildll (%esp)
    3257:	flds   -0x12ac(%ebx)
    325d:	fdiv   %st,%st(1)
    325f:	fxch   %st(1)
    3261:	add    $0x8,%esp
    3264:	fstps  -0x14(%ebp)
    3267:	jmp    3120 <cluColourGeneratePalette+0x28>

0000326c <cluCopyQuaternion>:
    326c:	push   %ebp
    326d:	mov    %esp,%ebp
    326f:	mov    0x8(%ebp),%edx
    3272:	test   %edx,%edx
    3274:	mov    0xc(%ebp),%ecx
    3277:	je     3298 <cluCopyQuaternion+0x2c>
    3279:	test   %ecx,%ecx
    327b:	je     3298 <cluCopyQuaternion+0x2c>
    327d:	mov    (%ecx),%eax
    327f:	mov    %eax,(%edx)
    3281:	mov    0x4(%ecx),%eax
    3284:	mov    %eax,0x4(%edx)
    3287:	mov    0x8(%ecx),%eax
    328a:	mov    %eax,0x8(%edx)
    328d:	mov    0xc(%ecx),%eax
    3290:	mov    %eax,0xc(%edx)
    3293:	leave
    3294:	mov    %edx,%eax
    3296:	ret
    3297:	nop
    3298:	xor    %eax,%eax
    329a:	leave
    329b:	ret

0000329c <cluCopyPlane>:
    329c:	push   %ebp
    329d:	mov    %esp,%ebp
    329f:	mov    0x8(%ebp),%edx
    32a2:	test   %edx,%edx
    32a4:	mov    0xc(%ebp),%ecx
    32a7:	je     32c8 <cluCopyPlane+0x2c>
    32a9:	test   %ecx,%ecx
    32ab:	je     32c8 <cluCopyPlane+0x2c>
    32ad:	mov    (%ecx),%eax
    32af:	mov    %eax,(%edx)
    32b1:	mov    0x4(%ecx),%eax
    32b4:	mov    %eax,0x4(%edx)
    32b7:	mov    0x8(%ecx),%eax
    32ba:	mov    %eax,0x8(%edx)
    32bd:	mov    0xc(%ecx),%eax
    32c0:	mov    %eax,0xc(%edx)
    32c3:	leave
    32c4:	mov    %edx,%eax
    32c6:	ret
    32c7:	nop
    32c8:	xor    %eax,%eax
    32ca:	leave
    32cb:	ret

000032cc <cluCopySphere>:
    32cc:	push   %ebp
    32cd:	mov    %esp,%ebp
    32cf:	mov    0x8(%ebp),%edx
    32d2:	test   %edx,%edx
    32d4:	mov    0xc(%ebp),%ecx
    32d7:	je     32f8 <cluCopySphere+0x2c>
    32d9:	test   %ecx,%ecx
    32db:	je     32f8 <cluCopySphere+0x2c>
    32dd:	mov    (%ecx),%eax
    32df:	mov    %eax,(%edx)
    32e1:	mov    0x4(%ecx),%eax
    32e4:	mov    %eax,0x4(%edx)
    32e7:	mov    0x8(%ecx),%eax
    32ea:	mov    %eax,0x8(%edx)
    32ed:	mov    0xc(%ecx),%eax
    32f0:	mov    %eax,0xc(%edx)
    32f3:	leave
    32f4:	mov    %edx,%eax
    32f6:	ret
    32f7:	nop
    32f8:	xor    %eax,%eax
    32fa:	leave
    32fb:	ret

000032fc <cluCopyCone>:
    32fc:	push   %ebp
    32fd:	mov    %esp,%ebp
    32ff:	push   %edi
    3300:	push   %esi
    3301:	mov    0x8(%ebp),%eax
    3304:	test   %eax,%eax
    3306:	mov    0xc(%ebp),%esi
    3309:	je     3320 <cluCopyCone+0x24>
    330b:	test   %esi,%esi
    330d:	je     3320 <cluCopyCone+0x24>
    330f:	cld
    3310:	mov    $0x7,%ecx
    3315:	mov    %eax,%edi
    3317:	rep movsl %ds:(%esi),%es:(%edi)
    3319:	pop    %esi
    331a:	pop    %edi
    331b:	leave
    331c:	ret
    331d:	lea    0x0(%esi),%esi
    3320:	pop    %esi
    3321:	xor    %eax,%eax
    3323:	pop    %edi
    3324:	leave
    3325:	ret
    3326:	mov    %esi,%esi

00003328 <cluCopyRay>:
    3328:	push   %ebp
    3329:	mov    %esp,%ebp
    332b:	push   %edi
    332c:	push   %esi
    332d:	mov    0x8(%ebp),%eax
    3330:	test   %eax,%eax
    3332:	mov    0xc(%ebp),%esi
    3335:	je     334c <cluCopyRay+0x24>
    3337:	test   %esi,%esi
    3339:	je     334c <cluCopyRay+0x24>
    333b:	cld
    333c:	mov    $0x6,%ecx
    3341:	mov    %eax,%edi
    3343:	rep movsl %ds:(%esi),%es:(%edi)
    3345:	pop    %esi
    3346:	pop    %edi
    3347:	leave
    3348:	ret
    3349:	lea    0x0(%esi),%esi
    334c:	pop    %esi
    334d:	xor    %eax,%eax
    334f:	pop    %edi
    3350:	leave
    3351:	ret
    3352:	mov    %esi,%esi

00003354 <cluCopyAlignedBox>:
    3354:	push   %ebp
    3355:	mov    %esp,%ebp
    3357:	push   %edi
    3358:	push   %esi
    3359:	mov    0x8(%ebp),%eax
    335c:	test   %eax,%eax
    335e:	mov    0xc(%ebp),%esi
    3361:	je     3378 <cluCopyAlignedBox+0x24>
    3363:	test   %esi,%esi
    3365:	je     3378 <cluCopyAlignedBox+0x24>
    3367:	cld
    3368:	mov    $0x6,%ecx
    336d:	mov    %eax,%edi
    336f:	rep movsl %ds:(%esi),%es:(%edi)
    3371:	pop    %esi
    3372:	pop    %edi
    3373:	leave
    3374:	ret
    3375:	lea    0x0(%esi),%esi
    3378:	pop    %esi
    3379:	xor    %eax,%eax
    337b:	pop    %edi
    337c:	leave
    337d:	ret
    337e:	nop
    337f:	nop

00003380 <cluDefaultQuaternion>:
    3380:	push   %ebp
    3381:	mov    %esp,%ebp
    3383:	mov    0x8(%ebp),%edx
    3386:	call   338b <cluDefaultQuaternion+0xb>
    338b:	pop    %ecx
    338c:	add    $0x6559,%ecx
    3392:	xor    %eax,%eax
    3394:	test   %edx,%edx
    3396:	je     33b1 <cluDefaultQuaternion+0x31>
    3398:	mov    -0x12a8(%ecx),%eax
    339e:	mov    %eax,(%edx)
    33a0:	mov    %eax,0x4(%edx)
    33a3:	mov    %eax,0x8(%edx)
    33a6:	mov    -0x12ac(%ecx),%eax
    33ac:	mov    %eax,0xc(%edx)
    33af:	mov    %edx,%eax
    33b1:	leave
    33b2:	ret
    33b3:	nop

000033b4 <cluDefaultPlane>:
    33b4:	push   %ebp
    33b5:	mov    %esp,%ebp
    33b7:	mov    0x8(%ebp),%ecx
    33ba:	push   %ebx
    33bb:	xor    %eax,%eax
    33bd:	call   33c2 <cluDefaultPlane+0xe>
    33c2:	pop    %ebx
    33c3:	add    $0x6522,%ebx
    33c9:	test   %ecx,%ecx
    33cb:	je     33e6 <cluDefaultPlane+0x32>
    33cd:	mov    -0x12a8(%ebx),%edx
    33d3:	mov    -0x12ac(%ebx),%eax
    33d9:	mov    %eax,0x8(%ecx)
    33dc:	mov    %edx,(%ecx)
    33de:	mov    %edx,0x4(%ecx)
    33e1:	mov    %edx,0xc(%ecx)
    33e4:	mov    %ecx,%eax
    33e6:	pop    %ebx
    33e7:	leave
    33e8:	ret
    33e9:	lea    0x0(%esi),%esi

000033ec <cluDefaultSphere>:
    33ec:	push   %ebp
    33ed:	mov    %esp,%ebp
    33ef:	push   %esi
    33f0:	mov    0x8(%ebp),%esi
    33f3:	push   %ebx
    33f4:	xor    %eax,%eax
    33f6:	call   33fb <cluDefaultSphere+0xf>
    33fb:	pop    %ebx
    33fc:	add    $0x64e9,%ebx
    3402:	test   %esi,%esi
    3404:	je     341a <cluDefaultSphere+0x2e>
    3406:	sub    $0xc,%esp
    3409:	push   %esi
    340a:	call   2b5c <clDefaultVertex@plt>
    340f:	mov    -0x12a8(%ebx),%eax
    3415:	mov    %eax,0xc(%esi)
    3418:	mov    %esi,%eax
    341a:	lea    -0x8(%ebp),%esp
    341d:	pop    %ebx
    341e:	pop    %esi
    341f:	leave
    3420:	ret
    3421:	lea    0x0(%esi),%esi

00003424 <cluDefaultCone>:
    3424:	push   %ebp
    3425:	mov    %esp,%ebp
    3427:	push   %esi
    3428:	mov    0x8(%ebp),%esi
    342b:	push   %ebx
    342c:	xor    %eax,%eax
    342e:	call   3433 <cluDefaultCone+0xf>
    3433:	pop    %ebx
    3434:	add    $0x64b1,%ebx
    343a:	test   %esi,%esi
    343c:	je     345d <cluDefaultCone+0x39>
    343e:	sub    $0xc,%esp
    3441:	push   %esi
    3442:	call   2b5c <clDefaultVertex@plt>
    3447:	lea    0xc(%esi),%edx
    344a:	mov    %edx,(%esp)
    344d:	call   2fdc <clDefaultNormal@plt>
    3452:	mov    -0x12a8(%ebx),%eax
    3458:	mov    %eax,0x18(%esi)
    345b:	mov    %esi,%eax
    345d:	lea    -0x8(%ebp),%esp
    3460:	pop    %ebx
    3461:	pop    %esi
    3462:	leave
    3463:	ret

00003464 <cluDefaultRay>:
    3464:	push   %ebp
    3465:	mov    %esp,%ebp
    3467:	push   %esi
    3468:	mov    0x8(%ebp),%esi
    346b:	push   %ebx
    346c:	xor    %eax,%eax
    346e:	call   3473 <cluDefaultRay+0xf>
    3473:	pop    %ebx
    3474:	add    $0x6471,%ebx
    347a:	test   %esi,%esi
    347c:	je     3494 <cluDefaultRay+0x30>
    347e:	sub    $0xc,%esp
    3481:	push   %esi
    3482:	call   2b5c <clDefaultVertex@plt>
    3487:	lea    0xc(%esi),%eax
    348a:	mov    %eax,(%esp)
    348d:	call   2fdc <clDefaultNormal@plt>
    3492:	mov    %esi,%eax
    3494:	lea    -0x8(%ebp),%esp
    3497:	pop    %ebx
    3498:	pop    %esi
    3499:	leave
    349a:	ret
    349b:	nop

0000349c <cluDefaultAlignedBox>:
    349c:	push   %ebp
    349d:	mov    %esp,%ebp
    349f:	push   %esi
    34a0:	mov    0x8(%ebp),%esi
    34a3:	push   %ebx
    34a4:	xor    %eax,%eax
    34a6:	call   34ab <cluDefaultAlignedBox+0xf>
    34ab:	pop    %ebx
    34ac:	add    $0x6439,%ebx
    34b2:	test   %esi,%esi
    34b4:	je     34cc <cluDefaultAlignedBox+0x30>
    34b6:	sub    $0xc,%esp
    34b9:	push   %esi
    34ba:	call   2b5c <clDefaultVertex@plt>
    34bf:	lea    0xc(%esi),%eax
    34c2:	mov    %eax,(%esp)
    34c5:	call   2b5c <clDefaultVertex@plt>
    34ca:	mov    %esi,%eax
    34cc:	lea    -0x8(%ebp),%esp
    34cf:	pop    %ebx
    34d0:	pop    %esi
    34d1:	leave
    34d2:	ret
    34d3:	nop

000034d4 <cluDeleteQuaternion>:
    34d4:	push   %ebp
    34d5:	mov    %esp,%ebp
    34d7:	push   %ebx
    34d8:	sub    $0x10,%esp
    34db:	call   34e0 <cluDeleteQuaternion+0xc>
    34e0:	pop    %ebx
    34e1:	add    $0x6404,%ebx
    34e7:	push   0x8(%ebp)
    34ea:	call   2f1c <free@plt>
    34ef:	mov    -0x4(%ebp),%ebx
    34f2:	leave
    34f3:	ret

000034f4 <cluDeletePlane>:
    34f4:	push   %ebp
    34f5:	mov    %esp,%ebp
    34f7:	push   %ebx
    34f8:	sub    $0x10,%esp
    34fb:	call   3500 <cluDeletePlane+0xc>
    3500:	pop    %ebx
    3501:	add    $0x63e4,%ebx
    3507:	push   0x8(%ebp)
    350a:	call   2f1c <free@plt>
    350f:	mov    -0x4(%ebp),%ebx
    3512:	leave
    3513:	ret

00003514 <cluDeleteSphere>:
    3514:	push   %ebp
    3515:	mov    %esp,%ebp
    3517:	push   %ebx
    3518:	sub    $0x10,%esp
    351b:	call   3520 <cluDeleteSphere+0xc>
    3520:	pop    %ebx
    3521:	add    $0x63c4,%ebx
    3527:	push   0x8(%ebp)
    352a:	call   2f1c <free@plt>
    352f:	mov    -0x4(%ebp),%ebx
    3532:	leave
    3533:	ret

00003534 <cluDeleteCone>:
    3534:	push   %ebp
    3535:	mov    %esp,%ebp
    3537:	push   %ebx
    3538:	sub    $0x10,%esp
    353b:	call   3540 <cluDeleteCone+0xc>
    3540:	pop    %ebx
    3541:	add    $0x63a4,%ebx
    3547:	push   0x8(%ebp)
    354a:	call   2f1c <free@plt>
    354f:	mov    -0x4(%ebp),%ebx
    3552:	leave
    3553:	ret

00003554 <cluDeleteRay>:
    3554:	push   %ebp
    3555:	mov    %esp,%ebp
    3557:	push   %ebx
    3558:	sub    $0x10,%esp
    355b:	call   3560 <cluDeleteRay+0xc>
    3560:	pop    %ebx
    3561:	add    $0x6384,%ebx
    3567:	push   0x8(%ebp)
    356a:	call   2f1c <free@plt>
    356f:	mov    -0x4(%ebp),%ebx
    3572:	leave
    3573:	ret

00003574 <cluDeleteAlignedBox>:
    3574:	push   %ebp
    3575:	mov    %esp,%ebp
    3577:	push   %ebx
    3578:	sub    $0x10,%esp
    357b:	call   3580 <cluDeleteAlignedBox+0xc>
    3580:	pop    %ebx
    3581:	add    $0x6364,%ebx
    3587:	push   0x8(%ebp)
    358a:	call   2f1c <free@plt>
    358f:	mov    -0x4(%ebp),%ebx
    3592:	leave
    3593:	ret

00003594 <cluVertexAdd>:
    3594:	push   %ebp
    3595:	mov    %esp,%ebp
    3597:	mov    0xc(%ebp),%edx
    359a:	mov    0x8(%ebp),%eax
    359d:	flds   (%edx)
    359f:	fadds  (%eax)
    35a1:	fstps  (%eax)
    35a3:	flds   0x4(%edx)
    35a6:	fadds  0x4(%eax)
    35a9:	fstps  0x4(%eax)
    35ac:	flds   0x8(%edx)
    35af:	fadds  0x8(%eax)
    35b2:	fstps  0x8(%eax)
    35b5:	leave
    35b6:	ret
    35b7:	nop

000035b8 <cluVertexSubtract>:
    35b8:	push   %ebp
    35b9:	mov    %esp,%ebp
    35bb:	mov    0xc(%ebp),%edx
    35be:	mov    0x8(%ebp),%eax
    35c1:	flds   (%edx)
    35c3:	fsubrs (%eax)
    35c5:	fstps  (%eax)
    35c7:	flds   0x4(%edx)
    35ca:	fsubrs 0x4(%eax)
    35cd:	fstps  0x4(%eax)
    35d0:	flds   0x8(%edx)
    35d3:	fsubrs 0x8(%eax)
    35d6:	fstps  0x8(%eax)
    35d9:	leave
    35da:	ret
    35db:	nop

000035dc <cluVertexTransform>:
    35dc:	push   %ebp
    35dd:	mov    %esp,%ebp
    35df:	push   %edi
    35e0:	push   %esi
    35e1:	push   %ebx
    35e2:	sub    $0x24,%esp
    35e5:	mov    0x8(%ebp),%edi
    35e8:	push   %edi
    35e9:	lea    -0x28(%ebp),%edx
    35ec:	mov    0xc(%ebp),%esi
    35ef:	call   35f4 <cluVertexTransform+0x18>
    35f4:	pop    %ebx
    35f5:	add    $0x62f0,%ebx
    35fb:	push   %edx
    35fc:	call   2aec <clCopyVertex@plt>
    3601:	flds   (%esi)
    3603:	flds   -0x28(%ebp)
    3606:	fmul   %st,%st(1)
    3608:	fxch   %st(1)
    360a:	fsts   (%edi)
    360c:	flds   0x4(%esi)
    360f:	fmul   %st(2),%st
    3611:	fsts   0x4(%edi)
    3614:	flds   0x8(%esi)
    3617:	fmulp  %st,%st(3)
    3619:	fxch   %st(2)
    361b:	fsts   0x8(%edi)
    361e:	flds   0x10(%esi)
    3621:	flds   -0x24(%ebp)
    3624:	fmul   %st,%st(1)
    3626:	fxch   %st(1)
    3628:	faddp  %st,%st(3)
    362a:	flds   0xc(%esi)
    362d:	fxch   %st(3)
    362f:	fsts   (%edi)
    3631:	flds   0x14(%esi)
    3634:	fmul   %st(2),%st
    3636:	faddp  %st,%st(5)
    3638:	fxch   %st(4)
    363a:	fsts   0x4(%edi)
    363d:	flds   0x18(%esi)
    3640:	fmulp  %st,%st(2)
    3642:	fxch   %st(1)
    3644:	faddp  %st,%st(2)
    3646:	fxch   %st(1)
    3648:	fsts   0x8(%edi)
    364b:	flds   0x20(%esi)
    364e:	flds   -0x20(%ebp)
    3651:	fmul   %st,%st(1)
    3653:	fxch   %st(1)
    3655:	faddp  %st,%st(5)
    3657:	fxch   %st(3)
    3659:	fadds  0x1c(%esi)
    365c:	fxch   %st(4)
    365e:	fsts   (%edi)
    3660:	flds   0x24(%esi)
    3663:	fmul   %st(4),%st
    3665:	faddp  %st,%st(3)
    3667:	fxch   %st(2)
    3669:	fsts   0x4(%edi)
    366c:	fxch   %st(3)
    366e:	fmuls  0x28(%esi)
    3671:	faddp  %st,%st(1)
    3673:	fsts   0x8(%edi)
    3676:	fxch   %st(1)
    3678:	fadds  0x30(%esi)
    367b:	fxch   %st(3)
    367d:	fadds  0x2c(%esi)
    3680:	fxch   %st(3)
    3682:	fsts   (%edi)
    3684:	fxch   %st(2)
    3686:	fadds  0x34(%esi)
    3689:	fsts   0x4(%edi)
    368c:	fxch   %st(1)
    368e:	fadds  0x38(%esi)
    3691:	fsts   0x8(%edi)
    3694:	fxch   %st(3)
    3696:	fadds  0x3c(%esi)
    3699:	flds   -0x12a8(%ebx)
    369f:	fxch   %st(1)
    36a1:	fucom  %st(1)
    36a3:	fnstsw %ax
    36a5:	fstp   %st(1)
    36a7:	and    $0x45,%ah
    36aa:	add    $0x10,%esp
    36ad:	xor    %edx,%edx
    36af:	cmp    $0x40,%ah
    36b2:	je     36c8 <cluVertexTransform+0xec>
    36b4:	fdivr  %st,%st(2)
    36b6:	fdivr  %st,%st(1)
    36b8:	fdivrp %st,%st(3)
    36ba:	fxch   %st(1)
    36bc:	fstps  (%edi)
    36be:	fstps  0x4(%edi)
    36c1:	fstps  0x8(%edi)
    36c4:	mov    %edi,%edx
    36c6:	jmp    36d0 <cluVertexTransform+0xf4>
    36c8:	fstp   %st(0)
    36ca:	fstp   %st(0)
    36cc:	fstp   %st(0)
    36ce:	fstp   %st(0)
    36d0:	lea    -0xc(%ebp),%esp
    36d3:	pop    %ebx
    36d4:	pop    %esi
    36d5:	mov    %edx,%eax
    36d7:	pop    %edi
    36d8:	leave
    36d9:	ret
    36da:	mov    %esi,%esi

000036dc <cluNormalDifference>:
    36dc:	push   %ebp
    36dd:	mov    %esp,%ebp
    36df:	mov    0x10(%ebp),%edx
    36e2:	flds   (%edx)
    36e4:	mov    0xc(%ebp),%ecx
    36e7:	mov    0x8(%ebp),%eax
    36ea:	fsubrs (%ecx)
    36ec:	fstps  (%eax)
    36ee:	flds   0x4(%edx)
    36f1:	fsubrs 0x4(%ecx)
    36f4:	fstps  0x4(%eax)
    36f7:	flds   0x8(%edx)
    36fa:	fsubrs 0x8(%ecx)
    36fd:	fstps  0x8(%eax)
    3700:	leave
    3701:	ret
    3702:	mov    %esi,%esi

00003704 <cluNormalAdd>:
    3704:	push   %ebp
    3705:	mov    %esp,%ebp
    3707:	mov    0xc(%ebp),%edx
    370a:	mov    0x8(%ebp),%eax
    370d:	flds   (%edx)
    370f:	fadds  (%eax)
    3711:	fstps  (%eax)
    3713:	flds   0x4(%edx)
    3716:	fadds  0x4(%eax)
    3719:	fstps  0x4(%eax)
    371c:	flds   0x8(%edx)
    371f:	fadds  0x8(%eax)
    3722:	fstps  0x8(%eax)
    3725:	leave
    3726:	ret
    3727:	nop

00003728 <cluNormalSubtract>:
    3728:	push   %ebp
    3729:	mov    %esp,%ebp
    372b:	mov    0xc(%ebp),%edx
    372e:	mov    0x8(%ebp),%eax
    3731:	flds   (%edx)
    3733:	fsubrs (%eax)
    3735:	fstps  (%eax)
    3737:	flds   0x4(%edx)
    373a:	fsubrs 0x4(%eax)
    373d:	fstps  0x4(%eax)
    3740:	flds   0x8(%edx)
    3743:	fsubrs 0x8(%eax)
    3746:	fstps  0x8(%eax)
    3749:	leave
    374a:	ret
    374b:	nop

0000374c <cluNormalScale>:
    374c:	push   %ebp
    374d:	mov    %esp,%ebp
    374f:	mov    0x8(%ebp),%eax
    3752:	flds   0xc(%ebp)
    3755:	flds   (%eax)
    3757:	fmul   %st(1),%st
    3759:	fstps  (%eax)
    375b:	flds   0x4(%eax)
    375e:	fmul   %st(1),%st
    3760:	fxch   %st(1)
    3762:	fmuls  0x8(%eax)
    3765:	fxch   %st(1)
    3767:	fstps  0x4(%eax)
    376a:	fstps  0x8(%eax)
    376d:	leave
    376e:	ret
    376f:	nop

00003770 <cluNormalTransform>:
    3770:	push   %ebp
    3771:	mov    %esp,%ebp
    3773:	push   %edi
    3774:	push   %esi
    3775:	push   %ebx
    3776:	sub    $0x24,%esp
    3779:	mov    0x8(%ebp),%esi
    377c:	push   %esi
    377d:	lea    -0x28(%ebp),%eax
    3780:	mov    0xc(%ebp),%edi
    3783:	call   3788 <cluNormalTransform+0x18>
    3788:	pop    %ebx
    3789:	add    $0x615c,%ebx
    378f:	push   %eax
    3790:	call   2c9c <clCopyNormal@plt>
    3795:	flds   (%edi)
    3797:	flds   -0x28(%ebp)
    379a:	fmul   %st,%st(1)
    379c:	fxch   %st(1)
    379e:	fsts   (%esi)
    37a0:	flds   0x4(%edi)
    37a3:	fmul   %st(2),%st
    37a5:	fsts   0x4(%esi)
    37a8:	flds   0x8(%edi)
    37ab:	fmulp  %st,%st(3)
    37ad:	fxch   %st(2)
    37af:	fsts   0x8(%esi)
    37b2:	flds   0x10(%edi)
    37b5:	flds   -0x24(%ebp)
    37b8:	fmul   %st,%st(1)
    37ba:	fxch   %st(1)
    37bc:	faddp  %st,%st(3)
    37be:	fxch   %st(2)
    37c0:	fsts   (%esi)
    37c2:	flds   0x14(%edi)
    37c5:	fmul   %st(3),%st
    37c7:	faddp  %st,%st(4)
    37c9:	fxch   %st(3)
    37cb:	fsts   0x4(%esi)
    37ce:	flds   0x18(%edi)
    37d1:	fmulp  %st,%st(3)
    37d3:	fxch   %st(2)
    37d5:	faddp  %st,%st(1)
    37d7:	fsts   0x8(%esi)
    37da:	flds   0x20(%edi)
    37dd:	flds   -0x20(%ebp)
    37e0:	fmul   %st,%st(1)
    37e2:	fxch   %st(4)
    37e4:	faddp  %st,%st(1)
    37e6:	fstps  (%esi)
    37e8:	flds   0x24(%edi)
    37eb:	fmul   %st(3),%st
    37ed:	faddp  %st,%st(2)
    37ef:	fxch   %st(1)
    37f1:	fstps  0x4(%esi)
    37f4:	fxch   %st(1)
    37f6:	fmuls  0x28(%edi)
    37f9:	faddp  %st,%st(1)
    37fb:	fstps  0x8(%esi)
    37fe:	lea    -0xc(%ebp),%esp
    3801:	pop    %ebx
    3802:	mov    %esi,%eax
    3804:	pop    %esi
    3805:	pop    %edi
    3806:	leave
    3807:	ret

00003808 <cluNormalMagnitude>:
    3808:	push   %ebp
    3809:	mov    %esp,%ebp
    380b:	mov    0x8(%ebp),%eax
    380e:	flds   (%eax)
    3810:	flds   0x4(%eax)
    3813:	fmul   %st(0),%st
    3815:	fxch   %st(1)
    3817:	fmul   %st(0),%st
    3819:	faddp  %st,%st(1)
    381b:	flds   0x8(%eax)
    381e:	fmul   %st(0),%st
    3820:	faddp  %st,%st(1)
    3822:	fsqrt
    3824:	leave
    3825:	ret
    3826:	mov    %esi,%esi

00003828 <cluNormalNormalise>:
    3828:	push   %ebp
    3829:	mov    %esp,%ebp
    382b:	push   %esi
    382c:	push   %ebx
    382d:	sub    $0xc,%esp
    3830:	mov    0x8(%ebp),%esi
    3833:	call   3838 <cluNormalNormalise+0x10>
    3838:	pop    %ebx
    3839:	add    $0x60ac,%ebx
    383f:	push   %esi
    3840:	call   2ddc <cluNormalMagnitude@plt>
    3845:	flds   -0x12a8(%ebx)
    384b:	fxch   %st(1)
    384d:	fucom  %st(1)
    384f:	fnstsw %ax
    3851:	fstp   %st(1)
    3853:	and    $0x45,%ah
    3856:	add    $0x10,%esp
    3859:	xor    %edx,%edx
    385b:	cmp    $0x40,%ah
    385e:	je     387a <cluNormalNormalise+0x52>
    3860:	flds   (%esi)
    3862:	fdiv   %st(1),%st
    3864:	fstps  (%esi)
    3866:	flds   0x4(%esi)
    3869:	fdiv   %st(1),%st
    386b:	fstps  0x4(%esi)
    386e:	flds   0x8(%esi)
    3871:	fdivp  %st,%st(1)
    3873:	fstps  0x8(%esi)
    3876:	mov    %esi,%edx
    3878:	jmp    387c <cluNormalNormalise+0x54>
    387a:	fstp   %st(0)
    387c:	lea    -0x8(%ebp),%esp
    387f:	pop    %ebx
    3880:	mov    %edx,%eax
    3882:	pop    %esi
    3883:	leave
    3884:	ret
    3885:	lea    0x0(%esi),%esi

00003888 <cluVertexDifference>:
    3888:	push   %ebp
    3889:	mov    %esp,%ebp
    388b:	push   %esi
    388c:	push   %ebx
    388d:	sub    $0x14,%esp
    3890:	push   0xc(%ebp)
    3893:	push   0x8(%ebp)
    3896:	lea    -0x18(%ebp),%esi
    3899:	push   %esi
    389a:	call   389f <cluVertexDifference+0x17>
    389f:	pop    %ebx
    38a0:	add    $0x6045,%ebx
    38a6:	call   2fac <cluNormalDifference@plt>
    38ab:	mov    %esi,(%esp)
    38ae:	call   2ddc <cluNormalMagnitude@plt>
    38b3:	lea    -0x8(%ebp),%esp
    38b6:	pop    %ebx
    38b7:	pop    %esi
    38b8:	leave
    38b9:	ret
    38ba:	mov    %esi,%esi

000038bc <cluNormalDotProduct>:
    38bc:	push   %ebp
    38bd:	mov    %esp,%ebp
    38bf:	mov    0xc(%ebp),%eax
    38c2:	mov    0x8(%ebp),%edx
    38c5:	flds   (%eax)
    38c7:	flds   0x4(%eax)
    38ca:	fmuls  0x4(%edx)
    38cd:	fxch   %st(1)
    38cf:	fmuls  (%edx)
    38d1:	faddp  %st,%st(1)
    38d3:	flds   0x8(%eax)
    38d6:	fmuls  0x8(%edx)
    38d9:	faddp  %st,%st(1)
    38db:	leave
    38dc:	ret
    38dd:	lea    0x0(%esi),%esi

000038e0 <cluNormalCrossProduct>:
    38e0:	push   %ebp
    38e1:	mov    %esp,%ebp
    38e3:	mov    0xc(%ebp),%ecx
    38e6:	mov    0x10(%ebp),%edx
    38e9:	flds   0x8(%ecx)
    38ec:	flds   0x8(%edx)
    38ef:	flds   0x4(%ecx)
    38f2:	fld    %st(2)
    38f4:	fmuls  0x4(%edx)
    38f7:	fxch   %st(1)
    38f9:	fmul   %st(2),%st
    38fb:	mov    0x8(%ebp),%eax
    38fe:	fsubp  %st,%st(1)
    3900:	fstps  (%eax)
    3902:	flds   (%edx)
    3904:	flds   (%ecx)
    3906:	fxch   %st(3)
    3908:	fmul   %st(1),%st
    390a:	fxch   %st(2)
    390c:	fmul   %st(3),%st
    390e:	fsubrp %st,%st(2)
    3910:	fxch   %st(1)
    3912:	fstps  0x4(%eax)
    3915:	fxch   %st(1)
    3917:	fmuls  0x4(%edx)
    391a:	fxch   %st(1)
    391c:	fmuls  0x4(%ecx)
    391f:	fsubrp %st,%st(1)
    3921:	fstps  0x8(%eax)
    3924:	leave
    3925:	ret
    3926:	mov    %esi,%esi

00003928 <cluMatrixTranslate>:
    3928:	push   %ebp
    3929:	mov    %esp,%ebp
    392b:	mov    0xc(%ebp),%edx
    392e:	mov    0x8(%ebp),%eax
    3931:	flds   (%edx)
    3933:	fadds  0x30(%eax)
    3936:	fstps  0x30(%eax)
    3939:	flds   0x4(%edx)
    393c:	fadds  0x34(%eax)
    393f:	fstps  0x34(%eax)
    3942:	flds   0x8(%edx)
    3945:	fadds  0x38(%eax)
    3948:	fstps  0x38(%eax)
    394b:	leave
    394c:	ret
    394d:	lea    0x0(%esi),%esi

00003950 <cluMatrixTransform>:
    3950:	push   %ebp
    3951:	mov    %esp,%ebp
    3953:	push   %edi
    3954:	push   %esi
    3955:	push   %ebx
    3956:	sub    $0xa4,%esp
    395c:	mov    0x8(%ebp),%edi
    395f:	push   %edi
    3960:	lea    -0x58(%ebp),%eax
    3963:	mov    0xc(%ebp),%esi
    3966:	call   396b <cluMatrixTransform+0x1b>
    396b:	pop    %ebx
    396c:	add    $0x5f79,%ebx
    3972:	push   %eax
    3973:	call   2a9c <clCopyMatrix@plt>
    3978:	flds   -0x58(%ebp)
    397b:	flds   -0x54(%ebp)
    397e:	flds   (%esi)
    3980:	flds   0x10(%esi)
    3983:	fsts   -0x5c(%ebp)
    3986:	fxch   %st(1)
    3988:	fmul   %st(3),%st
    398a:	fxch   %st(1)
    398c:	fmul   %st(2),%st
    398e:	flds   -0x50(%ebp)
    3991:	fxch   %st(2)
    3993:	faddp  %st,%st(1)
    3995:	flds   0x20(%esi)
    3998:	fsts   -0x60(%ebp)
    399b:	fmul   %st(2),%st
    399d:	flds   -0x4c(%ebp)
    39a0:	fxch   %st(2)
    39a2:	faddp  %st,%st(1)
    39a4:	flds   0x30(%esi)
    39a7:	fsts   -0x64(%ebp)
    39aa:	fmul   %st(2),%st
    39ac:	faddp  %st,%st(1)
    39ae:	fstps  (%edi)
    39b0:	flds   0x4(%esi)
    39b3:	flds   0x14(%esi)
    39b6:	fsts   -0x68(%ebp)
    39b9:	fxch   %st(1)
    39bb:	fmul   %st(5),%st
    39bd:	fxch   %st(1)
    39bf:	fmul   %st(4),%st
    39c1:	faddp  %st,%st(1)
    39c3:	flds   0x24(%esi)
    39c6:	fsts   -0x6c(%ebp)
    39c9:	fmul   %st(3),%st
    39cb:	faddp  %st,%st(1)
    39cd:	flds   0x34(%esi)
    39d0:	fsts   -0x70(%ebp)
    39d3:	fmul   %st(2),%st
    39d5:	faddp  %st,%st(1)
    39d7:	fstps  0x4(%edi)
    39da:	flds   0x18(%esi)
    39dd:	flds   0x8(%esi)
    39e0:	fxch   %st(1)
    39e2:	fsts   -0x74(%ebp)
    39e5:	fxch   %st(1)
    39e7:	fmul   %st(5),%st
    39e9:	fxch   %st(1)
    39eb:	fmul   %st(4),%st
    39ed:	faddp  %st,%st(1)
    39ef:	flds   0x28(%esi)
    39f2:	fsts   -0x78(%ebp)
    39f5:	fmul   %st(3),%st
    39f7:	faddp  %st,%st(1)
    39f9:	flds   0x38(%esi)
    39fc:	fsts   -0x7c(%ebp)
    39ff:	fmul   %st(2),%st
    3a01:	faddp  %st,%st(1)
    3a03:	fstps  0x8(%edi)
    3a06:	flds   0x1c(%esi)
    3a09:	flds   0x2c(%esi)
    3a0c:	fxch   %st(5)
    3a0e:	fmuls  0xc(%esi)
    3a11:	fxch   %st(4)
    3a13:	fmul   %st(1),%st
    3a15:	fxch   %st(1)
    3a17:	fstps  -0x80(%ebp)
    3a1a:	fxch   %st(2)
    3a1c:	fmul   %st(4),%st
    3a1e:	flds   0x3c(%esi)
    3a21:	fxch   %st(4)
    3a23:	faddp  %st,%st(3)
    3a25:	fxch   %st(1)
    3a27:	fmul   %st(3),%st
    3a29:	fxch   %st(2)
    3a2b:	faddp  %st,%st(1)
    3a2d:	fxch   %st(3)
    3a2f:	fstps  -0x84(%ebp)
    3a35:	faddp  %st,%st(2)
    3a37:	fstps  -0x88(%ebp)
    3a3d:	flds   (%esi)
    3a3f:	fxch   %st(1)
    3a41:	fstps  0xc(%edi)
    3a44:	flds   -0x5c(%ebp)
    3a47:	flds   -0x48(%ebp)
    3a4a:	fld    %st(2)
    3a4c:	fxch   %st(2)
    3a4e:	fmuls  -0x44(%ebp)
    3a51:	fxch   %st(2)
    3a53:	fmul   %st(1),%st
    3a55:	flds   -0x40(%ebp)
    3a58:	fxch   %st(1)
    3a5a:	faddp  %st,%st(3)
    3a5c:	flds   -0x60(%ebp)
    3a5f:	fmul   %st(1),%st
    3a61:	flds   -0x3c(%ebp)
    3a64:	fxch   %st(4)
    3a66:	faddp  %st,%st(1)
    3a68:	flds   -0x64(%ebp)
    3a6b:	fmul   %st(4),%st
    3a6d:	faddp  %st,%st(1)
    3a6f:	fstps  0x10(%edi)
    3a72:	flds   -0x68(%ebp)
    3a75:	flds   0x4(%esi)
    3a78:	fxch   %st(1)
    3a7a:	fmuls  -0x44(%ebp)
    3a7d:	fxch   %st(1)
    3a7f:	fsts   -0x8c(%ebp)
    3a85:	fmul   %st(3),%st
    3a87:	faddp  %st,%st(1)
    3a89:	flds   -0x6c(%ebp)
    3a8c:	fmul   %st(2),%st
    3a8e:	faddp  %st,%st(1)
    3a90:	flds   -0x70(%ebp)
    3a93:	fmul   %st(4),%st
    3a95:	faddp  %st,%st(1)
    3a97:	fstps  0x14(%edi)
    3a9a:	flds   -0x74(%ebp)
    3a9d:	flds   0x8(%esi)
    3aa0:	fxch   %st(1)
    3aa2:	fmuls  -0x44(%ebp)
    3aa5:	fxch   %st(1)
    3aa7:	fsts   -0x90(%ebp)
    3aad:	fmul   %st(3),%st
    3aaf:	faddp  %st,%st(1)
    3ab1:	flds   -0x78(%ebp)
    3ab4:	fmul   %st(2),%st
    3ab6:	faddp  %st,%st(1)
    3ab8:	flds   -0x7c(%ebp)
    3abb:	fmul   %st(4),%st
    3abd:	faddp  %st,%st(1)
    3abf:	flds   0xc(%esi)
    3ac2:	fxch   %st(1)
    3ac4:	fstps  0x18(%edi)
    3ac7:	flds   -0x80(%ebp)
    3aca:	fmuls  -0x44(%ebp)
    3acd:	fxch   %st(3)
    3acf:	fmul   %st(1),%st
    3ad1:	fxch   %st(2)
    3ad3:	fmuls  -0x84(%ebp)
    3ad9:	fxch   %st(2)
    3adb:	faddp  %st,%st(3)
    3add:	fxch   %st(3)
    3adf:	fmuls  -0x88(%ebp)
    3ae5:	fxch   %st(2)
    3ae7:	faddp  %st,%st(1)
    3ae9:	faddp  %st,%st(1)
    3aeb:	flds   -0x34(%ebp)
    3aee:	flds   0x10(%esi)
    3af1:	fxch   %st(2)
    3af3:	fstps  0x1c(%edi)
    3af6:	fld    %st(3)
    3af8:	flds   -0x38(%ebp)
    3afb:	fxch   %st(3)
    3afd:	fsts   -0x94(%ebp)
    3b03:	fxch   %st(1)
    3b05:	fmul   %st(3),%st
    3b07:	fxch   %st(1)
    3b09:	fmul   %st(2),%st
    3b0b:	faddp  %st,%st(1)
    3b0d:	flds   -0x60(%ebp)
    3b10:	fmuls  -0x30(%ebp)
    3b13:	flds   -0x2c(%ebp)
    3b16:	fxch   %st(2)
    3b18:	faddp  %st,%st(1)
    3b1a:	flds   -0x64(%ebp)
    3b1d:	fmul   %st(2),%st
    3b1f:	faddp  %st,%st(1)
    3b21:	fstps  0x20(%edi)
    3b24:	flds   -0x8c(%ebp)
    3b2a:	flds   0x14(%esi)
    3b2d:	fsts   -0x98(%ebp)
    3b33:	fxch   %st(1)
    3b35:	fmul   %st(4),%st
    3b37:	fxch   %st(1)
    3b39:	fmul   %st(3),%st
    3b3b:	faddp  %st,%st(1)
    3b3d:	flds   -0x6c(%ebp)
    3b40:	fmuls  -0x30(%ebp)
    3b43:	faddp  %st,%st(1)
    3b45:	flds   -0x70(%ebp)
    3b48:	fmul   %st(2),%st
    3b4a:	faddp  %st,%st(1)
    3b4c:	fstps  0x24(%edi)
    3b4f:	flds   0x18(%esi)
    3b52:	flds   -0x90(%ebp)
    3b58:	fxch   %st(1)
    3b5a:	fsts   -0x9c(%ebp)
    3b60:	fxch   %st(1)
    3b62:	fmul   %st(4),%st
    3b64:	fxch   %st(1)
    3b66:	fmul   %st(3),%st
    3b68:	faddp  %st,%st(1)
    3b6a:	flds   -0x78(%ebp)
    3b6d:	fmuls  -0x30(%ebp)
    3b70:	faddp  %st,%st(1)
    3b72:	flds   -0x7c(%ebp)
    3b75:	fmul   %st(2),%st
    3b77:	flds   0x1c(%esi)
    3b7a:	fxch   %st(2)
    3b7c:	faddp  %st,%st(1)
    3b7e:	fstps  0x28(%edi)
    3b81:	fmul   %st,%st(2)
    3b83:	flds   -0x84(%ebp)
    3b89:	fxch   %st(4)
    3b8b:	fmul   %st(5),%st
    3b8d:	fxch   %st(4)
    3b8f:	fmuls  -0x30(%ebp)
    3b92:	fxch   %st(4)
    3b94:	faddp  %st,%st(3)
    3b96:	fxch   %st(1)
    3b98:	fmuls  -0x88(%ebp)
    3b9e:	fxch   %st(2)
    3ba0:	faddp  %st,%st(3)
    3ba2:	flds   -0x28(%ebp)
    3ba5:	fxch   %st(3)
    3ba7:	faddp  %st,%st(2)
    3ba9:	flds   -0x94(%ebp)
    3baf:	flds   -0x24(%ebp)
    3bb2:	fmul   %st,%st(1)
    3bb4:	fxch   %st(6)
    3bb6:	fmul   %st(4),%st
    3bb8:	flds   0x20(%esi)
    3bbb:	fxch   %st(1)
    3bbd:	faddp  %st,%st(2)
    3bbf:	flds   -0x20(%ebp)
    3bc2:	fmul   %st,%st(1)
    3bc4:	fxch   %st(4)
    3bc6:	fstps  0x2c(%edi)
    3bc9:	faddp  %st,%st(1)
    3bcb:	flds   -0x1c(%ebp)
    3bce:	flds   -0x64(%ebp)
    3bd1:	fmul   %st(1),%st
    3bd3:	faddp  %st,%st(2)
    3bd5:	flds   -0x8c(%ebp)
    3bdb:	fmul   %st(5),%st
    3bdd:	fstps  -0x8c(%ebp)
    3be3:	flds   -0x98(%ebp)
    3be9:	fmul   %st(7),%st
    3beb:	fstps  -0x98(%ebp)
    3bf1:	flds   -0x8c(%ebp)
    3bf7:	fadds  -0x98(%ebp)
    3bfd:	fxch   %st(2)
    3bff:	fstps  0x30(%edi)
    3c02:	fxch   %st(1)
    3c04:	fstps  -0x8c(%ebp)
    3c0a:	flds   0x24(%esi)
    3c0d:	fmul   %st(3),%st
    3c0f:	fadds  -0x8c(%ebp)
    3c15:	fstps  -0x8c(%ebp)
    3c1b:	flds   -0x70(%ebp)
    3c1e:	fmul   %st(1),%st
    3c20:	fstps  -0x70(%ebp)
    3c23:	flds   -0x8c(%ebp)
    3c29:	fadds  -0x70(%ebp)
    3c2c:	fstps  0x34(%edi)
    3c2f:	flds   -0x90(%ebp)
    3c35:	fmul   %st(4),%st
    3c37:	fstps  -0x90(%ebp)
    3c3d:	flds   -0x9c(%ebp)
    3c43:	fmul   %st(6),%st
    3c45:	fstps  -0x9c(%ebp)
    3c4b:	flds   -0x90(%ebp)
    3c51:	fadds  -0x9c(%ebp)
    3c57:	fstps  -0x90(%ebp)
    3c5d:	flds   0x28(%esi)
    3c60:	fmul   %st(3),%st
    3c62:	fadds  -0x90(%ebp)
    3c68:	fstps  -0x90(%ebp)
    3c6e:	fxch   %st(4)
    3c70:	fmulp  %st,%st(3)
    3c72:	flds   -0x7c(%ebp)
    3c75:	fxch   %st(1)
    3c77:	fmulp  %st,%st(5)
    3c79:	fxch   %st(1)
    3c7b:	fmuls  0x2c(%esi)
    3c7e:	fxch   %st(1)
    3c80:	fmul   %st(3),%st
    3c82:	fxch   %st(2)
    3c84:	faddp  %st,%st(4)
    3c86:	fxch   %st(1)
    3c88:	fstps  -0x7c(%ebp)
    3c8b:	fxch   %st(1)
    3c8d:	fmuls  -0x88(%ebp)
    3c93:	flds   -0x90(%ebp)
    3c99:	fxch   %st(3)
    3c9b:	faddp  %st,%st(2)
    3c9d:	fxch   %st(2)
    3c9f:	fadds  -0x7c(%ebp)
    3ca2:	fxch   %st(1)
    3ca4:	fadd   %st(2),%st
    3ca6:	fxch   %st(1)
    3ca8:	fstps  0x38(%edi)
    3cab:	fstps  0x3c(%edi)
    3cae:	fstps  -0x88(%ebp)
    3cb4:	lea    -0xc(%ebp),%esp
    3cb7:	pop    %ebx
    3cb8:	pop    %esi
    3cb9:	mov    %edi,%eax
    3cbb:	pop    %edi
    3cbc:	leave
    3cbd:	ret
    3cbe:	mov    %esi,%esi

00003cc0 <cluMatrixInvert>:
    3cc0:	push   %ebp
    3cc1:	mov    %esp,%ebp
    3cc3:	push   %esi
    3cc4:	push   %ebx
    3cc5:	sub    $0x48,%esp
    3cc8:	mov    0x8(%ebp),%esi
    3ccb:	push   %esi
    3ccc:	lea    -0x48(%ebp),%eax
    3ccf:	call   3cd4 <cluMatrixInvert+0x14>
    3cd4:	pop    %ebx
    3cd5:	add    $0x5c10,%ebx
    3cdb:	push   %eax
    3cdc:	call   2a9c <clCopyMatrix@plt>
    3ce1:	flds   -0x44(%ebp)
    3ce4:	fsts   0x10(%esi)
    3ce7:	flds   -0x14(%ebp)
    3cea:	flds   -0x18(%ebp)
    3ced:	fxch   %st(2)
    3cef:	fchs
    3cf1:	fxch   %st(2)
    3cf3:	fmuls  (%esi)
    3cf5:	fxch   %st(2)
    3cf7:	fmul   %st(1),%st
    3cf9:	flds   -0x40(%ebp)
    3cfc:	fxch   %st(1)
    3cfe:	fsubp  %st,%st(3)
    3d00:	flds   -0x10(%ebp)
    3d03:	fxch   %st(1)
    3d05:	fsts   0x20(%esi)
    3d08:	flds   -0x30(%ebp)
    3d0b:	fxch   %st(1)
    3d0d:	fmul   %st(2),%st
    3d0f:	fxch   %st(1)
    3d11:	fsts   0x24(%esi)
    3d14:	fxch   %st(4)
    3d16:	fsubp  %st,%st(1)
    3d18:	fstps  0x30(%esi)
    3d1b:	flds   -0x24(%ebp)
    3d1e:	flds   0x14(%esi)
    3d21:	fxch   %st(1)
    3d23:	fsts   0x18(%esi)
    3d26:	flds   -0x38(%ebp)
    3d29:	flds   -0x28(%ebp)
    3d2c:	fxch   %st(3)
    3d2e:	fchs
    3d30:	fxch   %st(2)
    3d32:	fchs
    3d34:	fxch   %st(1)
    3d36:	fsts   0x4(%esi)
    3d39:	fxch   %st(3)
    3d3b:	fsts   0x8(%esi)
    3d3e:	fxch   %st(3)
    3d40:	fmuls  -0x18(%ebp)
    3d43:	fxch   %st(3)
    3d45:	fmuls  -0x18(%ebp)
    3d48:	fxch   %st(2)
    3d4a:	fmul   %st(5),%st
    3d4c:	fxch   %st(5)
    3d4e:	fmulp  %st,%st(1)
    3d50:	fxch   %st(5)
    3d52:	fmul   %st(3),%st
    3d54:	fxch   %st(4)
    3d56:	fsubp  %st,%st(2)
    3d58:	fxch   %st(2)
    3d5a:	fmuls  0x28(%esi)
    3d5d:	fxch   %st(4)
    3d5f:	fsubp  %st,%st(2)
    3d61:	fsubp  %st,%st(2)
    3d63:	fsubp  %st,%st(2)
    3d65:	fstps  0x34(%esi)
    3d68:	fstps  0x38(%esi)
    3d6b:	lea    -0x8(%ebp),%esp
    3d6e:	pop    %ebx
    3d6f:	mov    %esi,%eax
    3d71:	pop    %esi
    3d72:	leave
    3d73:	ret

00003d74 <cluQuaternionAdd>:
    3d74:	push   %ebp
    3d75:	mov    %esp,%ebp
    3d77:	mov    0xc(%ebp),%edx
    3d7a:	mov    0x8(%ebp),%eax
    3d7d:	flds   (%edx)
    3d7f:	fadds  (%eax)
    3d81:	fstps  (%eax)
    3d83:	flds   0x4(%edx)
    3d86:	fadds  0x4(%eax)
    3d89:	fstps  0x4(%eax)
    3d8c:	flds   0x8(%edx)
    3d8f:	fadds  0x8(%eax)
    3d92:	fstps  0x8(%eax)
    3d95:	flds   0xc(%edx)
    3d98:	fadds  0xc(%eax)
    3d9b:	fstps  0xc(%eax)
    3d9e:	leave
    3d9f:	ret

00003da0 <cluQuaternionSubtract>:
    3da0:	push   %ebp
    3da1:	mov    %esp,%ebp
    3da3:	mov    0xc(%ebp),%edx
    3da6:	mov    0x8(%ebp),%eax
    3da9:	flds   (%edx)
    3dab:	fsubrs (%eax)
    3dad:	fstps  (%eax)
    3daf:	flds   0x4(%edx)
    3db2:	fsubrs 0x4(%eax)
    3db5:	fstps  0x4(%eax)
    3db8:	flds   0x8(%edx)
    3dbb:	fsubrs 0x8(%eax)
    3dbe:	fstps  0x8(%eax)
    3dc1:	flds   0xc(%edx)
    3dc4:	fsubrs 0xc(%eax)
    3dc7:	fstps  0xc(%eax)
    3dca:	leave
    3dcb:	ret

00003dcc <cluQuaternionScale>:
    3dcc:	push   %ebp
    3dcd:	mov    %esp,%ebp
    3dcf:	mov    0x8(%ebp),%eax
    3dd2:	flds   0xc(%ebp)
    3dd5:	flds   (%eax)
    3dd7:	fmul   %st(1),%st
    3dd9:	fstps  (%eax)
    3ddb:	flds   0x4(%eax)
    3dde:	fmul   %st(1),%st
    3de0:	fstps  0x4(%eax)
    3de3:	flds   0x8(%eax)
    3de6:	fmul   %st(1),%st
    3de8:	fxch   %st(1)
    3dea:	fmuls  0xc(%eax)
    3ded:	fxch   %st(1)
    3def:	fstps  0x8(%eax)
    3df2:	fstps  0xc(%eax)
    3df5:	leave
    3df6:	ret
    3df7:	nop

00003df8 <cluQuaternionDotProduct>:
    3df8:	push   %ebp
    3df9:	mov    %esp,%ebp
    3dfb:	mov    0xc(%ebp),%eax
    3dfe:	mov    0x8(%ebp),%edx
    3e01:	flds   (%eax)
    3e03:	flds   0x4(%eax)
    3e06:	fmuls  0x4(%edx)
    3e09:	fxch   %st(1)
    3e0b:	fmuls  (%edx)
    3e0d:	faddp  %st,%st(1)
    3e0f:	flds   0x8(%eax)
    3e12:	fmuls  0x8(%edx)
    3e15:	faddp  %st,%st(1)
    3e17:	flds   0xc(%eax)
    3e1a:	fmuls  0xc(%edx)
    3e1d:	faddp  %st,%st(1)
    3e1f:	leave
    3e20:	ret
    3e21:	lea    0x0(%esi),%esi

00003e24 <cluQuaternionMultiply>:
    3e24:	push   %ebp
    3e25:	mov    %esp,%ebp
    3e27:	push   %edi
    3e28:	push   %esi
    3e29:	push   %ebx
    3e2a:	sub    $0x24,%esp
    3e2d:	mov    0x8(%ebp),%edi
    3e30:	push   %edi
    3e31:	lea    -0x28(%ebp),%eax
    3e34:	call   3e39 <cluQuaternionMultiply+0x15>
    3e39:	pop    %ebx
    3e3a:	add    $0x5aab,%ebx
    3e40:	push   %eax
    3e41:	mov    0xc(%ebp),%esi
    3e44:	call   2bdc <cluCopyQuaternion@plt>
    3e49:	flds   -0x1c(%ebp)
    3e4c:	flds   -0x28(%ebp)
    3e4f:	flds   0xc(%esi)
    3e52:	fld    %st(2)
    3e54:	flds   -0x24(%ebp)
    3e57:	fxch   %st(1)
    3e59:	fmuls  (%esi)
    3e5b:	fxch   %st(2)
    3e5d:	fmul   %st(3),%st
    3e5f:	flds   0x8(%esi)
    3e62:	fxch   %st(3)
    3e64:	faddp  %st,%st(1)
    3e66:	fld    %st(1)
    3e68:	flds   -0x20(%ebp)
    3e6b:	fxch   %st(1)
    3e6d:	fmul   %st(4),%st
    3e6f:	faddp  %st,%st(2)
    3e71:	fld    %st(0)
    3e73:	flds   0x4(%esi)
    3e76:	fmul   %st,%st(1)
    3e78:	fxch   %st(3)
    3e7a:	fsubp  %st,%st(1)
    3e7c:	flds   0xc(%esi)
    3e7f:	fxch   %st(1)
    3e81:	fstps  (%edi)
    3e83:	fmul   %st(3),%st
    3e85:	fxch   %st(2)
    3e87:	fmul   %st(6),%st
    3e89:	flds   (%esi)
    3e8b:	fxch   %st(1)
    3e8d:	faddp  %st,%st(3)
    3e8f:	fld    %st(1)
    3e91:	fmul   %st(1),%st
    3e93:	faddp  %st,%st(3)
    3e95:	fld    %st(5)
    3e97:	fmul   %st(5),%st
    3e99:	fsubrp %st,%st(3)
    3e9b:	fxch   %st(2)
    3e9d:	fstps  0x4(%edi)
    3ea0:	flds   0xc(%esi)
    3ea3:	fmul   %st(1),%st
    3ea5:	fxch   %st(4)
    3ea7:	fmul   %st(6),%st
    3ea9:	flds   0x4(%esi)
    3eac:	fxch   %st(1)
    3eae:	faddp  %st,%st(5)
    3eb0:	fld    %st(5)
    3eb2:	fmul   %st(1),%st
    3eb4:	faddp  %st,%st(5)
    3eb6:	fld    %st(3)
    3eb8:	fmul   %st(3),%st
    3eba:	fxch   %st(7)
    3ebc:	fmuls  0xc(%esi)
    3ebf:	fxch   %st(5)
    3ec1:	fsubp  %st,%st(7)
    3ec3:	fxch   %st(5)
    3ec5:	fmulp  %st,%st(2)
    3ec7:	fxch   %st(5)
    3ec9:	fstps  0x8(%edi)
    3ecc:	fsubrp %st,%st(2)
    3ece:	fmulp  %st,%st(2)
    3ed0:	fxch   %st(2)
    3ed2:	fmuls  0x8(%esi)
    3ed5:	fxch   %st(2)
    3ed7:	fsubp  %st,%st(1)
    3ed9:	fsubp  %st,%st(1)
    3edb:	fstps  0xc(%edi)
    3ede:	lea    -0xc(%ebp),%esp
    3ee1:	pop    %ebx
    3ee2:	pop    %esi
    3ee3:	mov    %edi,%eax
    3ee5:	pop    %edi
    3ee6:	leave
    3ee7:	ret

00003ee8 <cluQuaternionMagnitude>:
    3ee8:	push   %ebp
    3ee9:	mov    %esp,%ebp
    3eeb:	mov    0x8(%ebp),%eax
    3eee:	flds   (%eax)
    3ef0:	flds   0x4(%eax)
    3ef3:	fmul   %st(0),%st
    3ef5:	fxch   %st(1)
    3ef7:	fmul   %st(0),%st
    3ef9:	faddp  %st,%st(1)
    3efb:	flds   0x8(%eax)
    3efe:	fmul   %st(0),%st
    3f00:	faddp  %st,%st(1)
    3f02:	flds   0xc(%eax)
    3f05:	fmul   %st(0),%st
    3f07:	faddp  %st,%st(1)
    3f09:	fsqrt
    3f0b:	leave
    3f0c:	ret
    3f0d:	lea    0x0(%esi),%esi

00003f10 <cluQuaternionNormalise>:
    3f10:	push   %ebp
    3f11:	mov    %esp,%ebp
    3f13:	push   %esi
    3f14:	push   %ebx
    3f15:	sub    $0xc,%esp
    3f18:	mov    0x8(%ebp),%esi
    3f1b:	call   3f20 <cluQuaternionNormalise+0x10>
    3f20:	pop    %ebx
    3f21:	add    $0x59c4,%ebx
    3f27:	push   %esi
    3f28:	call   2c0c <cluQuaternionMagnitude@plt>
    3f2d:	flds   -0x12a8(%ebx)
    3f33:	fxch   %st(1)
    3f35:	fucom  %st(1)
    3f37:	fnstsw %ax
    3f39:	fstp   %st(1)
    3f3b:	and    $0x45,%ah
    3f3e:	add    $0x10,%esp
    3f41:	xor    %edx,%edx
    3f43:	cmp    $0x40,%ah
    3f46:	je     3f6a <cluQuaternionNormalise+0x5a>
    3f48:	flds   (%esi)
    3f4a:	fdiv   %st(1),%st
    3f4c:	fstps  (%esi)
    3f4e:	flds   0x4(%esi)
    3f51:	fdiv   %st(1),%st
    3f53:	fstps  0x4(%esi)
    3f56:	flds   0x8(%esi)
    3f59:	fdiv   %st(1),%st
    3f5b:	fstps  0x8(%esi)
    3f5e:	flds   0xc(%esi)
    3f61:	fdivp  %st,%st(1)
    3f63:	fstps  0xc(%esi)
    3f66:	mov    %esi,%edx
    3f68:	jmp    3f6c <cluQuaternionNormalise+0x5c>
    3f6a:	fstp   %st(0)
    3f6c:	lea    -0x8(%ebp),%esp
    3f6f:	pop    %ebx
    3f70:	mov    %edx,%eax
    3f72:	pop    %esi
    3f73:	leave
    3f74:	ret
    3f75:	lea    0x0(%esi),%esi

00003f78 <cluQuaternionAngle>:
    3f78:	push   %ebp
    3f79:	mov    %esp,%ebp
    3f7b:	push   %ebx
    3f7c:	sub    $0x14,%esp
    3f7f:	mov    0x8(%ebp),%eax
    3f82:	call   3f87 <cluQuaternionAngle+0xf>
    3f87:	pop    %ebx
    3f88:	add    $0x595d,%ebx
    3f8e:	flds   0xc(%eax)
    3f91:	fstpl  (%esp)
    3f94:	call   2fec <acos@plt>
    3f99:	fadd   %st(0),%st
    3f9b:	fmuls  -0x12a4(%ebx)
    3fa1:	fdivl  -0x128c(%ebx)
    3fa7:	fstps  -0x8(%ebp)
    3faa:	flds   -0x8(%ebp)
    3fad:	mov    -0x4(%ebp),%ebx
    3fb0:	leave
    3fb1:	ret
    3fb2:	mov    %esi,%esi

00003fb4 <cluQuaternionPower>:
    3fb4:	push   %ebp
    3fb5:	mov    %esp,%ebp
    3fb7:	push   %edi
    3fb8:	push   %esi
    3fb9:	push   %ebx
    3fba:	sub    $0x38,%esp
    3fbd:	mov    0x8(%ebp),%esi
    3fc0:	call   3fc5 <cluQuaternionPower+0x11>
    3fc5:	pop    %ebx
    3fc6:	add    $0x591f,%ebx
    3fcc:	push   %esi
    3fcd:	call   2d9c <cluQuaternionAngle@plt>
    3fd2:	pop    %ecx
    3fd3:	pop    %edi
    3fd4:	push   %esi
    3fd5:	lea    -0x28(%ebp),%edi
    3fd8:	push   %edi
    3fd9:	fstps  -0x2c(%ebp)
    3fdc:	call   2a5c <cluSetNormalQuaternionAxis@plt>
    3fe1:	flds   0xc(%ebp)
    3fe4:	pop    %eax
    3fe5:	pop    %edx
    3fe6:	fmuls  -0x2c(%ebp)
    3fe9:	fsts   (%esp)
    3fec:	push   %edi
    3fed:	push   %esi
    3fee:	fstps  0xc(%ebp)
    3ff1:	call   2f0c <cluSetQuaternionAxisAngle@plt>
    3ff6:	lea    -0xc(%ebp),%esp
    3ff9:	pop    %ebx
    3ffa:	pop    %esi
    3ffb:	pop    %edi
    3ffc:	leave
    3ffd:	ret
    3ffe:	mov    %esi,%esi

00004000 <cluQuaternionConjugate>:
    4000:	push   %ebp
    4001:	mov    %esp,%ebp
    4003:	mov    0x8(%ebp),%eax
    4006:	xorb   $0x80,0x3(%eax)
    400a:	xorb   $0x80,0x7(%eax)
    400e:	xorb   $0x80,0xb(%eax)
    4012:	leave
    4013:	ret

00004014 <cluQuaternionInvert>:
    4014:	push   %ebp
    4015:	mov    %esp,%ebp
    4017:	push   %ebx
    4018:	sub    $0x10,%esp
    401b:	push   0x8(%ebp)
    401e:	call   4023 <cluQuaternionInvert+0xf>
    4023:	pop    %ebx
    4024:	add    $0x58c1,%ebx
    402a:	call   2c4c <cluQuaternionNormalise@plt>
    402f:	mov    %eax,(%esp)
    4032:	call   2d3c <cluQuaternionConjugate@plt>
    4037:	mov    -0x4(%ebp),%ebx
    403a:	leave
    403b:	ret

0000403c <cluQuaternionEquals>:
    403c:	push   %ebp
    403d:	mov    %esp,%ebp
    403f:	push   %eax
    4040:	mov    0xc(%ebp),%ecx
    4043:	mov    0x8(%ebp),%edx
    4046:	flds   (%ecx)
    4048:	flds   0x4(%ecx)
    404b:	fxch   %st(1)
    404d:	fsubrs (%edx)
    404f:	fxch   %st(1)
    4051:	fsubrs 0x4(%edx)
    4054:	flds   0x8(%ecx)
    4057:	fsubrs 0x8(%edx)
    405a:	flds   0xc(%ecx)
    405d:	fxch   %st(3)
    405f:	fabs
    4061:	fxch   %st(2)
    4063:	fabs
    4065:	fxch   %st(3)
    4067:	fsubrs 0xc(%edx)
    406a:	fxch   %st(1)
    406c:	fabs
    406e:	fxch   %st(3)
    4070:	faddp  %st,%st(2)
    4072:	fxch   %st(1)
    4074:	faddp  %st,%st(2)
    4076:	fabs
    4078:	faddp  %st,%st(1)
    407a:	fstps  -0x4(%ebp)
    407d:	flds   -0x4(%ebp)
    4080:	flds   0x10(%ebp)
    4083:	fucompp
    4085:	fnstsw %ax
    4087:	test   $0x45,%ah
    408a:	jne    4094 <cluQuaternionEquals+0x58>
    408c:	mov    $0x1,%eax
    4091:	leave
    4092:	ret
    4093:	nop
    4094:	xor    %eax,%eax
    4096:	leave
    4097:	ret

00004098 <cluPlaneNormalise>:
    4098:	push   %ebp
    4099:	mov    %esp,%ebp
    409b:	push   %eax
    409c:	mov    0x8(%ebp),%eax
    409f:	flds   (%eax)
    40a1:	flds   0x4(%eax)
    40a4:	fld    %st(1)
    40a6:	fld    %st(1)
    40a8:	flds   0x8(%eax)
    40ab:	fxch   %st(1)
    40ad:	fmul   %st(3),%st
    40af:	fxch   %st(2)
    40b1:	fmul   %st(4),%st
    40b3:	faddp  %st,%st(2)
    40b5:	fld    %st(0)
    40b7:	fmul   %st(1),%st
    40b9:	faddp  %st,%st(2)
    40bb:	fxch   %st(1)
    40bd:	fsqrt
    40bf:	fld    %st(0)
    40c1:	fdivrp %st,%st(4)
    40c3:	fxch   %st(3)
    40c5:	fstps  (%eax)
    40c7:	fld    %st(2)
    40c9:	fdivrp %st,%st(2)
    40cb:	fxch   %st(1)
    40cd:	fstps  0x4(%eax)
    40d0:	fld    %st(1)
    40d2:	fdivrp %st,%st(1)
    40d4:	fxch   %st(1)
    40d6:	fdivrs 0xc(%eax)
    40d9:	fxch   %st(1)
    40db:	fstps  0x8(%eax)
    40de:	fstps  0xc(%eax)
    40e1:	leave
    40e2:	ret
    40e3:	nop

000040e4 <cluPlaneTransform>:
    40e4:	push   %ebp
    40e5:	mov    %esp,%ebp
    40e7:	push   %edi
    40e8:	push   %esi
    40e9:	push   %ebx
    40ea:	sub    $0x24,%esp
    40ed:	mov    0x8(%ebp),%esi
    40f0:	push   %esi
    40f1:	lea    -0x28(%ebp),%eax
    40f4:	mov    0xc(%ebp),%edi
    40f7:	call   40fc <cluPlaneTransform+0x18>
    40fc:	pop    %ebx
    40fd:	add    $0x57e8,%ebx
    4103:	push   %eax
    4104:	call   2ffc <cluCopyPlane@plt>
    4109:	flds   (%edi)
    410b:	flds   -0x28(%ebp)
    410e:	fmul   %st,%st(1)
    4110:	fxch   %st(1)
    4112:	fsts   (%esi)
    4114:	flds   0x4(%edi)
    4117:	fmul   %st(2),%st
    4119:	fsts   0x4(%esi)
    411c:	flds   0x8(%edi)
    411f:	fmulp  %st,%st(3)
    4121:	fxch   %st(2)
    4123:	fsts   0x8(%esi)
    4126:	flds   0x10(%edi)
    4129:	flds   -0x24(%ebp)
    412c:	fmul   %st,%st(1)
    412e:	fxch   %st(1)
    4130:	faddp  %st,%st(3)
    4132:	fxch   %st(2)
    4134:	fsts   (%esi)
    4136:	flds   0x14(%edi)
    4139:	fmul   %st(3),%st
    413b:	faddp  %st,%st(4)
    413d:	fxch   %st(3)
    413f:	fsts   0x4(%esi)
    4142:	flds   0x18(%edi)
    4145:	fmulp  %st,%st(3)
    4147:	fxch   %st(2)
    4149:	faddp  %st,%st(1)
    414b:	fsts   0x8(%esi)
    414e:	flds   0x20(%edi)
    4151:	flds   -0x20(%ebp)
    4154:	fmul   %st,%st(1)
    4156:	fxch   %st(1)
    4158:	faddp  %st,%st(4)
    415a:	fxch   %st(3)
    415c:	fsts   (%esi)
    415e:	flds   0x24(%edi)
    4161:	fmul   %st(4),%st
    4163:	faddp  %st,%st(3)
    4165:	fxch   %st(2)
    4167:	fsts   0x4(%esi)
    416a:	flds   0x28(%edi)
    416d:	fmulp  %st,%st(4)
    416f:	fxch   %st(3)
    4171:	faddp  %st,%st(1)
    4173:	fsts   0x8(%esi)
    4176:	flds   0x30(%edi)
    4179:	flds   -0x1c(%ebp)
    417c:	fmul   %st,%st(1)
    417e:	fxch   %st(3)
    4180:	faddp  %st,%st(1)
    4182:	fstps  (%esi)
    4184:	flds   0x34(%edi)
    4187:	fmul   %st(2),%st
    4189:	faddp  %st,%st(3)
    418b:	fxch   %st(2)
    418d:	fstps  0x4(%esi)
    4190:	flds   0x38(%edi)
    4193:	fmul   %st(1),%st
    4195:	faddp  %st,%st(2)
    4197:	fxch   %st(1)
    4199:	fstps  0x8(%esi)
    419c:	fmuls  0x3c(%edi)
    419f:	fstps  0xc(%esi)
    41a2:	lea    -0xc(%ebp),%esp
    41a5:	pop    %ebx
    41a6:	mov    %esi,%eax
    41a8:	pop    %esi
    41a9:	pop    %edi
    41aa:	leave
    41ab:	ret

000041ac <cluRayTransform>:
    41ac:	push   %ebp
    41ad:	mov    %esp,%ebp
    41af:	push   %edi
    41b0:	push   %esi
    41b1:	push   %ebx
    41b2:	sub    $0x14,%esp
    41b5:	mov    0xc(%ebp),%edi
    41b8:	mov    0x8(%ebp),%esi
    41bb:	push   %edi
    41bc:	call   41c1 <cluRayTransform+0x15>
    41c1:	pop    %ebx
    41c2:	add    $0x5723,%ebx
    41c8:	push   %esi
    41c9:	call   2b2c <cluVertexTransform@plt>
    41ce:	pop    %eax
    41cf:	pop    %edx
    41d0:	push   %edi
    41d1:	lea    0xc(%esi),%eax
    41d4:	push   %eax
    41d5:	call   2e1c <cluNormalTransform@plt>
    41da:	lea    -0xc(%ebp),%esp
    41dd:	pop    %ebx
    41de:	mov    %esi,%eax
    41e0:	pop    %esi
    41e1:	pop    %edi
    41e2:	leave
    41e3:	ret

000041e4 <cluAlignedBoxWidth>:
    41e4:	push   %ebp
    41e5:	mov    %esp,%ebp
    41e7:	mov    0x8(%ebp),%eax
    41ea:	flds   (%eax)
    41ec:	fsubrs 0xc(%eax)
    41ef:	leave
    41f0:	ret
    41f1:	lea    0x0(%esi),%esi

000041f4 <cluAlignedBoxHeight>:
    41f4:	push   %ebp
    41f5:	mov    %esp,%ebp
    41f7:	mov    0x8(%ebp),%eax
    41fa:	flds   0x4(%eax)
    41fd:	fsubrs 0x10(%eax)
    4200:	leave
    4201:	ret
    4202:	mov    %esi,%esi

00004204 <cluAlignedBoxDepth>:
    4204:	push   %ebp
    4205:	mov    %esp,%ebp
    4207:	mov    0x8(%ebp),%eax
    420a:	flds   0x8(%eax)
    420d:	fsubrs 0x14(%eax)
    4210:	leave
    4211:	ret
    4212:	mov    %esi,%esi

00004214 <cluAlignedBoxOrigin>:
    4214:	push   %ebp
    4215:	mov    %esp,%ebp
    4217:	push   %ebx
    4218:	sub    $0x10,%esp
    421b:	mov    0xc(%ebp),%eax
    421e:	flds   0x14(%eax)
    4221:	call   4226 <cluAlignedBoxOrigin+0x12>
    4226:	pop    %ebx
    4227:	add    $0x56be,%ebx
    422d:	fadds  0x8(%eax)
    4230:	flds   -0x12a0(%ebx)
    4236:	fmul   %st,%st(1)
    4238:	fxch   %st(1)
    423a:	fstps  0x8(%esp)
    423e:	flds   0x10(%eax)
    4241:	fadds  0x4(%eax)
    4244:	fmul   %st(1),%st
    4246:	fstps  0x4(%esp)
    424a:	flds   0xc(%eax)
    424d:	fadds  (%eax)
    424f:	fmulp  %st,%st(1)
    4251:	fstps  (%esp)
    4254:	push   0x8(%ebp)
    4257:	call   2bec <cluSetVertex@plt>
    425c:	mov    -0x4(%ebp),%ebx
    425f:	leave
    4260:	ret
    4261:	lea    0x0(%esi),%esi

00004264 <cluVertexDistance>:
    4264:	push   %ebp
    4265:	mov    %esp,%ebp
    4267:	push   %esi
    4268:	push   %ebx
    4269:	sub    $0x14,%esp
    426c:	push   0xc(%ebp)
    426f:	push   0x8(%ebp)
    4272:	lea    -0x18(%ebp),%esi
    4275:	push   %esi
    4276:	call   427b <cluVertexDistance+0x17>
    427b:	pop    %ebx
    427c:	add    $0x5669,%ebx
    4282:	call   2fac <cluNormalDifference@plt>
    4287:	mov    %esi,(%esp)
    428a:	call   2ddc <cluNormalMagnitude@plt>
    428f:	lea    -0x8(%ebp),%esp
    4292:	pop    %ebx
    4293:	pop    %esi
    4294:	leave
    4295:	ret
    4296:	mov    %esi,%esi

00004298 <cluPlaneDistance>:
    4298:	push   %ebp
    4299:	mov    %esp,%ebp
    429b:	mov    0xc(%ebp),%eax
    429e:	mov    0x8(%ebp),%edx
    42a1:	flds   (%eax)
    42a3:	flds   0x4(%eax)
    42a6:	fmuls  0x4(%edx)
    42a9:	fxch   %st(1)
    42ab:	fmuls  (%edx)
    42ad:	faddp  %st,%st(1)
    42af:	flds   0x8(%eax)
    42b2:	fmuls  0x8(%edx)
    42b5:	faddp  %st,%st(1)
    42b7:	fadds  0xc(%edx)
    42ba:	leave
    42bb:	ret

000042bc <cluPlaneIntersect>:
    42bc:	push   %ebp
    42bd:	mov    %esp,%ebp
    42bf:	push   %ebx
    42c0:	sub    $0xc,%esp
    42c3:	push   0xc(%ebp)
    42c6:	call   42cb <cluPlaneIntersect+0xf>
    42cb:	pop    %ebx
    42cc:	add    $0x5619,%ebx
    42d2:	push   0x8(%ebp)
    42d5:	call   2a7c <cluPlaneDistance@plt>
    42da:	flds   -0x12a8(%ebx)
    42e0:	fucompp
    42e2:	fnstsw %ax
    42e4:	add    $0x10,%esp
    42e7:	test   $0x5,%ah
    42ea:	sete   %al
    42ed:	movzbl %al,%eax
    42f0:	mov    -0x4(%ebp),%ebx
    42f3:	leave
    42f4:	ret
    42f5:	lea    0x0(%esi),%esi

000042f8 <cluPlaneIntersectSphere>:
    42f8:	push   %ebp
    42f9:	mov    %esp,%ebp
    42fb:	push   %esi
    42fc:	push   %ebx
    42fd:	mov    0xc(%ebp),%esi
    4300:	sub    $0x8,%esp
    4303:	push   %esi
    4304:	call   4309 <cluPlaneIntersectSphere+0x11>
    4309:	pop    %ebx
    430a:	add    $0x55db,%ebx
    4310:	push   0x8(%ebp)
    4313:	call   2a7c <cluPlaneDistance@plt>
    4318:	flds   0xc(%esi)
    431b:	fchs
    431d:	fucompp
    431f:	fnstsw %ax
    4321:	add    $0x10,%esp
    4324:	test   $0x5,%ah
    4327:	sete   %al
    432a:	lea    -0x8(%ebp),%esp
    432d:	pop    %ebx
    432e:	movzbl %al,%eax
    4331:	pop    %esi
    4332:	leave
    4333:	ret

00004334 <cluFrustumIntercept>:
    4334:	push   %ebp
    4335:	mov    %esp,%ebp
    4337:	push   %edi
    4338:	push   %esi
    4339:	push   %ebx
    433a:	sub    $0x14,%esp
    433d:	mov    0xc(%ebp),%esi
    4340:	push   %esi
    4341:	mov    0x8(%ebp),%edi
    4344:	call   4349 <cluFrustumIntercept+0x15>
    4349:	pop    %ebx
    434a:	add    $0x559b,%ebx
    4350:	push   %edi
    4351:	call   2f6c <cluPlaneIntersect@plt>
    4356:	add    $0x10,%esp
    4359:	xor    %edx,%edx
    435b:	test   %al,%al
    435d:	je     436c <cluFrustumIntercept+0x38>
    435f:	lea    -0xc(%ebp),%esp
    4362:	pop    %ebx
    4363:	pop    %esi
    4364:	mov    %edx,%eax
    4366:	pop    %edi
    4367:	leave
    4368:	ret
    4369:	lea    0x0(%esi),%esi
    436c:	sub    $0x8,%esp
    436f:	push   %esi
    4370:	lea    0x10(%edi),%eax
    4373:	push   %eax
    4374:	call   2f6c <cluPlaneIntersect@plt>
    4379:	add    $0x10,%esp
    437c:	xor    %edx,%edx
    437e:	test   %al,%al
    4380:	jne    435f <cluFrustumIntercept+0x2b>
    4382:	sub    $0x8,%esp
    4385:	push   %esi
    4386:	lea    0x20(%edi),%edx
    4389:	push   %edx
    438a:	call   2f6c <cluPlaneIntersect@plt>
    438f:	add    $0x10,%esp
    4392:	xor    %edx,%edx
    4394:	test   %al,%al
    4396:	jne    435f <cluFrustumIntercept+0x2b>
    4398:	sub    $0x8,%esp
    439b:	push   %esi
    439c:	lea    0x30(%edi),%ecx
    439f:	push   %ecx
    43a0:	call   2f6c <cluPlaneIntersect@plt>
    43a5:	add    $0x10,%esp
    43a8:	xor    %edx,%edx
    43aa:	test   %al,%al
    43ac:	jne    435f <cluFrustumIntercept+0x2b>
    43ae:	sub    $0x8,%esp
    43b1:	push   %esi
    43b2:	lea    0x40(%edi),%eax
    43b5:	push   %eax
    43b6:	call   2f6c <cluPlaneIntersect@plt>
    43bb:	add    $0x10,%esp
    43be:	xor    %edx,%edx
    43c0:	test   %al,%al
    43c2:	jne    435f <cluFrustumIntercept+0x2b>
    43c4:	sub    $0x8,%esp
    43c7:	push   %esi
    43c8:	lea    0x50(%edi),%esi
    43cb:	push   %esi
    43cc:	call   2f6c <cluPlaneIntersect@plt>
    43d1:	xor    %edx,%edx
    43d3:	add    $0x10,%esp
    43d6:	test   %al,%al
    43d8:	sete   %dl
    43db:	jmp    435f <cluFrustumIntercept+0x2b>
    43dd:	lea    0x0(%esi),%esi

000043e0 <cluFrustumInterceptSphere>:
    43e0:	push   %ebp
    43e1:	mov    %esp,%ebp
    43e3:	push   %edi
    43e4:	push   %esi
    43e5:	push   %ebx
    43e6:	sub    $0x14,%esp
    43e9:	mov    0xc(%ebp),%esi
    43ec:	push   %esi
    43ed:	mov    0x8(%ebp),%edi
    43f0:	call   43f5 <cluFrustumInterceptSphere+0x15>
    43f5:	pop    %ebx
    43f6:	add    $0x54ef,%ebx
    43fc:	push   %edi
    43fd:	call   2a2c <cluPlaneIntersectSphere@plt>
    4402:	add    $0x10,%esp
    4405:	xor    %edx,%edx
    4407:	test   %al,%al
    4409:	je     4418 <cluFrustumInterceptSphere+0x38>
    440b:	lea    -0xc(%ebp),%esp
    440e:	pop    %ebx
    440f:	pop    %esi
    4410:	mov    %edx,%eax
    4412:	pop    %edi
    4413:	leave
    4414:	ret
    4415:	lea    0x0(%esi),%esi
    4418:	sub    $0x8,%esp
    441b:	push   %esi
    441c:	lea    0x10(%edi),%eax
    441f:	push   %eax
    4420:	call   2a2c <cluPlaneIntersectSphere@plt>
    4425:	add    $0x10,%esp
    4428:	xor    %edx,%edx
    442a:	test   %al,%al
    442c:	jne    440b <cluFrustumInterceptSphere+0x2b>
    442e:	sub    $0x8,%esp
    4431:	push   %esi
    4432:	lea    0x20(%edi),%edx
    4435:	push   %edx
    4436:	call   2a2c <cluPlaneIntersectSphere@plt>
    443b:	add    $0x10,%esp
    443e:	xor    %edx,%edx
    4440:	test   %al,%al
    4442:	jne    440b <cluFrustumInterceptSphere+0x2b>
    4444:	sub    $0x8,%esp
    4447:	push   %esi
    4448:	lea    0x30(%edi),%ecx
    444b:	push   %ecx
    444c:	call   2a2c <cluPlaneIntersectSphere@plt>
    4451:	add    $0x10,%esp
    4454:	xor    %edx,%edx
    4456:	test   %al,%al
    4458:	jne    440b <cluFrustumInterceptSphere+0x2b>
    445a:	sub    $0x8,%esp
    445d:	push   %esi
    445e:	lea    0x40(%edi),%eax
    4461:	push   %eax
    4462:	call   2a2c <cluPlaneIntersectSphere@plt>
    4467:	add    $0x10,%esp
    446a:	xor    %edx,%edx
    446c:	test   %al,%al
    446e:	jne    440b <cluFrustumInterceptSphere+0x2b>
    4470:	sub    $0x8,%esp
    4473:	push   %esi
    4474:	lea    0x50(%edi),%esi
    4477:	push   %esi
    4478:	call   2a2c <cluPlaneIntersectSphere@plt>
    447d:	xor    %edx,%edx
    447f:	add    $0x10,%esp
    4482:	test   %al,%al
    4484:	sete   %dl
    4487:	jmp    440b <cluFrustumInterceptSphere+0x2b>
    4489:	lea    0x0(%esi),%esi

0000448c <cluSphereDistance>:
    448c:	push   %ebp
    448d:	mov    %esp,%ebp
    448f:	push   %esi
    4490:	push   %ebx
    4491:	sub    $0x8,%esp
    4494:	mov    0x8(%ebp),%esi
    4497:	push   0xc(%ebp)
    449a:	push   %esi
    449b:	call   44a0 <cluSphereDistance+0x14>
    44a0:	pop    %ebx
    44a1:	add    $0x5444,%ebx
    44a7:	call   2c5c <cluVertexDistance@plt>
    44ac:	fsubs  0xc(%esi)
    44af:	lea    -0x8(%ebp),%esp
    44b2:	pop    %ebx
    44b3:	pop    %esi
    44b4:	leave
    44b5:	ret
    44b6:	mov    %esi,%esi

000044b8 <cluSphereDistanceSphere>:
    44b8:	push   %ebp
    44b9:	mov    %esp,%ebp
    44bb:	push   %esi
    44bc:	push   %ebx
    44bd:	mov    0xc(%ebp),%esi
    44c0:	sub    $0x8,%esp
    44c3:	push   %esi
    44c4:	push   0x8(%ebp)
    44c7:	call   44cc <cluSphereDistanceSphere+0x14>
    44cc:	pop    %ebx
    44cd:	add    $0x5418,%ebx
    44d3:	call   2f5c <cluSphereDistance@plt>
    44d8:	fsubs  0xc(%esi)
    44db:	lea    -0x8(%ebp),%esp
    44de:	pop    %ebx
    44df:	pop    %esi
    44e0:	leave
    44e1:	ret
    44e2:	mov    %esi,%esi

000044e4 <cluRayDistanceSphere>:
    44e4:	push   %ebp
    44e5:	mov    %esp,%ebp
    44e7:	push   %edi
    44e8:	push   %esi
    44e9:	push   %ebx
    44ea:	sub    $0x30,%esp
    44ed:	mov    0xc(%ebp),%esi
    44f0:	push   %esi
    44f1:	push   0x8(%ebp)
    44f4:	lea    -0x28(%ebp),%edi
    44f7:	call   44fc <cluRayDistanceSphere+0x18>
    44fc:	pop    %ebx
    44fd:	add    $0x53e8,%ebx
    4503:	push   %edi
    4504:	call   2fac <cluNormalDifference@plt>
    4509:	pop    %ecx
    450a:	pop    %eax
    450b:	push   %edi
    450c:	push   %edi
    450d:	call   2f2c <cluNormalDotProduct@plt>
    4512:	flds   0xc(%esi)
    4515:	fmul   %st(0),%st
    4517:	fsubrp %st,%st(1)
    4519:	flds   -0x12a8(%ebx)
    451f:	fucomp %st(1)
    4521:	fnstsw %ax
    4523:	add    $0x10,%esp
    4526:	test   $0x1,%ah
    4529:	je     4562 <cluRayDistanceSphere+0x7e>
    452b:	sub    $0x8,%esp
    452e:	push   %edi
    452f:	mov    0x8(%ebp),%edx
    4532:	add    $0xc,%edx
    4535:	push   %edx
    4536:	fstps  -0x38(%ebp)
    4539:	call   2f2c <cluNormalDotProduct@plt>
    453e:	flds   -0x12a8(%ebx)
    4544:	fxch   %st(1)
    4546:	fucom  %st(1)
    4548:	fnstsw %ax
    454a:	add    $0x10,%esp
    454d:	test   $0x1,%ah
    4550:	flds   -0x38(%ebp)
    4553:	je     4572 <cluRayDistanceSphere+0x8e>
    4555:	fxch   %st(1)
    4557:	fmul   %st(0),%st
    4559:	fucompp
    455b:	fnstsw %ax
    455d:	test   $0x1,%ah
    4560:	jne    456a <cluRayDistanceSphere+0x86>
    4562:	fstp   %st(0)
    4564:	flds   -0x12ac(%ebx)
    456a:	lea    -0xc(%ebp),%esp
    456d:	pop    %ebx
    456e:	pop    %esi
    456f:	pop    %edi
    4570:	leave
    4571:	ret
    4572:	fstp   %st(0)
    4574:	fstp   %st(0)
    4576:	jmp    456a <cluRayDistanceSphere+0x86>

00004578 <cluSphereIntersect>:
    4578:	push   %ebp
    4579:	mov    %esp,%ebp
    457b:	push   %ebx
    457c:	sub    $0xc,%esp
    457f:	push   0xc(%ebp)
    4582:	call   4587 <cluSphereIntersect+0xf>
    4587:	pop    %ebx
    4588:	add    $0x535d,%ebx
    458e:	push   0x8(%ebp)
    4591:	call   2f5c <cluSphereDistance@plt>
    4596:	flds   -0x12a8(%ebx)
    459c:	fucompp
    459e:	fnstsw %ax
    45a0:	add    $0x10,%esp
    45a3:	test   $0x5,%ah
    45a6:	sete   %al
    45a9:	movzbl %al,%eax
    45ac:	mov    -0x4(%ebp),%ebx
    45af:	leave
    45b0:	ret
    45b1:	lea    0x0(%esi),%esi

000045b4 <cluSphereIntersectSphere>:
    45b4:	push   %ebp
    45b5:	mov    %esp,%ebp
    45b7:	push   %ebx
    45b8:	sub    $0xc,%esp
    45bb:	push   0xc(%ebp)
    45be:	call   45c3 <cluSphereIntersectSphere+0xf>
    45c3:	pop    %ebx
    45c4:	add    $0x5321,%ebx
    45ca:	push   0x8(%ebp)
    45cd:	call   2c2c <cluSphereDistanceSphere@plt>
    45d2:	flds   -0x12a8(%ebx)
    45d8:	fucompp
    45da:	fnstsw %ax
    45dc:	add    $0x10,%esp
    45df:	test   $0x5,%ah
    45e2:	sete   %al
    45e5:	movzbl %al,%eax
    45e8:	mov    -0x4(%ebp),%ebx
    45eb:	leave
    45ec:	ret
    45ed:	lea    0x0(%esi),%esi

000045f0 <cluSphereAddSphere>:
    45f0:	push   %ebp
    45f1:	mov    %esp,%ebp
    45f3:	push   %edi
    45f4:	push   %esi
    45f5:	push   %ebx
    45f6:	sub    $0x30,%esp
    45f9:	push   0xc(%ebp)
    45fc:	mov    0x10(%ebp),%esi
    45ff:	lea    -0x28(%ebp),%ecx
    4602:	push   %esi
    4603:	call   4608 <cluSphereAddSphere+0x18>
    4608:	pop    %ebx
    4609:	add    $0x52dc,%ebx
    460f:	push   %ecx
    4610:	mov    %ecx,-0x30(%ebp)
    4613:	mov    0x8(%ebp),%edi
    4616:	call   2fac <cluNormalDifference@plt>
    461b:	pop    %eax
    461c:	push   -0x30(%ebp)
    461f:	call   2ddc <cluNormalMagnitude@plt>
    4624:	mov    0xc(%ebp),%edx
    4627:	flds   0xc(%edx)
    462a:	fld    %st(0)
    462c:	fadd   %st(2),%st
    462e:	flds   0xc(%esi)
    4631:	fucom  %st(1)
    4633:	fnstsw %ax
    4635:	fstp   %st(1)
    4637:	add    $0x10,%esp
    463a:	test   $0x45,%ah
    463d:	jne    46b8 <cluSphereAddSphere+0xc8>
    463f:	fld    %st(0)
    4641:	fsub   %st(3),%st
    4643:	fstps  -0x34(%ebp)
    4646:	fld    %st(0)
    4648:	fadd   %st(3),%st
    464a:	fxch   %st(2)
    464c:	fucom  %st(2)
    464e:	fnstsw %ax
    4650:	fstp   %st(2)
    4652:	test   $0x45,%ah
    4655:	jne    4660 <cluSphereAddSphere+0x70>
    4657:	fstp   %st(0)
    4659:	fsub   %st(1),%st
    465b:	jmp    4662 <cluSphereAddSphere+0x72>
    465d:	lea    0x0(%esi),%esi
    4660:	fstp   %st(1)
    4662:	fxch   %st(1)
    4664:	fadds  -0x34(%ebp)
    4667:	sub    $0xc,%esp
    466a:	faddp  %st,%st(1)
    466c:	push   -0x30(%ebp)
    466f:	fstps  -0x2c(%ebp)
    4672:	call   2b1c <cluNormalNormalise@plt>
    4677:	flds   -0x2c(%ebp)
    467a:	fmuls  -0x12a0(%ebx)
    4680:	pop    %eax
    4681:	fsts   -0x2c(%ebp)
    4684:	fsubs  -0x34(%ebp)
    4687:	fstps  (%esp)
    468a:	push   -0x30(%ebp)
    468d:	call   2ebc <cluNormalScale@plt>
    4692:	pop    %ecx
    4693:	pop    %esi
    4694:	push   0xc(%ebp)
    4697:	push   %edi
    4698:	call   2aec <clCopyVertex@plt>
    469d:	pop    %eax
    469e:	pop    %edx
    469f:	push   -0x30(%ebp)
    46a2:	push   %edi
    46a3:	call   2c3c <cluVertexAdd@plt>
    46a8:	flds   -0x2c(%ebp)
    46ab:	fstps  0xc(%edi)
    46ae:	lea    -0xc(%ebp),%esp
    46b1:	pop    %ebx
    46b2:	pop    %esi
    46b3:	mov    %edi,%eax
    46b5:	pop    %edi
    46b6:	leave
    46b7:	ret
    46b8:	fxch   %st(1)
    46ba:	fsts   -0x34(%ebp)
    46bd:	fxch   %st(1)
    46bf:	jmp    4646 <cluSphereAddSphere+0x56>
    46c1:	lea    0x0(%esi),%esi

000046c4 <cluConeIntersect>:
    46c4:	push   %ebp
    46c5:	mov    %esp,%ebp
    46c7:	push   %edi
    46c8:	push   %esi
    46c9:	push   %ebx
    46ca:	sub    $0x40,%esp
    46cd:	mov    0x8(%ebp),%esi
    46d0:	push   %esi
    46d1:	push   0xc(%ebp)
    46d4:	lea    -0x28(%ebp),%edi
    46d7:	call   46dc <cluConeIntersect+0x18>
    46dc:	pop    %ebx
    46dd:	add    $0x5208,%ebx
    46e3:	push   %edi
    46e4:	call   2fac <cluNormalDifference@plt>
    46e9:	add    $0x14,%esp
    46ec:	push   %eax
    46ed:	call   2b1c <cluNormalNormalise@plt>
    46f2:	pop    %eax
    46f3:	pop    %edx
    46f4:	push   %edi
    46f5:	lea    0xc(%esi),%edx
    46f8:	push   %edx
    46f9:	call   2f2c <cluNormalDotProduct@plt>
    46fe:	fstpl  -0x30(%ebp)
    4701:	fldl   -0x128c(%ebx)
    4707:	fmuls  0x18(%esi)
    470a:	fdivs  -0x12a4(%ebx)
    4710:	sub    $0x10,%esp
    4713:	fstpl  (%esp)
    4716:	call   2d5c <cos@plt>
    471b:	fldl   -0x30(%ebp)
    471e:	fxch   %st(1)
    4720:	fucompp
    4722:	fnstsw %ax
    4724:	add    $0x20,%esp
    4727:	test   $0x5,%ah
    472a:	sete   %al
    472d:	lea    -0xc(%ebp),%esp
    4730:	pop    %ebx
    4731:	pop    %esi
    4732:	movzbl %al,%eax
    4735:	pop    %edi
    4736:	leave
    4737:	ret

00004738 <cluConeIntersectSphere>:
    4738:	push   %ebp
    4739:	mov    %esp,%ebp
    473b:	push   %esi
    473c:	push   %ebx
    473d:	sub    $0x24,%esp
    4740:	mov    0x8(%ebp),%esi
    4743:	push   %esi
    4744:	push   0xc(%ebp)
    4747:	lea    -0x28(%ebp),%eax
    474a:	call   474f <cluConeIntersectSphere+0x17>
    474f:	pop    %ebx
    4750:	add    $0x5195,%ebx
    4756:	push   %eax
    4757:	call   2afc <cluSetConeSphereVertex@plt>
    475c:	pop    %ecx
    475d:	pop    %eax
    475e:	lea    -0x1c(%ebp),%ecx
    4761:	push   %ecx
    4762:	lea    0xc(%esi),%edx
    4765:	push   %edx
    4766:	call   2f2c <cluNormalDotProduct@plt>
    476b:	fstpl  (%esp)
    476e:	call   2fec <acos@plt>
    4773:	flds   -0x10(%ebp)
    4776:	fadds  0x18(%esi)
    4779:	fldl   -0x128c(%ebx)
    477f:	fmulp  %st,%st(1)
    4781:	fdivs  -0x12a4(%ebx)
    4787:	fucompp
    4789:	fnstsw %ax
    478b:	add    $0x10,%esp
    478e:	test   $0x5,%ah
    4791:	sete   %al
    4794:	lea    -0x8(%ebp),%esp
    4797:	pop    %ebx
    4798:	movzbl %al,%eax
    479b:	pop    %esi
    479c:	leave
    479d:	ret
    479e:	mov    %esi,%esi

000047a0 <cluConeAddCone>:
    47a0:	push   %ebp
    47a1:	mov    %esp,%ebp
    47a3:	push   %edi
    47a4:	push   %esi
    47a5:	push   %ebx
    47a6:	sub    $0x94,%esp
    47ac:	mov    0x10(%ebp),%esi
    47af:	lea    0xc(%esi),%ecx
    47b2:	mov    0xc(%ebp),%edx
    47b5:	add    $0xc,%edx
    47b8:	push   %ecx
    47b9:	call   47be <cluConeAddCone+0x1e>
    47be:	pop    %ebx
    47bf:	add    $0x5126,%ebx
    47c5:	push   %edx
    47c6:	mov    %edx,-0x88(%ebp)
    47cc:	mov    %ecx,-0x8c(%ebp)
    47d2:	call   2f2c <cluNormalDotProduct@plt>
    47d7:	flds   -0x129c(%ebx)
    47dd:	pop    %eax
    47de:	fucom  %st(1)
    47e0:	fnstsw %ax
    47e2:	fstp   %st(1)
    47e4:	test   $0x45,%ah
    47e7:	pop    %edx
    47e8:	jne    4934 <cluConeAddCone+0x194>
    47ee:	sub    $0x8,%esp
    47f1:	fstpl  (%esp)
    47f4:	call   2fec <acos@plt>
    47f9:	fmuls  -0x12a4(%ebx)
    47ff:	fdivl  -0x128c(%ebx)
    4805:	fstps  -0x7c(%ebp)
    4808:	mov    0xc(%ebp),%edi
    480b:	flds   0x18(%edi)
    480e:	flds   -0x7c(%ebp)
    4811:	fld    %st(1)
    4813:	fadd   %st(1),%st
    4815:	flds   0x18(%esi)
    4818:	fucom  %st(1)
    481a:	fnstsw %ax
    481c:	fstp   %st(1)
    481e:	add    $0x10,%esp
    4821:	test   $0x45,%ah
    4824:	jne    490c <cluConeAddCone+0x16c>
    482a:	fld    %st(0)
    482c:	fsub   %st(2),%st
    482e:	fstps  -0x90(%ebp)
    4834:	fld    %st(0)
    4836:	fadd   %st(2),%st
    4838:	fxch   %st(3)
    483a:	fucom  %st(3)
    483c:	fnstsw %ax
    483e:	fstp   %st(3)
    4840:	test   $0x45,%ah
    4843:	jne    492b <cluConeAddCone+0x18b>
    4849:	fstp   %st(0)
    484b:	fsubr  %st,%st(1)
    484d:	fadds  -0x90(%ebp)
    4853:	sub    $0xc,%esp
    4856:	lea    -0x28(%ebp),%esi
    4859:	faddp  %st,%st(1)
    485b:	push   %esi
    485c:	lea    -0x38(%ebp),%edi
    485f:	fstps  -0x84(%ebp)
    4865:	call   2fdc <clDefaultNormal@plt>
    486a:	mov    %edi,(%esp)
    486d:	call   2c1c <cluDefaultQuaternion@plt>
    4872:	lea    -0x78(%ebp),%edx
    4875:	mov    %edx,-0x80(%ebp)
    4878:	mov    %edx,(%esp)
    487b:	call   2bcc <clDefaultMatrix@plt>
    4880:	add    $0xc,%esp
    4883:	push   -0x8c(%ebp)
    4889:	push   -0x88(%ebp)
    488f:	push   %esi
    4890:	call   2e2c <cluNormalCrossProduct@plt>
    4895:	flds   -0x84(%ebp)
    489b:	pop    %ecx
    489c:	fmuls  -0x12a0(%ebx)
    48a2:	pop    %eax
    48a3:	fsts   -0x84(%ebp)
    48a9:	fsubs  -0x90(%ebp)
    48af:	fstps  (%esp)
    48b2:	push   %esi
    48b3:	push   %edi
    48b4:	call   2f0c <cluSetQuaternionAxisAngle@plt>
    48b9:	pop    %eax
    48ba:	pop    %edx
    48bb:	push   %edi
    48bc:	push   -0x80(%ebp)
    48bf:	call   2bbc <cluSetMatrixOrientation@plt>
    48c4:	pop    %edi
    48c5:	pop    %eax
    48c6:	push   0xc(%ebp)
    48c9:	push   0x8(%ebp)
    48cc:	call   2aec <clCopyVertex@plt>
    48d1:	pop    %ecx
    48d2:	pop    %esi
    48d3:	mov    0x8(%ebp),%esi
    48d6:	push   -0x8c(%ebp)
    48dc:	add    $0xc,%esi
    48df:	push   %esi
    48e0:	call   2c9c <clCopyNormal@plt>
    48e5:	pop    %eax
    48e6:	pop    %edx
    48e7:	push   -0x80(%ebp)
    48ea:	push   %esi
    48eb:	call   2e1c <cluNormalTransform@plt>
    48f0:	mov    %esi,(%esp)
    48f3:	call   2b1c <cluNormalNormalise@plt>
    48f8:	mov    0x8(%ebp),%eax
    48fb:	flds   -0x84(%ebp)
    4901:	fstps  0x18(%eax)
    4904:	lea    -0xc(%ebp),%esp
    4907:	pop    %ebx
    4908:	pop    %esi
    4909:	pop    %edi
    490a:	leave
    490b:	ret
    490c:	fxch   %st(2)
    490e:	fsts   -0x90(%ebp)
    4914:	fxch   %st(2)
    4916:	fld    %st(0)
    4918:	fadd   %st(2),%st
    491a:	fxch   %st(3)
    491c:	fucom  %st(3)
    491e:	fnstsw %ax
    4920:	fstp   %st(3)
    4922:	test   $0x45,%ah
    4925:	je     4849 <cluConeAddCone+0xa9>
    492b:	fstp   %st(2)
    492d:	jmp    484d <cluConeAddCone+0xad>
    4932:	mov    %esi,%esi
    4934:	fstp   %st(0)
    4936:	push   -0x8c(%ebp)
    493c:	push   -0x88(%ebp)
    4942:	call   2f2c <cluNormalDotProduct@plt>
    4947:	flds   -0x12ac(%ebx)
    494d:	fxch   %st(1)
    494f:	fucomp %st(1)
    4951:	fnstsw %ax
    4953:	pop    %ecx
    4954:	test   $0x45,%ah
    4957:	pop    %edi
    4958:	je     47ee <cluConeAddCone+0x4e>
    495e:	fstp   %st(0)
    4960:	push   -0x8c(%ebp)
    4966:	push   -0x88(%ebp)
    496c:	call   2f2c <cluNormalDotProduct@plt>
    4971:	pop    %eax
    4972:	pop    %edx
    4973:	jmp    47ee <cluConeAddCone+0x4e>

00004978 <cluRayIntersectSphere>:
    4978:	push   %ebp
    4979:	mov    %esp,%ebp
    497b:	push   %edi
    497c:	push   %esi
    497d:	push   %ebx
    497e:	sub    $0x40,%esp
    4981:	mov    0xc(%ebp),%esi
    4984:	push   0x10(%ebp)
    4987:	push   %esi
    4988:	lea    -0x28(%ebp),%edi
    498b:	call   4990 <cluRayIntersectSphere+0x18>
    4990:	pop    %ebx
    4991:	add    $0x4f54,%ebx
    4997:	push   %edi
    4998:	call   2fac <cluNormalDifference@plt>
    499d:	pop    %ecx
    499e:	add    $0xc,%esi
    49a1:	pop    %eax
    49a2:	push   %esi
    49a3:	push   %esi
    49a4:	call   2f2c <cluNormalDotProduct@plt>
    49a9:	fstps  -0x30(%ebp)
    49ac:	pop    %eax
    49ad:	pop    %edx
    49ae:	push   %edi
    49af:	push   %esi
    49b0:	call   2f2c <cluNormalDotProduct@plt>
    49b5:	pop    %ecx
    49b6:	pop    %esi
    49b7:	fld    %st(0)
    49b9:	push   %edi
    49ba:	faddp  %st,%st(1)
    49bc:	push   %edi
    49bd:	fstps  -0x48(%ebp)
    49c0:	call   2f2c <cluNormalDotProduct@plt>
    49c5:	mov    0x10(%ebp),%edx
    49c8:	flds   0xc(%edx)
    49cb:	fmul   %st(0),%st
    49cd:	fsubrp %st,%st(1)
    49cf:	flds   -0x48(%ebp)
    49d2:	flds   -0x30(%ebp)
    49d5:	fld    %st(1)
    49d7:	fxch   %st(1)
    49d9:	fmuls  -0x1298(%ebx)
    49df:	fmulp  %st,%st(3)
    49e1:	fmul   %st(1),%st
    49e3:	fsubp  %st,%st(2)
    49e5:	flds   -0x12a8(%ebx)
    49eb:	fxch   %st(2)
    49ed:	fucom  %st(2)
    49ef:	fnstsw %ax
    49f1:	fstp   %st(2)
    49f3:	add    $0x10,%esp
    49f6:	test   $0x45,%ah
    49f9:	jne    4a2c <cluRayIntersectSphere+0xb4>
    49fb:	fld    %st(1)
    49fd:	fsqrt
    49ff:	fucom  %st(0)
    4a01:	fnstsw %ax
    4a03:	fxch   %st(1)
    4a05:	and    $0x45,%ah
    4a08:	fchs
    4a0a:	cmp    $0x40,%ah
    4a0d:	jne    4a6c <cluRayIntersectSphere+0xf4>
    4a0f:	fstp   %st(2)
    4a11:	fsubrp %st,%st(1)
    4a13:	flds   -0x30(%ebp)
    4a16:	fadd   %st(0),%st
    4a18:	fdivrp %st,%st(1)
    4a1a:	mov    0x8(%ebp),%ecx
    4a1d:	fstps  (%ecx)
    4a1f:	lea    -0xc(%ebp),%esp
    4a22:	pop    %ebx
    4a23:	pop    %esi
    4a24:	mov    $0x1,%eax
    4a29:	pop    %edi
    4a2a:	leave
    4a2b:	ret
    4a2c:	fldl   -0x1284(%ebx)
    4a32:	fucom  %st(2)
    4a34:	fnstsw %ax
    4a36:	test   $0x45,%ah
    4a39:	je     4a4c <cluRayIntersectSphere+0xd4>
    4a3b:	fstp   %st(0)
    4a3d:	fstp   %st(0)
    4a3f:	fstp   %st(0)
    4a41:	lea    -0xc(%ebp),%esp
    4a44:	pop    %ebx
    4a45:	pop    %esi
    4a46:	xor    %eax,%eax
    4a48:	pop    %edi
    4a49:	leave
    4a4a:	ret
    4a4b:	nop
    4a4c:	fxch   %st(2)
    4a4e:	fucomp %st(2)
    4a50:	fnstsw %ax
    4a52:	fstp   %st(1)
    4a54:	test   $0x45,%ah
    4a57:	jne    4a3f <cluRayIntersectSphere+0xc7>
    4a59:	flds   -0x30(%ebp)
    4a5c:	fmuls  -0x1294(%ebx)
    4a62:	fdivrp %st,%st(1)
    4a64:	mov    0x8(%ebp),%edx
    4a67:	fstps  (%edx)
    4a69:	jmp    4a1f <cluRayIntersectSphere+0xa7>
    4a6b:	nop
    4a6c:	fstp   %st(1)
    4a6e:	fxch   %st(1)
    4a70:	sub    $0x10,%esp
    4a73:	fstpl  (%esp)
    4a76:	fstpl  -0x48(%ebp)
    4a79:	call   29fc <sqrt@plt>
    4a7e:	fldl   -0x48(%ebp)
    4a81:	fsubp  %st,%st(1)
    4a83:	flds   -0x30(%ebp)
    4a86:	fadd   %st(0),%st
    4a88:	fdivrp %st,%st(1)
    4a8a:	mov    0x8(%ebp),%ecx
    4a8d:	add    $0x10,%esp
    4a90:	jmp    4a1d <cluRayIntersectSphere+0xa5>
    4a92:	mov    %esi,%esi

00004a94 <cluRayIntersectTriangle>:
    4a94:	push   %ebp
    4a95:	mov    %esp,%ebp
    4a97:	push   %edi
    4a98:	push   %esi
    4a99:	push   %ebx
    4a9a:	add    $0xffffff80,%esp
    4a9d:	mov    0x10(%ebp),%edi
    4aa0:	push   %edi
    4aa1:	push   0x14(%ebp)
    4aa4:	lea    -0x28(%ebp),%esi
    4aa7:	call   4aac <cluRayIntersectTriangle+0x18>
    4aac:	pop    %ebx
    4aad:	add    $0x4e38,%ebx
    4ab3:	push   %esi
    4ab4:	mov    %esi,-0x7c(%ebp)
    4ab7:	call   2fac <cluNormalDifference@plt>
    4abc:	add    $0xc,%esp
    4abf:	push   %edi
    4ac0:	lea    -0x38(%ebp),%ecx
    4ac3:	push   0x18(%ebp)
    4ac6:	push   %ecx
    4ac7:	mov    %ecx,-0x80(%ebp)
    4aca:	call   2fac <cluNormalDifference@plt>
    4acf:	add    $0xc,%esp
    4ad2:	mov    0xc(%ebp),%edx
    4ad5:	add    $0xc,%edx
    4ad8:	push   -0x80(%ebp)
    4adb:	push   %edx
    4adc:	lea    -0x48(%ebp),%esi
    4adf:	push   %esi
    4ae0:	mov    %edx,-0x78(%ebp)
    4ae3:	call   2e2c <cluNormalCrossProduct@plt>
    4ae8:	pop    %eax
    4ae9:	pop    %edx
    4aea:	push   %esi
    4aeb:	push   -0x7c(%ebp)
    4aee:	call   2f2c <cluNormalDotProduct@plt>
    4af3:	fld    %st(0)
    4af5:	fstps  -0x6c(%ebp)
    4af8:	fldl   -0x1284(%ebx)
    4afe:	fucompp
    4b00:	fnstsw %ax
    4b02:	add    $0x10,%esp
    4b05:	test   $0x45,%ah
    4b08:	jne    4b14 <cluRayIntersectTriangle+0x80>
    4b0a:	xor    %eax,%eax
    4b0c:	lea    -0xc(%ebp),%esp
    4b0f:	pop    %ebx
    4b10:	pop    %esi
    4b11:	pop    %edi
    4b12:	leave
    4b13:	ret
    4b14:	push   %ecx
    4b15:	push   %edi
    4b16:	push   0xc(%ebp)
    4b19:	lea    -0x58(%ebp),%edi
    4b1c:	push   %edi
    4b1d:	call   2fac <cluNormalDifference@plt>
    4b22:	pop    %eax
    4b23:	pop    %edx
    4b24:	push   %esi
    4b25:	push   %edi
    4b26:	call   2f2c <cluNormalDotProduct@plt>
    4b2b:	fstps  -0x70(%ebp)
    4b2e:	flds   -0x70(%ebp)
    4b31:	flds   -0x12a8(%ebx)
    4b37:	fucomp %st(1)
    4b39:	fnstsw %ax
    4b3b:	add    $0x10,%esp
    4b3e:	test   $0x45,%ah
    4b41:	je     4bdc <cluRayIntersectTriangle+0x148>
    4b47:	flds   -0x6c(%ebp)
    4b4a:	fxch   %st(1)
    4b4c:	fucompp
    4b4e:	fnstsw %ax
    4b50:	test   $0x45,%ah
    4b53:	je     4b0a <cluRayIntersectTriangle+0x76>
    4b55:	push   %ecx
    4b56:	push   -0x7c(%ebp)
    4b59:	push   %edi
    4b5a:	lea    -0x68(%ebp),%esi
    4b5d:	push   %esi
    4b5e:	call   2e2c <cluNormalCrossProduct@plt>
    4b63:	pop    %eax
    4b64:	pop    %edx
    4b65:	push   %esi
    4b66:	push   -0x78(%ebp)
    4b69:	call   2f2c <cluNormalDotProduct@plt>
    4b6e:	fstps  -0x74(%ebp)
    4b71:	flds   -0x74(%ebp)
    4b74:	flds   -0x12a8(%ebx)
    4b7a:	fucomp %st(1)
    4b7c:	fnstsw %ax
    4b7e:	add    $0x10,%esp
    4b81:	test   $0x45,%ah
    4b84:	je     4bdc <cluRayIntersectTriangle+0x148>
    4b86:	flds   -0x70(%ebp)
    4b89:	faddp  %st,%st(1)
    4b8b:	flds   -0x6c(%ebp)
    4b8e:	fxch   %st(1)
    4b90:	fucompp
    4b92:	fnstsw %ax
    4b94:	test   $0x45,%ah
    4b97:	je     4b0a <cluRayIntersectTriangle+0x76>
    4b9d:	sub    $0x8,%esp
    4ba0:	push   %esi
    4ba1:	push   -0x80(%ebp)
    4ba4:	call   2f2c <cluNormalDotProduct@plt>
    4ba9:	flds   -0x6c(%ebp)
    4bac:	fdivrs -0x12ac(%ebx)
    4bb2:	flds   -0x70(%ebp)
    4bb5:	fxch   %st(2)
    4bb7:	mov    0x8(%ebp),%edi
    4bba:	fmul   %st(1),%st
    4bbc:	fxch   %st(2)
    4bbe:	fmul   %st(1),%st
    4bc0:	fxch   %st(1)
    4bc2:	mov    $0x1,%eax
    4bc7:	fmuls  -0x74(%ebp)
    4bca:	fxch   %st(2)
    4bcc:	fstps  (%edi)
    4bce:	fstps  0x4(%edi)
    4bd1:	fstps  0x8(%edi)
    4bd4:	jmp    4b0c <cluRayIntersectTriangle+0x78>
    4bd9:	lea    0x0(%esi),%esi
    4bdc:	fstp   %st(0)
    4bde:	jmp    4b0a <cluRayIntersectTriangle+0x76>
    4be3:	nop

00004be4 <cluSetVertexRayT>:
    4be4:	push   %ebp
    4be5:	mov    %esp,%ebp
    4be7:	push   %edi
    4be8:	push   %esi
    4be9:	push   %ebx
    4bea:	sub    $0x24,%esp
    4bed:	mov    0xc(%ebp),%eax
    4bf0:	add    $0xc,%eax
    4bf3:	lea    -0x28(%ebp),%esi
    4bf6:	push   %eax
    4bf7:	call   4bfc <cluSetVertexRayT+0x18>
    4bfc:	pop    %ebx
    4bfd:	add    $0x4ce8,%ebx
    4c03:	push   %esi
    4c04:	mov    0x8(%ebp),%edi
    4c07:	call   2c9c <clCopyNormal@plt>
    4c0c:	pop    %ecx
    4c0d:	pop    %eax
    4c0e:	push   0x10(%ebp)
    4c11:	push   %esi
    4c12:	call   2ebc <cluNormalScale@plt>
    4c17:	pop    %eax
    4c18:	pop    %edx
    4c19:	push   0xc(%ebp)
    4c1c:	push   %edi
    4c1d:	call   2aec <clCopyVertex@plt>
    4c22:	pop    %ecx
    4c23:	pop    %eax
    4c24:	push   %esi
    4c25:	push   %edi
    4c26:	call   2c3c <cluVertexAdd@plt>
    4c2b:	lea    -0xc(%ebp),%esp
    4c2e:	pop    %ebx
    4c2f:	pop    %esi
    4c30:	mov    %edi,%eax
    4c32:	pop    %edi
    4c33:	leave
    4c34:	ret
    4c35:	lea    0x0(%esi),%esi

00004c38 <cluSetRayOriginDestination>:
    4c38:	push   %ebp
    4c39:	mov    %esp,%ebp
    4c3b:	push   %edi
    4c3c:	push   %esi
    4c3d:	push   %ebx
    4c3e:	sub    $0xc,%esp
    4c41:	mov    0xc(%ebp),%esi
    4c44:	push   0x8(%esi)
    4c47:	push   0x4(%esi)
    4c4a:	mov    0x8(%ebp),%edi
    4c4d:	push   (%esi)
    4c4f:	call   4c54 <cluSetRayOriginDestination+0x1c>
    4c54:	pop    %ebx
    4c55:	add    $0x4c90,%ebx
    4c5b:	push   %edi
    4c5c:	call   2bec <cluSetVertex@plt>
    4c61:	add    $0xc,%esp
    4c64:	push   %esi
    4c65:	push   0x10(%ebp)
    4c68:	lea    0xc(%edi),%eax
    4c6b:	push   %eax
    4c6c:	call   2fac <cluNormalDifference@plt>
    4c71:	lea    -0xc(%ebp),%esp
    4c74:	pop    %ebx
    4c75:	pop    %esi
    4c76:	mov    %edi,%eax
    4c78:	pop    %edi
    4c79:	leave
    4c7a:	ret
    4c7b:	nop

00004c7c <cluSphereVolume>:
    4c7c:	push   %ebp
    4c7d:	mov    %esp,%ebp
    4c7f:	push   %eax
    4c80:	mov    0x8(%ebp),%eax
    4c83:	flds   0xc(%eax)
    4c86:	call   4c8b <cluSphereVolume+0xf>
    4c8b:	pop    %ecx
    4c8c:	add    $0x4c59,%ecx
    4c92:	fld    %st(0)
    4c94:	fmull  -0x127c(%ecx)
    4c9a:	fmul   %st(1),%st
    4c9c:	fmulp  %st,%st(1)
    4c9e:	fstps  -0x4(%ebp)
    4ca1:	flds   -0x4(%ebp)
    4ca4:	leave
    4ca5:	ret
    4ca6:	mov    %esi,%esi

00004ca8 <cluConeVolume>:
    4ca8:	push   %ebp
    4ca9:	mov    %esp,%ebp
    4cab:	push   %esi
    4cac:	push   %ebx
    4cad:	sub    $0x10,%esp
    4cb0:	call   4cb5 <cluConeVolume+0xd>
    4cb5:	pop    %ebx
    4cb6:	add    $0x4c2f,%ebx
    4cbc:	mov    0x8(%ebp),%esi
    4cbf:	flds   0x18(%esi)
    4cc2:	flds   -0x12a4(%ebx)
    4cc8:	fxch   %st(1)
    4cca:	fucompp
    4ccc:	fnstsw %ax
    4cce:	test   $0x1,%ah
    4cd1:	je     4d24 <cluConeVolume+0x7c>
    4cd3:	lea    0xc(%esi),%edx
    4cd6:	sub    $0xc,%esp
    4cd9:	push   %edx
    4cda:	call   2ddc <cluNormalMagnitude@plt>
    4cdf:	fstpl  -0x18(%ebp)
    4ce2:	fldl   -0x128c(%ebx)
    4ce8:	fmuls  0x18(%esi)
    4ceb:	fdivs  -0x12a4(%ebx)
    4cf1:	sub    $0x10,%esp
    4cf4:	fstpl  (%esp)
    4cf7:	call   2e6c <tan@plt>
    4cfc:	fmull  -0x18(%ebp)
    4cff:	fstps  -0xc(%ebp)
    4d02:	flds   -0xc(%ebp)
    4d05:	fld    %st(0)
    4d07:	fmull  -0x1274(%ebx)
    4d0d:	fmulp  %st,%st(1)
    4d0f:	fmull  -0x18(%ebp)
    4d12:	fstps  -0xc(%ebp)
    4d15:	flds   -0xc(%ebp)
    4d18:	add    $0x10,%esp
    4d1b:	lea    -0x8(%ebp),%esp
    4d1e:	pop    %ebx
    4d1f:	pop    %esi
    4d20:	leave
    4d21:	ret
    4d22:	mov    %esi,%esi
    4d24:	flds   -0x1290(%ebx)
    4d2a:	lea    -0x8(%ebp),%esp
    4d2d:	pop    %ebx
    4d2e:	pop    %esi
    4d2f:	leave
    4d30:	ret
    4d31:	nop
    4d32:	nop
    4d33:	nop

00004d34 <cluMeshAddVertex>:
    4d34:	push   %ebp
    4d35:	mov    %esp,%ebp
    4d37:	push   %edi
    4d38:	push   %esi
    4d39:	push   %ebx
    4d3a:	sub    $0x14,%esp
    4d3d:	mov    0x8(%ebp),%esi
    4d40:	mov    0x14(%esi),%edi
    4d43:	lea    0x1(%edi),%edx
    4d46:	lea    (%edx,%edx,2),%eax
    4d49:	shl    $0x2,%eax
    4d4c:	mov    %edx,0x14(%esi)
    4d4f:	push   %eax
    4d50:	call   4d55 <cluMeshAddVertex+0x21>
    4d55:	pop    %ebx
    4d56:	add    $0x4b8f,%ebx
    4d5c:	push   0x18(%esi)
    4d5f:	call   2e5c <realloc@plt>
    4d64:	mov    %eax,0x18(%esi)
    4d67:	pop    %edx
    4d68:	pop    %ecx
    4d69:	lea    (%edi,%edi,2),%ecx
    4d6c:	push   0xc(%ebp)
    4d6f:	lea    (%eax,%ecx,4),%edx
    4d72:	push   %edx
    4d73:	call   2aec <clCopyVertex@plt>
    4d78:	mov    0x14(%esi),%eax
    4d7b:	add    $0x10,%esp
    4d7e:	cmp    $0x1,%eax
    4d81:	je     4eb4 <cluMeshAddVertex+0x180>
    4d87:	mov    0x1c(%esi),%edx
    4d8a:	test   %edx,%edx
    4d8c:	jne    4db8 <cluMeshAddVertex+0x84>
    4d8e:	mov    0x20(%esi),%edx
    4d91:	test   %edx,%edx
    4d93:	jne    4df8 <cluMeshAddVertex+0xc4>
    4d95:	mov    0x24(%esi),%edx
    4d98:	test   %edx,%edx
    4d9a:	jne    4e3c <cluMeshAddVertex+0x108>
    4da0:	mov    0x28(%esi),%eax
    4da3:	test   %eax,%eax
    4da5:	jne    4e7c <cluMeshAddVertex+0x148>
    4dab:	lea    -0xc(%ebp),%esp
    4dae:	pop    %ebx
    4daf:	pop    %esi
    4db0:	mov    %edi,%eax
    4db2:	pop    %edi
    4db3:	leave
    4db4:	ret
    4db5:	lea    0x0(%esi),%esi
    4db8:	sub    $0x8,%esp
    4dbb:	shl    $0x4,%eax
    4dbe:	push   %eax
    4dbf:	push   %edx
    4dc0:	call   2e5c <realloc@plt>
    4dc5:	mov    %eax,%edx
    4dc7:	mov    %eax,0x1c(%esi)
    4dca:	mov    0x10(%ebp),%eax
    4dcd:	add    $0x10,%esp
    4dd0:	test   %eax,%eax
    4dd2:	je     4f8a <cluMeshAddVertex+0x256>
    4dd8:	mov    %edi,%eax
    4dda:	sub    $0x8,%esp
    4ddd:	shl    $0x4,%eax
    4de0:	push   0x10(%ebp)
    4de3:	lea    (%edx,%eax,1),%ecx
    4de6:	push   %ecx
    4de7:	call   2a8c <clCopyColour@plt>
    4dec:	add    $0x10,%esp
    4def:	mov    0x20(%esi),%edx
    4df2:	test   %edx,%edx
    4df4:	je     4d95 <cluMeshAddVertex+0x61>
    4df6:	mov    %esi,%esi
    4df8:	mov    0x14(%esi),%ecx
    4dfb:	lea    (%ecx,%ecx,2),%eax
    4dfe:	sub    $0x8,%esp
    4e01:	shl    $0x2,%eax
    4e04:	push   %eax
    4e05:	push   %edx
    4e06:	call   2e5c <realloc@plt>
    4e0b:	mov    0x14(%ebp),%ecx
    4e0e:	add    $0x10,%esp
    4e11:	test   %ecx,%ecx
    4e13:	mov    %eax,0x20(%esi)
    4e16:	je     4f73 <cluMeshAddVertex+0x23f>
    4e1c:	sub    $0x8,%esp
    4e1f:	lea    (%edi,%edi,2),%ecx
    4e22:	push   0x14(%ebp)
    4e25:	lea    (%eax,%ecx,4),%eax
    4e28:	push   %eax
    4e29:	call   2c9c <clCopyNormal@plt>
    4e2e:	add    $0x10,%esp
    4e31:	mov    0x24(%esi),%edx
    4e34:	test   %edx,%edx
    4e36:	je     4da0 <cluMeshAddVertex+0x6c>
    4e3c:	mov    0x14(%esi),%eax
    4e3f:	sub    $0x8,%esp
    4e42:	shl    $0x3,%eax
    4e45:	push   %eax
    4e46:	push   %edx
    4e47:	call   2e5c <realloc@plt>
    4e4c:	mov    0x18(%ebp),%edx
    4e4f:	add    $0x10,%esp
    4e52:	test   %edx,%edx
    4e54:	mov    %eax,0x24(%esi)
    4e57:	je     4f5f <cluMeshAddVertex+0x22b>
    4e5d:	sub    $0x8,%esp
    4e60:	push   0x18(%ebp)
    4e63:	lea    (%eax,%edi,8),%ecx
    4e66:	push   %ecx
    4e67:	call   2eac <clCopyTexCoord@plt>
    4e6c:	add    $0x10,%esp
    4e6f:	mov    0x28(%esi),%eax
    4e72:	test   %eax,%eax
    4e74:	je     4dab <cluMeshAddVertex+0x77>
    4e7a:	mov    %esi,%esi
    4e7c:	sub    $0x8,%esp
    4e7f:	push   0x14(%esi)
    4e82:	push   %eax
    4e83:	call   2e5c <realloc@plt>
    4e88:	mov    %eax,0x28(%esi)
    4e8b:	mov    0x1c(%ebp),%esi
    4e8e:	add    $0x10,%esp
    4e91:	test   %esi,%esi
    4e93:	je     4fa3 <cluMeshAddVertex+0x26f>
    4e99:	sub    $0x8,%esp
    4e9c:	push   0x1c(%ebp)
    4e9f:	add    %edi,%eax
    4ea1:	push   %eax
    4ea2:	call   2e0c <clCopyEdgeFlag@plt>
    4ea7:	add    $0x10,%esp
    4eaa:	lea    -0xc(%ebp),%esp
    4ead:	pop    %ebx
    4eae:	pop    %esi
    4eaf:	mov    %edi,%eax
    4eb1:	pop    %edi
    4eb2:	leave
    4eb3:	ret
    4eb4:	mov    0x10(%ebp),%ecx
    4eb7:	test   %ecx,%ecx
    4eb9:	je     4ed9 <cluMeshAddVertex+0x1a5>
    4ebb:	sub    $0x8,%esp
    4ebe:	push   $0x10
    4ec0:	push   0x1c(%esi)
    4ec3:	call   2e5c <realloc@plt>
    4ec8:	mov    %eax,0x1c(%esi)
    4ecb:	pop    %edx
    4ecc:	pop    %ecx
    4ecd:	push   0x10(%ebp)
    4ed0:	push   %eax
    4ed1:	call   2a8c <clCopyColour@plt>
    4ed6:	add    $0x10,%esp
    4ed9:	mov    0x14(%ebp),%eax
    4edc:	test   %eax,%eax
    4ede:	je     4f06 <cluMeshAddVertex+0x1d2>
    4ee0:	mov    0x14(%esi),%ecx
    4ee3:	lea    (%ecx,%ecx,2),%edx
    4ee6:	sub    $0x8,%esp
    4ee9:	shl    $0x2,%edx
    4eec:	push   %edx
    4eed:	push   0x20(%esi)
    4ef0:	call   2e5c <realloc@plt>
    4ef5:	mov    %eax,0x20(%esi)
    4ef8:	pop    %edx
    4ef9:	pop    %ecx
    4efa:	push   0x14(%ebp)
    4efd:	push   %eax
    4efe:	call   2c9c <clCopyNormal@plt>
    4f03:	add    $0x10,%esp
    4f06:	mov    0x18(%ebp),%eax
    4f09:	test   %eax,%eax
    4f0b:	je     4f30 <cluMeshAddVertex+0x1fc>
    4f0d:	mov    0x14(%esi),%edx
    4f10:	sub    $0x8,%esp
    4f13:	shl    $0x3,%edx
    4f16:	push   %edx
    4f17:	push   0x24(%esi)
    4f1a:	call   2e5c <realloc@plt>
    4f1f:	mov    %eax,0x24(%esi)
    4f22:	pop    %edx
    4f23:	pop    %ecx
    4f24:	push   0x18(%ebp)
    4f27:	push   %eax
    4f28:	call   2eac <clCopyTexCoord@plt>
    4f2d:	add    $0x10,%esp
    4f30:	mov    0x1c(%ebp),%ecx
    4f33:	test   %ecx,%ecx
    4f35:	je     4dab <cluMeshAddVertex+0x77>
    4f3b:	sub    $0x8,%esp
    4f3e:	push   0x14(%esi)
    4f41:	push   0x28(%esi)
    4f44:	call   2e5c <realloc@plt>
    4f49:	mov    %eax,0x28(%esi)
    4f4c:	pop    %edx
    4f4d:	pop    %ecx
    4f4e:	push   0x1c(%ebp)
    4f51:	push   %eax
    4f52:	call   2e0c <clCopyEdgeFlag@plt>
    4f57:	add    $0x10,%esp
    4f5a:	jmp    4eaa <cluMeshAddVertex+0x176>
    4f5f:	sub    $0xc,%esp
    4f62:	lea    (%eax,%edi,8),%edx
    4f65:	push   %edx
    4f66:	call   2f7c <clDefaultTexCoord@plt>
    4f6b:	add    $0x10,%esp
    4f6e:	jmp    4e6f <cluMeshAddVertex+0x13b>
    4f73:	lea    (%edi,%edi,2),%ecx
    4f76:	sub    $0xc,%esp
    4f79:	lea    (%eax,%ecx,4),%eax
    4f7c:	push   %eax
    4f7d:	call   2fdc <clDefaultNormal@plt>
    4f82:	add    $0x10,%esp
    4f85:	jmp    4e31 <cluMeshAddVertex+0xfd>
    4f8a:	mov    %edi,%eax
    4f8c:	shl    $0x4,%eax
    4f8f:	sub    $0xc,%esp
    4f92:	lea    (%edx,%eax,1),%ecx
    4f95:	push   %ecx
    4f96:	call   300c <clDefaultColour@plt>
    4f9b:	add    $0x10,%esp
    4f9e:	jmp    4def <cluMeshAddVertex+0xbb>
    4fa3:	sub    $0xc,%esp
    4fa6:	add    %edi,%eax
    4fa8:	push   %eax
    4fa9:	call   2f4c <clDefaultEdgeFlag@plt>
    4fae:	add    $0x10,%esp
    4fb1:	jmp    4eaa <cluMeshAddVertex+0x176>
    4fb6:	mov    %esi,%esi

00004fb8 <cluMeshRemoveVertex>:
    4fb8:	push   %ebp
    4fb9:	mov    %esp,%ebp
    4fbb:	push   %edi
    4fbc:	push   %esi
    4fbd:	push   %ebx
    4fbe:	sub    $0xc,%esp
    4fc1:	mov    0x8(%ebp),%edx
    4fc4:	mov    0x14(%edx),%ecx
    4fc7:	mov    0xc(%ebp),%edi
    4fca:	lea    -0x1(%ecx),%eax
    4fcd:	call   4fd2 <cluMeshRemoveVertex+0x1a>
    4fd2:	pop    %ebx
    4fd3:	add    $0x4912,%ebx
    4fd9:	cmp    %edi,%eax
    4fdb:	jbe    5011 <cluMeshRemoveVertex+0x59>
    4fdd:	lea    (%edi,%edi,2),%ecx
    4fe0:	lea    0x0(,%ecx,4),%esi
    4fe7:	nop
    4fe8:	mov    0x8(%ebp),%edx
    4feb:	mov    0x18(%edx),%ecx
    4fee:	add    %esi,%ecx
    4ff0:	sub    $0x8,%esp
    4ff3:	lea    0xc(%ecx),%eax
    4ff6:	push   %eax
    4ff7:	push   %ecx
    4ff8:	call   2aec <clCopyVertex@plt>
    4ffd:	mov    0x8(%ebp),%edx
    5000:	mov    0x14(%edx),%ecx
    5003:	inc    %edi
    5004:	lea    -0x1(%ecx),%eax
    5007:	add    $0x10,%esp
    500a:	add    $0xc,%esi
    500d:	cmp    %edi,%eax
    500f:	ja     4fe8 <cluMeshRemoveVertex+0x30>
    5011:	mov    0x8(%ebp),%esi
    5014:	mov    0x1c(%esi),%edx
    5017:	test   %edx,%edx
    5019:	je     5058 <cluMeshRemoveVertex+0xa0>
    501b:	mov    0xc(%ebp),%edi
    501e:	lea    -0x1(%ecx),%eax
    5021:	cmp    %edi,%eax
    5023:	jbe    5058 <cluMeshRemoveVertex+0xa0>
    5025:	mov    %edi,%esi
    5027:	shl    $0x4,%esi
    502a:	jmp    5032 <cluMeshRemoveVertex+0x7a>
    502c:	mov    0x8(%ebp),%ecx
    502f:	mov    0x1c(%ecx),%edx
    5032:	lea    (%edx,%esi,1),%ecx
    5035:	sub    $0x8,%esp
    5038:	lea    0x10(%ecx),%edx
    503b:	push   %edx
    503c:	push   %ecx
    503d:	call   2a8c <clCopyColour@plt>
    5042:	mov    0x8(%ebp),%eax
    5045:	mov    0x14(%eax),%ecx
    5048:	inc    %edi
    5049:	lea    -0x1(%ecx),%edx
    504c:	add    $0x10,%esp
    504f:	add    $0x10,%esi
    5052:	cmp    %edi,%edx
    5054:	ja     502c <cluMeshRemoveVertex+0x74>
    5056:	mov    %esi,%esi
    5058:	mov    0x8(%ebp),%edi
    505b:	mov    0x20(%edi),%edx
    505e:	test   %edx,%edx
    5060:	je     50a4 <cluMeshRemoveVertex+0xec>
    5062:	mov    0xc(%ebp),%edi
    5065:	lea    -0x1(%ecx),%esi
    5068:	cmp    %edi,%esi
    506a:	jbe    50a4 <cluMeshRemoveVertex+0xec>
    506c:	lea    (%edi,%edi,2),%eax
    506f:	lea    0x0(,%eax,4),%esi
    5076:	jmp    507e <cluMeshRemoveVertex+0xc6>
    5078:	mov    0x8(%ebp),%ecx
    507b:	mov    0x20(%ecx),%edx
    507e:	lea    (%edx,%esi,1),%ecx
    5081:	sub    $0x8,%esp
    5084:	lea    0xc(%ecx),%edx
    5087:	push   %edx
    5088:	push   %ecx
    5089:	call   2c9c <clCopyNormal@plt>
    508e:	mov    0x8(%ebp),%eax
    5091:	mov    0x14(%eax),%ecx
    5094:	inc    %edi
    5095:	lea    -0x1(%ecx),%edx
    5098:	add    $0x10,%esp
    509b:	add    $0xc,%esi
    509e:	cmp    %edi,%edx
    50a0:	ja     5078 <cluMeshRemoveVertex+0xc0>
    50a2:	mov    %esi,%esi
    50a4:	mov    0x8(%ebp),%edi
    50a7:	mov    0x24(%edi),%edx
    50aa:	test   %edx,%edx
    50ac:	je     50e4 <cluMeshRemoveVertex+0x12c>
    50ae:	mov    0xc(%ebp),%esi
    50b1:	lea    -0x1(%ecx),%eax
    50b4:	cmp    %esi,%eax
    50b6:	ja     50c2 <cluMeshRemoveVertex+0x10a>
    50b8:	jmp    50e4 <cluMeshRemoveVertex+0x12c>
    50ba:	mov    %esi,%esi
    50bc:	mov    0x8(%ebp),%ecx
    50bf:	mov    0x24(%ecx),%edx
    50c2:	lea    (%edx,%esi,8),%eax
    50c5:	sub    $0x8,%esp
    50c8:	lea    0x8(%eax),%ecx
    50cb:	push   %ecx
    50cc:	push   %eax
    50cd:	call   2eac <clCopyTexCoord@plt>
    50d2:	mov    0x8(%ebp),%edi
    50d5:	mov    0x14(%edi),%ecx
    50d8:	inc    %esi
    50d9:	lea    -0x1(%ecx),%edx
    50dc:	add    $0x10,%esp
    50df:	cmp    %esi,%edx
    50e1:	ja     50bc <cluMeshRemoveVertex+0x104>
    50e3:	nop
    50e4:	mov    0x8(%ebp),%edx
    50e7:	mov    0x28(%edx),%esi
    50ea:	test   %esi,%esi
    50ec:	je     5104 <cluMeshRemoveVertex+0x14c>
    50ee:	mov    0xc(%ebp),%edx
    50f1:	lea    -0x1(%ecx),%edi
    50f4:	jmp    5100 <cluMeshRemoveVertex+0x148>
    50f6:	mov    %esi,%esi
    50f8:	mov    0x1(%esi,%edx,1),%al
    50fc:	mov    %al,(%esi,%edx,1)
    50ff:	inc    %edx
    5100:	cmp    %edx,%edi
    5102:	ja     50f8 <cluMeshRemoveVertex+0x140>
    5104:	lea    -0x1(%ecx),%edx
    5107:	lea    (%edx,%edx,2),%ecx
    510a:	sub    $0x8,%esp
    510d:	mov    0x8(%ebp),%edi
    5110:	shl    $0x2,%ecx
    5113:	mov    %edx,0x14(%edi)
    5116:	push   %ecx
    5117:	push   0x18(%edi)
    511a:	call   2e5c <realloc@plt>
    511f:	mov    0x8(%ebp),%esi
    5122:	mov    0x1c(%esi),%edx
    5125:	add    $0x10,%esp
    5128:	test   %edx,%edx
    512a:	mov    %eax,0x18(%esi)
    512d:	jne    515a <cluMeshRemoveVertex+0x1a2>
    512f:	mov    0x8(%ebp),%ecx
    5132:	mov    0x20(%ecx),%edx
    5135:	test   %edx,%edx
    5137:	jne    517d <cluMeshRemoveVertex+0x1c5>
    5139:	mov    0x8(%ebp),%ecx
    513c:	mov    0x24(%ecx),%edx
    513f:	test   %edx,%edx
    5141:	jne    51a3 <cluMeshRemoveVertex+0x1eb>
    5143:	mov    0x8(%ebp),%ecx
    5146:	mov    0x28(%ecx),%eax
    5149:	test   %eax,%eax
    514b:	jne    51c6 <cluMeshRemoveVertex+0x20e>
    514d:	lea    -0xc(%ebp),%esp
    5150:	pop    %ebx
    5151:	pop    %esi
    5152:	mov    $0x1,%eax
    5157:	pop    %edi
    5158:	leave
    5159:	ret
    515a:	mov    0x14(%esi),%eax
    515d:	sub    $0x8,%esp
    5160:	shl    $0x4,%eax
    5163:	push   %eax
    5164:	push   %edx
    5165:	call   2e5c <realloc@plt>
    516a:	mov    0x8(%ebp),%ecx
    516d:	mov    0x20(%ecx),%edx
    5170:	mov    0x8(%ebp),%esi
    5173:	add    $0x10,%esp
    5176:	test   %edx,%edx
    5178:	mov    %eax,0x1c(%esi)
    517b:	je     5139 <cluMeshRemoveVertex+0x181>
    517d:	mov    0x14(%ecx),%esi
    5180:	lea    (%esi,%esi,2),%ecx
    5183:	sub    $0x8,%esp
    5186:	shl    $0x2,%ecx
    5189:	push   %ecx
    518a:	push   %edx
    518b:	call   2e5c <realloc@plt>
    5190:	mov    0x8(%ebp),%ecx
    5193:	mov    0x24(%ecx),%edx
    5196:	mov    0x8(%ebp),%edi
    5199:	add    $0x10,%esp
    519c:	test   %edx,%edx
    519e:	mov    %eax,0x20(%edi)
    51a1:	je     5143 <cluMeshRemoveVertex+0x18b>
    51a3:	mov    0x14(%ecx),%eax
    51a6:	sub    $0x8,%esp
    51a9:	shl    $0x3,%eax
    51ac:	push   %eax
    51ad:	push   %edx
    51ae:	call   2e5c <realloc@plt>
    51b3:	mov    0x8(%ebp),%edx
    51b6:	mov    0x8(%ebp),%ecx
    51b9:	mov    %eax,0x24(%edx)
    51bc:	mov    0x28(%ecx),%eax
    51bf:	add    $0x10,%esp
    51c2:	test   %eax,%eax
    51c4:	je     514d <cluMeshRemoveVertex+0x195>
    51c6:	sub    $0x8,%esp
    51c9:	push   0x14(%ecx)
    51cc:	push   %eax
    51cd:	call   2e5c <realloc@plt>
    51d2:	mov    0x8(%ebp),%edi
    51d5:	mov    %eax,0x28(%edi)
    51d8:	add    $0x10,%esp
    51db:	lea    -0xc(%ebp),%esp
    51de:	pop    %ebx
    51df:	pop    %esi
    51e0:	mov    $0x1,%eax
    51e5:	pop    %edi
    51e6:	leave
    51e7:	ret

000051e8 <cluMeshGenerateNormals>:
    51e8:	push   %ebp
    51e9:	mov    %esp,%ebp
    51eb:	push   %edi
    51ec:	push   %esi
    51ed:	push   %ebx
    51ee:	sub    $0x4c,%esp
    51f1:	mov    0x8(%ebp),%eax
    51f4:	mov    0x2c(%eax),%ecx
    51f7:	call   51fc <cluMeshGenerateNormals+0x14>
    51fc:	pop    %ebx
    51fd:	add    $0x46e8,%ebx
    5203:	xor    %esi,%esi
    5205:	xor    %edx,%edx
    5207:	cmp    $0x0,%ecx
    520a:	jbe    52f4 <cluMeshGenerateNormals+0x10c>
    5210:	mov    0x30(%eax),%edi
    5213:	nop
    5214:	mov    (%edi,%edx,4),%eax
    5217:	mov    (%eax),%eax
    5219:	sub    $0x4,%eax
    521c:	cmp    $0x5,%eax
    521f:	ja     5226 <cluMeshGenerateNormals+0x3e>
    5221:	mov    $0x1,%esi
    5226:	inc    %edx
    5227:	cmp    %edx,%ecx
    5229:	jbe    52ea <cluMeshGenerateNormals+0x102>
    522f:	mov    %esi,%eax
    5231:	test   %al,%al
    5233:	je     5214 <cluMeshGenerateNormals+0x2c>
    5235:	mov    0x8(%ebp),%edi
    5238:	mov    0x14(%edi),%eax
    523b:	lea    (%eax,%eax,2),%esi
    523e:	sub    $0x8,%esp
    5241:	shl    $0x2,%esi
    5244:	push   %esi
    5245:	push   0x20(%edi)
    5248:	call   2e5c <realloc@plt>
    524d:	mov    %eax,0x20(%edi)
    5250:	mov    0x14(%edi),%eax
    5253:	add    $0x10,%esp
    5256:	cmp    $0x0,%eax
    5259:	movl   $0x0,-0x44(%ebp)
    5260:	jbe    5291 <cluMeshGenerateNormals+0xa9>
    5262:	mov    -0x12a8(%ebx),%esi
    5268:	xor    %edi,%edi
    526a:	mov    %esi,%esi
    526c:	push   %esi
    526d:	push   %esi
    526e:	push   %esi
    526f:	mov    0x8(%ebp),%eax
    5272:	mov    0x20(%eax),%ecx
    5275:	add    %edi,%ecx
    5277:	push   %ecx
    5278:	call   29dc <cluSetNormal@plt>
    527d:	mov    0x8(%ebp),%edx
    5280:	incl   -0x44(%ebp)
    5283:	mov    0x14(%edx),%eax
    5286:	add    $0x10,%esp
    5289:	add    $0xc,%edi
    528c:	cmp    -0x44(%ebp),%eax
    528f:	ja     526c <cluMeshGenerateNormals+0x84>
    5291:	mov    0x8(%ebp),%edi
    5294:	mov    0x2c(%edi),%ecx
    5297:	cmp    $0x0,%ecx
    529a:	movl   $0x0,-0x48(%ebp)
    52a1:	jbe    536a <.L104+0x12>
    52a7:	nop
    52a8:	mov    0x8(%ebp),%edi
    52ab:	mov    0x30(%edi),%esi
    52ae:	mov    -0x48(%ebp),%edx
    52b1:	mov    (%esi,%edx,4),%eax
    52b4:	mov    0x4(%eax),%edx
    52b7:	cmp    $0x2,%edx
    52ba:	mov    %eax,-0x2c(%ebp)
    52bd:	mov    $0x1,%esi
    52c2:	jbe    5358 <.L104>
    52c8:	cmp    $0x1388,%edx
    52ce:	jbe    52d2 <cluMeshGenerateNormals+0xea>
    52d0:	xor    %esi,%esi
    52d2:	mov    -0x2c(%ebp),%edi
    52d5:	mov    (%edi),%eax
    52d7:	sub    $0x4,%eax
    52da:	cmp    $0x5,%eax
    52dd:	ja     5358 <.L104>
    52df:	mov    -0x1264(%ebx,%eax,4),%eax
    52e6:	add    %ebx,%eax
    52e8:	jmp    *%eax
    52ea:	mov    %esi,%edx
    52ec:	test   %dl,%dl
    52ee:	jne    5235 <cluMeshGenerateNormals+0x4d>
    52f4:	mov    0x8(%ebp),%ecx
    52f7:	movl   $0x0,0x20(%ecx)
    52fe:	mov    0x8(%ebp),%eax
    5301:	lea    -0xc(%ebp),%esp
    5304:	pop    %ebx
    5305:	pop    %esi
    5306:	pop    %edi
    5307:	leave
    5308:	ret

00005309 <.L157>:
    5309:	mov    -0x2c(%ebp),%esi
    530c:	mov    0x8(%esi),%ecx
    530f:	mov    0x8(%ecx),%edx
    5312:	mov    0x8(%ebp),%edi
    5315:	lea    (%edx,%edx,2),%eax
    5318:	mov    0x18(%edi),%edx
    531b:	lea    (%edx,%eax,4),%ecx
    531e:	push   %ecx
    531f:	mov    0x8(%esi),%edi
    5322:	mov    0x4(%edi),%eax
    5325:	lea    (%eax,%eax,2),%ecx
    5328:	lea    (%edx,%ecx,4),%edi
    532b:	push   %edi
    532c:	mov    0x8(%esi),%eax
    532f:	mov    (%eax),%ecx
    5331:	lea    (%ecx,%ecx,2),%edi
    5334:	lea    (%edx,%edi,4),%esi
    5337:	push   %esi
    5338:	lea    -0x28(%ebp),%edi
    533b:	push   %edi
    533c:	call   2a0c <cluSetNormalTriangle@plt>
    5341:	mov    -0x2c(%ebp),%eax
    5344:	mov    0x4(%eax),%edx
    5347:	add    $0x10,%esp
    534a:	xor    %esi,%esi
    534c:	test   %edx,%edx
    534e:	jne    539f <.L104+0x47>
    5350:	mov    0x8(%ebp),%edi
    5353:	mov    0x2c(%edi),%ecx
    5356:	mov    %esi,%esi

00005358 <.L104>:
    5358:	incl   -0x48(%ebp)
    535b:	cmp    -0x48(%ebp),%ecx
    535e:	ja     52a8 <cluMeshGenerateNormals+0xc0>
    5364:	mov    0x8(%ebp),%ecx
    5367:	mov    0x14(%ecx),%eax
    536a:	xor    %edi,%edi
    536c:	cmp    $0x0,%eax
    536f:	jbe    52fe <cluMeshGenerateNormals+0x116>
    5371:	xor    %esi,%esi
    5373:	nop
    5374:	mov    0x8(%ebp),%ecx
    5377:	mov    0x20(%ecx),%edx
    537a:	sub    $0xc,%esp
    537d:	add    %esi,%edx
    537f:	push   %edx
    5380:	call   2b1c <cluNormalNormalise@plt>
    5385:	inc    %edi
    5386:	mov    0x8(%ebp),%eax
    5389:	add    $0x10,%esp
    538c:	add    $0xc,%esi
    538f:	cmp    %edi,0x14(%eax)
    5392:	ja     5374 <.L104+0x1c>
    5394:	mov    0x8(%ebp),%eax
    5397:	lea    -0xc(%ebp),%esp
    539a:	pop    %ebx
    539b:	pop    %esi
    539c:	pop    %edi
    539d:	leave
    539e:	ret
    539f:	sub    $0x8,%esp
    53a2:	push   %edi
    53a3:	mov    -0x2c(%ebp),%edx
    53a6:	mov    0x8(%edx),%ecx
    53a9:	mov    (%ecx,%esi,4),%eax
    53ac:	mov    0x8(%ebp),%ecx
    53af:	mov    0x20(%ecx),%edx
    53b2:	lea    (%eax,%eax,2),%eax
    53b5:	lea    (%edx,%eax,4),%ecx
    53b8:	push   %ecx
    53b9:	call   2cbc <cluNormalAdd@plt>
    53be:	inc    %esi
    53bf:	mov    -0x2c(%ebp),%eax
    53c2:	add    $0x10,%esp
    53c5:	cmp    %esi,0x4(%eax)
    53c8:	ja     539f <.L104+0x47>
    53ca:	mov    0x8(%ebp),%esi
    53cd:	mov    0x2c(%esi),%ecx
    53d0:	jmp    5358 <.L104>

000053d2 <.L151>:
    53d2:	xor    %esi,%esi
    53d4:	cmp    $0x0,%edx
    53d7:	jbe    5358 <.L104>
    53dd:	lea    -0x28(%ebp),%edi
    53e0:	mov    -0x2c(%ebp),%ecx
    53e3:	mov    0x8(%ecx),%eax
    53e6:	mov    0x8(%eax,%esi,4),%edx
    53ea:	mov    0x8(%ebp),%ecx
    53ed:	lea    (%edx,%edx,2),%eax
    53f0:	mov    0x18(%ecx),%edx
    53f3:	lea    (%edx,%eax,4),%ecx
    53f6:	push   %ecx
    53f7:	mov    -0x2c(%ebp),%ecx
    53fa:	mov    0x8(%ecx),%eax
    53fd:	mov    0x4(%eax,%esi,4),%eax
    5401:	lea    (%eax,%eax,2),%eax
    5404:	lea    (%edx,%eax,4),%eax
    5407:	push   %eax
    5408:	mov    0x8(%ecx),%eax
    540b:	mov    (%eax,%esi,4),%eax
    540e:	lea    (%eax,%eax,2),%ecx
    5411:	lea    (%edx,%ecx,4),%eax
    5414:	push   %eax
    5415:	push   %edi
    5416:	call   2a0c <cluSetNormalTriangle@plt>
    541b:	pop    %ecx
    541c:	pop    %eax
    541d:	push   %edi
    541e:	mov    -0x2c(%ebp),%edx
    5421:	mov    0x8(%edx),%ecx
    5424:	mov    (%ecx,%esi,4),%eax
    5427:	mov    0x8(%ebp),%ecx
    542a:	mov    0x20(%ecx),%edx
    542d:	lea    (%eax,%eax,2),%eax
    5430:	lea    (%edx,%eax,4),%eax
    5433:	push   %eax
    5434:	call   2cbc <cluNormalAdd@plt>
    5439:	pop    %eax
    543a:	pop    %edx
    543b:	push   %edi
    543c:	mov    -0x2c(%ebp),%edx
    543f:	mov    0x8(%edx),%ecx
    5442:	mov    0x4(%ecx,%esi,4),%eax
    5446:	mov    0x8(%ebp),%ecx
    5449:	mov    0x20(%ecx),%edx
    544c:	lea    (%eax,%eax,2),%eax
    544f:	lea    (%edx,%eax,4),%eax
    5452:	push   %eax
    5453:	call   2cbc <cluNormalAdd@plt>
    5458:	pop    %ecx
    5459:	pop    %eax
    545a:	push   %edi
    545b:	mov    -0x2c(%ebp),%edx
    545e:	mov    0x8(%edx),%ecx
    5461:	mov    0x8(%ecx,%esi,4),%eax
    5465:	mov    0x8(%ebp),%ecx
    5468:	mov    0x20(%ecx),%edx
    546b:	lea    (%eax,%eax,2),%eax
    546e:	lea    (%edx,%eax,4),%eax
    5471:	push   %eax
    5472:	call   2cbc <cluNormalAdd@plt>
    5477:	pop    %eax
    5478:	pop    %edx
    5479:	push   %edi
    547a:	mov    -0x2c(%ebp),%edx
    547d:	mov    0x8(%edx),%ecx
    5480:	mov    0xc(%ecx,%esi,4),%eax
    5484:	mov    0x8(%ebp),%ecx
    5487:	mov    0x20(%ecx),%edx
    548a:	lea    (%eax,%eax,2),%eax
    548d:	lea    (%edx,%eax,4),%eax
    5490:	push   %eax
    5491:	call   2cbc <cluNormalAdd@plt>
    5496:	add    $0x4,%esi
    5499:	mov    -0x2c(%ebp),%edx
    549c:	add    $0x10,%esp
    549f:	cmp    %esi,0x4(%edx)
    54a2:	ja     53e0 <.L151+0xe>
    54a8:	jmp    53ca <.L104+0x72>

000054ad <.L139>:
    54ad:	xor    %esi,%esi
    54af:	cmp    $0x2,%edx
    54b2:	movb   $0x1,-0x35(%ebp)
    54b6:	je     5358 <.L104>
    54bc:	lea    -0x28(%ebp),%edi
    54bf:	jmp    5574 <.L139+0xc7>
    54c4:	mov    -0x2c(%ebp),%ecx
    54c7:	mov    0x8(%ecx),%eax
    54ca:	mov    0x4(%eax,%esi,4),%edx
    54ce:	mov    0x8(%ebp),%ecx
    54d1:	lea    (%edx,%edx,2),%eax
    54d4:	mov    0x18(%ecx),%edx
    54d7:	lea    (%edx,%eax,4),%ecx
    54da:	push   %ecx
    54db:	mov    -0x2c(%ebp),%ecx
    54de:	mov    0x8(%ecx),%eax
    54e1:	mov    0x8(%eax,%esi,4),%eax
    54e5:	lea    (%eax,%eax,2),%eax
    54e8:	lea    (%edx,%eax,4),%eax
    54eb:	push   %eax
    54ec:	mov    0x8(%ecx),%eax
    54ef:	mov    (%eax,%esi,4),%eax
    54f2:	lea    (%eax,%eax,2),%ecx
    54f5:	lea    (%edx,%ecx,4),%eax
    54f8:	push   %eax
    54f9:	push   %edi
    54fa:	call   2a0c <cluSetNormalTriangle@plt>
    54ff:	pop    %ecx
    5500:	pop    %eax
    5501:	push   %edi
    5502:	mov    -0x2c(%ebp),%edx
    5505:	mov    0x8(%edx),%ecx
    5508:	mov    (%ecx,%esi,4),%eax
    550b:	mov    0x8(%ebp),%ecx
    550e:	mov    0x20(%ecx),%edx
    5511:	lea    (%eax,%eax,2),%eax
    5514:	lea    (%edx,%eax,4),%eax
    5517:	push   %eax
    5518:	call   2cbc <cluNormalAdd@plt>
    551d:	pop    %eax
    551e:	pop    %edx
    551f:	push   %edi
    5520:	mov    -0x2c(%ebp),%edx
    5523:	mov    0x8(%edx),%ecx
    5526:	mov    0x4(%ecx,%esi,4),%eax
    552a:	mov    0x8(%ebp),%ecx
    552d:	mov    0x20(%ecx),%edx
    5530:	lea    (%eax,%eax,2),%eax
    5533:	lea    (%edx,%eax,4),%eax
    5536:	push   %eax
    5537:	call   2cbc <cluNormalAdd@plt>
    553c:	pop    %ecx
    553d:	pop    %eax
    553e:	push   %edi
    553f:	mov    -0x2c(%ebp),%edx
    5542:	mov    0x8(%edx),%ecx
    5545:	mov    0x8(%ecx,%esi,4),%eax
    5549:	mov    0x8(%ebp),%ecx
    554c:	mov    0x20(%ecx),%edx
    554f:	lea    (%eax,%eax,2),%eax
    5552:	lea    (%edx,%eax,4),%ecx
    5555:	push   %ecx
    5556:	call   2cbc <cluNormalAdd@plt>
    555b:	mov    -0x2c(%ebp),%edx
    555e:	mov    0x4(%edx),%eax
    5561:	inc    %esi
    5562:	sub    $0x2,%eax
    5565:	add    $0x10,%esp
    5568:	xorb   $0x1,-0x35(%ebp)
    556c:	cmp    %esi,%eax
    556e:	jbe    5350 <.L157+0x47>
    5574:	cmpb   $0x0,-0x35(%ebp)
    5578:	je     54c4 <.L139+0x17>
    557e:	mov    -0x2c(%ebp),%ecx
    5581:	mov    0x8(%ecx),%eax
    5584:	mov    0x8(%eax,%esi,4),%edx
    5588:	mov    0x8(%ebp),%ecx
    558b:	lea    (%edx,%edx,2),%eax
    558e:	mov    0x18(%ecx),%edx
    5591:	lea    (%edx,%eax,4),%ecx
    5594:	push   %ecx
    5595:	mov    -0x2c(%ebp),%ecx
    5598:	mov    0x8(%ecx),%eax
    559b:	mov    0x4(%eax,%esi,4),%eax
    559f:	jmp    54e5 <.L139+0x38>

000055a4 <.L109>:
    55a4:	mov    %esi,%eax
    55a6:	test   %al,%al
    55a8:	jne    5726 <.L146+0xbc>
    55ae:	xor    %esi,%esi
    55b0:	cmp    $0x0,%edx
    55b3:	jbe    5358 <.L104>
    55b9:	lea    -0x28(%ebp),%edi
    55bc:	mov    -0x2c(%ebp),%ecx
    55bf:	mov    0x8(%ecx),%eax
    55c2:	mov    0x8(%eax,%esi,4),%edx
    55c6:	mov    0x8(%ebp),%ecx
    55c9:	lea    (%edx,%edx,2),%eax
    55cc:	mov    0x18(%ecx),%edx
    55cf:	lea    (%edx,%eax,4),%ecx
    55d2:	push   %ecx
    55d3:	mov    -0x2c(%ebp),%ecx
    55d6:	mov    0x8(%ecx),%eax
    55d9:	mov    0x4(%eax,%esi,4),%eax
    55dd:	lea    (%eax,%eax,2),%eax
    55e0:	lea    (%edx,%eax,4),%eax
    55e3:	push   %eax
    55e4:	mov    0x8(%ecx),%eax
    55e7:	mov    (%eax,%esi,4),%eax
    55ea:	lea    (%eax,%eax,2),%ecx
    55ed:	lea    (%edx,%ecx,4),%eax
    55f0:	push   %eax
    55f1:	push   %edi
    55f2:	call   2a0c <cluSetNormalTriangle@plt>
    55f7:	pop    %eax
    55f8:	pop    %edx
    55f9:	push   %edi
    55fa:	mov    -0x2c(%ebp),%edx
    55fd:	mov    0x8(%edx),%ecx
    5600:	mov    (%ecx,%esi,4),%eax
    5603:	mov    0x8(%ebp),%ecx
    5606:	mov    0x20(%ecx),%edx
    5609:	lea    (%eax,%eax,2),%eax
    560c:	lea    (%edx,%eax,4),%eax
    560f:	push   %eax
    5610:	call   2cbc <cluNormalAdd@plt>
    5615:	pop    %ecx
    5616:	pop    %eax
    5617:	push   %edi
    5618:	mov    -0x2c(%ebp),%edx
    561b:	mov    0x8(%edx),%ecx
    561e:	mov    0x4(%ecx,%esi,4),%eax
    5622:	mov    0x8(%ebp),%ecx
    5625:	mov    0x20(%ecx),%edx
    5628:	lea    (%eax,%eax,2),%eax
    562b:	lea    (%edx,%eax,4),%eax
    562e:	push   %eax
    562f:	call   2cbc <cluNormalAdd@plt>
    5634:	pop    %eax
    5635:	pop    %edx
    5636:	push   %edi
    5637:	mov    -0x2c(%ebp),%edx
    563a:	mov    0x8(%edx),%ecx
    563d:	mov    0x8(%ecx,%esi,4),%eax
    5641:	mov    0x8(%ebp),%ecx
    5644:	mov    0x20(%ecx),%edx
    5647:	lea    (%eax,%eax,2),%eax
    564a:	lea    (%edx,%eax,4),%eax
    564d:	push   %eax
    564e:	call   2cbc <cluNormalAdd@plt>
    5653:	add    $0x3,%esi
    5656:	mov    -0x2c(%ebp),%ecx
    5659:	add    $0x10,%esp
    565c:	cmp    %esi,0x4(%ecx)
    565f:	ja     55bc <.L109+0x18>
    5665:	jmp    53ca <.L104+0x72>

0000566a <.L146>:
    566a:	cmp    $0x1,%edx
    566d:	mov    $0x1,%esi
    5672:	jbe    5358 <.L104>
    5678:	lea    -0x28(%ebp),%edi
    567b:	nop
    567c:	mov    -0x2c(%ebp),%ecx
    567f:	mov    0x8(%ecx),%eax
    5682:	mov    0x4(%eax,%esi,4),%edx
    5686:	mov    0x8(%ebp),%ecx
    5689:	lea    (%edx,%edx,2),%eax
    568c:	mov    0x18(%ecx),%edx
    568f:	lea    (%edx,%eax,4),%ecx
    5692:	push   %ecx
    5693:	mov    -0x2c(%ebp),%ecx
    5696:	mov    0x8(%ecx),%eax
    5699:	mov    (%eax,%esi,4),%eax
    569c:	lea    (%eax,%eax,2),%eax
    569f:	lea    (%edx,%eax,4),%eax
    56a2:	push   %eax
    56a3:	mov    0x8(%ecx),%eax
    56a6:	mov    (%eax),%eax
    56a8:	lea    (%eax,%eax,2),%ecx
    56ab:	lea    (%edx,%ecx,4),%eax
    56ae:	push   %eax
    56af:	push   %edi
    56b0:	call   2a0c <cluSetNormalTriangle@plt>
    56b5:	pop    %eax
    56b6:	pop    %edx
    56b7:	push   %edi
    56b8:	mov    -0x2c(%ebp),%edx
    56bb:	mov    0x8(%edx),%ecx
    56be:	mov    (%ecx),%eax
    56c0:	mov    0x8(%ebp),%ecx
    56c3:	mov    0x20(%ecx),%edx
    56c6:	lea    (%eax,%eax,2),%eax
    56c9:	lea    (%edx,%eax,4),%eax
    56cc:	push   %eax
    56cd:	call   2cbc <cluNormalAdd@plt>
    56d2:	pop    %ecx
    56d3:	pop    %eax
    56d4:	push   %edi
    56d5:	mov    -0x2c(%ebp),%edx
    56d8:	mov    0x8(%edx),%ecx
    56db:	mov    (%ecx,%esi,4),%eax
    56de:	mov    0x8(%ebp),%ecx
    56e1:	mov    0x20(%ecx),%edx
    56e4:	lea    (%eax,%eax,2),%eax
    56e7:	lea    (%edx,%eax,4),%eax
    56ea:	push   %eax
    56eb:	call   2cbc <cluNormalAdd@plt>
    56f0:	pop    %eax
    56f1:	pop    %edx
    56f2:	push   %edi
    56f3:	mov    -0x2c(%ebp),%edx
    56f6:	mov    0x8(%edx),%ecx
    56f9:	mov    0x4(%ecx,%esi,4),%eax
    56fd:	mov    0x8(%ebp),%ecx
    5700:	mov    0x20(%ecx),%edx
    5703:	lea    (%eax,%eax,2),%eax
    5706:	lea    (%edx,%eax,4),%ecx
    5709:	push   %ecx
    570a:	call   2cbc <cluNormalAdd@plt>
    570f:	add    $0x2,%esi
    5712:	mov    -0x2c(%ebp),%edx
    5715:	add    $0x10,%esp
    5718:	cmp    %esi,0x4(%edx)
    571b:	ja     567c <.L146+0x12>
    5721:	jmp    53ca <.L104+0x72>
    5726:	mov    $0xaaaaaaab,%eax
    572b:	mul    %edx
    572d:	mov    %edx,%edi
    572f:	shr    $1,%edi
    5731:	lea    (%edi,%edi,2),%esi
    5734:	sub    $0xc,%esp
    5737:	shl    $0x2,%esi
    573a:	push   %esi
    573b:	call   2ccc <malloc@plt>
    5740:	mov    -0x2c(%ebp),%ecx
    5743:	mov    0x4(%ecx),%edi
    5746:	add    $0x10,%esp
    5749:	xor    %esi,%esi
    574b:	cmp    $0x0,%edi
    574e:	mov    %eax,-0x30(%ebp)
    5751:	mov    %eax,-0x34(%ebp)
    5754:	jbe    57a4 <.L146+0x13a>
    5756:	mov    -0x2c(%ebp),%ecx
    5759:	mov    0x8(%ecx),%eax
    575c:	mov    0x8(%eax,%esi,4),%edx
    5760:	mov    0x8(%ebp),%edi
    5763:	lea    (%edx,%edx,2),%eax
    5766:	mov    0x18(%edi),%edx
    5769:	lea    (%edx,%eax,4),%edi
    576c:	push   %edi
    576d:	mov    0x8(%ecx),%eax
    5770:	mov    0x4(%eax,%esi,4),%edi
    5774:	lea    (%edi,%edi,2),%eax
    5777:	lea    (%edx,%eax,4),%edi
    577a:	push   %edi
    577b:	mov    0x8(%ecx),%eax
    577e:	mov    (%eax,%esi,4),%edi
    5781:	lea    (%edi,%edi,2),%ecx
    5784:	lea    (%edx,%ecx,4),%eax
    5787:	push   %eax
    5788:	push   -0x34(%ebp)
    578b:	call   2a0c <cluSetNormalTriangle@plt>
    5790:	mov    -0x2c(%ebp),%edx
    5793:	add    $0x3,%esi
    5796:	mov    0x4(%edx),%edi
    5799:	add    $0x10,%esp
    579c:	addl   $0xc,-0x34(%ebp)
    57a0:	cmp    %esi,%edi
    57a2:	ja     5756 <.L146+0xec>
    57a4:	mov    0x8(%ebp),%esi
    57a7:	mov    0x14(%esi),%eax
    57aa:	cmp    $0x0,%eax
    57ad:	movl   $0x0,-0x4c(%ebp)
    57b4:	jbe    57fd <.L146+0x193>
    57b6:	movl   $0x0,-0x40(%ebp)
    57bd:	xor    %esi,%esi
    57bf:	cmp    $0x0,%edi
    57c2:	jbe    57f1 <.L146+0x187>
    57c4:	mov    -0x2c(%ebp),%edx
    57c7:	mov    0x8(%edx),%ecx
    57ca:	mov    -0x4c(%ebp),%edx
    57cd:	cmp    %edx,(%ecx,%esi,4)
    57d0:	je     5810 <.L146+0x1a6>
    57d2:	cmp    %edx,0x4(%ecx,%esi,4)
    57d6:	je     5810 <.L146+0x1a6>
    57d8:	lea    0x3(%esi),%eax
    57db:	cmp    %edx,0x8(%ecx,%esi,4)
    57df:	mov    %eax,-0x3c(%ebp)
    57e2:	je     5810 <.L146+0x1a6>
    57e4:	mov    -0x3c(%ebp),%esi
    57e7:	cmp    %esi,%edi
    57e9:	ja     57c4 <.L146+0x15a>
    57eb:	mov    0x8(%ebp),%edx
    57ee:	mov    0x14(%edx),%eax
    57f1:	incl   -0x4c(%ebp)
    57f4:	addl   $0xc,-0x40(%ebp)
    57f8:	cmp    -0x4c(%ebp),%eax
    57fb:	ja     57bd <.L146+0x153>
    57fd:	sub    $0xc,%esp
    5800:	push   -0x30(%ebp)
    5803:	call   2f1c <free@plt>
    5808:	add    $0x10,%esp
    580b:	jmp    5350 <.L157+0x47>
    5810:	mov    $0xaaaaaaab,%eax
    5815:	mul    %esi
    5817:	mov    %edx,%eax
    5819:	shr    $1,%eax
    581b:	add    $0x3,%esi
    581e:	lea    (%eax,%eax,2),%eax
    5821:	mov    -0x30(%ebp),%edx
    5824:	lea    (%edx,%eax,4),%eax
    5827:	cmp    %esi,%edi
    5829:	mov    %eax,-0x34(%ebp)
    582c:	mov    %esi,-0x3c(%ebp)
    582f:	ja     5847 <.L146+0x1dd>
    5831:	jmp    5899 <.L146+0x22f>
    5833:	nop
    5834:	cmp    %edx,0x8(%ecx,%esi,4)
    5838:	je     5855 <.L146+0x1eb>
    583a:	add    $0x3,%esi
    583d:	cmp    %esi,%edi
    583f:	jbe    5899 <.L146+0x22f>
    5841:	mov    -0x2c(%ebp),%edx
    5844:	mov    0x8(%edx),%ecx
    5847:	mov    -0x4c(%ebp),%edx
    584a:	cmp    %edx,(%ecx,%esi,4)
    584d:	je     5855 <.L146+0x1eb>
    584f:	cmp    %edx,0x4(%ecx,%esi,4)
    5853:	jne    5834 <.L146+0x1ca>
    5855:	mov    $0xaaaaaaab,%eax
    585a:	mul    %esi
    585c:	mov    %edx,%eax
    585e:	shr    $1,%eax
    5860:	mov    -0x30(%ebp),%ecx
    5863:	lea    (%eax,%eax,2),%edx
    5866:	sub    $0x8,%esp
    5869:	lea    (%ecx,%edx,4),%edi
    586c:	push   %edi
    586d:	push   -0x34(%ebp)
    5870:	call   2f2c <cluNormalDotProduct@plt>
    5875:	flds   -0x12ac(%ebx)
    587b:	fxch   %st(1)
    587d:	fucompp
    587f:	fnstsw %ax
    5881:	and    $0x45,%ah
    5884:	add    $0x10,%esp
    5887:	cmp    $0x40,%ah
    588a:	je     58bf <.L146+0x255>
    588c:	mov    -0x2c(%ebp),%edx
    588f:	mov    0x4(%edx),%edi
    5892:	add    $0x3,%esi
    5895:	cmp    %esi,%edi
    5897:	ja     5841 <.L146+0x1d7>
    5899:	sub    $0x8,%esp
    589c:	push   -0x34(%ebp)
    589f:	mov    -0x40(%ebp),%edi
    58a2:	mov    0x8(%ebp),%ecx
    58a5:	add    0x20(%ecx),%edi
    58a8:	push   %edi
    58a9:	call   2cbc <cluNormalAdd@plt>
    58ae:	mov    -0x2c(%ebp),%esi
    58b1:	mov    0x4(%esi),%edi
    58b4:	mov    -0x3c(%ebp),%esi
    58b7:	add    $0x10,%esp
    58ba:	jmp    57e7 <.L146+0x17d>
    58bf:	mov    -0x2c(%ebp),%eax
    58c2:	mov    0x4(%eax),%edi
    58c5:	jmp    57e4 <.L146+0x17a>
    58ca:	mov    %esi,%esi

000058cc <cluMeshRemoveUnusedVertices>:
    58cc:	push   %ebp
    58cd:	mov    %esp,%ebp
    58cf:	push   %edi
    58d0:	push   %esi
    58d1:	push   %ebx
    58d2:	sub    $0x38,%esp
    58d5:	mov    0x8(%ebp),%esi
    58d8:	mov    0x14(%esi),%ecx
    58db:	push   %ecx
    58dc:	call   58e1 <cluMeshRemoveUnusedVertices+0x15>
    58e1:	pop    %ebx
    58e2:	add    $0x4003,%ebx
    58e8:	mov    %ecx,-0x10(%ebp)
    58eb:	call   2ccc <malloc@plt>
    58f0:	mov    0x8(%ebp),%edx
    58f3:	mov    %eax,%edi
    58f5:	mov    0x14(%edx),%eax
    58f8:	shl    $0x2,%eax
    58fb:	mov    %eax,(%esp)
    58fe:	call   2ccc <malloc@plt>
    5903:	mov    %eax,-0x14(%ebp)
    5906:	add    $0x10,%esp
    5909:	xor    %eax,%eax
    590b:	jmp    5915 <cluMeshRemoveUnusedVertices+0x49>
    590d:	lea    0x0(%esi),%esi
    5910:	movb   $0x0,(%edi,%eax,1)
    5914:	inc    %eax
    5915:	cmp    -0x10(%ebp),%eax
    5918:	jb     5910 <cluMeshRemoveUnusedVertices+0x44>
    591a:	mov    0x8(%ebp),%edx
    591d:	mov    0x2c(%edx),%eax
    5920:	xor    %esi,%esi
    5922:	cmp    $0x0,%eax
    5925:	mov    %eax,-0x24(%ebp)
    5928:	jbe    595a <cluMeshRemoveUnusedVertices+0x8e>
    592a:	mov    0x8(%ebp),%eax
    592d:	mov    0x30(%eax),%ecx
    5930:	mov    %ecx,-0x20(%ebp)
    5933:	nop
    5934:	mov    -0x20(%ebp),%ecx
    5937:	mov    (%ecx,%esi,4),%edx
    593a:	mov    0x4(%edx),%eax
    593d:	xor    %ecx,%ecx
    593f:	test   %eax,%eax
    5941:	je     5954 <cluMeshRemoveUnusedVertices+0x88>
    5943:	nop
    5944:	mov    0x8(%edx),%eax
    5947:	mov    (%eax,%ecx,4),%eax
    594a:	movb   $0x1,(%eax,%edi,1)
    594e:	inc    %ecx
    594f:	cmp    %ecx,0x4(%edx)
    5952:	ja     5944 <cluMeshRemoveUnusedVertices+0x78>
    5954:	inc    %esi
    5955:	cmp    %esi,-0x24(%ebp)
    5958:	ja     5934 <cluMeshRemoveUnusedVertices+0x68>
    595a:	xor    %esi,%esi
    595c:	mov    -0x10(%ebp),%edx
    595f:	cmp    %edx,%esi
    5961:	movl   $0x0,-0x18(%ebp)
    5968:	movl   $0x0,-0x1c(%ebp)
    596f:	jae    598f <cluMeshRemoveUnusedVertices+0xc3>
    5971:	lea    0x0(%esi),%esi
    5974:	cmpb   $0x0,(%edi,%esi,1)
    5978:	je     59ff <cluMeshRemoveUnusedVertices+0x133>
    597e:	mov    %esi,%eax
    5980:	sub    -0x18(%ebp),%eax
    5983:	mov    -0x14(%ebp),%ecx
    5986:	mov    %eax,(%ecx,%esi,4)
    5989:	inc    %esi
    598a:	cmp    -0x10(%ebp),%esi
    598d:	jb     5974 <cluMeshRemoveUnusedVertices+0xa8>
    598f:	sub    $0x8,%esp
    5992:	push   -0x1c(%ebp)
    5995:	lea    -0x124c(%ebx),%edi
    599b:	push   %edi
    599c:	call   2e7c <printf@plt>
    59a1:	mov    0x8(%ebp),%ecx
    59a4:	mov    0x2c(%ecx),%eax
    59a7:	add    $0x10,%esp
    59aa:	cmp    $0x0,%eax
    59ad:	movl   $0x0,-0x2c(%ebp)
    59b4:	jbe    59f4 <cluMeshRemoveUnusedVertices+0x128>
    59b6:	mov    0x30(%ecx),%esi
    59b9:	mov    %esi,-0x28(%ebp)
    59bc:	mov    -0x2c(%ebp),%edx
    59bf:	mov    -0x28(%ebp),%edi
    59c2:	mov    (%edi,%edx,4),%esi
    59c5:	mov    0x4(%esi),%ecx
    59c8:	xor    %edx,%edx
    59ca:	test   %ecx,%ecx
    59cc:	je     59ec <cluMeshRemoveUnusedVertices+0x120>
    59ce:	mov    0x8(%esi),%ecx
    59d1:	lea    0x0(%esi),%esi
    59d4:	mov    (%ecx,%edx,4),%eax
    59d7:	mov    -0x14(%ebp),%edi
    59da:	mov    (%edi,%eax,4),%eax
    59dd:	mov    %eax,(%ecx,%edx,4)
    59e0:	inc    %edx
    59e1:	cmp    %edx,0x4(%esi)
    59e4:	ja     59d4 <cluMeshRemoveUnusedVertices+0x108>
    59e6:	mov    0x8(%ebp),%esi
    59e9:	mov    0x2c(%esi),%eax
    59ec:	incl   -0x2c(%ebp)
    59ef:	cmp    -0x2c(%ebp),%eax
    59f2:	ja     59bc <cluMeshRemoveUnusedVertices+0xf0>
    59f4:	mov    0x8(%ebp),%eax
    59f7:	lea    -0xc(%ebp),%esp
    59fa:	pop    %ebx
    59fb:	pop    %esi
    59fc:	pop    %edi
    59fd:	leave
    59fe:	ret
    59ff:	mov    %esi,%edx
    5a01:	sub    $0x8,%esp
    5a04:	sub    -0x18(%ebp),%edx
    5a07:	push   %edx
    5a08:	push   0x8(%ebp)
    5a0b:	inc    %esi
    5a0c:	call   2e8c <cluMeshRemoveVertex@plt>
    5a11:	incl   -0x18(%ebp)
    5a14:	incl   -0x1c(%ebp)
    5a17:	add    $0x10,%esp
    5a1a:	cmp    -0x10(%ebp),%esi
    5a1d:	jmp    598d <cluMeshRemoveUnusedVertices+0xc1>
    5a22:	mov    %esi,%esi

00005a24 <cluMeshWidth>:
    5a24:	push   %ebp
    5a25:	mov    %esp,%ebp
    5a27:	push   %ebx
    5a28:	push   %eax
    5a29:	mov    0x8(%ebp),%edx
    5a2c:	mov    0x14(%edx),%eax
    5a2f:	call   5a34 <cluMeshWidth+0x10>
    5a34:	pop    %ebx
    5a35:	add    $0x3eb0,%ebx
    5a3b:	cmp    $0x0,%eax
    5a3e:	flds   -0x126c(%ebx)
    5a44:	flds   -0x1268(%ebx)
    5a4a:	jbe    5aad <cluMeshWidth+0x89>
    5a4c:	mov    0x18(%edx),%edx
    5a4f:	mov    %eax,%ecx
    5a51:	jmp    5a7b <cluMeshWidth+0x57>
    5a53:	nop
    5a54:	fstp   %st(1)
    5a56:	flds   (%edx)
    5a58:	fxch   %st(2)
    5a5a:	fucom  %st(2)
    5a5c:	fnstsw %ax
    5a5e:	test   $0x45,%ah
    5a61:	je     5a95 <cluMeshWidth+0x71>
    5a63:	fstp   %st(2)
    5a65:	fxch   %st(1)
    5a67:	fstps  -0x8(%ebp)
    5a6a:	mov    -0x8(%ebp),%eax
    5a6d:	mov    %eax,-0x8(%ebp)
    5a70:	add    $0xc,%edx
    5a73:	dec    %ecx
    5a74:	flds   -0x8(%ebp)
    5a77:	je     5aab <cluMeshWidth+0x87>
    5a79:	fxch   %st(1)
    5a7b:	flds   (%edx)
    5a7d:	fucom  %st(1)
    5a7f:	fnstsw %ax
    5a81:	test   $0x45,%ah
    5a84:	je     5a54 <cluMeshWidth+0x30>
    5a86:	fstp   %st(0)
    5a88:	flds   (%edx)
    5a8a:	fxch   %st(2)
    5a8c:	fucom  %st(2)
    5a8e:	fnstsw %ax
    5a90:	test   $0x45,%ah
    5a93:	jne    5a63 <cluMeshWidth+0x3f>
    5a95:	fstp   %st(0)
    5a97:	fxch   %st(1)
    5a99:	fstps  -0x8(%ebp)
    5a9c:	mov    -0x8(%ebp),%eax
    5a9f:	mov    %eax,-0x8(%ebp)
    5aa2:	add    $0xc,%edx
    5aa5:	dec    %ecx
    5aa6:	flds   -0x8(%ebp)
    5aa9:	jne    5a79 <cluMeshWidth+0x55>
    5aab:	fxch   %st(1)
    5aad:	pop    %eax
    5aae:	fsubp  %st,%st(1)
    5ab0:	pop    %ebx
    5ab1:	leave
    5ab2:	ret
    5ab3:	nop

00005ab4 <cluMeshHeight>:
    5ab4:	push   %ebp
    5ab5:	mov    %esp,%ebp
    5ab7:	push   %ebx
    5ab8:	push   %eax
    5ab9:	mov    0x8(%ebp),%edx
    5abc:	mov    0x14(%edx),%eax
    5abf:	call   5ac4 <cluMeshHeight+0x10>
    5ac4:	pop    %ebx
    5ac5:	add    $0x3e20,%ebx
    5acb:	cmp    $0x0,%eax
    5ace:	flds   -0x126c(%ebx)
    5ad4:	flds   -0x1268(%ebx)
    5ada:	jbe    5b41 <cluMeshHeight+0x8d>
    5adc:	mov    0x18(%edx),%edx
    5adf:	add    $0x4,%edx
    5ae2:	mov    %eax,%ecx
    5ae4:	jmp    5b0f <cluMeshHeight+0x5b>
    5ae6:	mov    %esi,%esi
    5ae8:	fstp   %st(1)
    5aea:	flds   (%edx)
    5aec:	fxch   %st(2)
    5aee:	fucom  %st(2)
    5af0:	fnstsw %ax
    5af2:	test   $0x45,%ah
    5af5:	je     5b29 <cluMeshHeight+0x75>
    5af7:	fstp   %st(2)
    5af9:	fxch   %st(1)
    5afb:	fstps  -0x8(%ebp)
    5afe:	mov    -0x8(%ebp),%eax
    5b01:	mov    %eax,-0x8(%ebp)
    5b04:	add    $0xc,%edx
    5b07:	dec    %ecx
    5b08:	flds   -0x8(%ebp)
    5b0b:	je     5b3f <cluMeshHeight+0x8b>
    5b0d:	fxch   %st(1)
    5b0f:	flds   (%edx)
    5b11:	fucom  %st(1)
    5b13:	fnstsw %ax
    5b15:	test   $0x45,%ah
    5b18:	je     5ae8 <cluMeshHeight+0x34>
    5b1a:	fstp   %st(0)
    5b1c:	flds   (%edx)
    5b1e:	fxch   %st(2)
    5b20:	fucom  %st(2)
    5b22:	fnstsw %ax
    5b24:	test   $0x45,%ah
    5b27:	jne    5af7 <cluMeshHeight+0x43>
    5b29:	fstp   %st(0)
    5b2b:	fxch   %st(1)
    5b2d:	fstps  -0x8(%ebp)
    5b30:	mov    -0x8(%ebp),%eax
    5b33:	mov    %eax,-0x8(%ebp)
    5b36:	add    $0xc,%edx
    5b39:	dec    %ecx
    5b3a:	flds   -0x8(%ebp)
    5b3d:	jne    5b0d <cluMeshHeight+0x59>
    5b3f:	fxch   %st(1)
    5b41:	pop    %eax
    5b42:	fsubp  %st,%st(1)
    5b44:	pop    %ebx
    5b45:	leave
    5b46:	ret
    5b47:	nop

00005b48 <cluMeshDepth>:
    5b48:	push   %ebp
    5b49:	mov    %esp,%ebp
    5b4b:	push   %ebx
    5b4c:	push   %edx
    5b4d:	mov    0x8(%ebp),%edx
    5b50:	mov    0x14(%edx),%eax
    5b53:	call   5b58 <cluMeshDepth+0x10>
    5b58:	pop    %ebx
    5b59:	add    $0x3d8c,%ebx
    5b5f:	cmp    $0x0,%eax
    5b62:	flds   -0x126c(%ebx)
    5b68:	flds   -0x1268(%ebx)
    5b6e:	jbe    5bd5 <cluMeshDepth+0x8d>
    5b70:	mov    0x18(%edx),%edx
    5b73:	add    $0x8,%edx
    5b76:	mov    %eax,%ecx
    5b78:	jmp    5ba3 <cluMeshDepth+0x5b>
    5b7a:	mov    %esi,%esi
    5b7c:	fstp   %st(1)
    5b7e:	flds   (%edx)
    5b80:	fxch   %st(2)
    5b82:	fucom  %st(2)
    5b84:	fnstsw %ax
    5b86:	test   $0x45,%ah
    5b89:	je     5bbd <cluMeshDepth+0x75>
    5b8b:	fstp   %st(2)
    5b8d:	fxch   %st(1)
    5b8f:	fstps  -0x8(%ebp)
    5b92:	mov    -0x8(%ebp),%eax
    5b95:	mov    %eax,-0x8(%ebp)
    5b98:	add    $0xc,%edx
    5b9b:	dec    %ecx
    5b9c:	flds   -0x8(%ebp)
    5b9f:	je     5bd3 <cluMeshDepth+0x8b>
    5ba1:	fxch   %st(1)
    5ba3:	flds   (%edx)
    5ba5:	fucom  %st(1)
    5ba7:	fnstsw %ax
    5ba9:	test   $0x45,%ah
    5bac:	je     5b7c <cluMeshDepth+0x34>
    5bae:	fstp   %st(0)
    5bb0:	flds   (%edx)
    5bb2:	fxch   %st(2)
    5bb4:	fucom  %st(2)
    5bb6:	fnstsw %ax
    5bb8:	test   $0x45,%ah
    5bbb:	jne    5b8b <cluMeshDepth+0x43>
    5bbd:	fstp   %st(0)
    5bbf:	fxch   %st(1)
    5bc1:	fstps  -0x8(%ebp)
    5bc4:	mov    -0x8(%ebp),%eax
    5bc7:	mov    %eax,-0x8(%ebp)
    5bca:	add    $0xc,%edx
    5bcd:	dec    %ecx
    5bce:	flds   -0x8(%ebp)
    5bd1:	jne    5ba1 <cluMeshDepth+0x59>
    5bd3:	fxch   %st(1)
    5bd5:	pop    %eax
    5bd6:	fsubp  %st,%st(1)
    5bd8:	pop    %ebx
    5bd9:	leave
    5bda:	ret
    5bdb:	nop

00005bdc <cluMeshLocalOrigin>:
    5bdc:	push   %ebp
    5bdd:	mov    %esp,%ebp
    5bdf:	push   %edi
    5be0:	push   %esi
    5be1:	push   %ebx
    5be2:	push   %esi
    5be3:	mov    0xc(%ebp),%eax
    5be6:	call   5beb <cluMeshLocalOrigin+0xf>
    5beb:	pop    %ebx
    5bec:	add    $0x3cf9,%ebx
    5bf2:	mov    0x14(%eax),%ecx
    5bf5:	flds   -0x126c(%ebx)
    5bfb:	flds   -0x1268(%ebx)
    5c01:	cmp    $0x0,%ecx
    5c04:	mov    0x8(%ebp),%esi
    5c07:	fld    %st(1)
    5c09:	fld    %st(1)
    5c0b:	fld    %st(3)
    5c0d:	fld    %st(3)
    5c0f:	jbe    5d16 <cluMeshLocalOrigin+0x13a>
    5c15:	mov    0x18(%eax),%edx
    5c18:	mov    %ecx,%edi
    5c1a:	jmp    5cdb <cluMeshLocalOrigin+0xff>
    5c1f:	nop
    5c20:	fstp   %st(6)
    5c22:	fxch   %st(5)
    5c24:	fstps  -0x10(%ebp)
    5c27:	mov    -0x10(%ebp),%ecx
    5c2a:	mov    %ecx,-0x10(%ebp)
    5c2d:	flds   (%edx)
    5c2f:	fucom  %st(4)
    5c31:	fnstsw %ax
    5c33:	test   $0x45,%ah
    5c36:	flds   -0x10(%ebp)
    5c39:	jne    5d6c <cluMeshLocalOrigin+0x190>
    5c3f:	fstp   %st(5)
    5c41:	fstps  -0x10(%ebp)
    5c44:	mov    -0x10(%ebp),%ecx
    5c47:	mov    %ecx,-0x10(%ebp)
    5c4a:	flds   0x4(%edx)
    5c4d:	fxch   %st(3)
    5c4f:	fucom  %st(3)
    5c51:	fnstsw %ax
    5c53:	test   $0x45,%ah
    5c56:	flds   -0x10(%ebp)
    5c59:	jne    5d64 <cluMeshLocalOrigin+0x188>
    5c5f:	fstp   %st(1)
    5c61:	fxch   %st(3)
    5c63:	fstps  -0x10(%ebp)
    5c66:	mov    -0x10(%ebp),%ecx
    5c69:	mov    %ecx,-0x10(%ebp)
    5c6c:	flds   0x4(%edx)
    5c6f:	fucom  %st(2)
    5c71:	fnstsw %ax
    5c73:	test   $0x45,%ah
    5c76:	flds   -0x10(%ebp)
    5c79:	jne    5d58 <cluMeshLocalOrigin+0x17c>
    5c7f:	fstp   %st(3)
    5c81:	fstps  -0x10(%ebp)
    5c84:	mov    -0x10(%ebp),%ecx
    5c87:	mov    %ecx,-0x10(%ebp)
    5c8a:	flds   0x8(%edx)
    5c8d:	fxch   %st(1)
    5c8f:	fucom  %st(1)
    5c91:	fnstsw %ax
    5c93:	test   $0x45,%ah
    5c96:	flds   -0x10(%ebp)
    5c99:	jne    5d50 <cluMeshLocalOrigin+0x174>
    5c9f:	fstp   %st(1)
    5ca1:	fxch   %st(1)
    5ca3:	fstps  -0x10(%ebp)
    5ca6:	mov    -0x10(%ebp),%ecx
    5ca9:	mov    %ecx,-0x10(%ebp)
    5cac:	flds   0x8(%edx)
    5caf:	fucom  %st(5)
    5cb1:	fnstsw %ax
    5cb3:	test   $0x45,%ah
    5cb6:	flds   -0x10(%ebp)
    5cb9:	jne    5cf4 <cluMeshLocalOrigin+0x118>
    5cbb:	fstp   %st(6)
    5cbd:	fstps  -0x10(%ebp)
    5cc0:	mov    -0x10(%ebp),%eax
    5cc3:	mov    %eax,-0x10(%ebp)
    5cc6:	add    $0xc,%edx
    5cc9:	dec    %edi
    5cca:	flds   -0x10(%ebp)
    5ccd:	je     5d0a <cluMeshLocalOrigin+0x12e>
    5ccf:	fxch   %st(1)
    5cd1:	fxch   %st(2)
    5cd3:	fxch   %st(3)
    5cd5:	fxch   %st(4)
    5cd7:	fxch   %st(5)
    5cd9:	fxch   %st(1)
    5cdb:	flds   (%edx)
    5cdd:	fxch   %st(6)
    5cdf:	fucom  %st(6)
    5ce1:	fnstsw %ax
    5ce3:	test   $0x45,%ah
    5ce6:	jne    5c20 <cluMeshLocalOrigin+0x44>
    5cec:	fstp   %st(0)
    5cee:	jmp    5c22 <cluMeshLocalOrigin+0x46>
    5cf3:	nop
    5cf4:	fstp   %st(1)
    5cf6:	fxch   %st(5)
    5cf8:	fstps  -0x10(%ebp)
    5cfb:	mov    -0x10(%ebp),%eax
    5cfe:	mov    %eax,-0x10(%ebp)
    5d01:	add    $0xc,%edx
    5d04:	dec    %edi
    5d05:	flds   -0x10(%ebp)
    5d08:	jne    5ccf <cluMeshLocalOrigin+0xf3>
    5d0a:	fxch   %st(1)
    5d0c:	fxch   %st(2)
    5d0e:	fxch   %st(3)
    5d10:	fxch   %st(4)
    5d12:	fxch   %st(5)
    5d14:	fxch   %st(1)
    5d16:	flds   -0x12a0(%ebx)
    5d1c:	fxch   %st(5)
    5d1e:	fsub   %st(6),%st
    5d20:	fxch   %st(3)
    5d22:	fsub   %st(4),%st
    5d24:	fxch   %st(1)
    5d26:	fsub   %st(2),%st
    5d28:	fxch   %st(3)
    5d2a:	fmul   %st(5),%st
    5d2c:	fxch   %st(1)
    5d2e:	fmul   %st(5),%st
    5d30:	fxch   %st(3)
    5d32:	fmulp  %st,%st(5)
    5d34:	faddp  %st,%st(5)
    5d36:	fxch   %st(1)
    5d38:	faddp  %st,%st(2)
    5d3a:	faddp  %st,%st(2)
    5d3c:	fxch   %st(2)
    5d3e:	fstps  (%esi)
    5d40:	fxch   %st(1)
    5d42:	fstps  0x4(%esi)
    5d45:	fstps  0x8(%esi)
    5d48:	pop    %ecx
    5d49:	pop    %ebx
    5d4a:	mov    %esi,%eax
    5d4c:	pop    %esi
    5d4d:	pop    %edi
    5d4e:	leave
    5d4f:	ret
    5d50:	fstp   %st(2)
    5d52:	jmp    5ca3 <cluMeshLocalOrigin+0xc7>
    5d57:	nop
    5d58:	fstp   %st(1)
    5d5a:	fxch   %st(2)
    5d5c:	jmp    5c81 <cluMeshLocalOrigin+0xa5>
    5d61:	lea    0x0(%esi),%esi
    5d64:	fstp   %st(4)
    5d66:	jmp    5c63 <cluMeshLocalOrigin+0x87>
    5d6b:	nop
    5d6c:	fstp   %st(1)
    5d6e:	fxch   %st(4)
    5d70:	jmp    5c41 <cluMeshLocalOrigin+0x65>
    5d75:	lea    0x0(%esi),%esi

00005d78 <cluMeshSetOrigin>:
    5d78:	push   %ebp
    5d79:	mov    %esp,%ebp
    5d7b:	push   %edi
    5d7c:	push   %esi
    5d7d:	push   %ebx
    5d7e:	sub    $0x44,%esp
    5d81:	push   0x8(%ebp)
    5d84:	lea    -0x28(%ebp),%esi
    5d87:	call   5d8c <cluMeshSetOrigin+0x14>
    5d8c:	pop    %ebx
    5d8d:	add    $0x3b58,%ebx
    5d93:	push   %esi
    5d94:	call   2a4c <cluMeshLocalOrigin@plt>
    5d99:	add    $0xc,%esp
    5d9c:	push   %esi
    5d9d:	push   0xc(%ebp)
    5da0:	lea    -0x38(%ebp),%ecx
    5da3:	push   %ecx
    5da4:	mov    %ecx,-0x3c(%ebp)
    5da7:	call   2fac <cluNormalDifference@plt>
    5dac:	mov    0x8(%ebp),%edx
    5daf:	mov    0x14(%edx),%eax
    5db2:	xor    %edi,%edi
    5db4:	add    $0x10,%esp
    5db7:	test   %eax,%eax
    5db9:	je     5de3 <cluMeshSetOrigin+0x6b>
    5dbb:	xor    %esi,%esi
    5dbd:	lea    0x0(%esi),%esi
    5dc0:	sub    $0x8,%esp
    5dc3:	push   -0x3c(%ebp)
    5dc6:	mov    0x8(%ebp),%edx
    5dc9:	mov    0x18(%edx),%ecx
    5dcc:	add    %esi,%ecx
    5dce:	push   %ecx
    5dcf:	call   2c3c <cluVertexAdd@plt>
    5dd4:	inc    %edi
    5dd5:	mov    0x8(%ebp),%eax
    5dd8:	add    $0x10,%esp
    5ddb:	add    $0xc,%esi
    5dde:	cmp    %edi,0x14(%eax)
    5de1:	ja     5dc0 <cluMeshSetOrigin+0x48>
    5de3:	mov    0x8(%ebp),%eax
    5de6:	lea    -0xc(%ebp),%esp
    5de9:	pop    %ebx
    5dea:	pop    %esi
    5deb:	pop    %edi
    5dec:	leave
    5ded:	ret
    5dee:	mov    %esi,%esi

00005df0 <cluMeshCentre>:
    5df0:	push   %ebp
    5df1:	mov    %esp,%ebp
    5df3:	push   %ebx
    5df4:	sub    $0x24,%esp
    5df7:	call   5dfc <cluMeshCentre+0xc>
    5dfc:	pop    %ebx
    5dfd:	add    $0x3ae8,%ebx
    5e03:	mov    -0x12a8(%ebx),%edx
    5e09:	push   %edx
    5e0a:	push   %edx
    5e0b:	push   %edx
    5e0c:	lea    -0x18(%ebp),%eax
    5e0f:	push   %eax
    5e10:	call   2bec <cluSetVertex@plt>
    5e15:	add    $0x18,%esp
    5e18:	push   %eax
    5e19:	push   0x8(%ebp)
    5e1c:	call   2eec <cluMeshSetOrigin@plt>
    5e21:	mov    -0x4(%ebp),%ebx
    5e24:	leave
    5e25:	ret
    5e26:	mov    %esi,%esi

00005e28 <cluMeshResize>:
    5e28:	push   %ebp
    5e29:	mov    %esp,%ebp
    5e2b:	mov    0x8(%ebp),%eax
    5e2e:	mov    0x14(%eax),%ecx
    5e31:	cmp    $0x0,%ecx
    5e34:	flds   0xc(%ebp)
    5e37:	flds   0x10(%ebp)
    5e3a:	flds   0x14(%ebp)
    5e3d:	jbe    5e60 <cluMeshResize+0x38>
    5e3f:	mov    0x18(%eax),%edx
    5e42:	mov    %esi,%esi
    5e44:	flds   (%edx)
    5e46:	fmul   %st(3),%st
    5e48:	fstps  (%edx)
    5e4a:	flds   0x4(%edx)
    5e4d:	fmul   %st(2),%st
    5e4f:	fstps  0x4(%edx)
    5e52:	flds   0x8(%edx)
    5e55:	fmul   %st(1),%st
    5e57:	fstps  0x8(%edx)
    5e5a:	add    $0xc,%edx
    5e5d:	dec    %ecx
    5e5e:	jne    5e44 <cluMeshResize+0x1c>
    5e60:	fstp   %st(0)
    5e62:	fstp   %st(0)
    5e64:	fstp   %st(0)
    5e66:	leave
    5e67:	ret

00005e68 <cluMeshScale>:
    5e68:	push   %ebp
    5e69:	mov    %esp,%ebp
    5e6b:	push   %ebx
    5e6c:	push   %eax
    5e6d:	mov    0xc(%ebp),%eax
    5e70:	push   %eax
    5e71:	push   %eax
    5e72:	push   %eax
    5e73:	call   5e78 <cluMeshScale+0x10>
    5e78:	pop    %ebx
    5e79:	add    $0x3a6c,%ebx
    5e7f:	push   0x8(%ebp)
    5e82:	call   2bfc <cluMeshResize@plt>
    5e87:	mov    -0x4(%ebp),%ebx
    5e8a:	leave
    5e8b:	ret

00005e8c <cluMeshScaleUnitCube>:
    5e8c:	push   %ebp
    5e8d:	mov    %esp,%ebp
    5e8f:	push   %esi
    5e90:	push   %ebx
    5e91:	sub    $0x1c,%esp
    5e94:	mov    0x8(%ebp),%esi
    5e97:	push   %esi
    5e98:	call   5e9d <cluMeshScaleUnitCube+0x11>
    5e9d:	pop    %ebx
    5e9e:	add    $0x3a47,%ebx
    5ea4:	call   2d0c <cluMeshWidth@plt>
    5ea9:	fstps  -0xc(%ebp)
    5eac:	mov    %esi,(%esp)
    5eaf:	call   2efc <cluMeshHeight@plt>
    5eb4:	fstps  -0x10(%ebp)
    5eb7:	mov    %esi,(%esp)
    5eba:	call   2e4c <cluMeshDepth@plt>
    5ebf:	flds   -0x10(%ebp)
    5ec2:	fxch   %st(1)
    5ec4:	pop    %eax
    5ec5:	fucompp
    5ec7:	fnstsw %ax
    5ec9:	test   $0x45,%ah
    5ecc:	pop    %edx
    5ecd:	jne    5f28 <cluMeshScaleUnitCube+0x9c>
    5ecf:	push   %eax
    5ed0:	push   %esi
    5ed1:	call   2e4c <cluMeshDepth@plt>
    5ed6:	flds   -0xc(%ebp)
    5ed9:	fxch   %st(1)
    5edb:	pop    %eax
    5edc:	fucompp
    5ede:	fnstsw %ax
    5ee0:	test   $0x45,%ah
    5ee3:	pop    %edx
    5ee4:	jne    5f3f <cluMeshScaleUnitCube+0xb3>
    5ee6:	push   %eax
    5ee7:	push   %esi
    5ee8:	call   2efc <cluMeshHeight@plt>
    5eed:	fstps  -0x14(%ebp)
    5ef0:	mov    %esi,(%esp)
    5ef3:	call   2e4c <cluMeshDepth@plt>
    5ef8:	flds   -0x14(%ebp)
    5efb:	fxch   %st(1)
    5efd:	fucompp
    5eff:	fnstsw %ax
    5f01:	pop    %edx
    5f02:	test   $0x45,%ah
    5f05:	pop    %ecx
    5f06:	jne    5f60 <cluMeshScaleUnitCube+0xd4>
    5f08:	push   %eax
    5f09:	push   %esi
    5f0a:	call   2e4c <cluMeshDepth@plt>
    5f0f:	fdivrs -0x12ac(%ebx)
    5f15:	pop    %eax
    5f16:	fstps  (%esp)
    5f19:	push   %esi
    5f1a:	call   2edc <cluMeshScale@plt>
    5f1f:	lea    -0x8(%ebp),%esp
    5f22:	pop    %ebx
    5f23:	pop    %esi
    5f24:	leave
    5f25:	ret
    5f26:	mov    %esi,%esi
    5f28:	push   %ecx
    5f29:	push   %esi
    5f2a:	call   2efc <cluMeshHeight@plt>
    5f2f:	flds   -0xc(%ebp)
    5f32:	fxch   %st(1)
    5f34:	pop    %eax
    5f35:	fucompp
    5f37:	fnstsw %ax
    5f39:	test   $0x45,%ah
    5f3c:	pop    %edx
    5f3d:	je     5ee6 <cluMeshScaleUnitCube+0x5a>
    5f3f:	push   %eax
    5f40:	push   %esi
    5f41:	call   2d0c <cluMeshWidth@plt>
    5f46:	fdivrs -0x12ac(%ebx)
    5f4c:	pop    %eax
    5f4d:	fstps  (%esp)
    5f50:	push   %esi
    5f51:	call   2edc <cluMeshScale@plt>
    5f56:	lea    -0x8(%ebp),%esp
    5f59:	pop    %ebx
    5f5a:	pop    %esi
    5f5b:	leave
    5f5c:	ret
    5f5d:	lea    0x0(%esi),%esi
    5f60:	push   %eax
    5f61:	push   %esi
    5f62:	call   2efc <cluMeshHeight@plt>
    5f67:	fdivrs -0x12ac(%ebx)
    5f6d:	pop    %eax
    5f6e:	fstps  (%esp)
    5f71:	push   %esi
    5f72:	call   2edc <cluMeshScale@plt>
    5f77:	lea    -0x8(%ebp),%esp
    5f7a:	pop    %ebx
    5f7b:	pop    %esi
    5f7c:	leave
    5f7d:	ret
    5f7e:	mov    %esi,%esi

00005f80 <cluMeshMergePrimitiveSets>:
    5f80:	push   %ebp
    5f81:	mov    %esp,%ebp
    5f83:	push   %edi
    5f84:	push   %esi
    5f85:	push   %ebx
    5f86:	sub    $0x1c,%esp
    5f89:	mov    0x8(%ebp),%eax
    5f8c:	mov    0x2c(%eax),%ecx
    5f8f:	call   5f94 <cluMeshMergePrimitiveSets+0x14>
    5f94:	pop    %ebx
    5f95:	add    $0x3950,%ebx
    5f9b:	xor    %edi,%edi
    5f9d:	cmp    $0x1,%ecx
    5fa0:	je     60b8 <cluMeshMergePrimitiveSets+0x138>
    5fa6:	mov    0x8(%ebp),%eax
    5fa9:	mov    0x30(%eax),%esi
    5fac:	mov    (%esi),%edx
    5fae:	mov    (%edx),%eax
    5fb0:	xor    %edx,%edx
    5fb2:	cmp    $0x0,%ecx
    5fb5:	mov    %eax,-0x10(%ebp)
    5fb8:	jmp    5fc5 <cluMeshMergePrimitiveSets+0x45>
    5fba:	mov    %esi,%esi
    5fbc:	mov    (%esi,%edx,4),%eax
    5fbf:	inc    %edx
    5fc0:	add    0x4(%eax),%edi
    5fc3:	cmp    %edx,%ecx
    5fc5:	ja     5fbc <cluMeshMergePrimitiveSets+0x3c>
    5fc7:	sub    $0x10,%esp
    5fca:	call   2abc <clNewPrimitiveSet@plt>
    5fcf:	mov    %eax,(%esp)
    5fd2:	call   2b8c <clDefaultPrimitiveSet@plt>
    5fd7:	mov    -0x10(%ebp),%ecx
    5fda:	lea    0x0(,%edi,4),%edx
    5fe1:	mov    %ecx,(%eax)
    5fe3:	mov    %edi,0x4(%eax)
    5fe6:	mov    %eax,-0x14(%ebp)
    5fe9:	mov    %edx,(%esp)
    5fec:	call   2ccc <malloc@plt>
    5ff1:	mov    0x8(%ebp),%edx
    5ff4:	mov    0x2c(%edx),%ecx
    5ff7:	mov    -0x14(%ebp),%esi
    5ffa:	add    $0x10,%esp
    5ffd:	test   %ecx,%ecx
    5fff:	mov    %eax,%edi
    6001:	mov    %eax,0x8(%esi)
    6004:	movl   $0x0,-0x1c(%ebp)
    600b:	movl   $0x0,-0x18(%ebp)
    6012:	je     6081 <cluMeshMergePrimitiveSets+0x101>
    6014:	mov    0x30(%edx),%edx
    6017:	jmp    6022 <cluMeshMergePrimitiveSets+0xa2>
    6019:	lea    0x0(%esi),%esi
    601c:	mov    -0x14(%ebp),%esi
    601f:	mov    0x8(%esi),%edi
    6022:	mov    -0x18(%ebp),%ecx
    6025:	mov    (%edx,%ecx,4),%eax
    6028:	mov    0x4(%eax),%ecx
    602b:	mov    -0x1c(%ebp),%edx
    602e:	shl    $0x2,%ecx
    6031:	mov    0x8(%eax),%esi
    6034:	lea    (%edi,%edx,4),%edi
    6037:	shr    $0x2,%ecx
    603a:	cld
    603b:	rep movsl %ds:(%esi),%es:(%edi)
    603d:	mov    0x8(%ebp),%edi
    6040:	mov    0x30(%edi),%edx
    6043:	mov    -0x18(%ebp),%esi
    6046:	mov    (%edx,%esi,4),%eax
    6049:	mov    0x8(%ebp),%edi
    604c:	mov    0x4(%eax),%ecx
    604f:	incl   -0x18(%ebp)
    6052:	mov    0x2c(%edi),%eax
    6055:	add    %ecx,-0x1c(%ebp)
    6058:	cmp    -0x18(%ebp),%eax
    605b:	ja     601c <cluMeshMergePrimitiveSets+0x9c>
    605d:	xor    %esi,%esi
    605f:	cmp    $0x0,%eax
    6062:	jbe    6081 <cluMeshMergePrimitiveSets+0x101>
    6064:	mov    0x8(%ebp),%edx
    6067:	sub    $0xc,%esp
    606a:	mov    0x30(%edx),%eax
    606d:	push   (%eax,%esi,4)
    6070:	call   2bac <clDeletePrimitiveSet@plt>
    6075:	inc    %esi
    6076:	mov    0x8(%ebp),%edi
    6079:	add    $0x10,%esp
    607c:	cmp    %esi,0x2c(%edi)
    607f:	ja     6064 <cluMeshMergePrimitiveSets+0xe4>
    6081:	sub    $0xc,%esp
    6084:	mov    0x8(%ebp),%eax
    6087:	push   0x30(%eax)
    608a:	call   2f1c <free@plt>
    608f:	mov    0x8(%ebp),%edi
    6092:	movl   $0x1,0x2c(%edi)
    6099:	movl   $0x4,(%esp)
    60a0:	call   2ccc <malloc@plt>
    60a5:	mov    -0x14(%ebp),%esi
    60a8:	mov    0x8(%ebp),%ecx
    60ab:	mov    %eax,0x30(%ecx)
    60ae:	mov    %esi,(%eax)
    60b0:	lea    -0xc(%ebp),%esp
    60b3:	pop    %ebx
    60b4:	pop    %esi
    60b5:	pop    %edi
    60b6:	leave
    60b7:	ret
    60b8:	sub    $0xc,%esp
    60bb:	lea    -0x122c(%ebx),%edx
    60c1:	push   %edx
    60c2:	call   2cac <puts@plt>
    60c7:	lea    -0xc(%ebp),%esp
    60ca:	pop    %ebx
    60cb:	pop    %esi
    60cc:	pop    %edi
    60cd:	leave
    60ce:	ret
    60cf:	nop

000060d0 <cluModelGenerateNormals>:
    60d0:	push   %ebp
    60d1:	mov    %esp,%ebp
    60d3:	push   %edi
    60d4:	push   %esi
    60d5:	push   %ebx
    60d6:	sub    $0xc,%esp
    60d9:	mov    0x8(%ebp),%esi
    60dc:	mov    0x4(%esi),%eax
    60df:	call   60e4 <cluModelGenerateNormals+0x14>
    60e4:	pop    %ebx
    60e5:	add    $0x3800,%ebx
    60eb:	xor    %edi,%edi
    60ed:	test   %eax,%eax
    60ef:	jne    60fc <cluModelGenerateNormals+0x2c>
    60f1:	lea    -0xc(%ebp),%esp
    60f4:	pop    %ebx
    60f5:	mov    %esi,%eax
    60f7:	pop    %esi
    60f8:	pop    %edi
    60f9:	leave
    60fa:	ret
    60fb:	nop
    60fc:	sub    $0xc,%esp
    60ff:	mov    0x8(%esi),%edx
    6102:	push   (%edx,%edi,4)
    6105:	inc    %edi
    6106:	call   2d4c <cluMeshGenerateNormals@plt>
    610b:	add    $0x10,%esp
    610e:	cmp    %edi,0x4(%esi)
    6111:	jbe    60f1 <cluModelGenerateNormals+0x21>
    6113:	sub    $0xc,%esp
    6116:	mov    0x8(%esi),%edx
    6119:	push   (%edx,%edi,4)
    611c:	inc    %edi
    611d:	call   2d4c <cluMeshGenerateNormals@plt>
    6122:	add    $0x10,%esp
    6125:	cmp    %edi,0x4(%esi)
    6128:	ja     60fc <cluModelGenerateNormals+0x2c>
    612a:	jmp    60f1 <cluModelGenerateNormals+0x21>

0000612c <cluModelRemoveUnusedVertices>:
    612c:	push   %ebp
    612d:	mov    %esp,%ebp
    612f:	push   %edi
    6130:	push   %esi
    6131:	push   %ebx
    6132:	sub    $0xc,%esp
    6135:	mov    0x8(%ebp),%esi
    6138:	mov    0x4(%esi),%edx
    613b:	call   6140 <cluModelRemoveUnusedVertices+0x14>
    6140:	pop    %ebx
    6141:	add    $0x37a4,%ebx
    6147:	xor    %edi,%edi
    6149:	test   %edx,%edx
    614b:	jne    6158 <cluModelRemoveUnusedVertices+0x2c>
    614d:	lea    -0xc(%ebp),%esp
    6150:	pop    %ebx
    6151:	mov    %esi,%eax
    6153:	pop    %esi
    6154:	pop    %edi
    6155:	leave
    6156:	ret
    6157:	nop
    6158:	sub    $0xc,%esp
    615b:	mov    0x8(%esi),%eax
    615e:	push   (%eax,%edi,4)
    6161:	inc    %edi
    6162:	call   2f8c <cluMeshRemoveUnusedVertices@plt>
    6167:	add    $0x10,%esp
    616a:	cmp    %edi,0x4(%esi)
    616d:	jbe    614d <cluModelRemoveUnusedVertices+0x21>
    616f:	sub    $0xc,%esp
    6172:	mov    0x8(%esi),%eax
    6175:	push   (%eax,%edi,4)
    6178:	inc    %edi
    6179:	call   2f8c <cluMeshRemoveUnusedVertices@plt>
    617e:	add    $0x10,%esp
    6181:	cmp    %edi,0x4(%esi)
    6184:	ja     6158 <cluModelRemoveUnusedVertices+0x2c>
    6186:	jmp    614d <cluModelRemoveUnusedVertices+0x21>

00006188 <cluModelWidth>:
    6188:	push   %ebp
    6189:	mov    %esp,%ebp
    618b:	push   %edi
    618c:	push   %esi
    618d:	push   %ebx
    618e:	sub    $0x8,%esp
    6191:	mov    0x8(%ebp),%eax
    6194:	mov    0x4(%eax),%edi
    6197:	call   619c <cluModelWidth+0x14>
    619c:	pop    %ebx
    619d:	add    $0x3748,%ebx
    61a3:	xor    %esi,%esi
    61a5:	cmp    $0x0,%edi
    61a8:	flds   -0x126c(%ebx)
    61ae:	flds   -0x1268(%ebx)
    61b4:	jbe    622e <cluModelWidth+0xa6>
    61b6:	mov    0x8(%eax),%eax
    61b9:	mov    %eax,-0x10(%ebp)
    61bc:	mov    -0x10(%ebp),%edx
    61bf:	mov    (%edx,%esi,4),%eax
    61c2:	mov    0x14(%eax),%ecx
    61c5:	cmp    $0x0,%ecx
    61c8:	jbe    6229 <cluModelWidth+0xa1>
    61ca:	mov    0x18(%eax),%edx
    61cd:	jmp    61f7 <cluModelWidth+0x6f>
    61cf:	nop
    61d0:	fstp   %st(1)
    61d2:	flds   (%edx)
    61d4:	fxch   %st(2)
    61d6:	fucom  %st(2)
    61d8:	fnstsw %ax
    61da:	test   $0x45,%ah
    61dd:	je     6211 <cluModelWidth+0x89>
    61df:	fstp   %st(2)
    61e1:	fxch   %st(1)
    61e3:	fstps  -0x14(%ebp)
    61e6:	mov    -0x14(%ebp),%eax
    61e9:	mov    %eax,-0x14(%ebp)
    61ec:	add    $0xc,%edx
    61ef:	dec    %ecx
    61f0:	flds   -0x14(%ebp)
    61f3:	je     6227 <cluModelWidth+0x9f>
    61f5:	fxch   %st(1)
    61f7:	flds   (%edx)
    61f9:	fucom  %st(1)
    61fb:	fnstsw %ax
    61fd:	test   $0x45,%ah
    6200:	je     61d0 <cluModelWidth+0x48>
    6202:	fstp   %st(0)
    6204:	flds   (%edx)
    6206:	fxch   %st(2)
    6208:	fucom  %st(2)
    620a:	fnstsw %ax
    620c:	test   $0x45,%ah
    620f:	jne    61df <cluModelWidth+0x57>
    6211:	fstp   %st(0)
    6213:	fxch   %st(1)
    6215:	fstps  -0x14(%ebp)
    6218:	mov    -0x14(%ebp),%eax
    621b:	mov    %eax,-0x14(%ebp)
    621e:	add    $0xc,%edx
    6221:	dec    %ecx
    6222:	flds   -0x14(%ebp)
    6225:	jne    61f5 <cluModelWidth+0x6d>
    6227:	fxch   %st(1)
    6229:	inc    %esi
    622a:	cmp    %esi,%edi
    622c:	ja     61bc <cluModelWidth+0x34>
    622e:	add    $0x8,%esp
    6231:	pop    %ebx
    6232:	pop    %esi
    6233:	fsubp  %st,%st(1)
    6235:	pop    %edi
    6236:	leave
    6237:	ret

00006238 <cluModelHeight>:
    6238:	push   %ebp
    6239:	mov    %esp,%ebp
    623b:	push   %edi
    623c:	push   %esi
    623d:	push   %ebx
    623e:	sub    $0x8,%esp
    6241:	mov    0x8(%ebp),%eax
    6244:	mov    0x4(%eax),%edi
    6247:	call   624c <cluModelHeight+0x14>
    624c:	pop    %ebx
    624d:	add    $0x3698,%ebx
    6253:	xor    %esi,%esi
    6255:	cmp    $0x0,%edi
    6258:	flds   -0x126c(%ebx)
    625e:	flds   -0x1268(%ebx)
    6264:	jbe    62e2 <cluModelHeight+0xaa>
    6266:	mov    0x8(%eax),%eax
    6269:	mov    %eax,-0x10(%ebp)
    626c:	mov    -0x10(%ebp),%edx
    626f:	mov    (%edx,%esi,4),%eax
    6272:	mov    0x14(%eax),%ecx
    6275:	cmp    $0x0,%ecx
    6278:	jbe    62dd <cluModelHeight+0xa5>
    627a:	mov    0x18(%eax),%edx
    627d:	add    $0x4,%edx
    6280:	jmp    62ab <cluModelHeight+0x73>
    6282:	mov    %esi,%esi
    6284:	fstp   %st(1)
    6286:	flds   (%edx)
    6288:	fxch   %st(2)
    628a:	fucom  %st(2)
    628c:	fnstsw %ax
    628e:	test   $0x45,%ah
    6291:	je     62c5 <cluModelHeight+0x8d>
    6293:	fstp   %st(2)
    6295:	fxch   %st(1)
    6297:	fstps  -0x14(%ebp)
    629a:	mov    -0x14(%ebp),%eax
    629d:	mov    %eax,-0x14(%ebp)
    62a0:	add    $0xc,%edx
    62a3:	dec    %ecx
    62a4:	flds   -0x14(%ebp)
    62a7:	je     62db <cluModelHeight+0xa3>
    62a9:	fxch   %st(1)
    62ab:	flds   (%edx)
    62ad:	fucom  %st(1)
    62af:	fnstsw %ax
    62b1:	test   $0x45,%ah
    62b4:	je     6284 <cluModelHeight+0x4c>
    62b6:	fstp   %st(0)
    62b8:	flds   (%edx)
    62ba:	fxch   %st(2)
    62bc:	fucom  %st(2)
    62be:	fnstsw %ax
    62c0:	test   $0x45,%ah
    62c3:	jne    6293 <cluModelHeight+0x5b>
    62c5:	fstp   %st(0)
    62c7:	fxch   %st(1)
    62c9:	fstps  -0x14(%ebp)
    62cc:	mov    -0x14(%ebp),%eax
    62cf:	mov    %eax,-0x14(%ebp)
    62d2:	add    $0xc,%edx
    62d5:	dec    %ecx
    62d6:	flds   -0x14(%ebp)
    62d9:	jne    62a9 <cluModelHeight+0x71>
    62db:	fxch   %st(1)
    62dd:	inc    %esi
    62de:	cmp    %esi,%edi
    62e0:	ja     626c <cluModelHeight+0x34>
    62e2:	add    $0x8,%esp
    62e5:	pop    %ebx
    62e6:	pop    %esi
    62e7:	fsubp  %st,%st(1)
    62e9:	pop    %edi
    62ea:	leave
    62eb:	ret

000062ec <cluModelDepth>:
    62ec:	push   %ebp
    62ed:	mov    %esp,%ebp
    62ef:	push   %edi
    62f0:	push   %esi
    62f1:	push   %ebx
    62f2:	sub    $0x8,%esp
    62f5:	mov    0x8(%ebp),%eax
    62f8:	mov    0x4(%eax),%edi
    62fb:	call   6300 <cluModelDepth+0x14>
    6300:	pop    %ebx
    6301:	add    $0x35e4,%ebx
    6307:	xor    %esi,%esi
    6309:	cmp    $0x0,%edi
    630c:	flds   -0x126c(%ebx)
    6312:	flds   -0x1268(%ebx)
    6318:	jbe    6396 <cluModelDepth+0xaa>
    631a:	mov    0x8(%eax),%eax
    631d:	mov    %eax,-0x10(%ebp)
    6320:	mov    -0x10(%ebp),%edx
    6323:	mov    (%edx,%esi,4),%eax
    6326:	mov    0x14(%eax),%ecx
    6329:	cmp    $0x0,%ecx
    632c:	jbe    6391 <cluModelDepth+0xa5>
    632e:	mov    0x18(%eax),%edx
    6331:	add    $0x8,%edx
    6334:	jmp    635f <cluModelDepth+0x73>
    6336:	mov    %esi,%esi
    6338:	fstp   %st(1)
    633a:	flds   (%edx)
    633c:	fxch   %st(2)
    633e:	fucom  %st(2)
    6340:	fnstsw %ax
    6342:	test   $0x45,%ah
    6345:	je     6379 <cluModelDepth+0x8d>
    6347:	fstp   %st(2)
    6349:	fxch   %st(1)
    634b:	fstps  -0x14(%ebp)
    634e:	mov    -0x14(%ebp),%eax
    6351:	mov    %eax,-0x14(%ebp)
    6354:	add    $0xc,%edx
    6357:	dec    %ecx
    6358:	flds   -0x14(%ebp)
    635b:	je     638f <cluModelDepth+0xa3>
    635d:	fxch   %st(1)
    635f:	flds   (%edx)
    6361:	fucom  %st(1)
    6363:	fnstsw %ax
    6365:	test   $0x45,%ah
    6368:	je     6338 <cluModelDepth+0x4c>
    636a:	fstp   %st(0)
    636c:	flds   (%edx)
    636e:	fxch   %st(2)
    6370:	fucom  %st(2)
    6372:	fnstsw %ax
    6374:	test   $0x45,%ah
    6377:	jne    6347 <cluModelDepth+0x5b>
    6379:	fstp   %st(0)
    637b:	fxch   %st(1)
    637d:	fstps  -0x14(%ebp)
    6380:	mov    -0x14(%ebp),%eax
    6383:	mov    %eax,-0x14(%ebp)
    6386:	add    $0xc,%edx
    6389:	dec    %ecx
    638a:	flds   -0x14(%ebp)
    638d:	jne    635d <cluModelDepth+0x71>
    638f:	fxch   %st(1)
    6391:	inc    %esi
    6392:	cmp    %esi,%edi
    6394:	ja     6320 <cluModelDepth+0x34>
    6396:	add    $0x8,%esp
    6399:	pop    %ebx
    639a:	pop    %esi
    639b:	fsubp  %st,%st(1)
    639d:	pop    %edi
    639e:	leave
    639f:	ret

000063a0 <cluModelLocalOrigin>:
    63a0:	push   %ebp
    63a1:	mov    %esp,%ebp
    63a3:	push   %edi
    63a4:	push   %esi
    63a5:	push   %ebx
    63a6:	sub    $0xc,%esp
    63a9:	mov    0xc(%ebp),%eax
    63ac:	call   63b1 <cluModelLocalOrigin+0x11>
    63b1:	pop    %ebx
    63b2:	add    $0x3533,%ebx
    63b8:	mov    0x4(%eax),%edi
    63bb:	flds   -0x126c(%ebx)
    63c1:	flds   -0x1268(%ebx)
    63c7:	xor    %esi,%esi
    63c9:	cmp    $0x0,%edi
    63cc:	fld    %st(1)
    63ce:	fld    %st(1)
    63d0:	fld    %st(3)
    63d2:	fld    %st(3)
    63d4:	jbe    6505 <cluModelLocalOrigin+0x165>
    63da:	mov    0x8(%eax),%eax
    63dd:	mov    %eax,-0x10(%ebp)
    63e0:	mov    -0x10(%ebp),%ecx
    63e3:	mov    (%ecx,%esi,4),%edx
    63e6:	mov    0x14(%edx),%ecx
    63e9:	cmp    $0x0,%ecx
    63ec:	jbe    64fc <cluModelLocalOrigin+0x15c>
    63f2:	mov    0x18(%edx),%edx
    63f5:	mov    %ecx,-0x18(%ebp)
    63f8:	jmp    64bd <cluModelLocalOrigin+0x11d>
    63fd:	lea    0x0(%esi),%esi
    6400:	fstp   %st(6)
    6402:	fxch   %st(5)
    6404:	fstps  -0x14(%ebp)
    6407:	mov    -0x14(%ebp),%ecx
    640a:	mov    %ecx,-0x14(%ebp)
    640d:	flds   (%edx)
    640f:	fucom  %st(4)
    6411:	fnstsw %ax
    6413:	test   $0x45,%ah
    6416:	flds   -0x14(%ebp)
    6419:	jne    6560 <cluModelLocalOrigin+0x1c0>
    641f:	fstp   %st(5)
    6421:	fstps  -0x14(%ebp)
    6424:	mov    -0x14(%ebp),%ecx
    6427:	mov    %ecx,-0x14(%ebp)
    642a:	flds   0x4(%edx)
    642d:	fxch   %st(3)
    642f:	fucom  %st(3)
    6431:	fnstsw %ax
    6433:	test   $0x45,%ah
    6436:	flds   -0x14(%ebp)
    6439:	jne    6558 <cluModelLocalOrigin+0x1b8>
    643f:	fstp   %st(1)
    6441:	fxch   %st(3)
    6443:	fstps  -0x14(%ebp)
    6446:	mov    -0x14(%ebp),%ecx
    6449:	mov    %ecx,-0x14(%ebp)
    644c:	flds   0x4(%edx)
    644f:	fucom  %st(2)
    6451:	fnstsw %ax
    6453:	test   $0x45,%ah
    6456:	flds   -0x14(%ebp)
    6459:	jne    654c <cluModelLocalOrigin+0x1ac>
    645f:	fstp   %st(3)
    6461:	fstps  -0x14(%ebp)
    6464:	mov    -0x14(%ebp),%ecx
    6467:	mov    %ecx,-0x14(%ebp)
    646a:	flds   0x8(%edx)
    646d:	fxch   %st(1)
    646f:	fucom  %st(1)
    6471:	fnstsw %ax
    6473:	test   $0x45,%ah
    6476:	flds   -0x14(%ebp)
    6479:	jne    6544 <cluModelLocalOrigin+0x1a4>
    647f:	fstp   %st(1)
    6481:	fxch   %st(1)
    6483:	fstps  -0x14(%ebp)
    6486:	mov    -0x14(%ebp),%ecx
    6489:	mov    %ecx,-0x14(%ebp)
    648c:	flds   0x8(%edx)
    648f:	fucom  %st(5)
    6491:	fnstsw %ax
    6493:	test   $0x45,%ah
    6496:	flds   -0x14(%ebp)
    6499:	jne    64d8 <cluModelLocalOrigin+0x138>
    649b:	fstp   %st(6)
    649d:	fstps  -0x14(%ebp)
    64a0:	mov    -0x14(%ebp),%eax
    64a3:	mov    %eax,-0x14(%ebp)
    64a6:	add    $0xc,%edx
    64a9:	decl   -0x18(%ebp)
    64ac:	flds   -0x14(%ebp)
    64af:	je     64f0 <cluModelLocalOrigin+0x150>
    64b1:	fxch   %st(1)
    64b3:	fxch   %st(2)
    64b5:	fxch   %st(3)
    64b7:	fxch   %st(4)
    64b9:	fxch   %st(5)
    64bb:	fxch   %st(1)
    64bd:	flds   (%edx)
    64bf:	fxch   %st(6)
    64c1:	fucom  %st(6)
    64c3:	fnstsw %ax
    64c5:	test   $0x45,%ah
    64c8:	jne    6400 <cluModelLocalOrigin+0x60>
    64ce:	fstp   %st(0)
    64d0:	jmp    6402 <cluModelLocalOrigin+0x62>
    64d5:	lea    0x0(%esi),%esi
    64d8:	fstp   %st(1)
    64da:	fxch   %st(5)
    64dc:	fstps  -0x14(%ebp)
    64df:	mov    -0x14(%ebp),%eax
    64e2:	mov    %eax,-0x14(%ebp)
    64e5:	add    $0xc,%edx
    64e8:	decl   -0x18(%ebp)
    64eb:	flds   -0x14(%ebp)
    64ee:	jne    64b1 <cluModelLocalOrigin+0x111>
    64f0:	fxch   %st(1)
    64f2:	fxch   %st(2)
    64f4:	fxch   %st(3)
    64f6:	fxch   %st(4)
    64f8:	fxch   %st(5)
    64fa:	fxch   %st(1)
    64fc:	inc    %esi
    64fd:	cmp    %esi,%edi
    64ff:	ja     63e0 <cluModelLocalOrigin+0x40>
    6505:	flds   -0x12a0(%ebx)
    650b:	fxch   %st(5)
    650d:	fsub   %st(6),%st
    650f:	fxch   %st(3)
    6511:	fsub   %st(4),%st
    6513:	fxch   %st(1)
    6515:	fsub   %st(2),%st
    6517:	fxch   %st(3)
    6519:	fmul   %st(5),%st
    651b:	fxch   %st(1)
    651d:	fmul   %st(5),%st
    651f:	fxch   %st(3)
    6521:	fmulp  %st,%st(5)
    6523:	mov    0x8(%ebp),%eax
    6526:	faddp  %st,%st(5)
    6528:	fxch   %st(1)
    652a:	faddp  %st,%st(2)
    652c:	faddp  %st,%st(2)
    652e:	fxch   %st(2)
    6530:	fstps  (%eax)
    6532:	fxch   %st(1)
    6534:	fstps  0x4(%eax)
    6537:	fstps  0x8(%eax)
    653a:	add    $0xc,%esp
    653d:	pop    %ebx
    653e:	pop    %esi
    653f:	pop    %edi
    6540:	leave
    6541:	ret
    6542:	mov    %esi,%esi
    6544:	fstp   %st(2)
    6546:	jmp    6483 <cluModelLocalOrigin+0xe3>
    654b:	nop
    654c:	fstp   %st(1)
    654e:	fxch   %st(2)
    6550:	jmp    6461 <cluModelLocalOrigin+0xc1>
    6555:	lea    0x0(%esi),%esi
    6558:	fstp   %st(4)
    655a:	jmp    6443 <cluModelLocalOrigin+0xa3>
    655f:	nop
    6560:	fstp   %st(1)
    6562:	fxch   %st(4)
    6564:	jmp    6421 <cluModelLocalOrigin+0x81>
    6569:	lea    0x0(%esi),%esi

0000656c <cluModelSetOrigin>:
    656c:	push   %ebp
    656d:	mov    %esp,%ebp
    656f:	push   %edi
    6570:	push   %esi
    6571:	push   %ebx
    6572:	sub    $0x44,%esp
    6575:	push   0x8(%ebp)
    6578:	lea    -0x28(%ebp),%esi
    657b:	call   6580 <cluModelSetOrigin+0x14>
    6580:	pop    %ebx
    6581:	add    $0x3364,%ebx
    6587:	push   %esi
    6588:	call   301c <cluModelLocalOrigin@plt>
    658d:	add    $0xc,%esp
    6590:	push   0xc(%ebp)
    6593:	push   %esi
    6594:	lea    -0x38(%ebp),%eax
    6597:	push   %eax
    6598:	mov    %eax,-0x44(%ebp)
    659b:	call   2fac <cluNormalDifference@plt>
    65a0:	mov    0x8(%ebp),%ecx
    65a3:	mov    0x4(%ecx),%edx
    65a6:	add    $0x10,%esp
    65a9:	cmp    $0x0,%edx
    65ac:	movl   $0x0,-0x3c(%ebp)
    65b3:	jbe    6604 <cluModelSetOrigin+0x98>
    65b5:	lea    0x0(%esi),%esi
    65b8:	mov    0x8(%ebp),%esi
    65bb:	mov    0x8(%esi),%eax
    65be:	mov    -0x3c(%ebp),%ecx
    65c1:	mov    (%eax,%ecx,4),%esi
    65c4:	mov    0x14(%esi),%edi
    65c7:	test   %edi,%edi
    65c9:	movl   $0x0,-0x40(%ebp)
    65d0:	je     65fc <cluModelSetOrigin+0x90>
    65d2:	xor    %edi,%edi
    65d4:	sub    $0x8,%esp
    65d7:	push   -0x44(%ebp)
    65da:	mov    0x18(%esi),%eax
    65dd:	add    %edi,%eax
    65df:	push   %eax
    65e0:	call   2b7c <cluVertexSubtract@plt>
    65e5:	incl   -0x40(%ebp)
    65e8:	mov    -0x40(%ebp),%edx
    65eb:	add    $0x10,%esp
    65ee:	add    $0xc,%edi
    65f1:	cmp    %edx,0x14(%esi)
    65f4:	ja     65d4 <cluModelSetOrigin+0x68>
    65f6:	mov    0x8(%ebp),%edi
    65f9:	mov    0x4(%edi),%edx
    65fc:	incl   -0x3c(%ebp)
    65ff:	cmp    -0x3c(%ebp),%edx
    6602:	ja     65b8 <cluModelSetOrigin+0x4c>
    6604:	mov    0x8(%ebp),%eax
    6607:	lea    -0xc(%ebp),%esp
    660a:	pop    %ebx
    660b:	pop    %esi
    660c:	pop    %edi
    660d:	leave
    660e:	ret
    660f:	nop

00006610 <cluModelCentre>:
    6610:	push   %ebp
    6611:	mov    %esp,%ebp
    6613:	push   %ebx
    6614:	sub    $0x24,%esp
    6617:	call   661c <cluModelCentre+0xc>
    661c:	pop    %ebx
    661d:	add    $0x32c8,%ebx
    6623:	mov    -0x12a8(%ebx),%edx
    6629:	push   %edx
    662a:	push   %edx
    662b:	push   %edx
    662c:	lea    -0x18(%ebp),%eax
    662f:	push   %eax
    6630:	call   2bec <cluSetVertex@plt>
    6635:	add    $0x18,%esp
    6638:	push   %eax
    6639:	push   0x8(%ebp)
    663c:	call   2b6c <cluModelSetOrigin@plt>
    6641:	mov    -0x4(%ebp),%ebx
    6644:	leave
    6645:	ret
    6646:	mov    %esi,%esi

00006648 <cluModelScale>:
    6648:	push   %ebp
    6649:	mov    %esp,%ebp
    664b:	push   %edi
    664c:	push   %esi
    664d:	push   %ebx
    664e:	sub    $0xc,%esp
    6651:	mov    0x8(%ebp),%esi
    6654:	mov    0x4(%esi),%eax
    6657:	call   665c <cluModelScale+0x14>
    665c:	pop    %ebx
    665d:	add    $0x3288,%ebx
    6663:	xor    %edi,%edi
    6665:	test   %eax,%eax
    6667:	jne    6674 <cluModelScale+0x2c>
    6669:	lea    -0xc(%ebp),%esp
    666c:	pop    %ebx
    666d:	mov    %esi,%eax
    666f:	pop    %esi
    6670:	pop    %edi
    6671:	leave
    6672:	ret
    6673:	nop
    6674:	sub    $0x8,%esp
    6677:	push   0xc(%ebp)
    667a:	mov    0x8(%esi),%edx
    667d:	push   (%edx,%edi,4)
    6680:	inc    %edi
    6681:	call   2edc <cluMeshScale@plt>
    6686:	add    $0x10,%esp
    6689:	cmp    %edi,0x4(%esi)
    668c:	jbe    6669 <cluModelScale+0x21>
    668e:	sub    $0x8,%esp
    6691:	push   0xc(%ebp)
    6694:	mov    0x8(%esi),%edx
    6697:	push   (%edx,%edi,4)
    669a:	inc    %edi
    669b:	call   2edc <cluMeshScale@plt>
    66a0:	add    $0x10,%esp
    66a3:	cmp    %edi,0x4(%esi)
    66a6:	ja     6674 <cluModelScale+0x2c>
    66a8:	jmp    6669 <cluModelScale+0x21>
    66aa:	mov    %esi,%esi

000066ac <cluModelScaleUnitCube>:
    66ac:	push   %ebp
    66ad:	mov    %esp,%ebp
    66af:	push   %esi
    66b0:	push   %ebx
    66b1:	sub    $0x1c,%esp
    66b4:	mov    0x8(%ebp),%esi
    66b7:	push   %esi
    66b8:	call   66bd <cluModelScaleUnitCube+0x11>
    66bd:	pop    %ebx
    66be:	add    $0x3227,%ebx
    66c4:	call   2d1c <cluModelWidth@plt>
    66c9:	fstps  -0xc(%ebp)
    66cc:	mov    %esi,(%esp)
    66cf:	call   2d6c <cluModelHeight@plt>
    66d4:	fstps  -0x10(%ebp)
    66d7:	mov    %esi,(%esp)
    66da:	call   2cec <cluModelDepth@plt>
    66df:	flds   -0x10(%ebp)
    66e2:	fxch   %st(1)
    66e4:	pop    %eax
    66e5:	fucompp
    66e7:	fnstsw %ax
    66e9:	test   $0x45,%ah
    66ec:	pop    %edx
    66ed:	jne    6748 <cluModelScaleUnitCube+0x9c>
    66ef:	push   %eax
    66f0:	push   %esi
    66f1:	call   2cec <cluModelDepth@plt>
    66f6:	flds   -0xc(%ebp)
    66f9:	fxch   %st(1)
    66fb:	pop    %eax
    66fc:	fucompp
    66fe:	fnstsw %ax
    6700:	test   $0x45,%ah
    6703:	pop    %edx
    6704:	jne    675f <cluModelScaleUnitCube+0xb3>
    6706:	push   %ecx
    6707:	push   %esi
    6708:	call   2d6c <cluModelHeight@plt>
    670d:	fstps  -0x14(%ebp)
    6710:	mov    %esi,(%esp)
    6713:	call   2cec <cluModelDepth@plt>
    6718:	flds   -0x14(%ebp)
    671b:	fxch   %st(1)
    671d:	pop    %eax
    671e:	fucompp
    6720:	fnstsw %ax
    6722:	test   $0x45,%ah
    6725:	pop    %edx
    6726:	jne    6780 <cluModelScaleUnitCube+0xd4>
    6728:	push   %eax
    6729:	push   %esi
    672a:	call   2cec <cluModelDepth@plt>
    672f:	fdivrs -0x12ac(%ebx)
    6735:	pop    %eax
    6736:	fstps  (%esp)
    6739:	push   %esi
    673a:	call   2dac <cluModelScale@plt>
    673f:	lea    -0x8(%ebp),%esp
    6742:	pop    %ebx
    6743:	pop    %esi
    6744:	leave
    6745:	ret
    6746:	mov    %esi,%esi
    6748:	push   %ecx
    6749:	push   %esi
    674a:	call   2d6c <cluModelHeight@plt>
    674f:	flds   -0xc(%ebp)
    6752:	fxch   %st(1)
    6754:	pop    %eax
    6755:	fucompp
    6757:	fnstsw %ax
    6759:	test   $0x45,%ah
    675c:	pop    %edx
    675d:	je     6706 <cluModelScaleUnitCube+0x5a>
    675f:	push   %eax
    6760:	push   %esi
    6761:	call   2d1c <cluModelWidth@plt>
    6766:	fdivrs -0x12ac(%ebx)
    676c:	pop    %eax
    676d:	fstps  (%esp)
    6770:	push   %esi
    6771:	call   2dac <cluModelScale@plt>
    6776:	lea    -0x8(%ebp),%esp
    6779:	pop    %ebx
    677a:	pop    %esi
    677b:	leave
    677c:	ret
    677d:	lea    0x0(%esi),%esi
    6780:	push   %eax
    6781:	push   %esi
    6782:	call   2d6c <cluModelHeight@plt>
    6787:	fdivrs -0x12ac(%ebx)
    678d:	pop    %eax
    678e:	fstps  (%esp)
    6791:	push   %esi
    6792:	call   2dac <cluModelScale@plt>
    6797:	lea    -0x8(%ebp),%esp
    679a:	pop    %ebx
    679b:	pop    %esi
    679c:	leave
    679d:	ret
    679e:	mov    %esi,%esi

000067a0 <cluModelResize>:
    67a0:	push   %ebp
    67a1:	mov    %esp,%ebp
    67a3:	push   %edi
    67a4:	push   %esi
    67a5:	push   %ebx
    67a6:	sub    $0xc,%esp
    67a9:	mov    0x8(%ebp),%esi
    67ac:	mov    0x4(%esi),%ecx
    67af:	call   67b4 <cluModelResize+0x14>
    67b4:	pop    %ebx
    67b5:	add    $0x3130,%ebx
    67bb:	xor    %edi,%edi
    67bd:	test   %ecx,%ecx
    67bf:	jne    67cc <cluModelResize+0x2c>
    67c1:	lea    -0xc(%ebp),%esp
    67c4:	pop    %ebx
    67c5:	mov    %esi,%eax
    67c7:	pop    %esi
    67c8:	pop    %edi
    67c9:	leave
    67ca:	ret
    67cb:	nop
    67cc:	push   0x14(%ebp)
    67cf:	push   0x10(%ebp)
    67d2:	push   0xc(%ebp)
    67d5:	mov    0x8(%esi),%eax
    67d8:	push   (%eax,%edi,4)
    67db:	inc    %edi
    67dc:	call   2bfc <cluMeshResize@plt>
    67e1:	add    $0x10,%esp
    67e4:	cmp    %edi,0x4(%esi)
    67e7:	jbe    67c1 <cluModelResize+0x21>
    67e9:	push   0x14(%ebp)
    67ec:	push   0x10(%ebp)
    67ef:	push   0xc(%ebp)
    67f2:	mov    0x8(%esi),%eax
    67f5:	push   (%eax,%edi,4)
    67f8:	inc    %edi
    67f9:	call   2bfc <cluMeshResize@plt>
    67fe:	add    $0x10,%esp
    6801:	cmp    %edi,0x4(%esi)
    6804:	ja     67cc <cluModelResize+0x2c>
    6806:	jmp    67c1 <cluModelResize+0x21>

00006808 <cluModelMergeMeshes>:
    6808:	push   %ebp
    6809:	mov    %esp,%ebp
    680b:	push   %edi
    680c:	push   %esi
    680d:	push   %ebx
    680e:	sub    $0x2c,%esp
    6811:	mov    0x8(%ebp),%eax
    6814:	mov    0x4(%eax),%edi
    6817:	call   681c <cluModelMergeMeshes+0x14>
    681c:	pop    %ebx
    681d:	add    $0x30c8,%ebx
    6823:	cmp    $0x1,%edi
    6826:	movl   $0x0,-0x10(%ebp)
    682d:	movl   $0x0,-0x14(%ebp)
    6834:	movb   $0x0,-0x19(%ebp)
    6838:	movb   $0x0,-0x1a(%ebp)
    683c:	movb   $0x0,-0x1b(%ebp)
    6840:	movb   $0x0,-0x1c(%ebp)
    6844:	je     6dc9 <cluModelMergeMeshes+0x5c1>
    684a:	xor    %edx,%edx
    684c:	cmp    $0x0,%edi
    684f:	jbe    68da <cluModelMergeMeshes+0xd2>
    6855:	mov    0x8(%ebp),%eax
    6858:	mov    0x8(%eax),%esi
    685b:	mov    (%esi,%edx,4),%eax
    685e:	mov    0x14(%eax),%ecx
    6861:	add    %ecx,-0x10(%ebp)
    6864:	mov    0x2c(%eax),%ecx
    6867:	add    %ecx,-0x14(%ebp)
    686a:	xor    %ecx,%ecx
    686c:	cmpb   $0x0,-0x19(%ebp)
    6870:	jne    6c44 <cluModelMergeMeshes+0x43c>
    6876:	mov    0x1c(%eax),%eax
    6879:	test   %eax,%eax
    687b:	jne    6c44 <cluModelMergeMeshes+0x43c>
    6881:	mov    %cl,-0x19(%ebp)
    6884:	xor    %ecx,%ecx
    6886:	cmpb   $0x0,-0x1a(%ebp)
    688a:	jne    6c3d <cluModelMergeMeshes+0x435>
    6890:	mov    (%esi,%edx,4),%eax
    6893:	mov    0x20(%eax),%eax
    6896:	test   %eax,%eax
    6898:	jne    6c3d <cluModelMergeMeshes+0x435>
    689e:	mov    %cl,-0x1a(%ebp)
    68a1:	xor    %ecx,%ecx
    68a3:	cmpb   $0x0,-0x1b(%ebp)
    68a7:	jne    6c36 <cluModelMergeMeshes+0x42e>
    68ad:	mov    (%esi,%edx,4),%eax
    68b0:	mov    0x24(%eax),%eax
    68b3:	test   %eax,%eax
    68b5:	jne    6c36 <cluModelMergeMeshes+0x42e>
    68bb:	mov    %cl,-0x1b(%ebp)
    68be:	xor    %ecx,%ecx
    68c0:	cmpb   $0x0,-0x1c(%ebp)
    68c4:	jne    68d0 <cluModelMergeMeshes+0xc8>
    68c6:	mov    (%esi,%edx,4),%eax
    68c9:	mov    0x28(%eax),%eax
    68cc:	test   %eax,%eax
    68ce:	je     68d2 <cluModelMergeMeshes+0xca>
    68d0:	mov    $0x1,%cl
    68d2:	inc    %edx
    68d3:	cmp    %edx,%edi
    68d5:	mov    %cl,-0x1c(%ebp)
    68d8:	ja     685b <cluModelMergeMeshes+0x53>
    68da:	sub    $0x10,%esp
    68dd:	call   2c7c <clNewMesh@plt>
    68e2:	mov    %eax,(%esp)
    68e5:	call   2c6c <clDefaultMesh@plt>
    68ea:	mov    -0x10(%ebp),%esi
    68ed:	lea    (%esi,%esi,2),%edi
    68f0:	mov    %esi,0x14(%eax)
    68f3:	lea    0x0(,%edi,4),%esi
    68fa:	mov    %eax,-0x18(%ebp)
    68fd:	mov    %esi,(%esp)
    6900:	call   2ccc <malloc@plt>
    6905:	mov    -0x18(%ebp),%edi
    6908:	add    $0x10,%esp
    690b:	cmpb   $0x0,-0x19(%ebp)
    690f:	mov    %eax,0x18(%edi)
    6912:	jne    6daf <cluModelMergeMeshes+0x5a7>
    6918:	cmpb   $0x0,-0x1a(%ebp)
    691c:	jne    6d98 <cluModelMergeMeshes+0x590>
    6922:	cmpb   $0x0,-0x1b(%ebp)
    6926:	jne    6d7b <cluModelMergeMeshes+0x573>
    692c:	cmpb   $0x0,-0x1c(%ebp)
    6930:	jne    6d62 <cluModelMergeMeshes+0x55a>
    6936:	mov    -0x18(%ebp),%edi
    6939:	mov    -0x14(%ebp),%ecx
    693c:	sub    $0xc,%esp
    693f:	mov    %ecx,0x2c(%edi)
    6942:	shl    $0x2,%ecx
    6945:	push   %ecx
    6946:	call   2ccc <malloc@plt>
    694b:	mov    0x2c(%edi),%edx
    694e:	xor    %esi,%esi
    6950:	add    $0x10,%esp
    6953:	test   %edx,%edx
    6955:	mov    %eax,0x30(%edi)
    6958:	jne    6c4b <cluModelMergeMeshes+0x443>
    695e:	mov    0x8(%ebp),%edi
    6961:	mov    0x4(%edi),%esi
    6964:	cmp    $0x0,%esi
    6967:	movl   $0x0,-0x20(%ebp)
    696e:	movl   $0x0,-0x24(%ebp)
    6975:	jbe    6ae5 <cluModelMergeMeshes+0x2dd>
    697b:	mov    0x8(%edi),%edx
    697e:	mov    -0x24(%ebp),%ecx
    6981:	mov    (%edx,%ecx,4),%eax
    6984:	mov    -0x20(%ebp),%esi
    6987:	mov    0x14(%eax),%edx
    698a:	lea    (%esi,%esi,2),%edi
    698d:	lea    (%edx,%edx,2),%ecx
    6990:	shl    $0x2,%edi
    6993:	shl    $0x2,%ecx
    6996:	mov    0x18(%eax),%esi
    6999:	mov    -0x18(%ebp),%eax
    699c:	add    0x18(%eax),%edi
    699f:	shr    $0x2,%ecx
    69a2:	cld
    69a3:	rep movsl %ds:(%esi),%es:(%edi)
    69a5:	cmpb   $0x0,-0x19(%ebp)
    69a9:	je     6cc6 <cluModelMergeMeshes+0x4be>
    69af:	mov    0x8(%ebp),%eax
    69b2:	mov    0x8(%eax),%edx
    69b5:	mov    -0x24(%ebp),%edi
    69b8:	mov    (%edx,%edi,4),%eax
    69bb:	mov    0x1c(%eax),%esi
    69be:	test   %esi,%esi
    69c0:	jne    6cd1 <cluModelMergeMeshes+0x4c9>
    69c6:	mov    0x14(%eax),%ecx
    69c9:	xor    %edi,%edi
    69cb:	test   %ecx,%ecx
    69cd:	je     69fe <cluModelMergeMeshes+0x1f6>
    69cf:	mov    -0x20(%ebp),%esi
    69d2:	shl    $0x4,%esi
    69d5:	mov    -0x18(%ebp),%edx
    69d8:	mov    %esi,%ecx
    69da:	add    0x1c(%edx),%ecx
    69dd:	sub    $0xc,%esp
    69e0:	push   %ecx
    69e1:	call   300c <clDefaultColour@plt>
    69e6:	mov    0x8(%ebp),%eax
    69e9:	mov    0x8(%eax),%edx
    69ec:	mov    -0x24(%ebp),%ecx
    69ef:	inc    %edi
    69f0:	mov    (%edx,%ecx,4),%eax
    69f3:	add    $0x10,%esp
    69f6:	add    $0x10,%esi
    69f9:	cmp    %edi,0x14(%eax)
    69fc:	ja     69d5 <cluModelMergeMeshes+0x1cd>
    69fe:	cmpb   $0x0,-0x1a(%ebp)
    6a02:	je     6a54 <cluModelMergeMeshes+0x24c>
    6a04:	mov    -0x24(%ebp),%esi
    6a07:	mov    (%edx,%esi,4),%eax
    6a0a:	mov    0x20(%eax),%esi
    6a0d:	test   %esi,%esi
    6a0f:	jne    6cf4 <cluModelMergeMeshes+0x4ec>
    6a15:	mov    0x14(%eax),%ecx
    6a18:	xor    %edi,%edi
    6a1a:	test   %ecx,%ecx
    6a1c:	je     6a54 <cluModelMergeMeshes+0x24c>
    6a1e:	mov    -0x20(%ebp),%edx
    6a21:	lea    (%edx,%edx,2),%eax
    6a24:	lea    0x0(,%eax,4),%esi
    6a2b:	mov    -0x18(%ebp),%ecx
    6a2e:	mov    %esi,%edx
    6a30:	add    0x20(%ecx),%edx
    6a33:	sub    $0xc,%esp
    6a36:	push   %edx
    6a37:	call   2fdc <clDefaultNormal@plt>
    6a3c:	mov    0x8(%ebp),%eax
    6a3f:	mov    0x8(%eax),%edx
    6a42:	mov    -0x24(%ebp),%ecx
    6a45:	inc    %edi
    6a46:	mov    (%edx,%ecx,4),%eax
    6a49:	add    $0x10,%esp
    6a4c:	add    $0xc,%esi
    6a4f:	cmp    %edi,0x14(%eax)
    6a52:	ja     6a2b <cluModelMergeMeshes+0x223>
    6a54:	cmpb   $0x0,-0x1b(%ebp)
    6a58:	je     6aa3 <cluModelMergeMeshes+0x29b>
    6a5a:	mov    -0x24(%ebp),%esi
    6a5d:	mov    (%edx,%esi,4),%eax
    6a60:	mov    0x24(%eax),%esi
    6a63:	test   %esi,%esi
    6a65:	jne    6d1d <cluModelMergeMeshes+0x515>
    6a6b:	mov    0x14(%eax),%ecx
    6a6e:	xor    %edi,%edi
    6a70:	test   %ecx,%ecx
    6a72:	je     6aa3 <cluModelMergeMeshes+0x29b>
    6a74:	mov    -0x20(%ebp),%esi
    6a77:	shl    $0x3,%esi
    6a7a:	mov    -0x18(%ebp),%edx
    6a7d:	mov    %esi,%ecx
    6a7f:	add    0x24(%edx),%ecx
    6a82:	sub    $0xc,%esp
    6a85:	push   %ecx
    6a86:	call   2f7c <clDefaultTexCoord@plt>
    6a8b:	mov    0x8(%ebp),%eax
    6a8e:	mov    0x8(%eax),%edx
    6a91:	mov    -0x24(%ebp),%ecx
    6a94:	inc    %edi
    6a95:	mov    (%edx,%ecx,4),%eax
    6a98:	add    $0x10,%esp
    6a9b:	add    $0x8,%esi
    6a9e:	cmp    %edi,0x14(%eax)
    6aa1:	ja     6a7a <cluModelMergeMeshes+0x272>
    6aa3:	cmpb   $0x0,-0x1c(%ebp)
    6aa7:	je     6ac7 <cluModelMergeMeshes+0x2bf>
    6aa9:	mov    -0x24(%ebp),%esi
    6aac:	mov    (%edx,%esi,4),%ecx
    6aaf:	mov    0x28(%ecx),%esi
    6ab2:	test   %esi,%esi
    6ab4:	jne    6d40 <cluModelMergeMeshes+0x538>
    6aba:	mov    0x14(%ecx),%edi
    6abd:	xor    %esi,%esi
    6abf:	test   %edi,%edi
    6ac1:	jne    6c98 <cluModelMergeMeshes+0x490>
    6ac7:	mov    -0x24(%ebp),%ecx
    6aca:	mov    (%edx,%ecx,4),%edi
    6acd:	mov    0x14(%edi),%esi
    6ad0:	mov    0x8(%ebp),%eax
    6ad3:	add    %esi,-0x20(%ebp)
    6ad6:	inc    %ecx
    6ad7:	mov    0x4(%eax),%esi
    6ada:	cmp    %ecx,%esi
    6adc:	mov    %ecx,-0x24(%ebp)
    6adf:	ja     697e <cluModelMergeMeshes+0x176>
    6ae5:	cmp    $0x0,%esi
    6ae8:	movl   $0x0,-0x2c(%ebp)
    6aef:	movl   $0x0,-0x34(%ebp)
    6af6:	movl   $0x0,-0x28(%ebp)
    6afd:	jbe    6c0c <cluModelMergeMeshes+0x404>
    6b03:	mov    0x8(%ebp),%edx
    6b06:	mov    0x8(%edx),%ecx
    6b09:	mov    -0x28(%ebp),%edi
    6b0c:	mov    (%ecx,%edi,4),%edx
    6b0f:	mov    0x2c(%edx),%eax
    6b12:	test   %eax,%eax
    6b14:	movl   $0x0,-0x30(%ebp)
    6b1b:	je     6bd0 <cluModelMergeMeshes+0x3c8>
    6b21:	mov    -0x18(%ebp),%ecx
    6b24:	mov    0x30(%ecx),%eax
    6b27:	nop
    6b28:	mov    -0x2c(%ebp),%edi
    6b2b:	mov    (%eax,%edi,4),%esi
    6b2e:	mov    -0x30(%ebp),%ecx
    6b31:	mov    0x30(%edx),%eax
    6b34:	mov    (%eax,%ecx,4),%edx
    6b37:	mov    0x4(%edx),%ecx
    6b3a:	mov    (%edx),%eax
    6b3c:	mov    %ecx,0x4(%esi)
    6b3f:	mov    %eax,(%esi)
    6b41:	mov    0x4(%edx),%eax
    6b44:	sub    $0xc,%esp
    6b47:	shl    $0x2,%eax
    6b4a:	push   %eax
    6b4b:	call   2ccc <malloc@plt>
    6b50:	mov    -0x18(%ebp),%ecx
    6b53:	mov    %eax,0x8(%esi)
    6b56:	mov    0x8(%ebp),%edx
    6b59:	mov    0x30(%ecx),%eax
    6b5c:	mov    (%eax,%edi,4),%esi
    6b5f:	mov    -0x28(%ebp),%ecx
    6b62:	mov    0x8(%edx),%eax
    6b65:	mov    0x8(%esi),%edi
    6b68:	mov    (%eax,%ecx,4),%esi
    6b6b:	mov    0x30(%esi),%ecx
    6b6e:	mov    -0x30(%ebp),%edx
    6b71:	mov    (%ecx,%edx,4),%eax
    6b74:	mov    0x4(%eax),%ecx
    6b77:	shl    $0x2,%ecx
    6b7a:	mov    0x8(%eax),%esi
    6b7d:	shr    $0x2,%ecx
    6b80:	cld
    6b81:	rep movsl %ds:(%esi),%es:(%edi)
    6b83:	mov    -0x18(%ebp),%edx
    6b86:	mov    0x30(%edx),%eax
    6b89:	mov    -0x2c(%ebp),%edi
    6b8c:	mov    (%eax,%edi,4),%edx
    6b8f:	mov    0x4(%edx),%esi
    6b92:	add    $0x10,%esp
    6b95:	test   %esi,%esi
    6b97:	je     6bac <cluModelMergeMeshes+0x3a4>
    6b99:	mov    %edx,%esi
    6b9b:	mov    0x8(%edx),%edx
    6b9e:	mov    %esi,%esi
    6ba0:	mov    -0x34(%ebp),%edi
    6ba3:	add    %edi,(%edx,%ecx,4)
    6ba6:	inc    %ecx
    6ba7:	cmp    %ecx,0x4(%esi)
    6baa:	ja     6ba0 <cluModelMergeMeshes+0x398>
    6bac:	mov    0x8(%ebp),%edx
    6baf:	incl   -0x30(%ebp)
    6bb2:	mov    0x8(%edx),%ecx
    6bb5:	mov    -0x28(%ebp),%edi
    6bb8:	mov    (%ecx,%edi,4),%edx
    6bbb:	mov    -0x30(%ebp),%esi
    6bbe:	incl   -0x2c(%ebp)
    6bc1:	cmp    %esi,0x2c(%edx)
    6bc4:	ja     6b28 <cluModelMergeMeshes+0x320>
    6bca:	mov    0x8(%ebp),%eax
    6bcd:	mov    0x4(%eax),%esi
    6bd0:	mov    -0x28(%ebp),%edx
    6bd3:	mov    (%ecx,%edx,4),%eax
    6bd6:	mov    0x14(%eax),%edi
    6bd9:	inc    %edx
    6bda:	add    %edi,-0x34(%ebp)
    6bdd:	cmp    %edx,%esi
    6bdf:	mov    %edx,-0x28(%ebp)
    6be2:	ja     6b09 <cluModelMergeMeshes+0x301>
    6be8:	xor    %edi,%edi
    6bea:	cmp    $0x0,%esi
    6bed:	jbe    6c0c <cluModelMergeMeshes+0x404>
    6bef:	mov    0x8(%ebp),%edx
    6bf2:	sub    $0xc,%esp
    6bf5:	mov    0x8(%edx),%esi
    6bf8:	push   (%esi,%edi,4)
    6bfb:	call   2d2c <clDeleteMesh@plt>
    6c00:	inc    %edi
    6c01:	mov    0x8(%ebp),%ecx
    6c04:	add    $0x10,%esp
    6c07:	cmp    %edi,0x4(%ecx)
    6c0a:	ja     6bef <cluModelMergeMeshes+0x3e7>
    6c0c:	mov    0x8(%ebp),%esi
    6c0f:	sub    $0x8,%esp
    6c12:	movl   $0x1,0x4(%esi)
    6c19:	push   $0x4
    6c1b:	push   0x8(%esi)
    6c1e:	call   2e5c <realloc@plt>
    6c23:	mov    -0x18(%ebp),%edi
    6c26:	mov    %eax,0x8(%esi)
    6c29:	mov    %edi,(%eax)
    6c2b:	mov    0x8(%ebp),%eax
    6c2e:	lea    -0xc(%ebp),%esp
    6c31:	pop    %ebx
    6c32:	pop    %esi
    6c33:	pop    %edi
    6c34:	leave
    6c35:	ret
    6c36:	mov    $0x1,%cl
    6c38:	jmp    68bb <cluModelMergeMeshes+0xb3>
    6c3d:	mov    $0x1,%cl
    6c3f:	jmp    689e <cluModelMergeMeshes+0x96>
    6c44:	mov    $0x1,%cl
    6c46:	jmp    6881 <cluModelMergeMeshes+0x79>
    6c4b:	sub    $0x10,%esp
    6c4e:	call   2abc <clNewPrimitiveSet@plt>
    6c53:	mov    %eax,(%esp)
    6c56:	call   2b8c <clDefaultPrimitiveSet@plt>
    6c5b:	mov    -0x18(%ebp),%edi
    6c5e:	mov    0x30(%edi),%edx
    6c61:	mov    %eax,(%edx,%esi,4)
    6c64:	inc    %esi
    6c65:	add    $0x10,%esp
    6c68:	cmp    %esi,0x2c(%edi)
    6c6b:	jbe    695e <cluModelMergeMeshes+0x156>
    6c71:	sub    $0x10,%esp
    6c74:	call   2abc <clNewPrimitiveSet@plt>
    6c79:	mov    %eax,(%esp)
    6c7c:	call   2b8c <clDefaultPrimitiveSet@plt>
    6c81:	mov    -0x18(%ebp),%edi
    6c84:	mov    0x30(%edi),%edx
    6c87:	mov    %eax,(%edx,%esi,4)
    6c8a:	inc    %esi
    6c8b:	add    $0x10,%esp
    6c8e:	cmp    %esi,0x2c(%edi)
    6c91:	ja     6c4b <cluModelMergeMeshes+0x443>
    6c93:	jmp    695e <cluModelMergeMeshes+0x156>
    6c98:	mov    -0x18(%ebp),%edx
    6c9b:	mov    -0x20(%ebp),%ecx
    6c9e:	add    0x28(%edx),%ecx
    6ca1:	add    %esi,%ecx
    6ca3:	sub    $0xc,%esp
    6ca6:	push   %ecx
    6ca7:	call   2f4c <clDefaultEdgeFlag@plt>
    6cac:	mov    0x8(%ebp),%edi
    6caf:	mov    0x8(%edi),%edx
    6cb2:	mov    -0x24(%ebp),%eax
    6cb5:	inc    %esi
    6cb6:	mov    (%edx,%eax,4),%ecx
    6cb9:	add    $0x10,%esp
    6cbc:	cmp    %esi,0x14(%ecx)
    6cbf:	ja     6c98 <cluModelMergeMeshes+0x490>
    6cc1:	jmp    6ac7 <cluModelMergeMeshes+0x2bf>
    6cc6:	mov    0x8(%ebp),%esi
    6cc9:	mov    0x8(%esi),%edx
    6ccc:	jmp    69fe <cluModelMergeMeshes+0x1f6>
    6cd1:	mov    0x14(%eax),%ecx
    6cd4:	mov    -0x20(%ebp),%edi
    6cd7:	mov    -0x18(%ebp),%eax
    6cda:	shl    $0x4,%edi
    6cdd:	shl    $0x4,%ecx
    6ce0:	add    0x1c(%eax),%edi
    6ce3:	cld
    6ce4:	shr    $0x2,%ecx
    6ce7:	rep movsl %ds:(%esi),%es:(%edi)
    6ce9:	mov    0x8(%ebp),%edi
    6cec:	mov    0x8(%edi),%edx
    6cef:	jmp    69fe <cluModelMergeMeshes+0x1f6>
    6cf4:	mov    0x14(%eax),%edx
    6cf7:	mov    -0x20(%ebp),%ecx
    6cfa:	lea    (%ecx,%ecx,2),%edi
    6cfd:	lea    (%edx,%edx,2),%ecx
    6d00:	mov    -0x18(%ebp),%eax
    6d03:	shl    $0x2,%edi
    6d06:	shl    $0x2,%ecx
    6d09:	add    0x20(%eax),%edi
    6d0c:	cld
    6d0d:	shr    $0x2,%ecx
    6d10:	rep movsl %ds:(%esi),%es:(%edi)
    6d12:	mov    0x8(%ebp),%edi
    6d15:	mov    0x8(%edi),%edx
    6d18:	jmp    6a54 <cluModelMergeMeshes+0x24c>
    6d1d:	mov    0x14(%eax),%ecx
    6d20:	mov    -0x20(%ebp),%edi
    6d23:	mov    -0x18(%ebp),%eax
    6d26:	shl    $0x3,%ecx
    6d29:	shl    $0x3,%edi
    6d2c:	add    0x24(%eax),%edi
    6d2f:	cld
    6d30:	shr    $0x2,%ecx
    6d33:	rep movsl %ds:(%esi),%es:(%edi)
    6d35:	mov    0x8(%ebp),%edi
    6d38:	mov    0x8(%edi),%edx
    6d3b:	jmp    6aa3 <cluModelMergeMeshes+0x29b>
    6d40:	mov    -0x18(%ebp),%edx
    6d43:	mov    -0x20(%ebp),%eax
    6d46:	add    0x28(%edx),%eax
    6d49:	push   %edx
    6d4a:	push   0x14(%ecx)
    6d4d:	push   %esi
    6d4e:	push   %eax
    6d4f:	call   2e9c <memcpy@plt>
    6d54:	mov    0x8(%ebp),%ecx
    6d57:	add    $0x10,%esp
    6d5a:	mov    0x8(%ecx),%edx
    6d5d:	jmp    6ac7 <cluModelMergeMeshes+0x2bf>
    6d62:	sub    $0xc,%esp
    6d65:	push   -0x10(%ebp)
    6d68:	call   2ccc <malloc@plt>
    6d6d:	mov    -0x18(%ebp),%esi
    6d70:	add    $0x10,%esp
    6d73:	mov    %eax,0x28(%esi)
    6d76:	jmp    6936 <cluModelMergeMeshes+0x12e>
    6d7b:	mov    -0x10(%ebp),%eax
    6d7e:	sub    $0xc,%esp
    6d81:	shl    $0x3,%eax
    6d84:	push   %eax
    6d85:	call   2ccc <malloc@plt>
    6d8a:	mov    -0x18(%ebp),%edi
    6d8d:	add    $0x10,%esp
    6d90:	mov    %eax,0x24(%edi)
    6d93:	jmp    692c <cluModelMergeMeshes+0x124>
    6d98:	sub    $0xc,%esp
    6d9b:	push   %esi
    6d9c:	call   2ccc <malloc@plt>
    6da1:	mov    -0x18(%ebp),%ecx
    6da4:	add    $0x10,%esp
    6da7:	mov    %eax,0x20(%ecx)
    6daa:	jmp    6922 <cluModelMergeMeshes+0x11a>
    6daf:	mov    -0x10(%ebp),%edx
    6db2:	sub    $0xc,%esp
    6db5:	shl    $0x4,%edx
    6db8:	push   %edx
    6db9:	call   2ccc <malloc@plt>
    6dbe:	add    $0x10,%esp
    6dc1:	mov    %eax,0x1c(%edi)
    6dc4:	jmp    6918 <cluModelMergeMeshes+0x110>
    6dc9:	sub    $0x8,%esp
    6dcc:	lea    -0x11f9(%ebx),%ecx
    6dd2:	push   %ecx
    6dd3:	lea    -0x11e5(%ebx),%edx
    6dd9:	push   %edx
    6dda:	call   2e7c <printf@plt>
    6ddf:	mov    0x8(%ebp),%eax
    6de2:	lea    -0xc(%ebp),%esp
    6de5:	pop    %ebx
    6de6:	pop    %esi
    6de7:	pop    %edi
    6de8:	leave
    6de9:	ret
    6dea:	nop
    6deb:	nop

00006dec <cluContextGenerateNormals>:
    6dec:	push   %ebp
    6ded:	mov    %esp,%ebp
    6def:	push   %edi
    6df0:	push   %esi
    6df1:	push   %ebx
    6df2:	sub    $0xc,%esp
    6df5:	mov    0x8(%ebp),%edi
    6df8:	mov    0x18(%edi),%eax
    6dfb:	call   6e00 <cluContextGenerateNormals+0x14>
    6e00:	pop    %ebx
    6e01:	add    $0x2ae4,%ebx
    6e07:	xor    %esi,%esi
    6e09:	test   %eax,%eax
    6e0b:	je     6e2a <cluContextGenerateNormals+0x3e>
    6e0d:	mov    0x1c(%edi),%edx
    6e10:	sub    $0xc,%esp
    6e13:	push   (%edx,%esi,4)
    6e16:	call   2fcc <cluModelGenerateNormals@plt>
    6e1b:	mov    0x1c(%edi),%edx
    6e1e:	mov    %eax,(%edx,%esi,4)
    6e21:	inc    %esi
    6e22:	add    $0x10,%esp
    6e25:	cmp    %esi,0x18(%edi)
    6e28:	ja     6e10 <cluContextGenerateNormals+0x24>
    6e2a:	lea    -0xc(%ebp),%esp
    6e2d:	pop    %ebx
    6e2e:	pop    %esi
    6e2f:	mov    %edi,%eax
    6e31:	pop    %edi
    6e32:	leave
    6e33:	ret

00006e34 <cluNewQuaternion>:
    6e34:	push   %ebp
    6e35:	mov    %esp,%ebp
    6e37:	push   %ebx
    6e38:	sub    $0x10,%esp
    6e3b:	call   6e40 <cluNewQuaternion+0xc>
    6e40:	pop    %ebx
    6e41:	add    $0x2aa4,%ebx
    6e47:	push   $0x10
    6e49:	call   2ccc <malloc@plt>
    6e4e:	mov    -0x4(%ebp),%ebx
    6e51:	leave
    6e52:	ret
    6e53:	nop

00006e54 <cluNewPlane>:
    6e54:	push   %ebp
    6e55:	mov    %esp,%ebp
    6e57:	push   %ebx
    6e58:	sub    $0x10,%esp
    6e5b:	call   6e60 <cluNewPlane+0xc>
    6e60:	pop    %ebx
    6e61:	add    $0x2a84,%ebx
    6e67:	push   $0x10
    6e69:	call   2ccc <malloc@plt>
    6e6e:	mov    -0x4(%ebp),%ebx
    6e71:	leave
    6e72:	ret
    6e73:	nop

00006e74 <cluNewSphere>:
    6e74:	push   %ebp
    6e75:	mov    %esp,%ebp
    6e77:	push   %ebx
    6e78:	sub    $0x10,%esp
    6e7b:	call   6e80 <cluNewSphere+0xc>
    6e80:	pop    %ebx
    6e81:	add    $0x2a64,%ebx
    6e87:	push   $0x10
    6e89:	call   2ccc <malloc@plt>
    6e8e:	mov    -0x4(%ebp),%ebx
    6e91:	leave
    6e92:	ret
    6e93:	nop

00006e94 <cluNewCone>:
    6e94:	push   %ebp
    6e95:	mov    %esp,%ebp
    6e97:	push   %ebx
    6e98:	sub    $0x10,%esp
    6e9b:	call   6ea0 <cluNewCone+0xc>
    6ea0:	pop    %ebx
    6ea1:	add    $0x2a44,%ebx
    6ea7:	push   $0x1c
    6ea9:	call   2ccc <malloc@plt>
    6eae:	mov    -0x4(%ebp),%ebx
    6eb1:	leave
    6eb2:	ret
    6eb3:	nop

00006eb4 <cluNewRay>:
    6eb4:	push   %ebp
    6eb5:	mov    %esp,%ebp
    6eb7:	push   %ebx
    6eb8:	sub    $0x10,%esp
    6ebb:	call   6ec0 <cluNewRay+0xc>
    6ec0:	pop    %ebx
    6ec1:	add    $0x2a24,%ebx
    6ec7:	push   $0x18
    6ec9:	call   2ccc <malloc@plt>
    6ece:	mov    -0x4(%ebp),%ebx
    6ed1:	leave
    6ed2:	ret
    6ed3:	nop

00006ed4 <cluNewAlignedBox>:
    6ed4:	push   %ebp
    6ed5:	mov    %esp,%ebp
    6ed7:	push   %ebx
    6ed8:	sub    $0x10,%esp
    6edb:	call   6ee0 <cluNewAlignedBox+0xc>
    6ee0:	pop    %ebx
    6ee1:	add    $0x2a04,%ebx
    6ee7:	push   $0x18
    6ee9:	call   2ccc <malloc@plt>
    6eee:	mov    -0x4(%ebp),%ebx
    6ef1:	leave
    6ef2:	ret
    6ef3:	nop

00006ef4 <cluPrintQuaternion>:
    6ef4:	push   %ebp
    6ef5:	mov    %esp,%ebp
    6ef7:	push   %ebx
    6ef8:	sub    $0x30,%esp
    6efb:	mov    0x8(%ebp),%edx
    6efe:	flds   0xc(%edx)
    6f01:	fstpl  0x18(%esp)
    6f05:	flds   0x8(%edx)
    6f08:	fstpl  0x10(%esp)
    6f0c:	flds   0x4(%edx)
    6f0f:	fstpl  0x8(%esp)
    6f13:	call   6f18 <cluPrintQuaternion+0x24>
    6f18:	pop    %ebx
    6f19:	add    $0x29cc,%ebx
    6f1f:	flds   (%edx)
    6f21:	lea    -0x11c8(%ebx),%eax
    6f27:	fstpl  (%esp)
    6f2a:	push   %eax
    6f2b:	call   2e7c <printf@plt>
    6f30:	not    %eax
    6f32:	add    $0x30,%esp
    6f35:	shr    $0x1f,%eax
    6f38:	mov    -0x4(%ebp),%ebx
    6f3b:	leave
    6f3c:	ret
    6f3d:	lea    0x0(%esi),%esi

00006f40 <cluPrintPlane>:
    6f40:	push   %ebp
    6f41:	mov    %esp,%ebp
    6f43:	push   %ebx
    6f44:	sub    $0x30,%esp
    6f47:	mov    0x8(%ebp),%edx
    6f4a:	flds   0xc(%edx)
    6f4d:	fstpl  0x18(%esp)
    6f51:	flds   0x8(%edx)
    6f54:	fstpl  0x10(%esp)
    6f58:	flds   0x4(%edx)
    6f5b:	fstpl  0x8(%esp)
    6f5f:	call   6f64 <cluPrintPlane+0x24>
    6f64:	pop    %ebx
    6f65:	add    $0x2980,%ebx
    6f6b:	flds   (%edx)
    6f6d:	lea    -0x1198(%ebx),%eax
    6f73:	fstpl  (%esp)
    6f76:	push   %eax
    6f77:	call   2e7c <printf@plt>
    6f7c:	not    %eax
    6f7e:	add    $0x30,%esp
    6f81:	shr    $0x1f,%eax
    6f84:	mov    -0x4(%ebp),%ebx
    6f87:	leave
    6f88:	ret
    6f89:	lea    0x0(%esi),%esi

00006f8c <cluPrintSphere>:
    6f8c:	push   %ebp
    6f8d:	mov    %esp,%ebp
    6f8f:	push   %esi
    6f90:	push   %ebx
    6f91:	call   6f96 <cluPrintSphere+0xa>
    6f96:	pop    %ebx
    6f97:	add    $0x294e,%ebx
    6f9d:	sub    $0xc,%esp
    6fa0:	lea    -0x116e(%ebx),%eax
    6fa6:	mov    0x8(%ebp),%esi
    6fa9:	push   %eax
    6faa:	call   2e7c <printf@plt>
    6faf:	add    $0x10,%esp
    6fb2:	xor    %edx,%edx
    6fb4:	test   %eax,%eax
    6fb6:	js     6fe4 <cluPrintSphere+0x58>
    6fb8:	sub    $0xc,%esp
    6fbb:	lea    -0x1161(%ebx),%edx
    6fc1:	push   %edx
    6fc2:	call   2e7c <printf@plt>
    6fc7:	add    $0x10,%esp
    6fca:	xor    %edx,%edx
    6fcc:	test   %eax,%eax
    6fce:	js     6fe4 <cluPrintSphere+0x58>
    6fd0:	sub    $0xc,%esp
    6fd3:	push   %esi
    6fd4:	call   2dec <clPrintVertex@plt>
    6fd9:	add    $0x10,%esp
    6fdc:	xor    %edx,%edx
    6fde:	test   %al,%al
    6fe0:	jne    6ff0 <cluPrintSphere+0x64>
    6fe2:	mov    %esi,%esi
    6fe4:	lea    -0x8(%ebp),%esp
    6fe7:	pop    %ebx
    6fe8:	mov    %edx,%eax
    6fea:	pop    %esi
    6feb:	leave
    6fec:	ret
    6fed:	lea    0x0(%esi),%esi
    6ff0:	sub    $0xc,%esp
    6ff3:	flds   0xc(%esi)
    6ff6:	lea    -0x1157(%ebx),%ecx
    6ffc:	fstpl  (%esp)
    6fff:	push   %ecx
    7000:	call   2e7c <printf@plt>
    7005:	mov    %eax,%edx
    7007:	add    $0x10,%esp
    700a:	not    %edx
    700c:	lea    -0x8(%ebp),%esp
    700f:	pop    %ebx
    7010:	shr    $0x1f,%edx
    7013:	mov    %edx,%eax
    7015:	pop    %esi
    7016:	leave
    7017:	ret

00007018 <cluPrintCone>:
    7018:	push   %ebp
    7019:	mov    %esp,%ebp
    701b:	push   %esi
    701c:	push   %ebx
    701d:	call   7022 <cluPrintCone+0xa>
    7022:	pop    %ebx
    7023:	add    $0x28c2,%ebx
    7029:	sub    $0xc,%esp
    702c:	lea    -0x1148(%ebx),%eax
    7032:	push   %eax
    7033:	mov    0x8(%ebp),%esi
    7036:	call   2e7c <printf@plt>
    703b:	add    $0x10,%esp
    703e:	xor    %edx,%edx
    7040:	test   %eax,%eax
    7042:	js     7070 <cluPrintCone+0x58>
    7044:	sub    $0xc,%esp
    7047:	lea    -0x1161(%ebx),%edx
    704d:	push   %edx
    704e:	call   2e7c <printf@plt>
    7053:	add    $0x10,%esp
    7056:	xor    %edx,%edx
    7058:	test   %eax,%eax
    705a:	js     7070 <cluPrintCone+0x58>
    705c:	sub    $0xc,%esp
    705f:	push   %esi
    7060:	call   2dec <clPrintVertex@plt>
    7065:	add    $0x10,%esp
    7068:	xor    %edx,%edx
    706a:	test   %al,%al
    706c:	jne    707c <cluPrintCone+0x64>
    706e:	mov    %esi,%esi
    7070:	lea    -0x8(%ebp),%esp
    7073:	pop    %ebx
    7074:	mov    %edx,%eax
    7076:	pop    %esi
    7077:	leave
    7078:	ret
    7079:	lea    0x0(%esi),%esi
    707c:	sub    $0xc,%esp
    707f:	lea    -0x113d(%ebx),%ecx
    7085:	push   %ecx
    7086:	call   2e7c <printf@plt>
    708b:	add    $0x10,%esp
    708e:	xor    %edx,%edx
    7090:	test   %eax,%eax
    7092:	js     7070 <cluPrintCone+0x58>
    7094:	sub    $0xc,%esp
    7097:	lea    0xc(%esi),%eax
    709a:	push   %eax
    709b:	call   2a6c <clPrintNormal@plt>
    70a0:	add    $0x10,%esp
    70a3:	xor    %edx,%edx
    70a5:	test   %al,%al
    70a7:	je     7070 <cluPrintCone+0x58>
    70a9:	sub    $0xc,%esp
    70ac:	flds   0x18(%esi)
    70af:	lea    -0x1130(%ebx),%esi
    70b5:	fstpl  (%esp)
    70b8:	push   %esi
    70b9:	call   2e7c <printf@plt>
    70be:	mov    %eax,%edx
    70c0:	not    %edx
    70c2:	add    $0x10,%esp
    70c5:	shr    $0x1f,%edx
    70c8:	jmp    7070 <cluPrintCone+0x58>
    70ca:	mov    %esi,%esi

000070cc <cluPrintRay>:
    70cc:	push   %ebp
    70cd:	mov    %esp,%ebp
    70cf:	push   %esi
    70d0:	push   %ebx
    70d1:	call   70d6 <cluPrintRay+0xa>
    70d6:	pop    %ebx
    70d7:	add    $0x280e,%ebx
    70dd:	sub    $0xc,%esp
    70e0:	lea    -0x111d(%ebx),%eax
    70e6:	push   %eax
    70e7:	mov    0x8(%ebp),%esi
    70ea:	call   2e7c <printf@plt>
    70ef:	add    $0x10,%esp
    70f2:	xor    %edx,%edx
    70f4:	test   %eax,%eax
    70f6:	js     7124 <cluPrintRay+0x58>
    70f8:	sub    $0xc,%esp
    70fb:	lea    -0x1161(%ebx),%edx
    7101:	push   %edx
    7102:	call   2e7c <printf@plt>
    7107:	add    $0x10,%esp
    710a:	xor    %edx,%edx
    710c:	test   %eax,%eax
    710e:	js     7124 <cluPrintRay+0x58>
    7110:	sub    $0xc,%esp
    7113:	push   %esi
    7114:	call   2dec <clPrintVertex@plt>
    7119:	add    $0x10,%esp
    711c:	xor    %edx,%edx
    711e:	test   %al,%al
    7120:	jne    7130 <cluPrintRay+0x64>
    7122:	mov    %esi,%esi
    7124:	lea    -0x8(%ebp),%esp
    7127:	pop    %ebx
    7128:	mov    %edx,%eax
    712a:	pop    %esi
    712b:	leave
    712c:	ret
    712d:	lea    0x0(%esi),%esi
    7130:	sub    $0xc,%esp
    7133:	lea    -0x113d(%ebx),%ecx
    7139:	push   %ecx
    713a:	call   2e7c <printf@plt>
    713f:	add    $0x10,%esp
    7142:	xor    %edx,%edx
    7144:	test   %eax,%eax
    7146:	js     7124 <cluPrintRay+0x58>
    7148:	sub    $0xc,%esp
    714b:	lea    0xc(%esi),%eax
    714e:	push   %eax
    714f:	call   2a6c <clPrintNormal@plt>
    7154:	xor    %edx,%edx
    7156:	add    $0x10,%esp
    7159:	test   %al,%al
    715b:	setne  %dl
    715e:	jmp    7124 <cluPrintRay+0x58>

00007160 <cluPrintAlignedBox>:
    7160:	push   %ebp
    7161:	mov    %esp,%ebp
    7163:	push   %esi
    7164:	push   %ebx
    7165:	call   716a <cluPrintAlignedBox+0xa>
    716a:	pop    %ebx
    716b:	add    $0x277a,%ebx
    7171:	sub    $0xc,%esp
    7174:	lea    -0x1113(%ebx),%eax
    717a:	push   %eax
    717b:	mov    0x8(%ebp),%esi
    717e:	call   2e7c <printf@plt>
    7183:	add    $0x10,%esp
    7186:	xor    %edx,%edx
    7188:	test   %eax,%eax
    718a:	js     71b8 <cluPrintAlignedBox+0x58>
    718c:	sub    $0xc,%esp
    718f:	lea    -0x1102(%ebx),%edx
    7195:	push   %edx
    7196:	call   2e7c <printf@plt>
    719b:	add    $0x10,%esp
    719e:	xor    %edx,%edx
    71a0:	test   %eax,%eax
    71a2:	js     71b8 <cluPrintAlignedBox+0x58>
    71a4:	sub    $0xc,%esp
    71a7:	push   %esi
    71a8:	call   2dec <clPrintVertex@plt>
    71ad:	add    $0x10,%esp
    71b0:	xor    %edx,%edx
    71b2:	test   %al,%al
    71b4:	jne    71c4 <cluPrintAlignedBox+0x64>
    71b6:	mov    %esi,%esi
    71b8:	lea    -0x8(%ebp),%esp
    71bb:	pop    %ebx
    71bc:	mov    %edx,%eax
    71be:	pop    %esi
    71bf:	leave
    71c0:	ret
    71c1:	lea    0x0(%esi),%esi
    71c4:	sub    $0xc,%esp
    71c7:	lea    -0x10fb(%ebx),%ecx
    71cd:	push   %ecx
    71ce:	call   2e7c <printf@plt>
    71d3:	add    $0x10,%esp
    71d6:	xor    %edx,%edx
    71d8:	test   %eax,%eax
    71da:	js     71b8 <cluPrintAlignedBox+0x58>
    71dc:	sub    $0xc,%esp
    71df:	lea    0xc(%esi),%eax
    71e2:	push   %eax
    71e3:	call   2dec <clPrintVertex@plt>
    71e8:	xor    %edx,%edx
    71ea:	add    $0x10,%esp
    71ed:	test   %al,%al
    71ef:	setne  %dl
    71f2:	jmp    71b8 <cluPrintAlignedBox+0x58>

000071f4 <cluSetColour>:
    71f4:	push   %ebp
    71f5:	mov    %esp,%ebp
    71f7:	mov    0x8(%ebp),%eax
    71fa:	mov    0xc(%ebp),%ecx
    71fd:	mov    0x10(%ebp),%edx
    7200:	mov    %ecx,(%eax)
    7202:	mov    %edx,0x4(%eax)
    7205:	mov    0x14(%ebp),%ecx
    7208:	mov    0x18(%ebp),%edx
    720b:	mov    %ecx,0x8(%eax)
    720e:	mov    %edx,0xc(%eax)
    7211:	leave
    7212:	ret
    7213:	nop

00007214 <cluSetVertex>:
    7214:	push   %ebp
    7215:	mov    %esp,%ebp
    7217:	mov    0x8(%ebp),%eax
    721a:	mov    0xc(%ebp),%edx
    721d:	mov    0x10(%ebp),%ecx
    7220:	mov    %edx,(%eax)
    7222:	mov    0x14(%ebp),%edx
    7225:	mov    %ecx,0x4(%eax)
    7228:	mov    %edx,0x8(%eax)
    722b:	leave
    722c:	ret
    722d:	lea    0x0(%esi),%esi

00007230 <cluSetNormal>:
    7230:	push   %ebp
    7231:	mov    %esp,%ebp
    7233:	mov    0x8(%ebp),%eax
    7236:	mov    0xc(%ebp),%edx
    7239:	mov    0x10(%ebp),%ecx
    723c:	mov    %edx,(%eax)
    723e:	mov    0x14(%ebp),%edx
    7241:	mov    %ecx,0x4(%eax)
    7244:	mov    %edx,0x8(%eax)
    7247:	leave
    7248:	ret
    7249:	lea    0x0(%esi),%esi

0000724c <cluSetQuaternion>:
    724c:	push   %ebp
    724d:	mov    %esp,%ebp
    724f:	mov    0x8(%ebp),%eax
    7252:	mov    0xc(%ebp),%ecx
    7255:	mov    0x10(%ebp),%edx
    7258:	mov    %ecx,(%eax)
    725a:	mov    %edx,0x4(%eax)
    725d:	mov    0x14(%ebp),%ecx
    7260:	mov    0x18(%ebp),%edx
    7263:	mov    %ecx,0x8(%eax)
    7266:	mov    %edx,0xc(%eax)
    7269:	leave
    726a:	ret
    726b:	nop

0000726c <cluSetTexCoord>:
    726c:	push   %ebp
    726d:	mov    %esp,%ebp
    726f:	mov    0x8(%ebp),%eax
    7272:	mov    0xc(%ebp),%ecx
    7275:	mov    0x10(%ebp),%edx
    7278:	mov    %ecx,(%eax)
    727a:	mov    %edx,0x4(%eax)
    727d:	leave
    727e:	ret
    727f:	nop

00007280 <cluSetEdgeFlag>:
    7280:	push   %ebp
    7281:	mov    %esp,%ebp
    7283:	mov    0x8(%ebp),%eax
    7286:	cmpb   $0x0,0xc(%ebp)
    728a:	setne  (%eax)
    728d:	leave
    728e:	ret
    728f:	nop

00007290 <cluSetMatrix>:
    7290:	push   %ebp
    7291:	mov    %esp,%ebp
    7293:	mov    0x8(%ebp),%eax
    7296:	mov    0xc(%ebp),%ecx
    7299:	mov    0x10(%ebp),%edx
    729c:	mov    %ecx,(%eax)
    729e:	mov    %edx,0x4(%eax)
    72a1:	mov    0x14(%ebp),%ecx
    72a4:	mov    0x18(%ebp),%edx
    72a7:	mov    %ecx,0x8(%eax)
    72aa:	mov    %edx,0xc(%eax)
    72ad:	mov    0x1c(%ebp),%ecx
    72b0:	mov    0x20(%ebp),%edx
    72b3:	mov    %ecx,0x10(%eax)
    72b6:	mov    %edx,0x14(%eax)
    72b9:	mov    0x24(%ebp),%ecx
    72bc:	mov    0x28(%ebp),%edx
    72bf:	mov    %ecx,0x18(%eax)
    72c2:	mov    %edx,0x1c(%eax)
    72c5:	mov    0x2c(%ebp),%ecx
    72c8:	mov    0x30(%ebp),%edx
    72cb:	mov    %ecx,0x20(%eax)
    72ce:	mov    %edx,0x24(%eax)
    72d1:	mov    0x34(%ebp),%ecx
    72d4:	mov    0x38(%ebp),%edx
    72d7:	mov    %ecx,0x28(%eax)
    72da:	mov    %edx,0x2c(%eax)
    72dd:	mov    0x3c(%ebp),%ecx
    72e0:	mov    0x40(%ebp),%edx
    72e3:	mov    %ecx,0x30(%eax)
    72e6:	mov    %edx,0x34(%eax)
    72e9:	mov    0x44(%ebp),%ecx
    72ec:	mov    0x48(%ebp),%edx
    72ef:	mov    %ecx,0x38(%eax)
    72f2:	mov    %edx,0x3c(%eax)
    72f5:	leave
    72f6:	ret
    72f7:	nop

000072f8 <cluSetMatrixAxesOrigin>:
    72f8:	push   %ebp
    72f9:	mov    %esp,%ebp
    72fb:	push   %edi
    72fc:	push   %esi
    72fd:	push   %ebx
    72fe:	mov    0xc(%ebp),%ecx
    7301:	mov    0x8(%ebp),%eax
    7304:	mov    (%ecx),%edx
    7306:	mov    %edx,(%eax)
    7308:	mov    0x4(%ecx),%edx
    730b:	mov    %edx,0x4(%eax)
    730e:	call   7313 <cluSetMatrixAxesOrigin+0x1b>
    7313:	pop    %ebx
    7314:	add    $0x25d1,%ebx
    731a:	mov    0x8(%ecx),%edx
    731d:	mov    -0x12a8(%ebx),%ecx
    7323:	mov    %ecx,0xc(%eax)
    7326:	mov    %edx,0x8(%eax)
    7329:	mov    0x10(%ebp),%esi
    732c:	mov    (%esi),%edx
    732e:	mov    %edx,0x10(%eax)
    7331:	mov    0x4(%esi),%edx
    7334:	mov    %edx,0x14(%eax)
    7337:	mov    0x8(%esi),%edx
    733a:	mov    0x14(%ebp),%edi
    733d:	mov    %ecx,0x1c(%eax)
    7340:	mov    %edx,0x18(%eax)
    7343:	mov    (%edi),%esi
    7345:	mov    %esi,0x20(%eax)
    7348:	mov    0x4(%edi),%edx
    734b:	mov    %edx,0x24(%eax)
    734e:	mov    0x8(%edi),%esi
    7351:	mov    %esi,0x28(%eax)
    7354:	mov    %ecx,0x2c(%eax)
    7357:	mov    0x18(%ebp),%ecx
    735a:	mov    (%ecx),%edx
    735c:	mov    %edx,0x30(%eax)
    735f:	mov    0x4(%ecx),%edi
    7362:	mov    %edi,0x34(%eax)
    7365:	mov    0x8(%ecx),%esi
    7368:	mov    -0x12ac(%ebx),%edx
    736e:	mov    %esi,0x38(%eax)
    7371:	mov    %edx,0x3c(%eax)
    7374:	pop    %ebx
    7375:	pop    %esi
    7376:	pop    %edi
    7377:	leave
    7378:	ret
    7379:	lea    0x0(%esi),%esi

0000737c <cluSetVertexMatrixOrigin>:
    737c:	push   %ebp
    737d:	mov    %esp,%ebp
    737f:	mov    0xc(%ebp),%ecx
    7382:	mov    0x8(%ebp),%eax
    7385:	mov    0x30(%ecx),%edx
    7388:	mov    %edx,(%eax)
    738a:	mov    0x34(%ecx),%edx
    738d:	mov    %edx,0x4(%eax)
    7390:	mov    0x38(%ecx),%edx
    7393:	mov    %edx,0x8(%eax)
    7396:	leave
    7397:	ret

00007398 <cluSetVertexRayDistance>:
    7398:	push   %ebp
    7399:	mov    %esp,%ebp
    739b:	push   %edi
    739c:	push   %esi
    739d:	push   %ebx
    739e:	sub    $0x24,%esp
    73a1:	mov    0xc(%ebp),%eax
    73a4:	add    $0xc,%eax
    73a7:	lea    -0x28(%ebp),%esi
    73aa:	push   %eax
    73ab:	call   73b0 <cluSetVertexRayDistance+0x18>
    73b0:	pop    %ebx
    73b1:	add    $0x2534,%ebx
    73b7:	push   %esi
    73b8:	mov    0x8(%ebp),%edi
    73bb:	call   2c9c <clCopyNormal@plt>
    73c0:	pop    %eax
    73c1:	pop    %edx
    73c2:	push   0x10(%ebp)
    73c5:	push   %esi
    73c6:	call   2ebc <cluNormalScale@plt>
    73cb:	pop    %ecx
    73cc:	pop    %eax
    73cd:	push   0xc(%ebp)
    73d0:	push   %edi
    73d1:	call   2aec <clCopyVertex@plt>
    73d6:	pop    %eax
    73d7:	pop    %edx
    73d8:	push   %esi
    73d9:	push   %edi
    73da:	call   2c3c <cluVertexAdd@plt>
    73df:	lea    -0xc(%ebp),%esp
    73e2:	pop    %ebx
    73e3:	pop    %esi
    73e4:	mov    %edi,%eax
    73e6:	pop    %edi
    73e7:	leave
    73e8:	ret
    73e9:	lea    0x0(%esi),%esi

000073ec <cluSetNormalMatrixAxisX>:
    73ec:	push   %ebp
    73ed:	mov    %esp,%ebp
    73ef:	mov    0xc(%ebp),%ecx
    73f2:	mov    0x8(%ebp),%eax
    73f5:	mov    (%ecx),%edx
    73f7:	mov    %edx,(%eax)
    73f9:	mov    0x4(%ecx),%edx
    73fc:	mov    %edx,0x4(%eax)
    73ff:	mov    0x8(%ecx),%edx
    7402:	mov    %edx,0x8(%eax)
    7405:	leave
    7406:	ret
    7407:	nop

00007408 <cluSetNormalMatrixAxisY>:
    7408:	push   %ebp
    7409:	mov    %esp,%ebp
    740b:	mov    0xc(%ebp),%ecx
    740e:	mov    0x8(%ebp),%eax
    7411:	mov    0x10(%ecx),%edx
    7414:	mov    %edx,(%eax)
    7416:	mov    0x14(%ecx),%edx
    7419:	mov    %edx,0x4(%eax)
    741c:	mov    0x18(%ecx),%edx
    741f:	mov    %edx,0x8(%eax)
    7422:	leave
    7423:	ret

00007424 <cluSetNormalMatrixAxisZ>:
    7424:	push   %ebp
    7425:	mov    %esp,%ebp
    7427:	mov    0xc(%ebp),%ecx
    742a:	mov    0x8(%ebp),%eax
    742d:	mov    0x20(%ecx),%edx
    7430:	mov    %edx,(%eax)
    7432:	mov    0x24(%ecx),%edx
    7435:	mov    %edx,0x4(%eax)
    7438:	mov    0x28(%ecx),%edx
    743b:	mov    %edx,0x8(%eax)
    743e:	leave
    743f:	ret

00007440 <cluSetNormalPlane>:
    7440:	push   %ebp
    7441:	mov    %esp,%ebp
    7443:	mov    0xc(%ebp),%ecx
    7446:	mov    0x8(%ebp),%eax
    7449:	mov    (%ecx),%edx
    744b:	mov    %edx,(%eax)
    744d:	mov    0x4(%ecx),%edx
    7450:	mov    %edx,0x4(%eax)
    7453:	mov    0x8(%ecx),%edx
    7456:	mov    %edx,0x8(%eax)
    7459:	leave
    745a:	ret
    745b:	nop

0000745c <cluSetNormalTriangle>:
    745c:	push   %ebp
    745d:	mov    %esp,%ebp
    745f:	push   %edi
    7460:	push   %esi
    7461:	push   %ebx
    7462:	sub    $0x30,%esp
    7465:	mov    0xc(%ebp),%esi
    7468:	push   0x10(%ebp)
    746b:	push   %esi
    746c:	lea    -0x28(%ebp),%edi
    746f:	call   7474 <cluSetNormalTriangle+0x18>
    7474:	pop    %ebx
    7475:	add    $0x2470,%ebx
    747b:	push   %edi
    747c:	call   2fac <cluNormalDifference@plt>
    7481:	add    $0xc,%esp
    7484:	push   0x14(%ebp)
    7487:	push   %esi
    7488:	lea    -0x38(%ebp),%esi
    748b:	push   %esi
    748c:	call   2fac <cluNormalDifference@plt>
    7491:	mov    %edi,(%esp)
    7494:	call   2ddc <cluNormalMagnitude@plt>
    7499:	fldz
    749b:	fxch   %st(1)
    749d:	fucompp
    749f:	fnstsw %ax
    74a1:	and    $0x45,%ah
    74a4:	add    $0x10,%esp
    74a7:	cmp    $0x40,%ah
    74aa:	jne    74b8 <cluSetNormalTriangle+0x5c>
    74ac:	mov    0x8(%ebp),%eax
    74af:	lea    -0xc(%ebp),%esp
    74b2:	pop    %ebx
    74b3:	pop    %esi
    74b4:	pop    %edi
    74b5:	leave
    74b6:	ret
    74b7:	nop
    74b8:	sub    $0xc,%esp
    74bb:	push   %esi
    74bc:	call   2ddc <cluNormalMagnitude@plt>
    74c1:	fldz
    74c3:	fxch   %st(1)
    74c5:	fucompp
    74c7:	fnstsw %ax
    74c9:	and    $0x45,%ah
    74cc:	add    $0x10,%esp
    74cf:	cmp    $0x40,%ah
    74d2:	je     74ac <cluSetNormalTriangle+0x50>
    74d4:	push   %ecx
    74d5:	push   %esi
    74d6:	push   %edi
    74d7:	push   0x8(%ebp)
    74da:	call   2e2c <cluNormalCrossProduct@plt>
    74df:	add    $0x10,%esp
    74e2:	jmp    74ac <cluSetNormalTriangle+0x50>

000074e4 <cluSetNormalQuaternionAxis>:
    74e4:	push   %ebp
    74e5:	mov    %esp,%ebp
    74e7:	push   %edi
    74e8:	push   %esi
    74e9:	push   %ebx
    74ea:	sub    $0xc,%esp
    74ed:	mov    0xc(%ebp),%edi
    74f0:	call   74f5 <cluSetNormalQuaternionAxis+0x11>
    74f5:	pop    %ebx
    74f6:	add    $0x23ef,%ebx
    74fc:	flds   0xc(%edi)
    74ff:	fmul   %st(0),%st
    7501:	flds   -0x12ac(%ebx)
    7507:	fsubp  %st,%st(1)
    7509:	fld    %st(0)
    750b:	fsqrt
    750d:	fucom  %st(0)
    750f:	fnstsw %ax
    7511:	and    $0x45,%ah
    7514:	cmp    $0x40,%ah
    7517:	mov    0x8(%ebp),%esi
    751a:	jne    755c <cluSetNormalQuaternionAxis+0x78>
    751c:	fstp   %st(1)
    751e:	flds   -0x12a8(%ebx)
    7524:	fxch   %st(1)
    7526:	fucom  %st(1)
    7528:	fnstsw %ax
    752a:	fstp   %st(1)
    752c:	and    $0x45,%ah
    752f:	xor    $0x40,%ah
    7532:	jne    753c <cluSetNormalQuaternionAxis+0x58>
    7534:	fstp   %st(0)
    7536:	flds   -0x12ac(%ebx)
    753c:	flds   (%edi)
    753e:	fdiv   %st(1),%st
    7540:	fstps  (%esi)
    7542:	flds   0x4(%edi)
    7545:	fdiv   %st(1),%st
    7547:	fstps  0x4(%esi)
    754a:	flds   0x8(%edi)
    754d:	fdivp  %st,%st(1)
    754f:	fstps  0x8(%esi)
    7552:	lea    -0xc(%ebp),%esp
    7555:	pop    %ebx
    7556:	mov    %esi,%eax
    7558:	pop    %esi
    7559:	pop    %edi
    755a:	leave
    755b:	ret
    755c:	fstp   %st(0)
    755e:	sub    $0x10,%esp
    7561:	fstps  (%esp)
    7564:	call   2b3c <sqrtf@plt>
    7569:	add    $0x10,%esp
    756c:	jmp    751e <cluSetNormalQuaternionAxis+0x3a>
    756e:	mov    %esi,%esi

00007570 <cluSetMatrixOrientation>:
    7570:	push   %ebp
    7571:	mov    %esp,%ebp
    7573:	push   %edi
    7574:	push   %esi
    7575:	push   %ebx
    7576:	sub    $0x88,%esp
    757c:	mov    0xc(%ebp),%edi
    757f:	flds   (%edi)
    7581:	flds   0x8(%edi)
    7584:	fld    %st(1)
    7586:	flds   0x4(%edi)
    7589:	fxch   %st(1)
    758b:	fmul   %st(2),%st
    758d:	fstps  -0x30(%ebp)
    7590:	fld    %st(2)
    7592:	fld    %st(1)
    7594:	fxch   %st(1)
    7596:	fmul   %st(4),%st
    7598:	fxch   %st(1)
    759a:	fmul   %st(2),%st
    759c:	fstps  -0x34(%ebp)
    759f:	fstps  -0x2c(%ebp)
    75a2:	fld    %st(2)
    75a4:	flds   0xc(%edi)
    75a7:	fld    %st(2)
    75a9:	fld    %st(4)
    75ab:	fxch   %st(3)
    75ad:	fmul   %st(4),%st
    75af:	fxch   %st(3)
    75b1:	fmul   %st(5),%st
    75b3:	fxch   %st(4)
    75b5:	fmul   %st(2),%st
    75b7:	fxch   %st(6)
    75b9:	fmul   %st(2),%st
    75bb:	fxch   %st(1)
    75bd:	fmul   %st(5),%st
    75bf:	fxch   %st(5)
    75c1:	fmulp  %st,%st(2)
    75c3:	flds   -0x34(%ebp)
    75c6:	fadd   %st(4),%st
    75c8:	fxch   %st(5)
    75ca:	fstps  -0x38(%ebp)
    75cd:	fxch   %st(4)
    75cf:	fadd   %st(0),%st
    75d1:	fld1
    75d3:	fsubp  %st,%st(1)
    75d5:	fstps  -0x28(%ebp)
    75d8:	fld    %st(1)
    75da:	fsub   %st(1),%st
    75dc:	fadd   %st(0),%st
    75de:	fstps  -0x24(%ebp)
    75e1:	flds   -0x30(%ebp)
    75e4:	lea    -0x28(%ebp),%edi
    75e7:	fadd   %st(5),%st
    75e9:	push   %edi
    75ea:	call   75ef <cluSetMatrixOrientation+0x7f>
    75ef:	pop    %ebx
    75f0:	add    $0x22f5,%ebx
    75f6:	fadd   %st(0),%st
    75f8:	fxch   %st(5)
    75fa:	mov    0x8(%ebp),%esi
    75fd:	fstps  -0x78(%ebp)
    7600:	fxch   %st(4)
    7602:	fstps  -0x20(%ebp)
    7605:	fxch   %st(1)
    7607:	fstps  -0x48(%ebp)
    760a:	fxch   %st(2)
    760c:	fstps  -0x58(%ebp)
    760f:	fxch   %st(1)
    7611:	fstps  -0x68(%ebp)
    7614:	fstps  -0x88(%ebp)
    761a:	call   2b1c <cluNormalNormalise@plt>
    761f:	mov    -0x28(%ebp),%ecx
    7622:	flds   -0x48(%ebp)
    7625:	mov    %ecx,(%esi)
    7627:	fadds  -0x2c(%ebp)
    762a:	mov    -0x24(%ebp),%edx
    762d:	fld1
    762f:	fxch   %st(1)
    7631:	fadd   %st(0),%st
    7633:	mov    %edx,0x4(%esi)
    7636:	flds   -0x58(%ebp)
    7639:	fxch   %st(1)
    763b:	fsubrp %st,%st(2)
    763d:	flds   -0x88(%ebp)
    7643:	flds   -0x68(%ebp)
    7646:	flds   -0x38(%ebp)
    7649:	fxch   %st(1)
    764b:	mov    -0x20(%ebp),%eax
    764e:	faddp  %st,%st(3)
    7650:	fsubp  %st,%st(1)
    7652:	fxch   %st(1)
    7654:	mov    %eax,0x8(%esi)
    7657:	fadd   %st(0),%st
    7659:	fxch   %st(1)
    765b:	fadd   %st(0),%st
    765d:	fxch   %st(1)
    765f:	fstps  -0x28(%ebp)
    7662:	fxch   %st(1)
    7664:	fstps  -0x24(%ebp)
    7667:	fstps  -0x20(%ebp)
    766a:	mov    %edi,(%esp)
    766d:	call   2b1c <cluNormalNormalise@plt>
    7672:	mov    -0x28(%ebp),%ecx
    7675:	mov    %ecx,0x10(%esi)
    7678:	flds   -0x78(%ebp)
    767b:	mov    -0x24(%ebp),%edx
    767e:	fsubrs -0x30(%ebp)
    7681:	mov    %edx,0x14(%esi)
    7684:	flds   -0x88(%ebp)
    768a:	fld    %st(1)
    768c:	fxch   %st(1)
    768e:	fadds  -0x38(%ebp)
    7691:	fxch   %st(1)
    7693:	mov    -0x20(%ebp),%eax
    7696:	fadd   %st(2),%st
    7698:	mov    %eax,0x18(%esi)
    769b:	fld    %st(1)
    769d:	fxch   %st(1)
    769f:	fstps  -0x28(%ebp)
    76a2:	flds   -0x2c(%ebp)
    76a5:	fadds  -0x34(%ebp)
    76a8:	fxch   %st(1)
    76aa:	fadd   %st(2),%st
    76ac:	fstps  -0x24(%ebp)
    76af:	fsts   -0x2c(%ebp)
    76b2:	fld1
    76b4:	fxch   %st(1)
    76b6:	fadd   %st(0),%st
    76b8:	fsubrp %st,%st(1)
    76ba:	fxch   %st(2)
    76bc:	mov    %edi,(%esp)
    76bf:	fstps  -0x30(%ebp)
    76c2:	fstps  -0x38(%ebp)
    76c5:	fstps  -0x20(%ebp)
    76c8:	call   2b1c <cluNormalNormalise@plt>
    76cd:	mov    -0x28(%ebp),%ecx
    76d0:	mov    %ecx,0x20(%esi)
    76d3:	mov    -0x24(%ebp),%edx
    76d6:	mov    %edx,0x24(%esi)
    76d9:	mov    -0x20(%ebp),%eax
    76dc:	mov    %eax,0x28(%esi)
    76df:	lea    -0xc(%ebp),%esp
    76e2:	pop    %ebx
    76e3:	mov    %esi,%eax
    76e5:	pop    %esi
    76e6:	pop    %edi
    76e7:	leave
    76e8:	ret
    76e9:	lea    0x0(%esi),%esi

000076ec <cluSetMatrixPosition>:
    76ec:	push   %ebp
    76ed:	mov    %esp,%ebp
    76ef:	mov    0xc(%ebp),%ecx
    76f2:	mov    0x8(%ebp),%eax
    76f5:	mov    (%ecx),%edx
    76f7:	mov    %edx,0x30(%eax)
    76fa:	mov    0x4(%ecx),%edx
    76fd:	mov    %edx,0x34(%eax)
    7700:	mov    0x8(%ecx),%edx
    7703:	mov    %edx,0x38(%eax)
    7706:	leave
    7707:	ret

00007708 <cluSetImageChessBoard>:
    7708:	push   %ebp
    7709:	mov    %esp,%ebp
    770b:	push   %edi
    770c:	push   %esi
    770d:	push   %ebx
    770e:	sub    $0x10c,%esp
    7714:	mov    0x8(%ebp),%edi
    7717:	call   771c <cluSetImageChessBoard+0x14>
    771c:	pop    %ebx
    771d:	add    $0x21c8,%ebx
    7723:	xor    %eax,%eax
    7725:	test   %edi,%edi
    7727:	je     77e5 <cluSetImageChessBoard+0xdd>
    772d:	sub    $0xc,%esp
    7730:	push   %edi
    7731:	call   2b9c <clClearImage@plt>
    7736:	xor    %esi,%esi
    7738:	xor    %eax,%eax
    773a:	add    $0x10,%esp
    773d:	movl   $0x8,(%edi)
    7743:	movl   $0x8,0x4(%edi)
    774a:	movl   $0x1908,0x8(%edi)
    7751:	movl   $0x1401,0xc(%edi)
    7758:	jmp    7785 <cluSetImageChessBoard+0x7d>
    775a:	mov    %esi,%esi
    775c:	movb   $0x0,-0x118(%ebp,%eax,4)
    7764:	movb   $0x0,-0x117(%ebp,%eax,4)
    776c:	movb   $0x0,-0x116(%ebp,%eax,4)
    7774:	movb   $0xff,-0x115(%ebp,%eax,4)
    777c:	inc    %eax
    777d:	xor    $0x1,%esi
    7780:	cmp    $0x3f,%eax
    7783:	ja     77bb <cluSetImageChessBoard+0xb3>
    7785:	test   $0x7,%al
    7787:	jne    778c <cluSetImageChessBoard+0x84>
    7789:	xor    $0x1,%esi
    778c:	mov    %esi,%edx
    778e:	test   %dl,%dl
    7790:	jne    775c <cluSetImageChessBoard+0x54>
    7792:	movb   $0xff,-0x118(%ebp,%eax,4)
    779a:	movb   $0xff,-0x117(%ebp,%eax,4)
    77a2:	movb   $0xff,-0x116(%ebp,%eax,4)
    77aa:	movb   $0xff,-0x115(%ebp,%eax,4)
    77b2:	inc    %eax
    77b3:	xor    $0x1,%esi
    77b6:	cmp    $0x3f,%eax
    77b9:	jbe    7785 <cluSetImageChessBoard+0x7d>
    77bb:	sub    $0xc,%esp
    77be:	push   $0x100
    77c3:	call   2ccc <malloc@plt>
    77c8:	add    $0xc,%esp
    77cb:	mov    %eax,0x10(%edi)
    77ce:	lea    -0x118(%ebp),%ecx
    77d4:	push   $0x100
    77d9:	push   %ecx
    77da:	push   %eax
    77db:	call   2e9c <memcpy@plt>
    77e0:	mov    %eax,0x10(%edi)
    77e3:	mov    %edi,%eax
    77e5:	lea    -0xc(%ebp),%esp
    77e8:	pop    %ebx
    77e9:	pop    %esi
    77ea:	pop    %edi
    77eb:	leave
    77ec:	ret
    77ed:	lea    0x0(%esi),%esi

000077f0 <cluSetImageColorBuffer>:
    77f0:	push   %ebp
    77f1:	mov    %esp,%ebp
    77f3:	push   %edi
    77f4:	push   %esi
    77f5:	push   %ebx
    77f6:	sub    $0x48,%esp
    77f9:	mov    0x8(%ebp),%esi
    77fc:	call   7801 <cluSetImageColorBuffer+0x11>
    7801:	pop    %ebx
    7802:	add    $0x20e3,%ebx
    7808:	push   %esi
    7809:	call   2b9c <clClearImage@plt>
    780e:	pop    %edi
    780f:	pop    %eax
    7810:	lea    -0x28(%ebp),%edi
    7813:	push   %edi
    7814:	push   $0xba2
    7819:	call   2cfc <glGetFloatv@plt>
    781e:	fnstcw -0x2a(%ebp)
    7821:	mov    -0x2a(%ebp),%dx
    7825:	flds   -0x20(%ebp)
    7828:	mov    $0xc,%dh
    782a:	mov    %dx,-0x2c(%ebp)
    782e:	fldcw  -0x2c(%ebp)
    7831:	fistpll -0x38(%ebp)
    7834:	fldcw  -0x2a(%ebp)
    7837:	mov    -0x38(%ebp),%ecx
    783a:	flds   -0x1c(%ebp)
    783d:	mov    %ecx,(%esi)
    783f:	fldcw  -0x2c(%ebp)
    7842:	fistpll -0x38(%ebp)
    7845:	fldcw  -0x2a(%ebp)
    7848:	mov    -0x38(%ebp),%eax
    784b:	mov    %ecx,%edx
    784d:	imul   %eax,%edx
    7850:	mov    %eax,0x4(%esi)
    7853:	movl   $0x1908,0x8(%esi)
    785a:	movl   $0x1401,0xc(%esi)
    7861:	shl    $0x2,%edx
    7864:	mov    %edx,(%esp)
    7867:	call   2ccc <malloc@plt>
    786c:	add    $0xc,%esp
    786f:	mov    %eax,0x10(%esi)
    7872:	push   %eax
    7873:	push   0xc(%esi)
    7876:	push   0x8(%esi)
    7879:	push   0x4(%esi)
    787c:	push   (%esi)
    787e:	fnstcw -0x2a(%ebp)
    7881:	mov    -0x2a(%ebp),%cx
    7885:	mov    $0xc,%ch
    7887:	mov    %cx,-0x2c(%ebp)
    788b:	flds   -0x24(%ebp)
    788e:	fldcw  -0x2c(%ebp)
    7891:	fistpl -0x3c(%ebp)
    7894:	fldcw  -0x2a(%ebp)
    7897:	flds   -0x28(%ebp)
    789a:	mov    -0x3c(%ebp),%edx
    789d:	fldcw  -0x2c(%ebp)
    78a0:	fistpl -0x3c(%ebp)
    78a3:	fldcw  -0x2a(%ebp)
    78a6:	mov    -0x3c(%ebp),%eax
    78a9:	push   %edx
    78aa:	push   %eax
    78ab:	call   2adc <glReadPixels@plt>
    78b0:	lea    -0xc(%ebp),%esp
    78b3:	pop    %ebx
    78b4:	mov    %esi,%eax
    78b6:	pop    %esi
    78b7:	pop    %edi
    78b8:	leave
    78b9:	ret
    78ba:	mov    %esi,%esi

000078bc <cluSetLightSubtle>:
    78bc:	push   %ebp
    78bd:	mov    %esp,%ebp
    78bf:	push   %esi
    78c0:	push   %ebx
    78c1:	mov    0x8(%ebp),%esi
    78c4:	sub    $0xc,%esp
    78c7:	call   78cc <cluSetLightSubtle+0x10>
    78cc:	pop    %ebx
    78cd:	add    $0x2018,%ebx
    78d3:	push   %esi
    78d4:	call   2a3c <clDefaultLight@plt>
    78d9:	mov    -0x10f4(%ebx),%eax
    78df:	mov    %eax,0x24(%esi)
    78e2:	mov    %eax,0x28(%esi)
    78e5:	mov    %eax,0x2c(%esi)
    78e8:	lea    -0x8(%ebp),%esp
    78eb:	pop    %ebx
    78ec:	mov    %esi,%eax
    78ee:	pop    %esi
    78ef:	leave
    78f0:	ret
    78f1:	lea    0x0(%esi),%esi

000078f4 <cluSetLightPoint>:
    78f4:	push   %ebp
    78f5:	mov    %esp,%ebp
    78f7:	push   %edi
    78f8:	push   %esi
    78f9:	push   %ebx
    78fa:	sub    $0x18,%esp
    78fd:	mov    0x8(%ebp),%esi
    7900:	mov    0xc(%ebp),%edi
    7903:	call   7908 <cluSetLightPoint+0x14>
    7908:	pop    %ebx
    7909:	add    $0x1fdc,%ebx
    790f:	push   %esi
    7910:	call   2a3c <clDefaultLight@plt>
    7915:	mov    (%edi),%eax
    7917:	mov    %eax,0x34(%esi)
    791a:	mov    0x4(%edi),%ecx
    791d:	mov    %ecx,0x38(%esi)
    7920:	mov    0x8(%edi),%edx
    7923:	mov    -0x12ac(%ebx),%eax
    7929:	mov    %eax,0x40(%esi)
    792c:	mov    %edx,0x3c(%esi)
    792f:	lea    -0xc(%ebp),%esp
    7932:	pop    %ebx
    7933:	mov    %esi,%eax
    7935:	pop    %esi
    7936:	pop    %edi
    7937:	leave
    7938:	ret
    7939:	lea    0x0(%esi),%esi

0000793c <cluSetLightDirectional>:
    793c:	push   %ebp
    793d:	mov    %esp,%ebp
    793f:	push   %edi
    7940:	push   %esi
    7941:	push   %ebx
    7942:	sub    $0x18,%esp
    7945:	mov    0x8(%ebp),%esi
    7948:	mov    0xc(%ebp),%edi
    794b:	call   7950 <cluSetLightDirectional+0x14>
    7950:	pop    %ebx
    7951:	add    $0x1f94,%ebx
    7957:	push   %esi
    7958:	call   2a3c <clDefaultLight@plt>
    795d:	mov    (%edi),%eax
    795f:	mov    %eax,0x34(%esi)
    7962:	mov    0x4(%edi),%ecx
    7965:	mov    %ecx,0x38(%esi)
    7968:	mov    0x8(%edi),%edx
    796b:	mov    -0x12a8(%ebx),%eax
    7971:	mov    %eax,0x40(%esi)
    7974:	mov    %edx,0x3c(%esi)
    7977:	lea    -0xc(%ebp),%esp
    797a:	pop    %ebx
    797b:	mov    %esi,%eax
    797d:	pop    %esi
    797e:	pop    %edi
    797f:	leave
    7980:	ret
    7981:	lea    0x0(%esi),%esi

00007984 <cluSetLightSpotLight>:
    7984:	push   %ebp
    7985:	mov    %esp,%ebp
    7987:	push   %edi
    7988:	push   %esi
    7989:	push   %ebx
    798a:	sub    $0x18,%esp
    798d:	mov    0x8(%ebp),%esi
    7990:	mov    0xc(%ebp),%edi
    7993:	call   7998 <cluSetLightSpotLight+0x14>
    7998:	pop    %ebx
    7999:	add    $0x1f4c,%ebx
    799f:	push   %esi
    79a0:	call   2a3c <clDefaultLight@plt>
    79a5:	mov    (%edi),%ecx
    79a7:	mov    %ecx,0x34(%esi)
    79aa:	mov    0x4(%edi),%edx
    79ad:	mov    %edx,0x38(%esi)
    79b0:	mov    0x8(%edi),%eax
    79b3:	mov    -0x12ac(%ebx),%ecx
    79b9:	mov    %eax,0x3c(%esi)
    79bc:	mov    %ecx,0x40(%esi)
    79bf:	pop    %eax
    79c0:	pop    %edx
    79c1:	push   0x10(%ebp)
    79c4:	lea    0x44(%esi),%edx
    79c7:	push   %edx
    79c8:	call   2c9c <clCopyNormal@plt>
    79cd:	mov    0x14(%ebp),%eax
    79d0:	mov    %eax,0x54(%esi)
    79d3:	lea    -0xc(%ebp),%esp
    79d6:	pop    %ebx
    79d7:	mov    %esi,%eax
    79d9:	pop    %esi
    79da:	pop    %edi
    79db:	leave
    79dc:	ret
    79dd:	lea    0x0(%esi),%esi

000079e0 <cluSetTextureImage>:
    79e0:	push   %ebp
    79e1:	mov    %esp,%ebp
    79e3:	push   %edi
    79e4:	push   %esi
    79e5:	push   %ebx
    79e6:	sub    $0x38,%esp
    79e9:	mov    0x8(%ebp),%esi
    79ec:	call   79f1 <cluSetTextureImage+0x11>
    79f1:	pop    %ebx
    79f2:	add    $0x1ef3,%ebx
    79f8:	push   %esi
    79f9:	mov    0xc(%ebp),%edi
    79fc:	movl   $0x0,-0x14(%ebp)
    7a03:	call   2b9c <clClearImage@plt>
    7a08:	pop    %ecx
    7a09:	pop    %eax
    7a0a:	lea    -0x14(%ebp),%eax
    7a0d:	push   %eax
    7a0e:	push   $0xd33
    7a13:	call   2dbc <glGetIntegerv@plt>
    7a18:	mov    -0x14(%ebp),%eax
    7a1b:	add    $0x10,%esp
    7a1e:	cmp    %eax,(%edi)
    7a20:	jbe    7a78 <cluSetTextureImage+0x98>
    7a22:	cmp    %eax,0x4(%edi)
    7a25:	mov    %eax,(%esi)
    7a27:	jbe    7ae8 <cluSetTextureImage+0x108>
    7a2d:	sub    $0xc,%esp
    7a30:	mov    0x8(%edi),%ecx
    7a33:	mov    %eax,0x4(%esi)
    7a36:	mov    0xc(%edi),%eax
    7a39:	mov    %ecx,0x8(%esi)
    7a3c:	mov    %eax,0xc(%esi)
    7a3f:	push   %esi
    7a40:	call   2f9c <clImageDataSize@plt>
    7a45:	mov    %eax,(%esp)
    7a48:	call   2ccc <malloc@plt>
    7a4d:	mov    %eax,0x10(%esi)
    7a50:	mov    %eax,(%esp)
    7a53:	push   0xc(%esi)
    7a56:	push   0x4(%esi)
    7a59:	push   (%esi)
    7a5b:	push   0x10(%edi)
    7a5e:	push   0xc(%edi)
    7a61:	push   0x4(%edi)
    7a64:	push   (%edi)
    7a66:	push   0x8(%edi)
    7a69:	call   2b4c <gluScaleImage@plt>
    7a6e:	lea    -0xc(%ebp),%esp
    7a71:	pop    %ebx
    7a72:	mov    %esi,%eax
    7a74:	pop    %esi
    7a75:	pop    %edi
    7a76:	leave
    7a77:	ret
    7a78:	sub    $0x8,%esp
    7a7b:	xor    %edx,%edx
    7a7d:	mov    (%edi),%ecx
    7a7f:	push   %edx
    7a80:	push   %ecx
    7a81:	fildll (%esp)
    7a84:	fstpl  (%esp)
    7a87:	call   29ec <log@plt>
    7a8c:	pop    %eax
    7a8d:	pop    %edx
    7a8e:	push   $0x40000000
    7a93:	push   $0x0
    7a95:	fstpl  -0x28(%ebp)
    7a98:	call   29ec <log@plt>
    7a9d:	fdivrl -0x28(%ebp)
    7aa0:	fstpl  -0x28(%ebp)
    7aa3:	flds   -0x12a0(%ebx)
    7aa9:	faddl  -0x28(%ebp)
    7aac:	fstpl  (%esp)
    7aaf:	call   2b0c <floor@plt>
    7ab4:	fnstcw -0x16(%ebp)
    7ab7:	mov    -0x16(%ebp),%ax
    7abb:	mov    $0xc,%ah
    7abd:	mov    %ax,-0x18(%ebp)
    7ac1:	fldcw  -0x18(%ebp)
    7ac4:	fistpl -0x1c(%ebp)
    7ac7:	fldcw  -0x16(%ebp)
    7aca:	mov    -0x1c(%ebp),%ecx
    7acd:	mov    $0x1,%edx
    7ad2:	mov    -0x14(%ebp),%eax
    7ad5:	shl    %cl,%edx
    7ad7:	add    $0x10,%esp
    7ada:	cmp    %eax,0x4(%edi)
    7add:	mov    %edx,(%esi)
    7adf:	ja     7a2d <cluSetTextureImage+0x4d>
    7ae5:	lea    0x0(%esi),%esi
    7ae8:	sub    $0x8,%esp
    7aeb:	xor    %edx,%edx
    7aed:	mov    0x4(%edi),%ecx
    7af0:	push   %edx
    7af1:	push   %ecx
    7af2:	fildll (%esp)
    7af5:	fstpl  (%esp)
    7af8:	call   29ec <log@plt>
    7afd:	pop    %ecx
    7afe:	pop    %eax
    7aff:	push   $0x40000000
    7b04:	push   $0x0
    7b06:	fstpl  -0x30(%ebp)
    7b09:	call   29ec <log@plt>
    7b0e:	fdivrl -0x30(%ebp)
    7b11:	fstpl  -0x30(%ebp)
    7b14:	flds   -0x12a0(%ebx)
    7b1a:	faddl  -0x30(%ebp)
    7b1d:	fstpl  (%esp)
    7b20:	call   2b0c <floor@plt>
    7b25:	fnstcw -0x16(%ebp)
    7b28:	mov    -0x16(%ebp),%ax
    7b2c:	mov    $0xc,%ah
    7b2e:	mov    %ax,-0x18(%ebp)
    7b32:	fldcw  -0x18(%ebp)
    7b35:	fistpl -0x1c(%ebp)
    7b38:	fldcw  -0x16(%ebp)
    7b3b:	mov    -0x1c(%ebp),%ecx
    7b3e:	mov    $0x1,%eax
    7b43:	add    $0x10,%esp
    7b46:	shl    %cl,%eax
    7b48:	jmp    7a2d <cluSetTextureImage+0x4d>
    7b4d:	lea    0x0(%esi),%esi

00007b50 <cluSetQuaternionAxisAngle>:
    7b50:	push   %ebp
    7b51:	mov    %esp,%ebp
    7b53:	push   %edi
    7b54:	push   %esi
    7b55:	push   %ebx
    7b56:	sub    $0x4c,%esp
    7b59:	call   7b5e <cluSetQuaternionAxisAngle+0xe>
    7b5e:	pop    %ebx
    7b5f:	add    $0x1d86,%ebx
    7b65:	flds   -0x12a0(%ebx)
    7b6b:	fmuls  0x10(%ebp)
    7b6e:	fldl   -0x128c(%ebx)
    7b74:	fmulp  %st,%st(1)
    7b76:	fdivs  -0x12a4(%ebx)
    7b7c:	fstl   (%esp)
    7b7f:	fstpl  -0x48(%ebp)
    7b82:	call   2d7c <sin@plt>
    7b87:	fldl   -0x48(%ebp)
    7b8a:	fstpl  (%esp)
    7b8d:	fstps  -0x30(%ebp)
    7b90:	call   2d5c <cos@plt>
    7b95:	pop    %eax
    7b96:	pop    %edx
    7b97:	push   0xc(%ebp)
    7b9a:	lea    -0x28(%ebp),%eax
    7b9d:	fstps  -0x2c(%ebp)
    7ba0:	push   %eax
    7ba1:	mov    0x8(%ebp),%esi
    7ba4:	mov    -0x2c(%ebp),%edi
    7ba7:	call   2c9c <clCopyNormal@plt>
    7bac:	flds   -0x30(%ebp)
    7baf:	fmuls  -0x28(%ebp)
    7bb2:	fstps  (%esi)
    7bb4:	flds   -0x30(%ebp)
    7bb7:	fmuls  -0x24(%ebp)
    7bba:	fstps  0x4(%esi)
    7bbd:	flds   -0x30(%ebp)
    7bc0:	fmuls  -0x20(%ebp)
    7bc3:	fstps  0x8(%esi)
    7bc6:	mov    %edi,0xc(%esi)
    7bc9:	mov    %esi,(%esp)
    7bcc:	call   2c4c <cluQuaternionNormalise@plt>
    7bd1:	lea    -0xc(%ebp),%esp
    7bd4:	pop    %ebx
    7bd5:	mov    %esi,%eax
    7bd7:	pop    %esi
    7bd8:	pop    %edi
    7bd9:	leave
    7bda:	ret
    7bdb:	nop

00007bdc <cluSetQuaternionMatrix>:
    7bdc:	push   %ebp
    7bdd:	mov    %esp,%ebp
    7bdf:	push   %edi
    7be0:	push   %esi
    7be1:	push   %ebx
    7be2:	sub    $0xc,%esp
    7be5:	mov    0xc(%ebp),%edi
    7be8:	flds   (%edi)
    7bea:	flds   0x14(%edi)
    7bed:	fld    %st(1)
    7bef:	fadd   %st(1),%st
    7bf1:	flds   0x28(%edi)
    7bf4:	call   7bf9 <cluSetQuaternionMatrix+0x1d>
    7bf9:	pop    %ebx
    7bfa:	add    $0x1ceb,%ebx
    7c00:	fadd   %st,%st(1)
    7c02:	fxch   %st(1)
    7c04:	fadds  -0x12ac(%ebx)
    7c0a:	fldl   -0x10ec(%ebx)
    7c10:	fxch   %st(1)
    7c12:	fucom  %st(1)
    7c14:	fnstsw %ax
    7c16:	fstp   %st(1)
    7c18:	test   $0x45,%ah
    7c1b:	mov    0x8(%ebp),%esi
    7c1e:	jne    7c80 <cluSetQuaternionMatrix+0xa4>
    7c20:	fstp   %st(1)
    7c22:	fstp   %st(1)
    7c24:	fstp   %st(1)
    7c26:	fld    %st(0)
    7c28:	fsqrt
    7c2a:	fucom  %st(0)
    7c2c:	fnstsw %ax
    7c2e:	and    $0x45,%ah
    7c31:	cmp    $0x40,%ah
    7c34:	jne    7db4 <cluSetQuaternionMatrix+0x1d8>
    7c3a:	fstp   %st(1)
    7c3c:	fadd   %st(0),%st
    7c3e:	fstps  -0x10(%ebp)
    7c41:	flds   0x24(%edi)
    7c44:	flds   -0x10(%ebp)
    7c47:	fxch   %st(1)
    7c49:	fsubrs 0x18(%edi)
    7c4c:	fdiv   %st(1),%st
    7c4e:	fstps  (%esi)
    7c50:	flds   0x8(%edi)
    7c53:	fsubrs 0x20(%edi)
    7c56:	fdiv   %st(1),%st
    7c58:	fstps  0x4(%esi)
    7c5b:	flds   0x10(%edi)
    7c5e:	fsubrs 0x4(%edi)
    7c61:	fdiv   %st(1),%st
    7c63:	fxch   %st(1)
    7c65:	fmuls  -0x10f0(%ebx)
    7c6b:	fxch   %st(1)
    7c6d:	fstps  0x8(%esi)
    7c70:	fstps  0xc(%esi)
    7c73:	lea    -0xc(%ebp),%esp
    7c76:	pop    %ebx
    7c77:	mov    %esi,%eax
    7c79:	pop    %esi
    7c7a:	pop    %edi
    7c7b:	leave
    7c7c:	ret
    7c7d:	lea    0x0(%esi),%esi
    7c80:	fstp   %st(0)
    7c82:	fxch   %st(2)
    7c84:	fucom  %st(1)
    7c86:	fnstsw %ax
    7c88:	test   $0x45,%ah
    7c8b:	jne    7cf8 <cluSetQuaternionMatrix+0x11c>
    7c8d:	fucom  %st(2)
    7c8f:	fnstsw %ax
    7c91:	test   $0x45,%ah
    7c94:	jne    7cf8 <cluSetQuaternionMatrix+0x11c>
    7c96:	flds   -0x12ac(%ebx)
    7c9c:	faddp  %st,%st(1)
    7c9e:	fsubp  %st,%st(1)
    7ca0:	fsubp  %st,%st(1)
    7ca2:	fld    %st(0)
    7ca4:	fsqrt
    7ca6:	fucom  %st(0)
    7ca8:	fnstsw %ax
    7caa:	and    $0x45,%ah
    7cad:	cmp    $0x40,%ah
    7cb0:	jne    7df0 <cluSetQuaternionMatrix+0x214>
    7cb6:	fstp   %st(1)
    7cb8:	fadd   %st(0),%st
    7cba:	fstps  -0x10(%ebp)
    7cbd:	flds   -0x10(%ebp)
    7cc0:	fld    %st(0)
    7cc2:	fmuls  -0x10f0(%ebx)
    7cc8:	fstps  (%esi)
    7cca:	flds   0x4(%edi)
    7ccd:	fadds  0x10(%edi)
    7cd0:	fdiv   %st(1),%st
    7cd2:	fstps  0x4(%esi)
    7cd5:	flds   0x8(%edi)
    7cd8:	fadds  0x20(%edi)
    7cdb:	fdiv   %st(1),%st
    7cdd:	fstps  0x8(%esi)
    7ce0:	flds   0x18(%edi)
    7ce3:	fsubrs 0x24(%edi)
    7ce6:	fdivp  %st,%st(1)
    7ce8:	fstps  0xc(%esi)
    7ceb:	lea    -0xc(%ebp),%esp
    7cee:	pop    %ebx
    7cef:	mov    %esi,%eax
    7cf1:	pop    %esi
    7cf2:	pop    %edi
    7cf3:	leave
    7cf4:	ret
    7cf5:	lea    0x0(%esi),%esi
    7cf8:	fxch   %st(1)
    7cfa:	fucom  %st(2)
    7cfc:	fnstsw %ax
    7cfe:	test   $0x45,%ah
    7d01:	jne    7d5c <cluSetQuaternionMatrix+0x180>
    7d03:	flds   -0x12ac(%ebx)
    7d09:	faddp  %st,%st(1)
    7d0b:	fsubp  %st,%st(1)
    7d0d:	fsubp  %st,%st(1)
    7d0f:	fld    %st(0)
    7d11:	fsqrt
    7d13:	fucom  %st(0)
    7d15:	fnstsw %ax
    7d17:	and    $0x45,%ah
    7d1a:	cmp    $0x40,%ah
    7d1d:	jne    7ddb <cluSetQuaternionMatrix+0x1ff>
    7d23:	fstp   %st(1)
    7d25:	fadd   %st(0),%st
    7d27:	fstps  -0x10(%ebp)
    7d2a:	flds   0x4(%edi)
    7d2d:	flds   -0x10(%ebp)
    7d30:	fxch   %st(1)
    7d32:	fadds  0x10(%edi)
    7d35:	fdiv   %st(1),%st
    7d37:	fstps  (%esi)
    7d39:	fld    %st(0)
    7d3b:	fmuls  -0x10f0(%ebx)
    7d41:	fstps  0x4(%esi)
    7d44:	flds   0x18(%edi)
    7d47:	fadds  0x24(%edi)
    7d4a:	fdiv   %st(1),%st
    7d4c:	fstps  0x8(%esi)
    7d4f:	flds   0x8(%edi)
    7d52:	fsubrs 0x20(%edi)
    7d55:	fdivp  %st,%st(1)
    7d57:	jmp    7ce8 <cluSetQuaternionMatrix+0x10c>
    7d59:	lea    0x0(%esi),%esi
    7d5c:	flds   -0x12ac(%ebx)
    7d62:	faddp  %st,%st(3)
    7d64:	fxch   %st(2)
    7d66:	fsubp  %st,%st(1)
    7d68:	fsubp  %st,%st(1)
    7d6a:	fld    %st(0)
    7d6c:	fsqrt
    7d6e:	fucom  %st(0)
    7d70:	fnstsw %ax
    7d72:	and    $0x45,%ah
    7d75:	cmp    $0x40,%ah
    7d78:	jne    7dc9 <cluSetQuaternionMatrix+0x1ed>
    7d7a:	fstp   %st(1)
    7d7c:	fadd   %st(0),%st
    7d7e:	fstps  -0x10(%ebp)
    7d81:	flds   0x8(%edi)
    7d84:	flds   -0x10(%ebp)
    7d87:	fxch   %st(1)
    7d89:	fadds  0x20(%edi)
    7d8c:	fdiv   %st(1),%st
    7d8e:	fstps  (%esi)
    7d90:	flds   0x18(%edi)
    7d93:	fadds  0x24(%edi)
    7d96:	fdiv   %st(1),%st
    7d98:	fstps  0x4(%esi)
    7d9b:	fld    %st(0)
    7d9d:	fmuls  -0x10f0(%ebx)
    7da3:	fstps  0x8(%esi)
    7da6:	flds   0x4(%edi)
    7da9:	fsubrs 0x10(%edi)
    7dac:	fdivp  %st,%st(1)
    7dae:	jmp    7ce8 <cluSetQuaternionMatrix+0x10c>
    7db3:	nop
    7db4:	fstp   %st(0)
    7db6:	sub    $0x10,%esp
    7db9:	fstpl  (%esp)
    7dbc:	call   29fc <sqrt@plt>
    7dc1:	add    $0x10,%esp
    7dc4:	jmp    7c3c <cluSetQuaternionMatrix+0x60>
    7dc9:	fstp   %st(0)
    7dcb:	sub    $0x10,%esp
    7dce:	fstpl  (%esp)
    7dd1:	call   29fc <sqrt@plt>
    7dd6:	add    $0x10,%esp
    7dd9:	jmp    7d7c <cluSetQuaternionMatrix+0x1a0>
    7ddb:	fstp   %st(0)
    7ddd:	sub    $0x10,%esp
    7de0:	fstpl  (%esp)
    7de3:	call   29fc <sqrt@plt>
    7de8:	add    $0x10,%esp
    7deb:	jmp    7d25 <cluSetQuaternionMatrix+0x149>
    7df0:	fstp   %st(0)
    7df2:	sub    $0x10,%esp
    7df5:	fstpl  (%esp)
    7df8:	call   29fc <sqrt@plt>
    7dfd:	add    $0x10,%esp
    7e00:	jmp    7cb8 <cluSetQuaternionMatrix+0xdc>
    7e05:	lea    0x0(%esi),%esi

00007e08 <cluSetPlaneVertexNormal>:
    7e08:	push   %ebp
    7e09:	mov    %esp,%ebp
    7e0b:	mov    0x10(%ebp),%edx
    7e0e:	mov    0x8(%ebp),%eax
    7e11:	flds   (%edx)
    7e13:	fsts   (%eax)
    7e15:	flds   0x4(%edx)
    7e18:	fsts   0x4(%eax)
    7e1b:	flds   0x8(%edx)
    7e1e:	mov    0xc(%ebp),%ecx
    7e21:	fsts   0x8(%eax)
    7e24:	fxch   %st(2)
    7e26:	fchs
    7e28:	fmuls  (%ecx)
    7e2a:	fxch   %st(1)
    7e2c:	fmuls  0x4(%ecx)
    7e2f:	fxch   %st(2)
    7e31:	fmuls  0x8(%ecx)
    7e34:	fxch   %st(1)
    7e36:	fsubp  %st,%st(2)
    7e38:	fsubrp %st,%st(1)
    7e3a:	fstps  0xc(%eax)
    7e3d:	leave
    7e3e:	ret
    7e3f:	nop

00007e40 <cluSetPlaneTriangle>:
    7e40:	push   %ebp
    7e41:	mov    %esp,%ebp
    7e43:	push   %edi
    7e44:	push   %esi
    7e45:	push   %ebx
    7e46:	sub    $0x1c,%esp
    7e49:	push   0x14(%ebp)
    7e4c:	push   0x10(%ebp)
    7e4f:	push   0xc(%ebp)
    7e52:	lea    -0x28(%ebp),%esi
    7e55:	call   7e5a <cluSetPlaneTriangle+0x1a>
    7e5a:	pop    %ebx
    7e5b:	add    $0x1a8a,%ebx
    7e61:	push   %esi
    7e62:	mov    0x8(%ebp),%edi
    7e65:	call   2a0c <cluSetNormalTriangle@plt>
    7e6a:	add    $0xc,%esp
    7e6d:	push   %esi
    7e6e:	push   0xc(%ebp)
    7e71:	push   %edi
    7e72:	call   2dfc <cluSetPlaneVertexNormal@plt>
    7e77:	lea    -0xc(%ebp),%esp
    7e7a:	pop    %ebx
    7e7b:	pop    %esi
    7e7c:	mov    %edi,%eax
    7e7e:	pop    %edi
    7e7f:	leave
    7e80:	ret
    7e81:	lea    0x0(%esi),%esi

00007e84 <cluSetFrustumModelviewProjection>:
    7e84:	push   %ebp
    7e85:	mov    %esp,%ebp
    7e87:	push   %edi
    7e88:	push   %esi
    7e89:	push   %ebx
    7e8a:	sub    $0x54,%esp
    7e8d:	push   0xc(%ebp)
    7e90:	lea    -0x58(%ebp),%edi
    7e93:	call   7e98 <cluSetFrustumModelviewProjection+0x14>
    7e98:	pop    %ebx
    7e99:	add    $0x1a4c,%ebx
    7e9f:	push   %edi
    7ea0:	mov    0x8(%ebp),%esi
    7ea3:	call   2a9c <clCopyMatrix@plt>
    7ea8:	pop    %ecx
    7ea9:	pop    %eax
    7eaa:	push   0x10(%ebp)
    7ead:	push   %edi
    7eae:	call   2f3c <cluMatrixTransform@plt>
    7eb3:	flds   -0x58(%ebp)
    7eb6:	fadds  -0x4c(%ebp)
    7eb9:	fstps  (%esi)
    7ebb:	flds   -0x48(%ebp)
    7ebe:	fadds  -0x3c(%ebp)
    7ec1:	fstps  0x4(%esi)
    7ec4:	flds   -0x38(%ebp)
    7ec7:	fadds  -0x2c(%ebp)
    7eca:	fstps  0x8(%esi)
    7ecd:	flds   -0x28(%ebp)
    7ed0:	fadds  -0x1c(%ebp)
    7ed3:	fstps  0xc(%esi)
    7ed6:	mov    %esi,(%esp)
    7ed9:	call   302c <cluPlaneNormalise@plt>
    7ede:	flds   -0x58(%ebp)
    7ee1:	fsubrs -0x4c(%ebp)
    7ee4:	fstps  0x10(%esi)
    7ee7:	flds   -0x48(%ebp)
    7eea:	fsubrs -0x3c(%ebp)
    7eed:	fstps  0x14(%esi)
    7ef0:	flds   -0x38(%ebp)
    7ef3:	fsubrs -0x2c(%ebp)
    7ef6:	fstps  0x18(%esi)
    7ef9:	flds   -0x28(%ebp)
    7efc:	fsubrs -0x1c(%ebp)
    7eff:	fstps  0x1c(%esi)
    7f02:	lea    0x10(%esi),%eax
    7f05:	mov    %eax,(%esp)
    7f08:	call   302c <cluPlaneNormalise@plt>
    7f0d:	flds   -0x54(%ebp)
    7f10:	fadds  -0x4c(%ebp)
    7f13:	fstps  0x20(%esi)
    7f16:	flds   -0x44(%ebp)
    7f19:	fadds  -0x3c(%ebp)
    7f1c:	fstps  0x24(%esi)
    7f1f:	flds   -0x34(%ebp)
    7f22:	fadds  -0x2c(%ebp)
    7f25:	fstps  0x28(%esi)
    7f28:	flds   -0x24(%ebp)
    7f2b:	fadds  -0x1c(%ebp)
    7f2e:	fstps  0x2c(%esi)
    7f31:	lea    0x20(%esi),%edi
    7f34:	mov    %edi,(%esp)
    7f37:	call   302c <cluPlaneNormalise@plt>
    7f3c:	flds   -0x54(%ebp)
    7f3f:	fsubrs -0x4c(%ebp)
    7f42:	fstps  0x30(%esi)
    7f45:	flds   -0x44(%ebp)
    7f48:	fsubrs -0x3c(%ebp)
    7f4b:	fstps  0x34(%esi)
    7f4e:	flds   -0x34(%ebp)
    7f51:	fsubrs -0x2c(%ebp)
    7f54:	fstps  0x38(%esi)
    7f57:	flds   -0x24(%ebp)
    7f5a:	fsubrs -0x1c(%ebp)
    7f5d:	lea    0x30(%esi),%ecx
    7f60:	fstps  0x3c(%esi)
    7f63:	mov    %ecx,(%esp)
    7f66:	call   302c <cluPlaneNormalise@plt>
    7f6b:	flds   -0x50(%ebp)
    7f6e:	fsubrs -0x4c(%ebp)
    7f71:	fstps  0x40(%esi)
    7f74:	flds   -0x40(%ebp)
    7f77:	fsubrs -0x3c(%ebp)
    7f7a:	fstps  0x44(%esi)
    7f7d:	flds   -0x30(%ebp)
    7f80:	fsubrs -0x2c(%ebp)
    7f83:	fstps  0x48(%esi)
    7f86:	flds   -0x20(%ebp)
    7f89:	fsubrs -0x1c(%ebp)
    7f8c:	fstps  0x4c(%esi)
    7f8f:	lea    0x40(%esi),%edx
    7f92:	mov    %edx,(%esp)
    7f95:	call   302c <cluPlaneNormalise@plt>
    7f9a:	flds   -0x50(%ebp)
    7f9d:	fadds  -0x4c(%ebp)
    7fa0:	fstps  0x50(%esi)
    7fa3:	flds   -0x40(%ebp)
    7fa6:	fadds  -0x3c(%ebp)
    7fa9:	fstps  0x54(%esi)
    7fac:	flds   -0x30(%ebp)
    7faf:	fadds  -0x2c(%ebp)
    7fb2:	fstps  0x58(%esi)
    7fb5:	flds   -0x20(%ebp)
    7fb8:	fadds  -0x1c(%ebp)
    7fbb:	fstps  0x5c(%esi)
    7fbe:	lea    0x50(%esi),%eax
    7fc1:	mov    %eax,(%esp)
    7fc4:	call   302c <cluPlaneNormalise@plt>
    7fc9:	lea    -0xc(%ebp),%esp
    7fcc:	pop    %ebx
    7fcd:	mov    %esi,%eax
    7fcf:	pop    %esi
    7fd0:	pop    %edi
    7fd1:	leave
    7fd2:	ret
    7fd3:	nop

00007fd4 <cluSetSphereMesh>:
    7fd4:	push   %ebp
    7fd5:	mov    %esp,%ebp
    7fd7:	push   %edi
    7fd8:	push   %esi
    7fd9:	push   %ebx
    7fda:	sub    $0x14,%esp
    7fdd:	mov    0x8(%ebp),%esi
    7fe0:	push   0xc(%ebp)
    7fe3:	call   7fe8 <cluSetSphereMesh+0x14>
    7fe8:	pop    %ebx
    7fe9:	add    $0x18fc,%ebx
    7fef:	push   %esi
    7ff0:	call   2a4c <cluMeshLocalOrigin@plt>
    7ff5:	mov    0xc(%ebp),%edx
    7ff8:	mov    0x14(%edx),%eax
    7ffb:	mov    -0x12a8(%ebx),%ecx
    8001:	add    $0x10,%esp
    8004:	test   %eax,%eax
    8006:	mov    %ecx,0xc(%esi)
    8009:	movl   $0x0,-0x10(%ebp)
    8010:	je     8053 <cluSetSphereMesh+0x7f>
    8012:	xor    %edi,%edi
    8014:	sub    $0x8,%esp
    8017:	push   %esi
    8018:	mov    0xc(%ebp),%edx
    801b:	mov    0x18(%edx),%ecx
    801e:	add    %edi,%ecx
    8020:	push   %ecx
    8021:	call   2c5c <cluVertexDistance@plt>
    8026:	flds   0xc(%esi)
    8029:	fxch   %st(1)
    802b:	fucom  %st(1)
    802d:	fnstsw %ax
    802f:	fstp   %st(1)
    8031:	add    $0x10,%esp
    8034:	test   $0x45,%ah
    8037:	jne    8040 <cluSetSphereMesh+0x6c>
    8039:	fstps  0xc(%esi)
    803c:	jmp    8042 <cluSetSphereMesh+0x6e>
    803e:	mov    %esi,%esi
    8040:	fstp   %st(0)
    8042:	incl   -0x10(%ebp)
    8045:	mov    -0x10(%ebp),%eax
    8048:	mov    0xc(%ebp),%ecx
    804b:	add    $0xc,%edi
    804e:	cmp    %eax,0x14(%ecx)
    8051:	ja     8014 <cluSetSphereMesh+0x40>
    8053:	lea    -0xc(%ebp),%esp
    8056:	pop    %ebx
    8057:	mov    %esi,%eax
    8059:	pop    %esi
    805a:	pop    %edi
    805b:	leave
    805c:	ret
    805d:	lea    0x0(%esi),%esi

00008060 <cluSetSphereModel>:
    8060:	push   %ebp
    8061:	mov    %esp,%ebp
    8063:	push   %edi
    8064:	push   %esi
    8065:	push   %ebx
    8066:	sub    $0x14,%esp
    8069:	push   0xc(%ebp)
    806c:	call   8071 <cluSetSphereModel+0x11>
    8071:	pop    %ebx
    8072:	add    $0x1873,%ebx
    8078:	push   0x8(%ebp)
    807b:	call   301c <cluModelLocalOrigin@plt>
    8080:	mov    0x8(%ebp),%edx
    8083:	mov    -0x12a8(%ebx),%eax
    8089:	mov    0xc(%ebp),%ecx
    808c:	mov    %eax,0xc(%edx)
    808f:	mov    0x4(%ecx),%edx
    8092:	add    $0x10,%esp
    8095:	cmp    $0x0,%edx
    8098:	movl   $0x0,-0x10(%ebp)
    809f:	jbe    811d <cluSetSphereModel+0xbd>
    80a1:	lea    0x0(%esi),%esi
    80a4:	mov    0xc(%ebp),%esi
    80a7:	mov    0x8(%esi),%eax
    80aa:	mov    -0x10(%ebp),%ecx
    80ad:	mov    (%eax,%ecx,4),%esi
    80b0:	mov    0x14(%esi),%edi
    80b3:	test   %edi,%edi
    80b5:	movl   $0x0,-0x14(%ebp)
    80bc:	je     8115 <cluSetSphereModel+0xb5>
    80be:	xor    %edi,%edi
    80c0:	jmp    80d8 <cluSetSphereModel+0x78>
    80c2:	mov    %esi,%esi
    80c4:	mov    0x8(%ebp),%eax
    80c7:	fstps  0xc(%eax)
    80ca:	incl   -0x14(%ebp)
    80cd:	mov    -0x14(%ebp),%edx
    80d0:	add    $0xc,%edi
    80d3:	cmp    %edx,0x14(%esi)
    80d6:	jbe    810f <cluSetSphereModel+0xaf>
    80d8:	sub    $0x8,%esp
    80db:	push   0x8(%ebp)
    80de:	mov    0x18(%esi),%ecx
    80e1:	add    %edi,%ecx
    80e3:	push   %ecx
    80e4:	call   2c5c <cluVertexDistance@plt>
    80e9:	mov    0x8(%ebp),%edx
    80ec:	flds   0xc(%edx)
    80ef:	fxch   %st(1)
    80f1:	fucom  %st(1)
    80f3:	fnstsw %ax
    80f5:	fstp   %st(1)
    80f7:	add    $0x10,%esp
    80fa:	test   $0x45,%ah
    80fd:	je     80c4 <cluSetSphereModel+0x64>
    80ff:	fstp   %st(0)
    8101:	incl   -0x14(%ebp)
    8104:	mov    -0x14(%ebp),%edx
    8107:	add    $0xc,%edi
    810a:	cmp    %edx,0x14(%esi)
    810d:	ja     80d8 <cluSetSphereModel+0x78>
    810f:	mov    0xc(%ebp),%edi
    8112:	mov    0x4(%edi),%edx
    8115:	incl   -0x10(%ebp)
    8118:	cmp    -0x10(%ebp),%edx
    811b:	ja     80a4 <cluSetSphereModel+0x44>
    811d:	mov    0x8(%ebp),%eax
    8120:	lea    -0xc(%ebp),%esp
    8123:	pop    %ebx
    8124:	pop    %esi
    8125:	pop    %edi
    8126:	leave
    8127:	ret

00008128 <cluSetConeSphereVertex>:
    8128:	push   %ebp
    8129:	mov    %esp,%ebp
    812b:	push   %edi
    812c:	push   %esi
    812d:	push   %ebx
    812e:	sub    $0x14,%esp
    8131:	mov    0xc(%ebp),%edi
    8134:	push   0x10(%ebp)
    8137:	call   813c <cluSetConeSphereVertex+0x14>
    813c:	pop    %ebx
    813d:	add    $0x17a8,%ebx
    8143:	push   %edi
    8144:	mov    0x8(%ebp),%esi
    8147:	call   2c5c <cluVertexDistance@plt>
    814c:	flds   0xc(%edi)
    814f:	fld    %st(0)
    8151:	fadd   %st(2),%st
    8153:	fxch   %st(2)
    8155:	fsub   %st(1),%st
    8157:	fmulp  %st,%st(2)
    8159:	fld    %st(1)
    815b:	fsqrt
    815d:	fucom  %st(0)
    815f:	fnstsw %ax
    8161:	and    $0x45,%ah
    8164:	cmp    $0x40,%ah
    8167:	jne    81b8 <cluSetConeSphereVertex+0x90>
    8169:	fstp   %st(2)
    816b:	fxch   %st(1)
    816d:	sub    $0x10,%esp
    8170:	fstpl  0x8(%esp)
    8174:	fstpl  (%esp)
    8177:	call   2d8c <atan2@plt>
    817c:	fmuls  -0x12a4(%ebx)
    8182:	add    $0x18,%esp
    8185:	fdivl  -0x128c(%ebx)
    818b:	fstps  0x18(%esi)
    818e:	push   0x10(%ebp)
    8191:	push   %esi
    8192:	call   2aec <clCopyVertex@plt>
    8197:	push   %eax
    8198:	push   %esi
    8199:	push   %edi
    819a:	lea    0xc(%esi),%edx
    819d:	push   %edx
    819e:	call   2fac <cluNormalDifference@plt>
    81a3:	add    $0x14,%esp
    81a6:	push   %eax
    81a7:	call   2b1c <cluNormalNormalise@plt>
    81ac:	lea    -0xc(%ebp),%esp
    81af:	pop    %ebx
    81b0:	mov    %esi,%eax
    81b2:	pop    %esi
    81b3:	pop    %edi
    81b4:	leave
    81b5:	ret
    81b6:	mov    %esi,%esi
    81b8:	fstp   %st(0)
    81ba:	fstp   %st(0)
    81bc:	sub    $0x10,%esp
    81bf:	fstps  (%esp)
    81c2:	call   2b3c <sqrtf@plt>
    81c7:	add    $0x10,%esp
    81ca:	flds   0xc(%edi)
    81cd:	jmp    816b <cluSetConeSphereVertex+0x43>
    81cf:	nop

000081d0 <cluSetRay>:
    81d0:	push   %ebp
    81d1:	mov    %esp,%ebp
    81d3:	push   %edi
    81d4:	push   %esi
    81d5:	push   %ebx
    81d6:	sub    $0xc,%esp
    81d9:	push   0x14(%ebp)
    81dc:	push   0x10(%ebp)
    81df:	push   0xc(%ebp)
    81e2:	mov    0x8(%ebp),%edi
    81e5:	push   %edi
    81e6:	call   81eb <cluSetRay+0x1b>
    81eb:	pop    %ebx
    81ec:	add    $0x16f9,%ebx
    81f2:	call   2bec <cluSetVertex@plt>
    81f7:	push   0x20(%ebp)
    81fa:	push   0x1c(%ebp)
    81fd:	push   0x18(%ebp)
    8200:	lea    0xc(%edi),%esi
    8203:	push   %esi
    8204:	call   29dc <cluSetNormal@plt>
    8209:	add    $0x14,%esp
    820c:	push   %esi
    820d:	call   2b1c <cluNormalNormalise@plt>
    8212:	lea    -0xc(%ebp),%esp
    8215:	pop    %ebx
    8216:	pop    %esi
    8217:	mov    %edi,%eax
    8219:	pop    %edi
    821a:	leave
    821b:	ret

0000821c <cluSetAlignedBox>:
    821c:	push   %ebp
    821d:	mov    %esp,%ebp
    821f:	push   %esi
    8220:	push   %ebx
    8221:	sub    $0x8,%esp
    8224:	mov    0x8(%ebp),%esi
    8227:	push   0xc(%ebp)
    822a:	call   822f <cluSetAlignedBox+0x13>
    822f:	pop    %ebx
    8230:	add    $0x16b5,%ebx
    8236:	push   %esi
    8237:	call   2aec <clCopyVertex@plt>
    823c:	pop    %eax
    823d:	pop    %edx
    823e:	push   0x10(%ebp)
    8241:	lea    0xc(%esi),%eax
    8244:	push   %eax
    8245:	call   2aec <clCopyVertex@plt>
    824a:	lea    -0x8(%ebp),%esp
    824d:	pop    %ebx
    824e:	mov    %esi,%eax
    8250:	pop    %esi
    8251:	leave
    8252:	ret
    8253:	nop

00008254 <cluReadQuaternion>:
    8254:	push   %ebp
    8255:	mov    %esp,%ebp
    8257:	push   %ebx
    8258:	push   %eax
    8259:	mov    0x8(%ebp),%edx
    825c:	call   8261 <cluReadQuaternion+0xd>
    8261:	pop    %ebx
    8262:	add    $0x1683,%ebx
    8268:	xor    %eax,%eax
    826a:	test   %edx,%edx
    826c:	je     828a <cluReadQuaternion+0x36>
    826e:	push   0xc(%ebp)
    8271:	push   $0x1
    8273:	push   $0x10
    8275:	push   %edx
    8276:	call   2cdc <fread@plt>
    827b:	shl    $0x4,%eax
    827e:	add    $0x10,%esp
    8281:	cmp    $0xf,%eax
    8284:	seta   %al
    8287:	movzbl %al,%eax
    828a:	mov    -0x4(%ebp),%ebx
    828d:	leave
    828e:	ret
    828f:	nop

00008290 <cluReadPlane>:
    8290:	push   %ebp
    8291:	mov    %esp,%ebp
    8293:	push   %ebx
    8294:	push   %edx
    8295:	mov    0x8(%ebp),%edx
    8298:	call   829d <cluReadPlane+0xd>
    829d:	pop    %ebx
    829e:	add    $0x1647,%ebx
    82a4:	xor    %eax,%eax
    82a6:	test   %edx,%edx
    82a8:	je     82c6 <cluReadPlane+0x36>
    82aa:	push   0xc(%ebp)
    82ad:	push   $0x1
    82af:	push   $0x10
    82b1:	push   %edx
    82b2:	call   2cdc <fread@plt>
    82b7:	shl    $0x4,%eax
    82ba:	add    $0x10,%esp
    82bd:	cmp    $0xf,%eax
    82c0:	seta   %al
    82c3:	movzbl %al,%eax
    82c6:	mov    -0x4(%ebp),%ebx
    82c9:	leave
    82ca:	ret
    82cb:	nop

000082cc <cluReadSphere>:
    82cc:	push   %ebp
    82cd:	mov    %esp,%ebp
    82cf:	push   %ebx
    82d0:	push   %ecx
    82d1:	mov    0x8(%ebp),%edx
    82d4:	call   82d9 <cluReadSphere+0xd>
    82d9:	pop    %ebx
    82da:	add    $0x160b,%ebx
    82e0:	xor    %eax,%eax
    82e2:	test   %edx,%edx
    82e4:	je     8302 <cluReadSphere+0x36>
    82e6:	push   0xc(%ebp)
    82e9:	push   $0x1
    82eb:	push   $0x10
    82ed:	push   %edx
    82ee:	call   2cdc <fread@plt>
    82f3:	shl    $0x4,%eax
    82f6:	add    $0x10,%esp
    82f9:	cmp    $0xf,%eax
    82fc:	seta   %al
    82ff:	movzbl %al,%eax
    8302:	mov    -0x4(%ebp),%ebx
    8305:	leave
    8306:	ret
    8307:	nop

00008308 <cluReadCone>:
    8308:	push   %ebp
    8309:	mov    %esp,%ebp
    830b:	push   %ebx
    830c:	push   %eax
    830d:	mov    0x8(%ebp),%edx
    8310:	call   8315 <cluReadCone+0xd>
    8315:	pop    %ebx
    8316:	add    $0x15cf,%ebx
    831c:	xor    %eax,%eax
    831e:	test   %edx,%edx
    8320:	je     8346 <cluReadCone+0x3e>
    8322:	push   0xc(%ebp)
    8325:	push   $0x1
    8327:	push   $0x1c
    8329:	push   %edx
    832a:	call   2cdc <fread@plt>
    832f:	lea    0x0(,%eax,8),%edx
    8336:	sub    %eax,%edx
    8338:	shl    $0x2,%edx
    833b:	xor    %eax,%eax
    833d:	add    $0x10,%esp
    8340:	cmp    $0x1b,%edx
    8343:	seta   %al
    8346:	mov    -0x4(%ebp),%ebx
    8349:	leave
    834a:	ret
    834b:	nop

0000834c <cluReadRay>:
    834c:	push   %ebp
    834d:	mov    %esp,%ebp
    834f:	push   %ebx
    8350:	push   %eax
    8351:	mov    0x8(%ebp),%edx
    8354:	call   8359 <cluReadRay+0xd>
    8359:	pop    %ebx
    835a:	add    $0x158b,%ebx
    8360:	xor    %eax,%eax
    8362:	test   %edx,%edx
    8364:	je     8385 <cluReadRay+0x39>
    8366:	push   0xc(%ebp)
    8369:	push   $0x1
    836b:	push   $0x18
    836d:	push   %edx
    836e:	call   2cdc <fread@plt>
    8373:	lea    (%eax,%eax,2),%edx
    8376:	shl    $0x3,%edx
    8379:	add    $0x10,%esp
    837c:	cmp    $0x17,%edx
    837f:	seta   %al
    8382:	movzbl %al,%eax
    8385:	mov    -0x4(%ebp),%ebx
    8388:	leave
    8389:	ret
    838a:	mov    %esi,%esi

0000838c <cluReadAlignedBox>:
    838c:	push   %ebp
    838d:	mov    %esp,%ebp
    838f:	push   %ebx
    8390:	push   %eax
    8391:	mov    0x8(%ebp),%edx
    8394:	call   8399 <cluReadAlignedBox+0xd>
    8399:	pop    %ebx
    839a:	add    $0x154b,%ebx
    83a0:	xor    %eax,%eax
    83a2:	test   %edx,%edx
    83a4:	je     83c5 <cluReadAlignedBox+0x39>
    83a6:	push   0xc(%ebp)
    83a9:	push   $0x1
    83ab:	push   $0x18
    83ad:	push   %edx
    83ae:	call   2cdc <fread@plt>
    83b3:	lea    (%eax,%eax,2),%edx
    83b6:	shl    $0x3,%edx
    83b9:	add    $0x10,%esp
    83bc:	cmp    $0x17,%edx
    83bf:	seta   %al
    83c2:	movzbl %al,%eax
    83c5:	mov    -0x4(%ebp),%ebx
    83c8:	leave
    83c9:	ret
    83ca:	nop
    83cb:	nop

000083cc <cluWriteQuaternion>:
    83cc:	push   %ebp
    83cd:	mov    %esp,%ebp
    83cf:	push   %ebx
    83d0:	push   %eax
    83d1:	mov    0x8(%ebp),%edx
    83d4:	call   83d9 <cluWriteQuaternion+0xd>
    83d9:	pop    %ebx
    83da:	add    $0x150b,%ebx
    83e0:	xor    %eax,%eax
    83e2:	test   %edx,%edx
    83e4:	je     8402 <cluWriteQuaternion+0x36>
    83e6:	push   0xc(%ebp)
    83e9:	push   $0x1
    83eb:	push   $0x10
    83ed:	push   %edx
    83ee:	call   2fbc <fwrite@plt>
    83f3:	shl    $0x4,%eax
    83f6:	add    $0x10,%esp
    83f9:	cmp    $0xf,%eax
    83fc:	seta   %al
    83ff:	movzbl %al,%eax
    8402:	mov    -0x4(%ebp),%ebx
    8405:	leave
    8406:	ret
    8407:	nop

00008408 <cluWritePlane>:
    8408:	push   %ebp
    8409:	mov    %esp,%ebp
    840b:	push   %ebx
    840c:	push   %edx
    840d:	mov    0x8(%ebp),%edx
    8410:	call   8415 <cluWritePlane+0xd>
    8415:	pop    %ebx
    8416:	add    $0x14cf,%ebx
    841c:	xor    %eax,%eax
    841e:	test   %edx,%edx
    8420:	je     843e <cluWritePlane+0x36>
    8422:	push   0xc(%ebp)
    8425:	push   $0x1
    8427:	push   $0x10
    8429:	push   %edx
    842a:	call   2fbc <fwrite@plt>
    842f:	shl    $0x4,%eax
    8432:	add    $0x10,%esp
    8435:	cmp    $0xf,%eax
    8438:	seta   %al
    843b:	movzbl %al,%eax
    843e:	mov    -0x4(%ebp),%ebx
    8441:	leave
    8442:	ret
    8443:	nop

00008444 <cluWriteSphere>:
    8444:	push   %ebp
    8445:	mov    %esp,%ebp
    8447:	push   %ebx
    8448:	push   %ecx
    8449:	mov    0x8(%ebp),%edx
    844c:	call   8451 <cluWriteSphere+0xd>
    8451:	pop    %ebx
    8452:	add    $0x1493,%ebx
    8458:	xor    %eax,%eax
    845a:	test   %edx,%edx
    845c:	je     847a <cluWriteSphere+0x36>
    845e:	push   0xc(%ebp)
    8461:	push   $0x1
    8463:	push   $0x10
    8465:	push   %edx
    8466:	call   2fbc <fwrite@plt>
    846b:	shl    $0x4,%eax
    846e:	add    $0x10,%esp
    8471:	cmp    $0xf,%eax
    8474:	seta   %al
    8477:	movzbl %al,%eax
    847a:	mov    -0x4(%ebp),%ebx
    847d:	leave
    847e:	ret
    847f:	nop

00008480 <cluWriteCone>:
    8480:	push   %ebp
    8481:	mov    %esp,%ebp
    8483:	push   %ebx
    8484:	push   %eax
    8485:	mov    0x8(%ebp),%edx
    8488:	call   848d <cluWriteCone+0xd>
    848d:	pop    %ebx
    848e:	add    $0x1457,%ebx
    8494:	xor    %eax,%eax
    8496:	test   %edx,%edx
    8498:	je     84be <cluWriteCone+0x3e>
    849a:	push   0xc(%ebp)
    849d:	push   $0x1
    849f:	push   $0x1c
    84a1:	push   %edx
    84a2:	call   2fbc <fwrite@plt>
    84a7:	lea    0x0(,%eax,8),%edx
    84ae:	sub    %eax,%edx
    84b0:	shl    $0x2,%edx
    84b3:	xor    %eax,%eax
    84b5:	add    $0x10,%esp
    84b8:	cmp    $0x1b,%edx
    84bb:	seta   %al
    84be:	mov    -0x4(%ebp),%ebx
    84c1:	leave
    84c2:	ret
    84c3:	nop

000084c4 <cluWriteRay>:
    84c4:	push   %ebp
    84c5:	mov    %esp,%ebp
    84c7:	push   %ebx
    84c8:	push   %eax
    84c9:	mov    0x8(%ebp),%edx
    84cc:	call   84d1 <cluWriteRay+0xd>
    84d1:	pop    %ebx
    84d2:	add    $0x1413,%ebx
    84d8:	xor    %eax,%eax
    84da:	test   %edx,%edx
    84dc:	je     84fd <cluWriteRay+0x39>
    84de:	push   0xc(%ebp)
    84e1:	push   $0x1
    84e3:	push   $0x18
    84e5:	push   %edx
    84e6:	call   2fbc <fwrite@plt>
    84eb:	lea    (%eax,%eax,2),%edx
    84ee:	shl    $0x3,%edx
    84f1:	add    $0x10,%esp
    84f4:	cmp    $0x17,%edx
    84f7:	seta   %al
    84fa:	movzbl %al,%eax
    84fd:	mov    -0x4(%ebp),%ebx
    8500:	leave
    8501:	ret
    8502:	mov    %esi,%esi

00008504 <cluWriteAlignedBox>:
    8504:	push   %ebp
    8505:	mov    %esp,%ebp
    8507:	push   %ebx
    8508:	push   %eax
    8509:	mov    0x8(%ebp),%edx
    850c:	call   8511 <cluWriteAlignedBox+0xd>
    8511:	pop    %ebx
    8512:	add    $0x13d3,%ebx
    8518:	xor    %eax,%eax
    851a:	test   %edx,%edx
    851c:	je     853d <cluWriteAlignedBox+0x39>
    851e:	push   0xc(%ebp)
    8521:	push   $0x1
    8523:	push   $0x18
    8525:	push   %edx
    8526:	call   2fbc <fwrite@plt>
    852b:	lea    (%eax,%eax,2),%edx
    852e:	shl    $0x3,%edx
    8531:	add    $0x10,%esp
    8534:	cmp    $0x17,%edx
    8537:	seta   %al
    853a:	movzbl %al,%eax
    853d:	mov    -0x4(%ebp),%ebx
    8540:	leave
    8541:	ret
    8542:	nop
    8543:	nop

00008544 <cluRenderMesh>:
    8544:	push   %ebp
    8545:	mov    %esp,%ebp
    8547:	push   %ebx
    8548:	sub    $0x10,%esp
    854b:	call   8550 <cluRenderMesh+0xc>
    8550:	pop    %ebx
    8551:	add    $0x1394,%ebx
    8557:	push   $0x2000
    855c:	call   2dcc <glPushAttrib@plt>
    8561:	movl   $0x110,(%esp)
    8568:	call   2a1c <clIsEnabled@plt>
    856d:	movl   $0x460,(%esp)
    8574:	call   2a1c <clIsEnabled@plt>
    8579:	pop    %eax
    857a:	push   0x8(%ebp)
    857d:	call   2acc <clRenderMesh@plt>
    8582:	call   2aac <glPopAttrib@plt>
    8587:	mov    -0x4(%ebp),%ebx
    858a:	leave
    858b:	ret

0000858c <cluRenderModel>:
    858c:	push   %ebp
    858d:	mov    %esp,%ebp
    858f:	push   %edi
    8590:	push   %esi
    8591:	push   %ebx
    8592:	sub    $0xc,%esp
    8595:	mov    0x8(%ebp),%edi
    8598:	mov    0x4(%edi),%edx
    859b:	call   85a0 <cluRenderModel+0x14>
    85a0:	pop    %ebx
    85a1:	add    $0x1344,%ebx
    85a7:	xor    %esi,%esi
    85a9:	test   %edx,%edx
    85ab:	jne    85b8 <cluRenderModel+0x2c>
    85ad:	lea    -0xc(%ebp),%esp
    85b0:	pop    %ebx
    85b1:	pop    %esi
    85b2:	pop    %edi
    85b3:	leave
    85b4:	ret
    85b5:	lea    0x0(%esi),%esi
    85b8:	sub    $0xc,%esp
    85bb:	mov    0x8(%edi),%eax
    85be:	push   (%eax,%esi,4)
    85c1:	inc    %esi
    85c2:	call   2c8c <cluRenderMesh@plt>
    85c7:	add    $0x10,%esp
    85ca:	cmp    %esi,0x4(%edi)
    85cd:	jbe    85ad <cluRenderModel+0x21>
    85cf:	sub    $0xc,%esp
    85d2:	mov    0x8(%edi),%eax
    85d5:	push   (%eax,%esi,4)
    85d8:	inc    %esi
    85d9:	call   2c8c <cluRenderMesh@plt>
    85de:	add    $0x10,%esp
    85e1:	cmp    %esi,0x4(%edi)
    85e4:	ja     85b8 <cluRenderModel+0x2c>
    85e6:	jmp    85ad <cluRenderModel+0x21>

000085e8 <__do_global_ctors_aux>:
    85e8:	push   %ebp
    85e9:	mov    %esp,%ebp
    85eb:	push   %esi
    85ec:	push   %ebx
    85ed:	call   85f2 <__do_global_ctors_aux+0xa>
    85f2:	pop    %ebx
    85f3:	add    $0x12f2,%ebx
    85f9:	lea    -0xdc(%ebx),%eax
    85ff:	lea    -0x4(%eax),%esi
    8602:	mov    -0x4(%eax),%eax
    8605:	jmp    860f <__do_global_ctors_aux+0x27>
    8607:	nop
    8608:	sub    $0x4,%esi
    860b:	call   *%eax
    860d:	mov    (%esi),%eax
    860f:	cmp    $0xffffffff,%eax
    8612:	jne    8608 <__do_global_ctors_aux+0x20>
    8614:	pop    %ebx
    8615:	pop    %esi
    8616:	leave
    8617:	ret

Disassembly of section .fini:

00008618 <_fini>:
    8618:	push   %ebp
    8619:	mov    %esp,%ebp
    861b:	push   %ebx
    861c:	call   8621 <_fini+0x9>
    8621:	pop    %ebx
    8622:	add    $0x12c3,%ebx
    8628:	push   %eax
    8629:	call   3060 <__do_global_dtors_aux>
    862e:	pop    %ecx
    862f:	pop    %ebx
    8630:	leave
    8631:	ret
