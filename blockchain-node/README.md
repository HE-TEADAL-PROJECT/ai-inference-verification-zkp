# Gas-Free Besu

Docker Compose setup with the instructions to run a Besu client (Clique) for testing purposes.  
The blockchain that starts will be **gas-free**, and all accounts can send transactions even with a **0 balance**.

## Validator Account

- Address: `0xf39Fd6e51aad88F6F4ce6aB8827279cffFb92266`
- Private Key: `0xac0974bec39a17e36ba4a6b4d238ff944bacb478cbed5efcae784d7bf4f2ff80`
- The private key is stored in the `_validatorKey` file and mounted as a volume in the Compose file.

The account used is the **index 0** account generated from the mnemonic:

- `test test test test test test test test test test test junk`

## Ports

- `8545` → JSON-RPC
- `8546` → WebSocket

## Start the Client

Run the following command to start the container:

```bash
docker-compose -f docker-compose.yml up -d
```

This will create the container **besu-node-inference-demo**.
