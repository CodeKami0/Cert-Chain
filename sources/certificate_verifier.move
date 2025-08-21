module 0x40a2252431edcfa7375a82da9f924a918a9f430da790f1b0db38556d5e17cd39::certificate_verifier {
    use aptos_std::string;
    use aptos_std::debug;
    use aptos_framework::signer;
    use aptos_std::vector;

    /// Certificate structure
    struct Certificate has key, store {
        id: u64,
        recipient: string::String,
        issuer: string::String,
        pdf_hash: vector<u8>
    }

    /// Store all certificates in a collection
    struct CertificateCollection has key {
        certificates: vector<Certificate>
    }

    /// Counter to assign IDs
    struct CertificatesCounter has key {
        count: u64
    }

    /// Initialize counter and collection for first deployment
    public entry fun init(account: &signer) {
        move_to(account, CertificatesCounter { count: 0 });
        move_to(account, CertificateCollection { certificates: vector::empty<Certificate>() });
    }

    /// Issue a certificate (only the deployer/account can issue)
    public entry fun issue_certificate(
        account: &signer,
        recipient: string::String,
        issuer: string::String,
        pdf_hash: vector<u8>
    ) acquires CertificatesCounter, CertificateCollection {
        // Update counter
        let counter_ref = borrow_global_mut<CertificatesCounter>(signer::address_of(account));
        let cert_id = counter_ref.count;

        // Create certificate
        let cert = Certificate {
            id: cert_id,
            recipient,
            issuer,
            pdf_hash
        };

        // Add to collection
        let collection_ref = borrow_global_mut<CertificateCollection>(signer::address_of(account));
        vector::push_back(&mut collection_ref.certificates, cert);

        // Increment counter
        counter_ref.count = cert_id + 1;

        debug::print(&string::utf8(b"Certificate issued successfully!"));
    }

    /// Verify certificate by issuer address and cert ID.
    /// Returns `true` if a certificate with the given `cert_id` exists in the
    /// collection owned by `issuer_addr`.
    public fun verify_certificate(issuer_addr: address, cert_id: u64): bool acquires CertificateCollection {
        // If the issuer hasn't published a collection, this will abort.
        if (!exists<CertificateCollection>(issuer_addr)) {
            return false;
        };

        let collection_ref = borrow_global<CertificateCollection>(issuer_addr);
        let certificates = &collection_ref.certificates;
        let length = vector::length(certificates);

        verify_certificate_helper(certificates, cert_id, 0, length)
    }

    /// Helper function to recursively check certificates
    fun verify_certificate_helper(
        certificates: &vector<Certificate>,
        cert_id: u64,
        index: u64,
        length: u64
    ): bool {
        if (index >= length) {
            return false
        };
        
        let cert = vector::borrow(certificates, index);
        if (cert.id == cert_id) {
            return true
        };
        
        verify_certificate_helper(certificates, cert_id, index + 1, length)
    }
}
