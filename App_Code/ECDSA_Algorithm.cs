using System;
using System.Collections.Generic;
using System.Linq;
using System.Web;
using Nethereum.Hex.HexConvertors.Extensions;
using Nethereum.Hex.HexTypes;
using Nethereum.Signer;
using System.Text;
using Nethereum.Util;
using System.Runtime;
using Nethereum.Signer.Crypto;
using Base58Check;

using System.Numerics;


/// <summary>
/// Summary description for ECDSA_Algorithm
/// </summary>
public class ECDSA_Algorithm
{

    // Method to generate Ethereum Key pair (Private and Public Keys)
    public string[] GenerateKeyPair()
    {
        // Generate private key
        var privKey = EthECKey.GenerateKey();

        // Get the uncompressed public key (65 bytes with 0x04 prefix)
        byte[] pubKey = privKey.GetPubKey();  // Uncompressed public key (with the 0x04 prefix)

        // Convert private key to hex format by calling ToHex() on the byte array
        string privateKey = privKey.GetPrivateKeyAsBytes().ToHex();  // Use GetPrivateKeyAsBytes() to get the private key as a byte array

        // Convert public key to hex format and remove the '0x' prefix
        string publicKey = pubKey.ToHex().Substring(2);  // Remove the 0x prefix

        // Return the private key and public key as a string array
        return new string[] { privateKey, publicKey };
    }

    // Method to generate the Ethereum signature
    public string GenerateSignature(string privateKey, string message)
    {
        // Create an EthECKey from the private key
        var privKey = new EthECKey(privateKey);

        // Convert message to bytes and hash it using Keccak256
        byte[] msgBytes = Encoding.UTF8.GetBytes(message);
        byte[] msgHash = new Sha3Keccack().CalculateHash(msgBytes);

        // Sign the hash using the private key and calculate the V, R, S components of the signature
        var signature = privKey.SignAndCalculateV(msgHash);

        // V is the recovery id, Ethereum expects it to be 27 or 28. We adjust it to the correct format.
        byte v = (byte)(signature.V[0] - 27);  // Subtract 27 from the recovery id (0 or 1)

        // Convert R and S to hex
        string r = signature.R.ToHex();  // 64 chars (R)
        string s = signature.S.ToHex();  // 64 chars (S)

        // Return the signature in the form of V + R + S (Hex strings)
        return v.ToString("X2") + r + s;
    }

    // Method to verify the Ethereum signature
    public bool VerifySignature(string publicKey, string message, string signature)
    {
        // Ensure the signature is the correct length (130 characters: 2 for V, 64 for R, 64 for S)
        if (signature.Length != 130)
        {
            throw new ArgumentException("Invalid signature length.");
        }

        // Convert the message to bytes and hash it using Keccak256
        byte[] msgBytes = Encoding.UTF8.GetBytes(message);
        byte[] msgHash = new Sha3Keccack().CalculateHash(msgBytes);

        // Parse the signature into V, R, and S components
        byte v = (byte)(Convert.ToInt32(signature.Substring(0, 2), 16) + 27);  // Restore V to 27 or 28
        string r = signature.Substring(2, 64);  // R part (64 characters)
        string s = signature.Substring(66, 64); // S part (64 characters)

        // Convert R and S to byte arrays
        byte[] rBytes = r.HexToByteArray();
        byte[] sBytes = s.HexToByteArray();

        // Create the Ethereum signature object
        var ethSignature = EthECDSASignatureFactory.FromComponents(rBytes, sBytes, v);

        // Recover the public key from the hash and signature
        var recoveredPubKey = EthECKey.RecoverFromSignature(ethSignature, msgHash);

        // Get the public key in hexadecimal format
        string recoveredPublicKey = recoveredPubKey.GetPubKey().ToHex().Substring(2);  // Remove the 0x prefix

        // Compare the recovered public key with the provided public key
        return recoveredPublicKey.Equals(publicKey, StringComparison.OrdinalIgnoreCase);
    }
}
     
