import "@azure-tools/typespec-azure-core";
import "@azure-tools/typespec-azure-resource-manager";
import "@typespec/openapi";
import "@typespec/rest";
import "./models.tsp";
import "./StorageMover.tsp";

using TypeSpec.Rest;
using Azure.ResourceManager;
using TypeSpec.Http;
using TypeSpec.OpenAPI;

namespace Microsoft.StorageMover;

@parentResource(StorageMover)
/** The Connection resource. */
model Connection is Azure.ResourceManager.ProxyResource<ConnectionProperties, false> {
  ...ResourceNameParameter<
    Resource = Connection,
    KeyName = "connectionName",
    SegmentName = "connections",
    NamePattern = ""
  >;
}


@armResourceOperations
interface Connections {
   /**
   * Creates or updates a Connection resource.
   */
  #suppress "@azure-tools/typespec-azure-resource-manager/arm-put-operation-response-codes" "FIXME: Update justification, follow aka.ms/tsp/conversion-fix for details"
  createOrUpdate is ArmResourceCreateOrReplaceSync<
    Connection,
    Response = ArmResourceUpdatedResponse<Connection>
  >;

  /**
   * Gets a Connection resource.
   */
  get is ArmResourceRead<Connection>;

  /**
   * Lists all Connections in a Storage Mover.
   */
  list is ArmResourceListByParent<Connection, Response = ArmResponse<ConnectionList>>;

    /**
    * Updates a Connection resource.
    */
    @patch(#{ implicitOptionality: false })
    update is ArmCustomPatchSync<Connection, PatchModel = ConnectionUpdateParameters>;

  /**
   * Deletes a Connection resource.
   * Returns 409 if there are active jobs using this connection.
   */
  #suppress "@azure-tools/typespec-azure-resource-manager/arm-delete-operation-response-codes" "FIXME: Update justification, follow aka.ms/tsp/conversion-fix for details"
  delete is ArmResourceDeleteWithoutOkAsync<
    Connection,
    Response = ArmDeletedResponse | ArmConflictResponse
  >;
}

/** 409 Conflict response for active jobs using the connection. */
model ArmConflictResponse {
  /** Error details. */
  error: ArmConflictError;
}

/** Error details for 409 response. */
model ArmConflictError {
    /** Error code. */
  code: "ResourceInUse";
  /** Error message. */
  message: string;

}

