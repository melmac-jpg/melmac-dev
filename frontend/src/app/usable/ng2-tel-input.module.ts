import { NgModule, Directive, ElementRef, EventEmitter, HostListener, Input, OnInit, Output } from '@angular/core';

declare var window: any;

@Directive({
  selector: '[ng2TelInput]',
})
export class Ng2TelInputDirective implements OnInit {
  @Input('ng2TelInputOptions') ng2TelInputOptions: any;
  @Output('intlTelInputObject') intlTelInputObject: EventEmitter<any> = new EventEmitter();
  @Output('countryChange') countryChange: EventEmitter<any> = new EventEmitter();

  ngTelInput: any;

  constructor(private el: ElementRef) {}

  ngOnInit() {
    if (window.intlTelInput) {
      this.ngTelInput = window.intlTelInput(this.el.nativeElement, this.ng2TelInputOptions);
      this.intlTelInputObject.emit(this.ngTelInput);
      this.el.nativeElement.addEventListener('countrychange', () => {
        this.countryChange.emit(this.ngTelInput.getSelectedCountryData());
      });
    } else {
        console.warn('intlTelInput not found on window object.');
    }
  }
}

@NgModule({
  declarations: [Ng2TelInputDirective],
  exports: [Ng2TelInputDirective]
})
export class Ng2TelInputModule {
  static forRoot() {
    return {
      ngModule: Ng2TelInputModule,
      providers: []
    };
  }
}
