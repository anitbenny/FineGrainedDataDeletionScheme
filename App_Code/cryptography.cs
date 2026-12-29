using System;
using System.Collections.Generic;
using System.IO;
using System.Linq;
using System.Security.Cryptography;
using System.Text;
using System.Web;

/// <summary>
/// Summary description for cryptography
/// </summary>
public class cryptography
{
    public string encrypt(string encryptString, string pass)
    {



        string EncryptionKey = pass;

        byte[] clearBytes = Encoding.Unicode.GetBytes(encryptString);
        using (Aes encryptor = Aes.Create())
        {
            Rfc2898DeriveBytes pdb = new Rfc2898DeriveBytes(EncryptionKey, new byte[] {  
            0x49, 0x76, 0x61, 0x6e, 0x20, 0x4d, 0x65, 0x64, 0x76, 0x65, 0x64, 0x65, 0x76  
        });
            encryptor.Key = pdb.GetBytes(32);
            encryptor.IV = pdb.GetBytes(16);
            using (MemoryStream ms = new MemoryStream())
            {
                using (CryptoStream cs = new CryptoStream(ms, encryptor.CreateEncryptor(), CryptoStreamMode.Write))
                {
                    cs.Write(clearBytes, 0, clearBytes.Length);
                    cs.Close();
                }
                encryptString = Convert.ToBase64String(ms.ToArray());
            }
        }
        return encryptString;
    }

    public string Decrypt(string cipherText, string key)
    {
        string EncryptionKey = key;
        cipherText = cipherText.Replace(" ", "+");
        byte[] cipherBytes = Convert.FromBase64String(cipherText);
        using (Aes encryptor = Aes.Create())
        {
            Rfc2898DeriveBytes pdb = new Rfc2898DeriveBytes(EncryptionKey, new byte[] {  
            0x49, 0x76, 0x61, 0x6e, 0x20, 0x4d, 0x65, 0x64, 0x76, 0x65, 0x64, 0x65, 0x76  
        });
            encryptor.Key = pdb.GetBytes(32);
            encryptor.IV = pdb.GetBytes(16);
            using (MemoryStream ms = new MemoryStream())
            {
                using (CryptoStream cs = new CryptoStream(ms, encryptor.CreateDecryptor(), CryptoStreamMode.Write))
                {
                    cs.Write(cipherBytes, 0, cipherBytes.Length);
                    cs.Close();
                }
                cipherText = Encoding.Unicode.GetString(ms.ToArray());
            }
        }
        return cipherText;
    }
    public string GetHashCode_multimedia(string filePath, HashAlgorithm cryptoService)
    {

        // create or use the instance of the crypto service provider
        // this can be either MD5, SHA1, SHA256, SHA384 or SHA512
        using (cryptoService)
        {
            using (var fileStream = new FileStream(filePath,
                                                   FileMode.Open,
                                                   FileAccess.Read,
                                                   FileShare.ReadWrite))
            {
                var hash = cryptoService.ComputeHash(fileStream);
                var hashString = Convert.ToBase64String(hash);
                return hashString.TrimEnd('=');
            }

        }

    }
    public string MakePwd(int pl)
    {
        string possibles = "abcdefghijklmnopqrstuvwxyzABCDEFGHIJKLMNOPQRSTUVWXYZ1234567890";
        char[] passwords = new char[pl];
        Random rd = new Random();
        for (int i = 0; i < pl; i++)
        {
            passwords[i] = possibles[rd.Next(0, possibles.Length)];

        }
        return new string(passwords);


    }

    public static int dtkeysize = 1024;//128 bit
    //public string createhash_of_string(string data)
    //{
    //    int keysize = dtkeysize / 8;
    //    byte[] bytes = Encoding.UTF32.GetBytes(data);
    //    byte[] byt = SHA1.Create().ComputeHash(bytes);
    //    int Hashvalue =	BitConverter.ToInt32(byt[], 0);
    //    return Hashvalue;
    //}

    public int idSumHash(String s, int M)
    {
        long sum = 0, mul = 1;
        for (int i = 0; i < s.Length; i++)
        {
            mul = (i % 9 == 0) ? 1 : mul * 256;
            sum += s[i] * mul;
        }
        return (int)(Math.Abs(sum) % M);
    }
    public int sfoldHash1(String s, int M)
    {
        long sum = 0, mul = 1;
        for (int i = 0; i < s.Length; i++)
        {
            mul = (i % 4 == 0) ? 1 : mul * 256;
            sum += s[i] * mul;
        }
        return (int)(Math.Abs(sum) % M);
    }
    public int sfoldHash2(String s, int M)
    {
        long sum = 0, mul = 1;
        for (int i = 0; i < s.Length; i++)
        {
            mul = (i % 5 == 0) ? 1 : mul * 256;
            sum += s[i] * mul;
        }
        return (int)(Math.Abs(sum) % M);
    }
    public int sfoldHash3(String s, int M)
    {
        long sum = 0, mul = 1;
        for (int i = 0; i < s.Length; i++)
        {
            mul = (i % 6 == 0) ? 1 : mul * 256;
            sum += s[i] * mul;
        }
        return (int)(Math.Abs(sum) % M);
    }
}