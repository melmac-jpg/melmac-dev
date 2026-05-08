import { Component, ElementRef, Input, Output, EventEmitter, ViewChild, AfterViewInit, NgModule } from '@angular/core';
import SignaturePad from 'signature_pad';

@Component({
  selector: 'signature-pad',
  template: '<canvas #canvas></canvas>',
  styles: ['canvas { width: 100%; height: 100%; touch-action: none; }']
})
export class SignaturePadComponent implements AfterViewInit {
  @ViewChild('canvas', { static: true }) canvas: ElementRef;
  @Input() options: any;
  @Output() onBeginEvent = new EventEmitter<any>();
  @Output() onEndEvent = new EventEmitter<any>();

  public signaturePad: any;

  ngAfterViewInit() {
    this.signaturePad = new SignaturePad(this.canvas.nativeElement, this.options);
    this.signaturePad.addEventListener("beginStroke", () => {
      this.onBeginEvent.emit();
    });
    this.signaturePad.addEventListener("endStroke", () => {
      this.onEndEvent.emit();
    });
  }

  fromDataURL(url: string) { this.signaturePad.fromDataURL(url); }
  toDataURL(type?: string, encoderOptions?: number) { return this.signaturePad.toDataURL(type, encoderOptions); }
  clear() { this.signaturePad.clear(); }
  isEmpty() { return this.signaturePad.isEmpty(); }
  off() { this.signaturePad.off(); }
  on() { this.signaturePad.on(); }
  set(option: string, value: any) { (this.signaturePad as any)[option] = value; }
}

@NgModule({
  declarations: [SignaturePadComponent],
  exports: [SignaturePadComponent]
})
export class SignaturePadModule { }
