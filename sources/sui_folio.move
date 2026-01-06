/*
/// Module: sui_folio
module sui_folio::sui_folio;
*/

// For Move coding conventions, see
// https://docs.sui.io/concepts/sui-move-concepts/conventions

module sui_folio::folio {

    use sui::object::{UID};
    use sui::tx_context::{TxContext};

    /// Simple on-chain folio object
    public struct Folio has key {
        id: UID,
        name: vector<u8>,
        bio: vector<u8>,
    }

    /// Create a new Folio object
    public entry fun create_folio(
        name: vector<u8>,
        bio: vector<u8>,
        ctx: &mut TxContext
    ) {
        let folio = Folio {
            id: object::new(ctx),
            name,
            bio,
        };

        // Object is automatically published when returned
        transfer::share_object(folio);
    }
}

