declare module 'dom-to-image' {
  export interface DomToImageOptions {
    bgcolor?: string;
    cacheBust?: boolean;
    copyDefaultStyles?: boolean;
    filter?: (node: Node) => boolean;
    height?: number;
    imagePlaceholder?: string;
    quality?: number;
    style?: Partial<CSSStyleDeclaration>;
    width?: number;
  }

  interface DomToImage {
    toBlob(node: unknown, options?: DomToImageOptions): Promise<Blob>;
    toJpeg(node: unknown, options?: DomToImageOptions): Promise<string>;
    toPixelData(node: unknown, options?: DomToImageOptions): Promise<Uint8Array>;
    toPng(node: unknown, options?: DomToImageOptions): Promise<string>;
    toSvg(node: unknown, options?: DomToImageOptions): Promise<string>;
  }

  const domtoimage: DomToImage;
  export default domtoimage;
}
