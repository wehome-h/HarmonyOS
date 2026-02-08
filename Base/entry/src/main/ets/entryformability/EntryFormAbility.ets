import { formBindingData, FormExtensionAbility, formInfo, formProvider } from '@kit.FormKit';
import { Want } from '@kit.AbilityKit';
import { subscriberClass } from '../utils/subscriberClass'

export default class EntryFormAbility extends FormExtensionAbility {
  onAddForm(want: Want) {
    // Called to return a FormBindingData object.
    const formData = '';
    const formId: string = want.parameters![formInfo.FormParam.IDENTITY_KEY] as string
    subscriberClass.subscribe('cardUpdate', (event) => {
      switch (event) {
        case 'time':
          formProvider.updateForm(formId, formBindingData.createFormBindingData({
            time: Date.now()
          }))
      }
    })
    return formBindingData.createFormBindingData(formData);
  }

  onCastToNormalForm(formId: string) {
    // Called when the form provider is notified that a temporary form is successfully
    // converted to a normal form.
  }

  onUpdateForm(formId: string) {
    // Called to notify the form provider to update a specified form.
  }

  onFormEvent(formId: string, message: string) {
    // Called when a specified message event defined by the form provider is triggered.
    subscriberClass.publish('appUpdate', Date.now().toString())
  }

  onRemoveForm(formId: string) {
    // Called to notify the form provider that a specified form has been destroyed.
  }

  onAcquireFormState(want: Want) {
    // Called to return a {@link FormState} object.
    return formInfo.FormState.READY;
  }
}