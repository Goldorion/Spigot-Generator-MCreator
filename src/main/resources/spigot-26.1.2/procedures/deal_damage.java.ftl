if (${input$entity} instanceof _livingEntity) {
    _livingEntity.damage(${opt.toDouble(input$amount)}, ${input$damagesource});
}