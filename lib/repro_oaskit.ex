defmodule ReproOaskit do
  def repro() do
    {operations, _jsv_root} = Oaskit.build_spec!(ReproOaskit.ExternalApiSpec)
    operation_id = "showPetById"
    custom_property = "x-custom-attribute"

    operation = Map.fetch!(operations, operation_id)

    dbg(operation)

    {:ok} = Map.fetch(operation, custom_property)
  end
end
