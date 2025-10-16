# AI Inference Verification with Blockchain and Zero-Knowledge Proofs

A Jupyter notebook demo showcasing the concepts presented in the paper **[Building Trustworthy AI Systems: AI Inference Verification with Blockchain and Zero-Knowledge Proofs.](https://ieeexplore.ieee.org/document/10732140)**

This project demonstrates how Zero-Knowledge Proofs (ZKPs) and blockchain can be combined to build trustworthy AI inference pipelines, ensuring that model predictions are correct without revealing private model parameters or input data.

## From Inference to Verifiable Proof

The goal of this demo is to create cryptographic evidence that an AI inference was executed correctly without revealing the model weights or private input data.

1. **Model Preparation**  
   A pre-trained neural network model (in ONNX format) is used to perform an inference task (e.g., classification).

2. **Circuit Compilation**  
   Using the EZKL library, the model is compiled into an arithmetic circuit.  
   This circuit represents the mathematical operations performed during inference and will serve as the basis for proof generation.

3. **Proof System Setup**

   - The **Structured Reference String (SRS)** is generated or downloaded (from the “Perpetual Powers of Tau”).
   - From this setup phase, two keys are produced:
     - A **Prover key** — used to generate proofs.
     - A **Verifier key** — used to verify proofs (and can later be embedded in a smart contract).

4. **Inference and Proof Generation**  
   The model performs inference on given input data.  
   The EZKL library then uses the circuit, prover key, and inference result to generate a **Zero-Knowledge Proof** that the output is valid.

5. **Proof Verification**  
   The generated proof is verified using the verifier key.  
   Verification can occur:

   - **Locally**, within the notebook, or
   - **On-chain**, through a verifier smart contract deployed on a blockchain.

6. **Trust and Transparency**  
   The proof acts as **evidence** that the AI computation was performed correctly, enabling:
   - Trust in AI inference results
   - Decentralized verification
   - Auditable and tamper-resistant evidence storage on blockchain

## What the Notebook Demonstrates

The notebook walks through:
- Building and compiling the circuit from an ONNX model  
- Generating prover and verifier keys  
- Running inference and generating the ZKP  
- Verifying the proof, ensuring correctness of the inference

## Requirements

1. **Python**

   - Required python module: **virtualenv**

2. **Docker** & **docker-compose**

## Instructions

1. Set up the virtual environment, do the following (or use any preferred virtual env locally available):

```bash
python -m venv .venv
source ./.venv/bin/activate
pip install -r requirements.txt
```

2. Start the local blockchain node:

```bash
cd blockchain-node
docker-compose up -d
```

3. Start the jupyter server:

```bash
cd ..
jupyter notebook --config=./jupyter_notebook_config.py --notebook-dir=./
```

4. Open the link to reach jupyter server from a web browser, the link is in the terminal.

5. Open the `demo.ipynb` file.

6. Once finished, clear the kernel and stop the blockchain node:

```bash
cd blockchain-node
docker-compose down -v
```

## License

This demo is licensed under the [Apache License 2.0](LICENSE).
