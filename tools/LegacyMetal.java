// Regenerate with java tools/LegacyMetal.java from the project root.
import java.awt.image.BufferedImage;
import java.io.File;
import javax.imageio.*;
import java.util.Random;
import static java.lang.Math.*;

class LegacyMetal {
    static final int W=750,H=1020;
    static double bell(double x){return exp(-x*x);}
    static double cloud(double x,double y,double w,double h){
        return bell(x/w)*bell(y/h);
    }
    static int rgb(double v){return (int)max(0,min(255,v+.5));}
    static int mix(int a,int b,double v){
        v=min(1,max(0,v));
        int result=0;
        for(int s=0;s<=16;s+=8)
            result|=rgb(((a>>s)&255)*(1-v)+((b>>s)&255)*v)<<s;
        return result;
    }
    static int light(int color,double v){
        return rgb((color>>16)+v)<<16|rgb((color>>8&255)+v)<<8|rgb((color&255)+v);
    }
    // Signed hairline ridges, with broad hollows and a narrow polished lip.
    static double ridge(double d){
        return 27*bell((d-.007)/.006)-31*bell((d+.004)/.008)
              +12*bell((d-.022)/.022)-10*bell((d+.028)/.022);
    }
    static double vein(double u,double v){
        double q=u+.037*sin(8*v+sin(13*v))+.085*sin(4*v+u*4);
        double r=ridge(q-.34)+ridge(q+.41)+ridge(q-.04)*.38;
        for(double k:new double[]{-.47,.28,.52}){
            double a=v+k;
            double d=q-k-.063*sin(7*a);
            double t=.058*bell(a/.26);
            r+=(ridge(d-t)+.64* ridge(d+t))*bell(a/.35);
        }
        return r;
    }
    public static void main(String[] args)throws Exception{
        var rand=new Random(161);
        var preview=new BufferedImage(750,340,BufferedImage.TYPE_INT_RGB);
        int tier=0;
        for(String name:new String[]{"bronze","silver","gold"}){
            var img=new BufferedImage(W,H,BufferedImage.TYPE_INT_RGB);
            for(int i=0;i<W;i++){
                double brush=0;
                for(int j=0;j<H;j++){
                    double x=i/(double)W-.5,y=j/(double)H-.5;
                    double u=x*.75+y,v=x*.75-y;
                    double noise=rand.nextGaussian();
                    int c;
                    if(tier==0){
                        c=mix(0x20252c,0x91909d,cloud(x+.55,y+.46,.68,.49));
                        c=mix(c,0x10b9e5,cloud(u+.21,v+.12,.19,.55));
                        c=mix(c,0xef523c,cloud(u-.155,v-.11,.24,.52));
                        c=mix(c,0xffb37a,.87*cloud(u-.023,v+.29,.095,.44));
                        c=mix(c,0xfff7e4,.96*cloud(u+.035,v+.04,.13,.33));
                        c=light(c,noise*12);
                    }else if(tier==1){
                        brush=brush*.92+rand.nextGaussian()*3.7;
                        c=mix(0x56565d,0xd7c6bb,.52+.23*sin(8*u+.6)+.18*sin(9*v+1)+.16*x);
                        c=mix(c,0xe4efff,.36*cloud(x+.38,y+.25,.38,.5));
                        c=light(c,brush+noise*5+3*sin(2*i));
                    }else{
                        c=mix(0xbb731a,0xffed9c,.53+.29*cos(7*u)+.18*sin(8*v));
                        c=light(c,vein(u,v)*.72+noise*3.6);
                    }
                    img.setRGB(i,j,c);
                    if(i%3==0 && j%3==0)preview.setRGB(tier*250+i/3,j/3,c);
                }
            }
            var writer=ImageIO.getImageWritersByFormatName("jpeg").next();
            var params=writer.getDefaultWriteParam();
            params.setCompressionMode(ImageWriteParam.MODE_EXPLICIT);
            params.setCompressionQuality(.95f);
            try(var stream=ImageIO.createImageOutputStream(new File("app/assets/legacy-"+name+".jpg"))){
                writer.setOutput(stream);
                writer.write(null,new IIOImage(img,null,null),params);
            } finally { writer.dispose(); }
            tier++;
        }
        ImageIO.write(preview,"png",new File("/tmp/metal-preview.png"));
    }
}
