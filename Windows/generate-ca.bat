openssl genpkey -algorithm RSA -des3 -out ca-private-key.pem -pkeyopt rsa_keygen_bits:4096

openssl req -x509 -new -config ca.conf -key ca-private-key.pem -sha256 -days 3650 -out ca-certificate.pem

openssl x509 -in ca-certificate.pem -out ca-certificate.crt

echo "Your local CA is generated"
