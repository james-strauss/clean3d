#include <stdio.h>
#include "clio.h"
#include "cl.h"
static void dumpmat(CLmaterial*m){
  printf("mat face=%u amb=%.6g,%.6g,%.6g,%.6g dif=%.6g,%.6g,%.6g,%.6g spec=%.6g,%.6g,%.6g,%.6g shin=%.6g\n",
    m->face,m->ambient.r,m->ambient.g,m->ambient.b,m->ambient.a,
    m->diffuse.r,m->diffuse.g,m->diffuse.b,m->diffuse.a,
    m->specular.r,m->specular.g,m->specular.b,m->specular.a,m->shininess);
}
int main(int argc,char**argv){
  if(argc>2)clioEnable(1);
#ifdef PLY_PROBE
  CLIOModel*m = clio_load_PLY(argv[1]);
#else
  CLIOModel*m = clio_load_OBJ(argv[1]);
#endif
  if(!m){printf("NULL model\n");return 0;}
  printf("tp=%s\n",m->texture_path?m->texture_path:"(null)");
  printf("nv=%u nm=%u nmat=%u ntex=%u nmti=%u\n",m->num_vertices,m->num_meshes,m->num_materials,m->num_textures,0u);
  for(unsigned i=0;i<m->num_vertices;i++){CLvertex*v=&m->vertices[i];printf("v%u %.7g %.7g %.7g\n",i,v->x,v->y,v->z);}
  for(unsigned i=0;i<m->num_meshes;i++){
    CLIOMesh*ms=m->meshes[i];
    printf("mesh%u: mat=%u tex=%u textured=%u nv=%u nc=%u ntc=%u\n",i,ms->material_index,ms->texture_index,ms->textured,ms->num_vertices,ms->num_colours,ms->num_texcoords);
    for(unsigned j=0;j<ms->num_vertices;j++)printf(" mv%u=%u\n",j,ms->vertices[j]);
    CLprimitiveSet*ps=ms->primitiveset;
    printf(" ps: mode=%u ni=%u\n",ps->mode,ps->num_indices);
    for(unsigned j=0;j<ps->num_indices;j++)printf(" idx%u=%u\n",j,ps->indices[j]);
  }
  for(unsigned i=0;i<m->num_materials;i++){printf("matname%u=!%s!mti=%u\n",i,m->material_names[i],m->material_texture_indices[i]);dumpmat(m->materials[i]);}
  
  return 0;
}
