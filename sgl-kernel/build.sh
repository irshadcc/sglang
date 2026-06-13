#export TORCH_CUDA_ARCH_LIST="12.0"
#export MAX_JOBS=3
#uv pip install 
#uv pip install torch==2.9.1 torchvision==0.24.1 torchaudio==2.9.1 --force-reinstall --index-url https://download.pytorch.org/whl/cu130
export TORCH_CUDA_ARCH_LIST="12.0" 
#export MAX_JOBS=$(nproc) 
export MAX_JOBS=1
export CMAKE_BUILD_PARALLEL_LEVEL=1
export NVCC_THREADS=2
# Add compile commands json for IDEs
export CMAKE_ARGS="-DCMAKE_EXPORT_COMPILE_COMMANDS=ON"
# python -m pip install "scikit-build-core>=0.10"




# python -m build --wheel --no-isolation
python -m pip install --no-build-isolation -e . -Ceditable.rebuild=true -Cbuild-dir=build -v