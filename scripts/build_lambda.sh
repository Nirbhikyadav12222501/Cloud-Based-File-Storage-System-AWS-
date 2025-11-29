#!/usr/bin/env bash
set -euo pipefail

ROOT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)"
LAMBDA_SRC="${ROOT_DIR}/lambda/src"
BUILD_DIR="${ROOT_DIR}/lambda/build"
ZIP_PATH="${BUILD_DIR}/lambda_function_payload.zip"

echo "Building lambda package..."

rm -rf "${BUILD_DIR}"
mkdir -p "${BUILD_DIR}"

# Install dependencies into the build dir
pip3 install -r "${ROOT_DIR}/lambda/requirements.txt" -t "${BUILD_DIR}"

# Copy source files
cp -r "${LAMBDA_SRC}/." "${BUILD_DIR}/"

# Create ZIP
pushd "${BUILD_DIR}" > /dev/null
zip -r "${ZIP_PATH}" .
popd > /dev/null

echo "Lambda package created at ${ZIP_PATH}"
