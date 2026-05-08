import { NgModule } from '@angular/core';
import { CommonModule } from '@angular/common';
import { FormsModule } from '@angular/forms';
import { NbButtonModule, NbCardModule, NbCheckboxModule, NbFormFieldModule, NbIconModule, NbInputModule, NbTooltipModule, } from '@nebular/theme';
import { Ng2TelInputModule } from 'ng2-tel-input';
import { InputShareDocumentComponent } from './components/input-share-document/input-share-document.component';
import { NbEvaIconsModule } from '@nebular/eva-icons';
import { ThemeModule } from '../@theme/theme.module';
import { DialogMassiveComponent } from './components/dialog-massive/dialog-massive.component';
import { Angular2SmartTableModule } from 'angular2-smart-table';



@NgModule({
  imports: [
    CommonModule,
    ThemeModule,
    FormsModule,
    NbInputModule,
    NbCheckboxModule,
    NbFormFieldModule,
    NbCardModule,
    Ng2TelInputModule,
    NbIconModule,
    NbEvaIconsModule,
    NbTooltipModule,
    NbButtonModule,
    Angular2SmartTableModule
  ],
  declarations: [
    InputShareDocumentComponent,
    DialogMassiveComponent
  ],
  exports: [
    InputShareDocumentComponent
  ]
})
export class SharedModule { }
